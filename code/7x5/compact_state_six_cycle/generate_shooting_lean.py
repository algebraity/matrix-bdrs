#!/usr/bin/env python3
"""Emit the compact WEIGHTED seven-by-five data and exact integer checks.

The mathematical model is defined from positive integer row/input data.
Rounded posterior/preconditioner tables are only finite proof certificates.
"""
from pathlib import Path
import hashlib
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "lean/7x5/compact_state_six_cycle"
RESULT = ROOT / "results/7x5/compact_state_six_cycle"


def vector(x):
    if isinstance(x, list):
        return "![" + ",\n".join(vector(y) for y in x) + "]"
    return f"({x})" if x < 0 else str(x)


def main():
    sys.set_int_max_str_digits(0)
    small_path = RESULT / "AGENT4_ROUNDING512_PACKET.json"
    dyadic_path = RESULT / "AGENT4_DYADIC_CENTER_PACKET.json"
    d = json.loads(small_path.read_text())
    c = json.loads(dyadic_path.read_text())
    assert d["shooting_packet_sha256"] == c["shooting_packet_sha256"]
    assert d["shape"] == c["shape"] == [7, 5]
    norm_bound = int(c["norm_bound"])
    header = f'''import ShootingModel
import Cycle

namespace BDRS.CompactSevenFive
open scoped BigOperators
noncomputable section
abbrev Rows := Fin 7
abbrev Cols := Fin 5
abbrev Times := Fin 6
abbrev Controls := Fin 24
-- Rounding packet SHA256 {hashlib.sha256(small_path.read_bytes()).hexdigest()}
-- Dyadic packet SHA256 {hashlib.sha256(dyadic_path.read_bytes()).hexdigest()}
'''
    fields = [
        ("kernelNum", "Rows → Cols → ℕ", "row_kernel_numerators"),
        ("kernelDen", "Rows → ℕ", "row_kernel_denominators"),
        ("massNum", "Rows → ℕ", "row_probability_numerators"),
        ("massDen", "ℕ", "row_probability_denominator"),
        ("columnNum", "Cols → ℕ", "column_probability_numerators"),
        ("columnDen", "ℕ", "column_probability_denominator"),
        ("centerNum", "Times → Cols → ℕ", "phase_center_numerators"),
        ("centerDen", "Times → Cols → ℕ", "phase_center_denominators"),
        ("inputNum", "Times → Cols → ℕ", "phase_input_numerators"),
        ("inputDen", "Times → ℕ", "phase_input_denominators"),
        ("probNum", "Times → Rows → Cols → ℕ", "posterior_exact_numerators"),
        ("probDen", "Times → Rows → ℕ", "posterior_exact_denominators"),
        ("p512", "Times → Rows → Cols → ℕ", "posterior_512_numerators"),
        ("L512", "ℕ", "posterior_512_scale"),
        ("Hhat", "Times → Cols → ℕ", "row_mass_times_posterior_512_column_sums"),
        ("prefactorNum", "Times → Fin 4 → ℕ", "center_ratio_prefactor_numerators"),
        ("prefactorDen", "Times → Fin 4 → ℕ", "center_ratio_prefactor_denominators"),
        ("p64", "Times → Rows → Cols → ℕ", "posterior_64_row_numerators"),
        ("w64", "Times → Rows → Cols → ℕ", "posterior_64_column_numerators"),
        ("L64", "ℕ", "posterior_64_scale"),
        ("slack64", "ℕ", "posterior_64_error_integer_slack"),
        ("decimal", "ℕ", "center_ratio_defect_denominator"),
    ]
    text = header
    for name, typ, key in fields:
        text += f"\ndef {name} : {typ} := {vector(d[key])}\n"
    for name, key in [("Cnum", "preconditioner_numerators"),
                      ("Jnum", "jacobian_numerators"),
                      ("Enum", "defect_numerators")]:
        if key not in c:
            raise KeyError((key, list(c)))
        text += f"\ndef {name} : Controls → Controls → ℤ := {vector(c[key])}\n"
    text += '''
def K (i : Rows) (j : Cols) : ℝ := (kernelNum i j : ℝ)/kernelDen i
def r (i : Rows) : ℝ := (massNum i : ℝ)/massDen
def c (j : Cols) : ℝ := (columnNum j : ℝ)/columnDen
def center (t : Times) (j : Cols) : ℝ := (centerNum t j : ℝ)/centerDen t j
def centerInput (t : Times) (j : Cols) : ℝ := (inputNum t j : ℝ)/inputDen t
def P (t : Times) (i : Rows) (j : Cols) : ℝ := (probNum t i j : ℝ)/probDen t i
def Hmass (t : Times) (j : Cols) : ℝ := ∑ i, r i*P t i j
def W (t : Times) (j : Cols) (i : Rows) : ℝ := r i*P t i j/Hmass t j
def prefactor (t : Times) (j : Fin 4) : ℝ := (prefactorNum t j : ℝ)/prefactorDen t j
def A (t : Times) (j : Fin 4) : ℝ := prefactor t j*(Hmass t 4/Hmass t ⟨j.val, by omega⟩)
def Cmat (o h : Controls) : ℝ := (Cnum o h : ℝ)/L64
def Jhat (o h : Controls) : ℝ := (Jnum o h : ℝ)/(L64 : ℝ)^2
def Ehat (o h : Controls) : ℝ := (Enum o h : ℝ)/(L64 : ℝ)^3
def phase (h : Controls) : Times := ⟨h.val/4, by omega⟩
def column (h : Controls) : Fin 4 := ⟨h.val%4, by omega⟩
def slot (t : Times) (j : Fin 4) : Controls := ⟨4*t.val+j.val, by omega⟩
def cur (t : Times) (j : Cols) : Option Controls :=
  if hj : j.val < 4 then some (slot t ⟨j.val,hj⟩) else none
def prev (t : Times) (j : Cols) : Option Controls := cur (t-1) j
def next (h : Controls) : Option Controls := some (slot (phase h+1) (column h))
def model : BDRS.Shooting.Data Rows Cols Controls where
  p o := P (phase o)
  wa o := W (phase o) 4
  wb o := W (phase o) ⟨(column o).val, by omega⟩
  cur o := cur (phase o)
  prev o := prev (phase o)
  next := next
  A o := A (phase o) (column o)

end
end BDRS.CompactSevenFive
'''
    # The Data structure is in ShootingRoot; this file needs its compiled interface.
    text = text.replace("import ShootingModel", "import ShootingRoot")
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / "CompactSevenFiveData.lean").write_text(text)
    checks = '''import CompactSevenFiveData

namespace BDRS.CompactSevenFive
open scoped BigOperators
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem kernelNum_pos : ∀ i j, 0 < kernelNum i j := by decide +kernel
theorem kernelDen_pos : ∀ i, 0 < kernelDen i := by decide +kernel
theorem massNum_pos : ∀ i, 0 < massNum i := by decide +kernel
theorem massDen_pos : 0 < massDen := by decide +kernel
theorem mass_sum : (∑ i, massNum i) = massDen := by decide +kernel
theorem columnNum_pos : ∀ j, 0 < columnNum j := by decide +kernel
theorem columnDen_pos : 0 < columnDen := by decide +kernel
theorem column_sum : (∑ j, columnNum j) = columnDen := by decide +kernel
theorem centerNum_pos : ∀ t j, 0 < centerNum t j := by decide +kernel
theorem centerDen_pos : ∀ t j, 0 < centerDen t j := by decide +kernel
theorem center_anchor : ∀ t, centerNum t 4 = centerDen t 4 := by decide +kernel
theorem inputNum_pos : ∀ t j, 0 < inputNum t j := by decide +kernel
theorem inputDen_pos : ∀ t, 0 < inputDen t := by decide +kernel
theorem input_cross : ∀ t j,
    inputNum t j*(centerDen t j)^2*centerNum (t-1) j =
      inputDen t*(centerNum t j)^2*centerDen (t-1) j := by decide +kernel
theorem probNum_pos : ∀ t i j, 0 < probNum t i j := by decide +kernel
theorem probDen_pos : ∀ t i, 0 < probDen t i := by decide +kernel
theorem prob_product : ∀ t i j, probNum t i j = kernelNum i j*inputNum t j := by decide +kernel
theorem prob_sum : ∀ t i, (∑ j, probNum t i j) = probDen t i := by decide +kernel
theorem p512_pos : ∀ t i j, 1 ≤ p512 t i j := by decide +kernel
theorem p512_le : ∀ t i j, p512 t i j ≤ L512 := by decide +kernel
theorem p512_round : ∀ t i j,
    |(L512 : ℤ)*(probNum t i j : ℤ)-(p512 t i j : ℤ)*(probDen t i : ℤ)| ≤
      (probDen t i : ℤ) := by decide +kernel
theorem p64_le : ∀ t i j, p64 t i j ≤ L64 := by decide +kernel
theorem w64_le : ∀ t i j, w64 t i j ≤ L64 := by decide +kernel
theorem p64_lower : ∀ t i j,
    (L64 : ℤ)*((p512 t i j : ℤ)-1) ≥ (L512 : ℤ)*((p64 t i j : ℤ)-slack64) := by decide +kernel
theorem p64_upper : ∀ t i j,
    (L64 : ℤ)*((p512 t i j : ℤ)+1) ≤ (L512 : ℤ)*((p64 t i j : ℤ)+slack64) := by decide +kernel
theorem Hhat_sum : ∀ t j, Hhat t j = ∑ i, massNum i*p512 t i j := by decide +kernel
theorem Hhat_pos : ∀ t j, massDen < Hhat t j := by decide +kernel
theorem w64_lower : ∀ t i j,
    (L64 : ℤ)*(massNum i : ℤ)*((p512 t i j : ℤ)-1) ≥
      ((w64 t i j : ℤ)-slack64)*((Hhat t j : ℤ)+massDen) := by decide +kernel
theorem w64_upper : ∀ t i j,
    (L64 : ℤ)*(massNum i : ℤ)*((p512 t i j : ℤ)+1) ≤
      ((w64 t i j : ℤ)+slack64)*((Hhat t j : ℤ)-massDen) := by decide +kernel
theorem prefactorNum_pos : ∀ t j, 0 < prefactorNum t j := by decide +kernel
theorem prefactorDen_pos : ∀ t j, 0 < prefactorDen t j := by decide +kernel
theorem prefactor_cross : ∀ t j,
    prefactorNum t j*columnNum 4*inputNum t 4*centerNum (t+1) ⟨j.val, by omega⟩ =
      prefactorDen t j*columnNum ⟨j.val, by omega⟩*inputNum t ⟨j.val, by omega⟩*centerDen (t+1) ⟨j.val, by omega⟩ := by decide +kernel
theorem A_lower : ∀ t j,
    (prefactorNum t j : ℤ)*((Hhat t 4 : ℤ)-massDen)*decimal ≥
      (prefactorDen t j : ℤ)*((Hhat t ⟨j.val, by omega⟩ : ℤ)+massDen)*((decimal : ℤ)-1) := by decide +kernel
theorem A_upper : ∀ t j,
    (prefactorNum t j : ℤ)*((Hhat t 4 : ℤ)+massDen)*decimal ≤
      (prefactorDen t j : ℤ)*((Hhat t ⟨j.val, by omega⟩ : ℤ)-massDen)*((decimal : ℤ)+1) := by decide +kernel

def momentNum (t : Times) (j h : Fin 4) : ℤ :=
  ∑ i, ((w64 t i ⟨j.val, by omega⟩ : ℤ)-(w64 t i 4 : ℤ))*(p64 t i ⟨h.val, by omega⟩ : ℤ)
def formalJnum (o h : Controls) : ℤ :=
  (if phase h=phase o then 2*momentNum (phase o) (column o) (column h) else 0)+
  (if phase h=phase o-1 then -momentNum (phase o) (column o) (column h) else 0)-
  (if phase h=phase o+1 ∧ column h=column o then (L64 : ℤ)^2 else 0)
theorem Jnum_identity : ∀ o h, Jnum o h = formalJnum o h := by decide +kernel
theorem Enum_identity : ∀ o h, Enum o h =
    (if o=h then (L64 : ℤ)^3 else 0)-∑ j, Cnum o j*Jnum j h := by decide +kernel
theorem C_integer_bound : ∀ o, (∑ h, |Cnum o h|) ≤ 4096*(L64 : ℤ) := by decide +kernel
theorem E_integer_bound : ∀ o, 1000000*(∑ h, |Enum o h|) ≤ (L64 : ℤ)^3 := by decide +kernel
theorem phase_gaps : ∀ a b : Times, a ≠ b →
    centerNum a 0*(100000000000000000000-1)*centerDen b 0 >
      centerNum b 0*(100000000000000000000+1)*centerDen a 0 ∨
    centerNum b 0*(100000000000000000000-1)*centerDen a 0 >
      centerNum a 0*(100000000000000000000+1)*centerDen b 0 := by decide +kernel

#print axioms Jnum_identity
#print axioms Enum_identity
#print axioms E_integer_bound
#print axioms phase_gaps
end BDRS.CompactSevenFive
'''
    checks = checks.replace("≤ 4096*(L64 : ℤ)", f"≤ {norm_bound}*(L64 : ℤ)")
    (OUT / "CompactSevenFiveIntegerChecks.lean").write_text(checks)
    print(json.dumps({"module": "CompactSevenFiveData", "bytes": len(text.encode()),
                      "rounding_packet": hashlib.sha256(small_path.read_bytes()).hexdigest(),
                      "dyadic_packet": hashlib.sha256(dyadic_path.read_bytes()).hexdigest()}))


if __name__ == "__main__":
    main()
