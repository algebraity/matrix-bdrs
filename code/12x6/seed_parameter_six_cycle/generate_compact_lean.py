#!/usr/bin/env python3
"""Generate exact compact-Newton proof bindings for the twelve-row compact rational model.

This emits real arithmetic proof obligations, never an assumed root or numerical axiom.
All private Newton row sets are block×Fin6; unused shifts have exactly zero mass.
The actual orbit interface always retains only its positive divisor-length rows.
"""
from fractions import Fraction as Q
import argparse
import hashlib
import json
from pathlib import Path
import sys


def rat(x):
    x = Q(x)
    return str(x.numerator) if x.denominator == 1 else f"({x.numerator}/{x.denominator})"


def vec(xs):
    return "![" + ",".join(rat(x) for x in xs) + "]"


def mat(xs):
    return "![" + ",".join(vec(row) for row in xs) + "]"


def invert(a):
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
    return [row[6:] for row in aug]


def header(imports, namespace, extra=""):
    return "\n".join("import " + x for x in imports) + f"""

namespace BDRS.{namespace}
open BDRS.RationalRoot {extra}
open scoped BigOperators Fin.NatCast
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 1000000
"""


def end(namespace):
    return f"end\nend BDRS.{namespace}\n"


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--sizes", type=int, nargs="+", default=[12])
    args = ap.parse_args()
    sys.set_int_max_str_digits(0)
    project = Path(__file__).resolve().parents[3]
    assert args.sizes == [12], "This generator owns only the new twelve-row modules"
    common_path = project / "results/12x6/seed_parameter_six_cycle/rational_center_data.json"
    shared = json.loads(common_path.read_text())
    for m in args.sizes:
        namespace, center_namespace = f"CompactModel{m}", f"CompactCenter{m}"
        certdir = project / f"results/{m}x6/seed_parameter_six_cycle"
        model_path, data_path = [certdir / n for n in ("rational_newton_certificate.json", "rational_center_data.json")]
        model, data = [json.loads(p.read_text()) for p in (model_path, data_path)]
        assert data["certificate_sha256"] == hashlib.sha256(model_path.read_bytes()).hexdigest()
        assert Q(model["preconditioner_norm_bound"]) == 2**47
        assert Q(model["center_jacobian_error_bound"]) == Q(1, 10**30)
        assert Q(model["center_displacement_bound"]) == Q(1, 10**30)
        assert all(data[k] == shared[k] for k in ("C", "J0", "controls"))
        assert Q(model["normalized_parameter_radius"]) == Q(1, 10**20)
        seeds = [[Q(x) for x in row] for row in model["seed_centers"]]
        B = len(seeds)
        q = [Q(x) for x in model["q"]]
        z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
        table = []
        for seed in seeds:
            raw = [[seed[(j - s) % len(seed)] * z[j] for j in range(6)] for s in range(6)]
            table.append([[x / sum(row) for x in row] for row in raw])
        out = project / f"lean/{m}x6/seed_parameter_six_cycle"
        out.mkdir(parents=True, exist_ok=True)
        imports = [f"RationalNewton{m}", "PaddedOrbitModel", "ModelRoot"]
        h = header(imports, namespace, f"BDRS.RationalNewtonCertificate{m} BDRS.RealRotatingSix BDRS.OrbitBlocksSix")
        normalized = h + f"""abbrev I := Fin {B} × Fin 6
abbrev R := Rows periods
def p : I → Six → ℝ := paddedP periods seedCenter (z qdata)
def cs : I → Six → Option Six := paddedCs periods seedControl
def b : I → ℝ := paddedB periods weightCenter
def cm (i : I) : Option Six := weightControl i.1
def F : (Six → ℝ) → Six → ℝ := model p cs b cm (target qdata)
def Jcenter : Six → Six → ℝ := modelCenterPartial p cs b cm
lemma p_nonnegative : ∀ i j, 0≤p i j := paddedP_nonnegative center_positive (z_pos q_positive)
lemma p_sum : ∀ i, ∑ j, p i j=1 := paddedP_sum center_positive (z_pos q_positive)
lemma b_nonnegative : ∀ i, 0≤b i := paddedB_nonnegative (fun l => (weight_center_positive l).le)
lemma b_sum_le_two : ∑ i, b i≤2 := by
  unfold b
  rw [paddedB_sum]
  exact weight_center_sum_le_two
theorem model_eq_residual {{t : Six → ℝ}} (ht : ∀ h, 0<t h) (j : Six) : F t j=BDRS.RationalNewtonCertificate{m}.residual t j := by
  have hweights : ∀ l, weightCenter l*factor (weightControl l) t=weights t l := by
    intro l; unfold weights factor; cases weightControl l <;> rfl
  have hseeds : blockSeeds periods seedCenter seedControl t=seeds t := by
    funext l k; unfold seeds blockSeeds factor; cases seedControl l (k.val:Fin 6) <;> rfl
  unfold F p cs b cm
  rw [padded_model_eq weightCenter weightControl (target qdata) center_positive (z_pos q_positive) ht j]
  rw [hseeds]
  simp_rw [hweights]
  rfl
theorem model_box_root_implies_counterexample (t : Six → ℝ)
    (ht : ∀ h, |t h-1|≤radius) (hF : ∀ j, F t j=0) :
    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  apply root_in_box_implies_counterexample t ht
  intro j
  rw [←model_eq_residual (box_positive ht) j]
  exact hF j
#print axioms model_eq_residual
""" + end(namespace)
        (out / f"NormalizedNewton{m}.lean").write_text(normalized)
        ht = header([f"NormalizedNewton{m}"], namespace, f"BDRS.RationalNewtonCertificate{m} BDRS.OrbitBlocksSix")
        tables = ht + f"def centerPTable : Fin {B} → Fin 6 → Fin 6 → ℝ := ![" + ",".join(mat(a) for a in table) + "]\n"
        tables += """lemma p_matches_table (i : I) (j : Six) : p i j=centerPTable i.1 i.2 j := by
  simp only [p,paddedP,normalizeRow,paddedRaw,paddedIndex_value]
  simp_rw [z_matches]
  rcases i with ⟨l,s⟩
  fin_cases l <;> fin_cases s <;> fin_cases j <;>
    norm_num [periods,periodLength,seedCenter,savedZ,centerPTable,Fin.sub_def,Fin.neg_def,Fin.sum_univ_succ]
#print axioms p_matches_table
""" + end(namespace)
        (out / f"PosteriorTable{m}.lean").write_text(tables)
        ch = header(["FiniteMatrixBounds"] if m == 12 else ["CenterPacket12"], center_namespace)
        ch += "-- Exact center data SHA256: " + hashlib.sha256(data_path.read_bytes()).hexdigest() + "\n"
        if m == 12:
            C = [[Q(x) for x in row] for row in data["C"]]
            ch += "def C : Six → Six → ℝ := " + mat(C) + "\ndef D : Six → Six → ℝ := " + mat(invert(C))
            ch += "\ndef J₀ : Six → Six → ℝ := " + mat(data["J0"]) + "\n"
            ch += """lemma preconditioner_bound (i : Six) : (∑ j, |C i j|)≤(2:ℝ)^47 := by
  fin_cases i <;> norm_num [C,Fin.sum_univ_succ]
lemma preconditioner_inverse (i h : Six) : (∑ j, D i j*C j h)=(if i=h then 1 else 0) := by
  fin_cases i <;> fin_cases h <;> norm_num [C,D,Fin.sum_univ_succ]
lemma center_defect_bound (i : Six) : (∑ h, |defect C J₀ i h|)≤(1:ℝ)/10^30 := by
  fin_cases i <;> norm_num [defect,C,J₀,Fin.sum_univ_succ]
"""
        else:
            ch += """abbrev C := BDRS.CompactCenter12.C
abbrev D := BDRS.CompactCenter12.D
abbrev J₀ := BDRS.CompactCenter12.J₀
lemma preconditioner_bound (i : Six) : (∑ j, |C i j|)≤(2:ℝ)^47 := BDRS.CompactCenter12.preconditioner_bound i
lemma preconditioner_inverse (i h : Six) : (∑ j, D i j*C j h)=(if i=h then 1 else 0) := BDRS.CompactCenter12.preconditioner_inverse i h
lemma center_defect_bound (i : Six) : (∑ h, |defect C J₀ i h|)≤(1:ℝ)/10^30 := BDRS.CompactCenter12.center_defect_bound i
"""
        ch += "def F₀ : Six → ℝ := " + vec(data["F0"]) + "\n"
        ch += """lemma center_displacement_bound (i : Six) : |matVec C F₀ i|≤(1:ℝ)/10^30 := by
  fin_cases i <;> norm_num [matVec,C,BDRS.CompactCenter12.C,F₀,Fin.sum_univ_succ]
#print axioms center_displacement_bound
""" + end(center_namespace)
        (out / f"CenterPacket{m}.lean").write_text(ch)
        ident = header([f"PosteriorTable{m}", f"CenterPacket{m}"], namespace,
                       f"BDRS.RationalNewtonCertificate{m} BDRS.OrbitBlocksSix BDRS.RealRotatingSix")
        ident += f"""lemma center_residual_matches (j : Six) : F (fun _ => 1) j=BDRS.{center_namespace}.F₀ j := by
  simp only [F,model,factor_one,posterior_one (p_sum _),mul_one]
  simp_rw [p_matches_table]
  rw [target_matches]
  fin_cases j <;> norm_num [b,paddedB,periods,periodLength,weightCenter,centerPTable,savedTarget,
    BDRS.{center_namespace}.F₀,Fintype.sum_prod_type,Fin.sum_univ_succ]
lemma center_jacobian_matches (j h : Six) : Jcenter j h=BDRS.{center_namespace}.J₀ j h := by
  simp only [Jcenter,modelCenterPartial,centerPartial,denominatorPartial]
  simp_rw [p_matches_table]
  fin_cases j <;> fin_cases h <;> norm_num [b,cm,cs,paddedB,paddedCs,paddedIndex_value,selector,
    periods,periodLength,weightCenter,weightControl,seedControl,centerPTable,
    BDRS.{center_namespace}.J₀,BDRS.CompactCenter12.J₀,
    Fin.sub_def,Fin.neg_def,Fintype.sum_prod_type,Fin.sum_univ_succ]
#print axioms center_residual_matches
#print axioms center_jacobian_matches
""" + end(namespace)
        (out / f"CenterIdentity{m}.lean").write_text(ident)
        top = header([f"CenterIdentity{m}"], namespace,
                     f"BDRS.RationalNewtonCertificate{m} BDRS.{center_namespace} BDRS.RealRotatingSix BDRS.OrbitBlocksSix")
        top += f"""theorem exists_model_root : ∃ t : Six → ℝ, (∀ h, |t h-1|≤radius) ∧ (∀ j, F t j=0) := by
  have hJ : modelCenterPartial p cs b cm=J₀ := by funext j h; exact center_jacobian_matches j h
  have hF : model p cs b cm (target qdata) (fun _ => 1)=F₀ := by funext j; exact center_residual_matches j
  apply model_root_of_finite_bounds p cs b cm (target qdata) C D
    ((2:ℝ)^47) ((1:ℝ)/10^30) radius ((1:ℝ)/10^30)
    p_nonnegative p_sum b_nonnegative b_sum_le_two
    (by positivity) (by positivity) (by norm_num [radius]) (by norm_num [radius])
    preconditioner_bound preconditioner_inverse
  · intro i; rw [hJ]; exact center_defect_bound i
  · intro i; rw [hF]; exact center_displacement_bound i
  · norm_num [radius]
  · norm_num [radius]
theorem exists_{m}_row_counterexample :
    Fintype.card R={m} ∧ ∃ t : Six → ℝ, (∀ h, |t h-1|≤radius) ∧
      CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by
  obtain ⟨t,ht,hF⟩ := exists_model_root
  exact ⟨row_count,t,ht,model_box_root_implies_counterexample t ht hF⟩
#print axioms exists_model_root
#print axioms exists_{m}_row_counterexample
""" + end(namespace)
        (out / f"CertifiedRoot{m}.lean").write_text(top)
        print(m, "generated", B, "blocks with", sum(map(len, seeds)), "actual rows")


if __name__ == "__main__":
    main()
