#!/usr/bin/env python3
"""Emit exact expanded identities; Lean's ring tactic proves every identity.

This emitter is not a trusted coefficient checker. It independently enumerates
the 625 selections from the four integer row denominators. The generated
identities and positivity proofs are checked by the Lean kernel.
"""
import argparse
from collections import defaultdict
from datetime import datetime, timezone
from itertools import product
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def expansion(y, degree):
    out = defaultdict(int)
    z = [2**36, 1, 2**16, 2**25, 2**10]
    for columns in product(range(5), repeat=4):
        powers = [0]*5
        value = 1
        for row, j in enumerate(columns):
            powers[(j-row) % 4 if j < 4 else 4] += 1
            value *= z[j]
        out[tuple(powers)] += value*sum(y[j] for j in columns)
    for _ in range(degree):
        new = defaultdict(int)
        for powers, value in out.items():
            for j in range(5):
                power = list(powers)
                power[j] += 1
                new[tuple(power)] += value
        out = new
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path,
                    default=ROOT/"lean/5columns/partial_rotation_polynomial_separator")
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    started = datetime.now(timezone.utc).isoformat(timespec="microseconds")
    for name, packet, degree in [("Weak", "witness.json", 1),
                                  ("Strict", "strict_witness.json", 2)]:
        data = json.loads((ROOT/"results/5columns/partial_rotation_polynomial_separator"/packet).read_text())
        y = list(map(int, data["integer_separator"]))
        poly = expansion(y, degree)
        assert min(poly.values()) >= 0 and max(poly.values()) > 0
        terms = []
        for powers, value in sorted(poly.items(), reverse=True):
            if not value:
                continue
            factors = [str(value)]
            factors += [f"(s {j})^{power}" for j, power in enumerate(powers) if power]
            terms.append("*".join(factors))
        vector = ",".join(f"({v})" if v < 0 else str(v) for v in y)
        source = f'''import PartialRotation5

/- Generated {started}. Identity checked by ring, signs by positivity. -/
namespace BDRS.PartialRotation5
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def y{name} : C → ℝ := ![{vector}]

theorem polynomial_{name.lower()}_identity (s : C → ℝ) : polynomial y{name} {degree} s =
    '''+" +\n    ".join(terms)+f''' := by
  norm_num [polynomial,seedSum,numerator,N,L,Z,idx,y{name},Fin.sum_univ_succ]
  ring

theorem polynomial_{name.lower()}_positive {{s : C → ℝ}} (hs : ∀ j, 0 < s j) :
    0 < polynomial y{name} {degree} s := by
  rw [polynomial_{name.lower()}_identity]
  have h0 := hs 0
  have h1 := hs 1
  have h2 := hs 2
  have h3 := hs 3
  have h4 := hs 4
  positivity

theorem response_{name.lower()}_separator_positive {{s : C → ℝ}} (hs : ∀ j, 0 < s j) :
    0 < separator y{name} (response s) :=
  polynomial_positive_implies_separator_positive y{name} {degree} hs (polynomial_{name.lower()}_positive hs)

theorem target_{name.lower()}_separator : separator y{name} p = {data['target_dot']} := by
  norm_num [separator,y{name},p,Fin.sum_univ_succ]

theorem no_positive_{name.lower()}_mixture {{I : Type*}} [Fintype I] [Nonempty I]
    (w : I → ℝ) (s : I → C → ℝ) (hw : ∀ i, 0 < w i) (hs : ∀ i j, 0 < s i j) :
    ¬ (∀ j, ∑ i, w i*response (s i) j=p j) := by
  apply no_positive_response_mixture y{name} w s hw hs
  · exact fun a ha => response_{name.lower()}_separator_positive ha
  · rw [target_{name.lower()}_separator] <;> norm_num

#print axioms no_positive_{name.lower()}_mixture
end
end BDRS.PartialRotation5
'''
        (args.output/f"{name}Polynomial5.lean").write_text(source)
        print(json.dumps({"module": f"{name}Polynomial5", "terms": len(terms),
                          "degree": degree+4, "generated_utc": started}))


if __name__ == "__main__":
    main()
