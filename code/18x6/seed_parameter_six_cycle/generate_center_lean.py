#!/usr/bin/env python3
"""Reproduce the exact literal arrays used in the 18-row Lean Newton proof.

The generated Lean proofs check every equality and inequality in the kernel.
Python Fraction arithmetic supplies data only. By default output stays in .work;
--write replaces the three generated checked-source files.
"""
from fractions import Fraction as Q
import argparse
import hashlib
import json
from pathlib import Path
import sys


def rational(x):
    x = Q(x)
    return str(x.numerator) if x.denominator == 1 else f"({x.numerator}/{x.denominator})"


def vector(xs):
    return "![" + ",".join(rational(x) for x in xs) + "]"


def matrix(xs):
    return "![" + ",".join(vector(row) for row in xs) + "]"


def inverse(a):
    aug = [row + [Q(i == j) for j in range(6)] for i, row in enumerate(a)]
    for i in range(6):
        pivot = next(j for j in range(i, 6) if aug[j][i])
        aug[i], aug[pivot] = aug[pivot], aug[i]
        p = aug[i][i]
        aug[i] = [x / p for x in aug[i]]
        for j in range(6):
            if j != i:
                p = aug[j][i]
                aug[j] = [x - p * y for x, y in zip(aug[j], aug[i])]
    result = [row[6:] for row in aug]
    assert all(sum(result[i][j] * a[j][h] for j in range(6)) == int(i == h)
               for i in range(6) for h in range(6))
    return result


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write", action="store_true")
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    project = Path(__file__).resolve().parents[3]
    result = project / "results/18x6/seed_parameter_six_cycle"
    center_path = result / "rational_center_data.json"
    model_path = result / "rational_newton_certificate.json"
    d, model = [json.loads(p.read_text()) for p in (center_path, model_path)]
    assert d["certificate_sha256"] == hashlib.sha256(model_path.read_bytes()).hexdigest()
    a = [[Q(x) for x in row] for row in d["C"]]
    inv = inverse(a)
    common = """import FiniteMatrixBounds

namespace BDRS.RationalNewtonCenter18
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
-- Frozen exact center arrays SHA256: """ + hashlib.sha256(center_path.read_bytes()).hexdigest() + "\n"
    pre = common + "def C : Six → Six → ℝ := " + matrix(d["C"]) + "\ndef D : Six → Six → ℝ := " + matrix(inv) + """

lemma preconditioner_bound (i : Six) : (∑ j, |C i j|)≤(2:ℝ)^25 := by
  fin_cases i <;> norm_num [C,Fin.sum_univ_succ]
lemma preconditioner_inverse (i h : Six) : (∑ j, D i j*C j h)=(if i=h then 1 else 0) := by
  fin_cases i <;> fin_cases h <;> norm_num [C,D,Fin.sum_univ_succ]
#print axioms preconditioner_inverse
end
end BDRS.RationalNewtonCenter18
"""
    values = common + "def F₀ : Six → ℝ := " + vector(d["F0"]) + "\ndef J₀ : Six → Six → ℝ := " + matrix(d["J0"]) + "\nend\nend BDRS.RationalNewtonCenter18\n"
    seeds = [[Q(x) for x in row] for row in model["seed_centers"]]
    q = [Q(x) for x in model["q"]]
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    table = []
    for seed in seeds:
        raw = [[seed[(j - i) % 6] * z[j] for j in range(6)] for i in range(6)]
        table.append([[x / sum(row) for x in row] for row in raw])
    rows = """import Normalized18

namespace BDRS.RationalNewtonModel18
open BDRS.RationalRoot BDRS.RationalNewtonCertificate18 BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
-- Center row posteriors computed exactly from the compact rational model.
def centerPTable : Fin 3 → Fin 6 → Fin 6 → ℝ := """ + "![" + ",".join(matrix(m) for m in table) + """ ]
lemma p_matches_table (i : R) (j : Six) : p i j=centerPTable i.1 (i.2.val:Fin 6) j := by
  simp only [p,normalizeRow,blockRaw]
  simp_rw [z_matches]
  rcases i with ⟨l,i⟩
  fin_cases l <;> fin_cases i <;> fin_cases j <;>
    norm_num [periods,periodLength,seedCenter,savedZ,centerPTable,Fin.sub_def,Fin.neg_def,Fin.sum_univ_succ]
#print axioms p_matches_table
end
end BDRS.RationalNewtonModel18
"""
    destination = project / ("lean/18x6/seed_parameter_six_cycle" if args.write else ".work/center18_generation")
    destination.mkdir(parents=True, exist_ok=True)
    for name, source in [("Preconditioner18.lean", pre), ("CenterValues18.lean", values), ("CenterRows18.lean", rows)]:
        (destination / name).write_text(source)
    print(destination)


if __name__ == "__main__":
    main()
