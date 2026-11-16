#!/usr/bin/env python3
"""Exact 625-selection emission of generic C4 numerator coefficients.

Lean ring verifies the emitted identity for arbitrary real Y,Z,s.
"""
import argparse
from collections import Counter
from itertools import product
from pathlib import Path
from generate_orbit_basis_lean import orbit

ROOT = Path(__file__).resolve().parents[3]


def representatives():
    monomials = [(a,b,c,d,4-a-b-c-d) for a in range(5) for b in range(5-a)
                 for c in range(5-a-b) for d in range(5-a-b-c)]
    return sorted({max(orbit(m)) for m in monomials},
                  key=lambda m: (m[4],)+tuple(-x for x in m[:4]))


def features():
    reps = representatives()
    out = {r: Counter() for r in reps}
    for columns in product(range(5), repeat=4):
        powers = [0]*5
        for row,j in enumerate(columns):
            powers[(j-row)%4 if j < 4 else 4] += 1
        if tuple(powers) in out:
            out[tuple(powers)][tuple(columns.count(j) for j in range(5))] += 1
    return reps, out


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path,
                    default=ROOT/"lean/5columns/cyclic_quartic_center_reduction/QuarticCoefficientFormula.lean")
    args = ap.parse_args()
    reps, data = features()
    expressions = []
    for r in reps:
        terms = []
        for powers, count in sorted(data[r].items(), reverse=True):
            y = " + ".join((f"Y {j}" if e == 1 else f"{e}*Y {j}")
                           for j,e in enumerate(powers) if e)
            z = "*".join(f"(Z {j})^{e}" for j,e in enumerate(powers) if e)
            terms.append(f"{count}*({y})*{z}")
        expressions.append("("+" +\n      ".join(terms)+")")
    source = '''import QuarticOrbitBasis
import OrbitResponse5

namespace BDRS.CyclicQuartic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Coefficients per distinct seed monomial, in the20-orbit basis. -/
def coefficients (Y Z : C → ℝ) : K → ℝ :=
  !['''+",\n    ".join(expressions)+''']

/-- The exact actual row numerator is this orbit polynomial. No abstract
polynomial representation or invariance premise is required. -/
theorem numerator_orbit_identity (Y Z s : C → ℝ) :
    BDRS.C4RowMixture.numerator Y Z s=eval (coefficients Y Z) s := by
  norm_num [BDRS.C4RowMixture.numerator,BDRS.C4RowMixture.N,BDRS.C4RowMixture.L,
    eval,coefficients,term,rotatedMonomial,monomial,exponents,multiplicity,
    BDRS.PartialRotation5.idx,Fin.prod_univ_succ,Fin.sum_univ_succ]
  ring

theorem uniform_numerator (Y Z : C → ℝ) :
    BDRS.C4RowMixture.numerator Y Z uniformSeed=
      4*(Z 0+Z 1+Z 2+Z 3)^3*(Y 0*Z 0+Y 1*Z 1+Y 2*Z 2+Y 3*Z 3) := by
  norm_num [BDRS.C4RowMixture.numerator,BDRS.C4RowMixture.N,BDRS.C4RowMixture.L,
    uniformSeed,BDRS.PartialRotation5.idx,Fin.sum_univ_succ]
  ring

theorem uniform_coefficients (Y Z : C → ℝ) :
    eval (coefficients Y Z) uniformSeed=
      4*(Z 0+Z 1+Z 2+Z 3)^3*(Y 0*Z 0+Y 1*Z 1+Y 2*Z 2+Y 3*Z 3) := by
  rw [←numerator_orbit_identity]
  exact uniform_numerator Y Z

#print axioms numerator_orbit_identity
#print axioms uniform_coefficients
end
end BDRS.CyclicQuartic
'''
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source)
    print({"orbit_count": len(reps), "condensed_terms": sum(map(len,data.values())),
           "terms_per_orbit": [len(data[r]) for r in reps]})


if __name__ == "__main__":
    main()
