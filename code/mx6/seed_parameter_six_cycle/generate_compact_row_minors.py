#!/usr/bin/env python3
"""Emit finite relative-minor proofs for the larger compact rational models.

The finite rational selection chooses only a column witness. Lean checks every
ordered pair's numerical gap and the whole-box/original-input implication.
"""
from fractions import Fraction as Q
from pathlib import Path
import argparse
import json
import re


def vector(xs):
    return "![" + ",".join(map(str, xs)) + "]"


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--sizes", type=int, nargs="+", default=[30, 42, 44, 48])
    args = ap.parse_args()
    project = Path(__file__).resolve().parents[3]
    template = (project / "lean/18x6/seed_parameter_six_cycle/DistinctRows18.lean").read_text()
    top = (project / "lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean").read_text()
    for m in args.sizes:
        data = json.loads((project / f"results/{m}x6/seed_parameter_six_cycle/rational_newton_certificate.json").read_text())
        seeds = [[Q(x) for x in s] for s in data["seed_centers"]]
        r = Q(data["normalized_parameter_radius"])
        rows = [[seed[(j - i) % len(seed)] for j in range(6)] for seed in seeds for i in range(len(seed))]
        assert len(rows) == m
        lower, upper = (1 - r) ** 2, (1 + r) ** 2
        columns = []
        for i in range(m):
            columns.append([0 if i == k else next(j for j in range(1, 6)
                if rows[i][j] * rows[k][0] * upper < rows[i][0] * rows[k][j] * lower
                or rows[i][0] * rows[k][j] * upper < rows[i][j] * rows[k][0] * lower)
                for k in range(m)])
        B = len(seeds)
        offsets = [sum(map(len, seeds[:i])) for i in range(B)]
        row_map = f"""def rowOffset : Fin {B} → ℕ := {vector(offsets)}
def rowId (i : R) : Fin {m} := ⟨rowOffset i.1+i.2.val,by
  rcases i with ⟨l,s⟩
  change rowOffset l+s.val<{m}
  have hb : rowOffset l+periodLength (periods l)≤{m} := by
    fin_cases l <;> norm_num [rowOffset,periods,periodLength]
  have hs := s.isLt
  omega⟩
"""
        source = template.replace("import Normalized18", f"import NormalizedNewton{m}")
        source = source.replace("RationalNewtonModel18", f"CompactModel{m}")
        source = source.replace("RationalNewtonCertificate18", f"RationalNewtonCertificate{m}")
        source = source.replace("Fin 18", f"Fin {m}").replace("has 18 distinct", f"has {m} distinct")
        source = re.sub(r"def rowId .*?(?=def centerKernel)", lambda _: row_map, source, flags=re.S)
        literal = "![" + ",".join(vector(row) for row in columns) + "]"
        source = re.sub(r"def minorColumn .*?\n", lambda _: f"def minorColumn : Fin {m} → Fin {m} → Fin 6 := {literal}\n", source)
        source = source.replace("minorColumn,rowId,centerKernel", "minorColumn,rowId,rowOffset,centerKernel")
        out = project / f"lean/{m}x6/seed_parameter_six_cycle"
        gap_start, wrapper_start = source.index("lemma center_minor_gap"), source.index("lemma kernel_factor")
        def rational_literal(x):
            return "(" + x + ")" if "/" in x or x.startswith("-") else x
        padded = [seed + [seed[j % len(seed)] for j in range(len(seed), 6)]
                  for seed in data["seed_centers"]]
        qtable = "![" + ",".join("![" + ",".join(map(rational_literal, seed)) + "]" for seed in padded) + "]"
        numerical = f"""def seedCenterQ : Fin {B} → Fin 6 → ℚ := {qtable}
def radiusQ : ℚ := 1/10^20
def centerKernelQ (i : R) (j : Fin 6) : ℚ :=
  seedCenterQ i.1 ((((j.val:Fin (periodLength (periods i.1)))-i.2).val):Fin 6)
lemma seedCenter_cast (l : Fin {B}) (j : Fin 6) : (seedCenterQ l j:ℝ)=seedCenter l j := by
  fin_cases l <;> fin_cases j <;> norm_num [seedCenterQ,seedCenter]
lemma centerKernel_cast (i : R) (j : Fin 6) : (centerKernelQ i j:ℝ)=centerKernel i j :=
  seedCenter_cast _ _
lemma radius_cast : (radiusQ:ℝ)=radius := by norm_num [radiusQ,radius]
lemma rational_minor_gap : ∀ i k : R, i≠k →
    let j := minorColumn (rowId i) (rowId k)
    centerKernelQ i j*centerKernelQ k 0*(1+radiusQ)^2<centerKernelQ i 0*centerKernelQ k j*(1-radiusQ)^2 ∨
    centerKernelQ i 0*centerKernelQ k j*(1+radiusQ)^2<centerKernelQ i j*centerKernelQ k 0*(1-radiusQ)^2 := by
  decide +kernel
lemma center_minor_gap (i k : R) (hne : i≠k) :
    let j := minorColumn (rowId i) (rowId k)
    centerKernel i j*centerKernel k 0*(1+radius)^2<centerKernel i 0*centerKernel k j*(1-radius)^2 ∨
    centerKernel i 0*centerKernel k j*(1+radius)^2<centerKernel i j*centerKernel k 0*(1-radius)^2 := by
  have hh := rational_minor_gap i k hne
  dsimp only at hh ⊢
  simp only [←centerKernel_cast,←radius_cast]
  exact_mod_cast hh
#print axioms center_minor_gap
end
end BDRS.CompactModel{m}
"""
        (out / f"MinorCertificate{m}.lean").write_text(source[:gap_start] + numerical)
        wrapper_header = f"""import MinorCertificate{m}
import RowMinorBounds

namespace BDRS.CompactModel{m}
open BDRS.RationalRoot BDRS.RationalNewtonCertificate{m} BDRS.RealRotatingSix BDRS.OrbitBlocksSix
open scoped BigOperators Fin.NatCast
noncomputable section
def rowControls : R → Six → Option Six := blockSeedControls periods seedControl

"""
        wrapper = source[wrapper_start:].replace("factor (cs i j)", "factor (rowControls i j)")
        wrapper = wrapper.replace("factor (cs a h)", "factor (rowControls a h)")
        wrapper = wrapper.replace("centerKernel cs blockSeedControls factor", "centerKernel rowControls blockSeedControls factor")
        (out / f"StrictRows{m}.lean").write_text(wrapper_header + wrapper)
        final = top.replace("import Root18", f"import CertifiedRoot{m}").replace("import DistinctRows18", f"import StrictRows{m}")
        final = final.replace("RationalNewtonModel18", f"CompactModel{m}").replace("RationalNewtonCertificate18", f"RationalNewtonCertificate{m}")
        final = final.replace("exists_distinct_eighteen_row_counterexample", f"exists_distinct_{m}_row_counterexample")
        final = final.replace("card R=18", f"card R={m}").replace("18×6", f"{m}×6").replace("18 row directions", f"{m} row directions")
        (out / f"DistinctModel{m}.lean").write_text(final)
        print(m, "ordered nonzero minor obligations", m * (m - 1))


if __name__ == "__main__":
    main()
