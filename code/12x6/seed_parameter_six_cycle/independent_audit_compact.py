#!/usr/bin/env python3
"""Agent 4: exact forward-mode audit of the separate compact twelve-row model.

This auditor imports neither the exporter nor any production or Agent 2
arithmetic.  It differentiates raw positive row quotients with Fraction dual
numbers, then checks the saved normalized-row representation and all finite
Banach premises.  It does not assert a completed concrete Lean proof.
"""
from datetime import datetime, timezone
from decimal import Decimal, localcontext
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/12x6/seed_parameter_six_cycle"
DIM = 6


def utc():
    return datetime.now(timezone.utc).isoformat()


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


class Dual:
    def __init__(self, value, derivative=None):
        self.value = Q(value)
        self.derivative = tuple(map(Q, derivative or [0] * DIM))

    @staticmethod
    def lift(value):
        return value if isinstance(value, Dual) else Dual(value)

    def __add__(self, other):
        other = self.lift(other)
        return Dual(self.value + other.value,
                    [a + b for a, b in zip(self.derivative, other.derivative)])

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.value, [-v for v in self.derivative])

    def __sub__(self, other):
        return self + -self.lift(other)

    def __rsub__(self, other):
        return self.lift(other) + -self

    def __mul__(self, other):
        other = self.lift(other)
        return Dual(self.value * other.value,
                    [a * other.value + self.value * b
                     for a, b in zip(self.derivative, other.derivative)])

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = self.lift(other)
        assert other.value != 0
        return Dual(self.value / other.value,
                    [(a * other.value - self.value * b) / other.value**2
                     for a, b in zip(self.derivative, other.derivative)])


def qtable(value):
    return [list(map(Q, row)) for row in value]


def rounded40(value):
    with localcontext() as context:
        context.prec = 40
        return Q(str(Decimal(value.numerator) / Decimal(value.denominator)))


def invertible(matrix):
    a = [row[:] for row in matrix]
    for j in range(DIM):
        pivot = next((i for i in range(j, DIM) if a[i][j]), None)
        assert pivot is not None
        a[j], a[pivot] = a[pivot], a[j]
        for i in range(j + 1, DIM):
            multiple = a[i][j] / a[j][j]
            a[i] = [v - multiple * w for v, w in zip(a[i], a[j])]
    return True


def interval_product(a, b):
    values = [v * w for v in a for w in b]
    return min(values), max(values)


def main():
    sys.set_int_max_str_digits(0)
    started = utc()
    model_path = DEST / "rational_newton_certificate.json"
    arrays_path = DEST / "rational_center_data.json"
    rows_path = DEST / "rational_row_data.json"
    interval_path = DEST / "interval_certificate.json"
    exporter_path = ROOT / "code/12x6/seed_parameter_six_cycle/export_compact.py"
    d, arrays, saved_rows, old = [json.loads(p.read_text()) for p in
                                (model_path, arrays_path, rows_path, interval_path)]
    assert sha(model_path) == "93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee"
    assert sha(interval_path) == "17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f"
    assert arrays["certificate_sha256"] == saved_rows["model_sha256"] == sha(model_path)
    assert saved_rows["center_arrays_sha256"] == sha(arrays_path)
    assert d["source_interval_certificate_sha256"] == sha(interval_path)
    assert d["source_script_sha256"] == arrays["source_script_sha256"] == sha(exporter_path)
    seeds = qtable(d["seed_centers"])
    masses, q = [list(map(Q, d[key])) for key in ("weight_centers", "q")]
    C = qtable(d["rational_preconditioner"])
    controls = d["controls"]
    assert controls == [["weight", 1, 0], ["weight", 0, 0], ["seed", 1, 5],
                        ["seed", 1, 3], ["seed", 1, 2], ["seed", 1, 1]]
    assert arrays["controls"] == controls and arrays["normalized_control_center"] == [1] * DIM
    assert C == qtable(arrays["C"])
    assert len(seeds) == len(masses) == 2 and all(len(s) == DIM for s in seeds)
    assert len(q) == DIM and len(C) == DIM and all(len(row) == DIM for row in C)
    assert all(v > 0 for seed in seeds for v in seed)
    assert min(masses) > 0 and sum(masses) <= 2 and min(q) > 0
    assert all(seed[0] == 1 for seed in seeds)
    assert d["center_decimal_significant_digits"] == 40
    for name in ("seed_centers", "rational_preconditioner"):
        assert qtable(d[name]) == [[rounded40(Q(v)) for v in row] for row in old[name]]
    for name in ("weight_centers", "q"):
        assert list(map(Q, d[name])) == [rounded40(Q(v)) for v in old[name]]
    assert q != list(map(Q, old["q"]))  # A distinct exact fixed-q model.
    assert q[4] == 1 and all(q != q[h:] + q[:h] for h in range(1, DIM))
    z = [q[(j + 1) % DIM]**2 / q[(j + 2) % DIM] for j in range(DIM)]
    ratios = [z[j] / q[j] for j in range(DIM)]
    target = [v / sum(ratios) for v in ratios]
    assert min(target) > 0 and sum(target) == 1
    assert target == list(map(Q, saved_rows["target"]))
    x = [Dual(1, [int(i == h) for i in range(DIM)]) for h in range(DIM)]
    sd = [[Dual(v) for v in seed] for seed in seeds]
    md = [Dual(v) for v in masses]
    seed_tags, mass_tags = {}, {}
    for h, (kind, block, index) in enumerate(controls):
        if kind == "seed":
            sd[block][index] = seeds[block][index] * x[h]
            seed_tags[block, index] = h
        else:
            md[block] = masses[block] * x[h]
            mass_tags[block] = h
    residual = [-Dual(v) for v in target]
    expected_rows = []
    for block in range(2):
        for shift in range(DIM):
            raw = [sd[block][(j - shift) % DIM] * z[j] for j in range(DIM)]
            total = sum(raw)
            assert total.value > 0
            pi = [v.value / total.value for v in raw]
            tags = [seed_tags.get((block, (j - shift) % DIM)) for j in range(DIM)]
            # Exact affine numerator coefficients prove the normalized-row
            # formula for every control tuple with nonzero denominator.
            for j in range(DIM):
                assert raw[j].value == pi[j] * total.value
                assert raw[j].derivative == tuple(
                    raw[j].value * int(tags[j] == h) for h in range(DIM))
            assert sum(pi) == 1 and min(pi) > 0
            for j in range(DIM):
                residual[j] += md[block] * raw[j] / total / DIM
            expected_rows.append({"block": block, "shift": shift,
                                  "mass_center": str(masses[block] / DIM),
                                  "mass_control": mass_tags.get(block),
                                  "probabilities": list(map(str, pi)),
                                  "cell_controls": tags})
    assert expected_rows == saved_rows["rows"]
    assert saved_rows["row_probability_sums_exactly_one"] is True
    assert saved_rows["exact_F0_J0_match"] is True
    F = [v.value for v in residual]
    J = [list(v.derivative) for v in residual]
    assert F == list(map(Q, arrays["F0"])) and J == qtable(arrays["J0"])
    # Every column posterior sums to its mass, including derivative identity.
    assert sum(F) == sum(masses) - 1
    for h, (kind, block, _) in enumerate(controls):
        assert sum(J[j][h] for j in range(DIM)) == (masses[block] if kind == "weight" else 0)
    norm = max(sum(map(abs, row)) for row in C)
    defect = max(sum(abs(Q(i == j) - sum(C[i][k] * J[k][j] for k in range(DIM)))
                     for j in range(DIM)) for i in range(DIM))
    displacement = max(abs(sum(C[i][j] * F[j] for j in range(DIM))) for i in range(DIM))
    N, S, delta, radius = [Q(d[key]) for key in
                           ("preconditioner_norm_bound", "center_jacobian_error_bound",
                            "center_displacement_bound", "normalized_parameter_radius")]
    assert N == 2**47 and S == delta == Q(1, 10**30) and radius == Q(1, 10**20)
    assert d["entrywise_hessian_bound"] == 64
    assert norm <= N and defect < S and displacement < delta
    assert 0 < radius <= Q(1, 2) and S + 2304 * N * radius < Q(1, 2)
    assert S + 360 * N * radius < Q(1, 2) and delta < radius / 4
    assert invertible(C)
    bounds = [[(v, v) for v in seed] for seed in seeds]
    for kind, block, index in controls:
        if kind == "seed":
            v = seeds[block][index]
            bounds[block][index] = v * (1 - radius), v * (1 + radius)
    rows = [[seed[(j - shift) % DIM] for j in range(DIM)]
            for seed in bounds for shift in range(DIM)]
    witnesses = []
    for i in range(len(rows)):
        for k in range(i):
            for j in range(1, DIM):
                pos = interval_product(rows[i][j], rows[k][0])
                neg = interval_product(rows[i][0], rows[k][j])
                lo, hi = pos[0] - neg[1], pos[1] - neg[0]
                if lo > 0 or hi < 0:
                    witnesses.append([i, k, j, 1 if lo > 0 else -1])
                    break
            else:
                raise AssertionError(("unseparated row pair", i, k))
    assert len(witnesses) == 66
    start = [q[(j + 1) % DIM] / q[(j + 2) % DIM] for j in range(DIM)]
    assert min(start) > 0
    out = {"status": "PASS", "started_utc": started, "stopped_utc": utc(),
           "shape": [12, 6], "period": 6, "root_controls": 6,
           "solver": None, "solver_variables": 0, "solver_assertions": 0,
           "arithmetic": "Unbounded exact Fraction; raw quotient dual-number differentiation",
           "F0_entries": 6, "J0_entries": 36, "posterior_entries": 72,
           "normalized_row_affine_coefficient_bindings": 72,
           "row_pairs_separated_on_entire_cube": 66, "minor_witnesses": witnesses,
           "cube_radius": "1/100000000000000000000", "norm_bound": "2^47",
           "center_defect_and_displacement_bound": "1e-30",
           "hessian64_contraction_less_half": True, "formal360r_contraction_less_half": True,
           "preconditioner_nonsingular_exact_elimination": True,
           "rounding_provenance_40_significant_digits": True,
           "interval_and_compact_q_distinct": True,
           "files": {str(p.relative_to(ROOT)): sha(p) for p in
                     (model_path, arrays_path, rows_path, interval_path, exporter_path,
                      ROOT / "code/mx6/seed_parameter_six_cycle/rational_newton.py", Path(__file__))},
           "scope": "Separate compact twelve-row model: exact finite premises and normalized-row binding. Analytic Banach/original-start theorem audited separately; concrete Lean status is independent."}
    (DEST / "AGENT4_COMPACT_REPLAY.json").write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps(out))


if __name__ == "__main__":
    main()
