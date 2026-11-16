#!/usr/bin/env python3
"""Bounded exact two-row period-six query with a formal response cut.

The temporal order is an explicit search region. The pointwise response
cut is already formally proved. SAT needs independent certification;
UNSAT without a checked proof is explicitly unverified.
"""
import argparse
import json
from pathlib import Path
import sys

from rotating_search import utc


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--columns", type=int, default=3)
    ap.add_argument("--exponent-bound", type=int, default=12)
    ap.add_argument("--rho-exponent-bound", type=int, default=8)
    ap.add_argument("--free-marginals", action="store_true")
    ap.add_argument("--timeout-ms", type=int, default=60000)
    ap.add_argument("--output", type=Path, required=True)
    ap.add_argument("--z3-path", type=Path, default=Path("/hdd/math/matrix-bdrs-verification/.work/deps"))
    args = ap.parse_args()
    if args.columns < 1 or args.exponent_bound < 1:
        ap.error("positive columns and exponent bound required")
    sys.path.insert(0, str(args.z3_path))
    import z3

    started = utc()
    s = z3.SolverFor("QF_NRA")
    s.set(timeout=args.timeout_ms)
    variables = []

    def variable(name, lower, upper):
        value = z3.Real(name)
        variables.append(value)
        s.add(value >= lower, value <= upper)
        return value

    bound = z3.RealVal(2 ** args.exponent_bound)
    rho_bound = z3.RealVal(2 ** args.rho_exponent_bound)
    k = [variable(f"k_{j}", 1 / bound, bound) for j in range(args.columns)]
    for j in range(args.columns - 1):
        s.add(k[j] <= k[j + 1])
    if args.free_marginals:
        minimum_mass = z3.RealVal("1/1024")
        c = [variable(f"c_{j}", minimum_mass, 1) for j in range(args.columns - 1)]
        c.append(1 - z3.Sum(c))
        s.add(c[-1] >= minimum_mass)
        rho = variable("rho", 1 / rho_bound, rho_bound)
    else:
        c = [z3.RealVal(f"1/{args.columns}")] * args.columns
        rho = z3.RealVal(1)
    x = [z3.RealVal(1)] + [variable(f"x_{t}", 1, bound) for t in range(1, 6)]
    a, b, cur_c, d, e, f = x
    # A stated parameter region, rather than an unformalized WLOG assertion.
    s.add(a <= f, f < b, b < e, e < cur_c, cur_c <= d)

    def product(values):
        result = z3.RealVal(1)
        for value in values:
            result *= value
        return result

    for t in range(6):
        previous, current, following = x[(t - 1) % 6], x[t], x[(t + 1) % 6]
        terms = []
        for j in range(args.columns):
            other_denominators = product([(1 + k[h] * current) ** 2
                                          for h in range(args.columns) if h != j])
            terms.append(c[j] * (1 + k[j] * previous) * (k[j] * following - rho)
                         * other_denominators)
        s.add(z3.Sum(terms) == 0)
    # Certified under a<d, b<e and f<c, all implied by the explicit region.
    s.add(b * d * f ** 2 < a * e * cur_c ** 2)
    solve_started = utc()
    result = s.check()
    record = {"started": started, "solver_started": solve_started, "stopped": utc(),
              "shape": [2, args.columns], "period": 6, "solver": "Z3",
              "version": z3.get_full_version(), "logic": "QF_NRA",
              "variables": len(variables), "assertions": len(s.assertions()),
              "status": str(result), "timeout_ms": args.timeout_ms,
              "kernel_box": f"k in [2^-{args.exponent_bound},2^{args.exponent_bound}], sorted; kernel rows k and 1",
              "scalar_box": f"a=1; 1<=f<b<e<c<=d<=2^{args.exponent_bound}",
              "marginals": (f"c_j>=1/1024, sum c=1; rho in [2^-{args.rho_exponent_bound},2^{args.rho_exponent_bound}]"
                            if args.free_marginals else "uniform probability column masses; rho=1"),
              "formal_cut": "b*d*f^2<a*e*c^2",
              "formal_cut_source": "lean/2xn/six_cycle_ordering/SixResponseComparison.lean",
              "arithmetic": "Exact rational polynomial coefficients; no interval approximation",
              "verification": "Exploratory solver only; no certified SAT/UNSAT conclusion"}
    if result == z3.sat:
        model = s.model()
        record["candidate_model"] = {str(v): str(model.eval(v, model_completion=True)) for v in variables}
    elif result == z3.unknown:
        record["reason_unknown"] = s.reason_unknown()
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps({key: value for key, value in record.items() if key != "candidate_model"}), flush=True)


if __name__ == "__main__":
    main()
