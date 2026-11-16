import OppositeOrderAlgebra6
import PrimitiveComponent6
import GradientEquality

namespace BDRS.PrimitiveSix
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

theorem reciprocal_halfturn_of_nonnegative_contrasts {K : I → C → ℝ} {r : I → ℝ}
    {c h : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hh : ∀ j, 0 < h j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hcontrast : ∀ j, 0≤contrasts h j)
    (hS0 : ∀ j, sinkhorn K r c (input h) j=lam*reciprocal h j)
    (hS3 : ∀ j, sinkhorn K r c (half (input h)) j=mu*half (reciprocal h) j) : half h=h := by
  have hD0 := colDen_of_sinkhorn hK hr (input_pos hh) (reciprocal_pos hh) hlam hS0
  have hD3 := colDen_of_sinkhorn hK hr (half_pos (input_pos hh))
    (half_pos (reciprocal_pos hh)) hmu hS3
  have hg0 (j : C) : colDen K r (input h) j=c j*h j/lam := by
    rw [hD0]
    unfold reciprocal
    field_simp [ne_of_gt (hh j),ne_of_gt hlam]
  have hg3 (j : C) : colDen K r (half (input h)) j=c j*half h j/mu := by
    rw [hD3,half_reciprocal]
    unfold reciprocal
    field_simp [ne_of_gt (half_pos hh j),ne_of_gt hmu]
  obtain ⟨hp0,hp1,hp2⟩ := pair_products_nonnegative hh (hcontrast 0) (hcontrast 1) (hcontrast 2)
  have hpair : 0 ≤ ∑ j, (input h j-half (input h) j)*
      (colDen K r (input h) j-colDen K r (half (input h)) j) := by
    simp_rw [hg0,hg3]
    rw [paired_dot_identity c h (input h) lam mu hcHalf]
    have hpre : 0 < 1/lam+1/mu := add_pos (one_div_pos.mpr hlam) (one_div_pos.mpr hmu)
    have hs := add_nonneg (add_nonneg (mul_nonneg (hc 0).le hp0) (mul_nonneg (hc 1).le hp1))
      (mul_nonneg (hc 2).le hp2)
    convert mul_nonneg hpre.le hs using 1 <;> ring
  have hgrad := BDRS.GradientEquality.colDen_eq_of_pairing_nonnegative hK hr
    (input_pos hh) (half_pos (input_pos hh)) hpair
  apply halfturn_of_scaled_values_equal hh hlam hmu
  intro j
  have hg := congrFun hgrad j
  rw [hg0,hg3] at hg
  apply mul_left_cancel₀ (ne_of_gt (hc j))
  convert hg using 1 <;> ring

theorem reciprocal_halfturn_of_nonpositive_contrasts {K : I → C → ℝ} {r : I → ℝ}
    {c h : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hh : ∀ j, 0 < h j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hcontrast : ∀ j, contrasts h j≤0)
    (hS0 : ∀ j, sinkhorn K r c (input h) j=lam*reciprocal h j)
    (hS3 : ∀ j, sinkhorn K r c (half (input h)) j=mu*half (reciprocal h) j) : half h=h := by
  have hnn (j : Fin 3) : 0≤contrasts (half h) j := by
    rw [contrasts_half]
    linarith [hcontrast j]
  have hs := reciprocal_halfturn_of_nonnegative_contrasts (h:=half h)
    hK hr hc (half_pos hh) hcHalf hmu hlam hnn
    (by simpa only [input_half,←half_reciprocal] using hS3)
    (by simpa only [input_half,←half_reciprocal,half_half] using hS0)
  simpa only [half_half] using hs.symm

theorem reciprocal_contrasts_straddle {K : I → C → ℝ} {r : I → ℝ}
    {c h : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hh : ∀ j, 0 < h j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hnon : half h≠h)
    (hS0 : ∀ j, sinkhorn K r c (input h) j=lam*reciprocal h j)
    (hS3 : ∀ j, sinkhorn K r c (half (input h)) j=mu*half (reciprocal h) j) :
    (∃ j, 0<contrasts h j) ∧ (∃ j, contrasts h j<0) := by
  classical
  constructor
  · by_contra hn
    push_neg at hn
    exact hnon (reciprocal_halfturn_of_nonpositive_contrasts hK hr hc hh hcHalf hlam hmu hn hS0 hS3)
  · by_contra hn
    push_neg at hn
    exact hnon (reciprocal_halfturn_of_nonnegative_contrasts hK hr hc hh hcHalf hlam hmu hn hS0 hS3)

theorem opposite_contrasts_straddle {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hnon : half q≠q)
    (hS0 : ∀ j, sinkhorn K r c (extrapolated q) j=lam*q j)
    (hS3 : ∀ j, sinkhorn K r c (half (extrapolated q)) j=mu*half q j) :
    (∃ j, 0<contrasts (reciprocal q) j) ∧ (∃ j, contrasts (reciprocal q) j<0) := by
  apply reciprocal_contrasts_straddle hK hr hc (reciprocal_pos hq) hcHalf hlam hmu
  · intro he
    have hh := congrArg reciprocal he
    rw [←half_reciprocal,reciprocal_twice] at hh
    exact hnon hh
  · simpa only [input_reciprocal hq,reciprocal_twice] using hS0
  · simpa only [input_reciprocal hq,reciprocal_twice] using hS3

def ordinaryContrasts (q : C → ℝ) : Fin 3 → ℝ := ![q 3-q 0,q 1-q 4,q 5-q 2]
def contrastDenominator (q : C → ℝ) : Fin 3 → ℝ := ![q 0*q 3,q 4*q 1,q 2*q 5]
lemma contrastDenominator_pos {q : C → ℝ} (hq : ∀ j, 0<q j) (j : Fin 3) :
    0<contrastDenominator q j := by fin_cases j <;> exact mul_pos (hq _) (hq _)
lemma reciprocal_contrast_formula {q : C → ℝ} (hq : ∀ j, 0<q j) (j : Fin 3) :
    contrasts (reciprocal q) j=ordinaryContrasts q j/contrastDenominator q j := by
  fin_cases j <;> norm_num [contrasts,reciprocal,ordinaryContrasts,contrastDenominator] <;>
    field_simp [ne_of_gt (hq 0),ne_of_gt (hq 1),ne_of_gt (hq 2),ne_of_gt (hq 3),ne_of_gt (hq 4),ne_of_gt (hq 5)]
    <;> ring

theorem ordinary_opposite_contrasts_straddle {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hnon : half q≠q)
    (hS0 : ∀ j, sinkhorn K r c (extrapolated q) j=lam*q j)
    (hS3 : ∀ j, sinkhorn K r c (half (extrapolated q)) j=mu*half q j) :
    (∃ j, 0<ordinaryContrasts q j) ∧ (∃ j, ordinaryContrasts q j<0) := by
  obtain ⟨⟨i,hi⟩,⟨j,hj⟩⟩ := opposite_contrasts_straddle hK hr hc hq hcHalf hlam hmu hnon hS0 hS3
  have he (k : Fin 3) : contrasts (reciprocal q) k*contrastDenominator q k=ordinaryContrasts q k :=
    (eq_div_iff (ne_of_gt (contrastDenominator_pos hq k))).mp (reciprocal_contrast_formula hq k)
  constructor
  · refine ⟨i,?_⟩
    rw [←he]
    exact mul_pos hi (contrastDenominator_pos hq i)
  · refine ⟨j,?_⟩
    rw [←he]
    exact mul_neg_of_neg_of_pos hj (contrastDenominator_pos hq j)

theorem ordinary_contrasts_straddle_of_six_phases {K : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} (lam : C → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hcHalf : half c=c) (hrot : Function.Injective (fun k : C => rotate k q)) (hlam : ∀ k, 0<lam k)
    (hS : ∀ k j, sinkhorn K r c (rotate k (extrapolated q)) j=lam k*rotate k q j) :
    (∃ j, 0<ordinaryContrasts q j) ∧ (∃ j, ordinaryContrasts q j<0) := by
  apply ordinary_opposite_contrasts_straddle hK hr hc hq hcHalf (hlam 0) (hlam 3)
  · intro hh
    have he : rotate 3 q=rotate 0 q := by rw [rotate_three,rotate_zero,hh]
    have hf : (3:C)=0 := hrot he
    norm_num at hf
  · simpa only [rotate_zero] using hS 0
  · simpa only [rotate_three] using hS 3

#print axioms reciprocal_halfturn_of_nonnegative_contrasts
#print axioms opposite_contrasts_straddle
#print axioms ordinary_opposite_contrasts_straddle
#print axioms ordinary_contrasts_straddle_of_six_phases
end
end BDRS.PrimitiveSix
