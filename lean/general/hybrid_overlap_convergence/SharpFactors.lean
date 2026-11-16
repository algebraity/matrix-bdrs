import SharpStochastic
import DoubleOverlap
import Oscillation

namespace BDRS.HybridOverlap
open BDRS.SharpStochastic BDRS.OverlapPrimitives BDRS.Oscillation BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def factorRate (g : ℝ) {T : Type*} [Fintype T] (h : T → ℝ) : ℝ :=
  min (sharpRate g) (1-∑ j, h j)

lemma factorRate_nonneg {g : ℝ} {h : J → ℝ} (hg : 1 ≤ g) (hh : ∑ j, h j ≤ 1) :
    0 ≤ factorRate g h := le_min (sharpRate_nonneg hg) (sub_nonneg.2 hh)

/-- Take the better of the sharp cross-ratio and common-mass bounds for each stochastic factor. -/
theorem stochastic_factor_osc {A : I → J → ℝ} {t v : J → ℝ} {g : ℝ}
    (hA : ∀ i j, 0 ≤ A i j) (hrow : ∀ i, ∑ j, A i j = 1)
    (hg : 1 ≤ g) (hcross : ∀ i l j h, A i j*A l h ≤ g^2*A l j*A i h)
    (hcommon : ∀ i j, t j ≤ A i j) :
    osc (fun i => ∑ j, A i j*v j) ≤ factorRate g t*osc v := by
  obtain ⟨jmin,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  have hv : ∀ j, v jmin ≤ v j ∧ v j ≤ v jmin+osc v := by
    intro j
    exact ⟨hmin j (Finset.mem_univ _),by linarith [difference_le_osc v j jmin]⟩
  unfold factorRate
  by_cases hr : sharpRate g ≤ 1-∑ j, t j
  · rw [min_eq_left hr]
    apply osc_le
    intro i l
    have hh := stochastic_difference_bound hA hrow hg hcross hv i l
    simpa only [add_sub_cancel_left] using hh
  · rw [min_eq_right (le_of_not_ge hr)]
    apply osc_le
    intro i l
    have hh := common_row_difference_bound hcommon hrow rfl hv i l
    simpa only [add_sub_cancel_left] using hh

/-- Separate minima multiply in the exact factored Jacobian action. -/
theorem factored_hybrid_osc {A pi : I → J → ℝ} {theta : I → ℝ} {t v : J → ℝ}
    {g : ℝ}
    (hA : ∀ i j, 0 ≤ A i j) (hArow : ∀ i, ∑ j, A i j = 1)
    (hpi : ∀ i j, 0 ≤ pi i j) (hpirow : ∀ j, ∑ i, pi i j = 1)
    (hg : 1 ≤ g)
    (hAcross : ∀ i l j h, A i j*A l h ≤ g^2*A l j*A i h)
    (hpicross : ∀ j l i k, pi i j*pi k l ≤ g^2*pi k j*pi i l)
    (hAcommon : ∀ i j, t j ≤ A i j)
    (hpicommon : ∀ i j, theta i ≤ pi i j) (htheta : ∑ i, theta i ≤ 1) :
    osc (fun j => ∑ h, jacobianRows A pi j h*v h) ≤
      (factorRate g theta*factorRate g t)*osc v := by
  have hfirst := stochastic_factor_osc hA hArow hg hAcross hAcommon (v := v)
  have hcross' : ∀ j l i k, pi i j*pi k l ≤ g^2*pi i l*pi k j := by
    intro j l i k
    calc
      _ ≤ g^2*pi k j*pi i l := hpicross j l i k
      _ = _ := by ring
  have hlast := stochastic_factor_osc (A := fun j i => pi i j) (fun j i => hpi i j)
    hpirow hg hcross' (fun j i => hpicommon i j) (v := fun i => ∑ h, A i h*v h)
  have hp : 0 ≤ factorRate g theta := factorRate_nonneg hg htheta
  have hid : (fun j => ∑ h, jacobianRows A pi j h*v h) =
      (fun j => ∑ i, pi i j*(∑ h, A i h*v h)) := funext (factored_dot A pi v)
  rw [hid]
  calc
    _ ≤ factorRate g theta*osc (fun i => ∑ h, A i h*v h) := hlast
    _ ≤ factorRate g theta*(factorRate g t*osc v) := mul_le_mul_of_nonneg_left hfirst hp
    _ = _ := by ring

#print axioms stochastic_factor_osc
#print axioms factored_hybrid_osc
end
end BDRS.HybridOverlap
