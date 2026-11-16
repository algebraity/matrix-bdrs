import CompactSevenFiveData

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
theorem C_integer_bound : ∀ o, (∑ h, |Cnum o h|) ≤ 64*(L64 : ℤ) := by decide +kernel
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
