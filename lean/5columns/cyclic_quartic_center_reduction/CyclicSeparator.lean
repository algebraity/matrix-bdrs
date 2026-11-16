import QuarticCoefficientFormula
import C4RowMixture

namespace BDRS.CyclicQuartic
open BDRS.Cycle
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

/-- Complete generic coefficient-cone implication for actual positive-kernel
C4 phases. All noncentral orbit coefficients and the uniform moving value
are nonnegative, and the normalized actual target has negative separator dot. -/
theorem no_actual_phase_of_coefficients {A : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    (lam : Fin 4 → ℝ) (hA : ∀ i j, 0 < A i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (BDRS.C4RowMixture.idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hcoeff : ∀ k : K, k≠9 → 0 ≤ coefficients Y Z k)
    (hu : 0 ≤ eval (coefficients Y Z) uniformSeed)
    (htarget : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q) < 0) :
    ¬ (∀ t j, sinkhorn A r c (BDRS.C4RowMixture.phase Z t) j=
      lam t*BDRS.C4RowMixture.phase q t j) := by
  apply BDRS.C4RowMixture.no_actual_phase_mixture lam hA hr hc hZ hq hinv hlam
  · intro s hs
    rw [numerator_orbit_identity]
    exact quartic_center_nonnegative (coefficients Y Z) hcoeff hu (fun j => (hs j).le)
  · exact htarget

/-- A strictly positive uniform moving value permits a weak target inequality. -/
theorem no_actual_phase_of_coefficients_weak_target {A : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    (lam : Fin 4 → ℝ) (hA : ∀ i j, 0 < A i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (BDRS.C4RowMixture.idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (hcoeff : ∀ k : K, k≠9 → 0 ≤ coefficients Y Z k)
    (hu : 0 < eval (coefficients Y Z) uniformSeed)
    (htarget : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q) ≤ 0) :
    ¬ (∀ t j, sinkhorn A r c (BDRS.C4RowMixture.phase Z t) j=
      lam t*BDRS.C4RowMixture.phase q t j) := by
  apply BDRS.C4RowMixture.no_actual_phase_mixture_weak_target lam hA hr hc hZ hq hinv hlam
  · intro s hs
    rw [numerator_orbit_identity]
    exact quartic_center_positive (coefficients Y Z) hcoeff hu hs
  · exact htarget

#print axioms no_actual_phase_of_coefficients
#print axioms no_actual_phase_of_coefficients_weak_target
end
end BDRS.CyclicQuartic
