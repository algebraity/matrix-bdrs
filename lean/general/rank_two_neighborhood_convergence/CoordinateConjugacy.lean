import Mathlib.Analysis.Calculus.FDeriv.Linear
import Mathlib.Analysis.Calculus.FDeriv.Comp
import Mathlib.Dynamics.FixedPoints.Topology
import Mathlib.Tactic

namespace BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section
variable {X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

def coordinateConjugate (C : X ≃L[ℝ] Y) (f : X → X) (y : Y) : Y := C (f (C.symm y))

def coordinateDerivative (C : X ≃L[ℝ] Y) (L : X →L[ℝ] X) : Y →L[ℝ] Y :=
  C.toContinuousLinearMap.comp (L.comp C.symm.toContinuousLinearMap)

theorem coordinateConjugate_iterate (C : X ≃L[ℝ] Y) (f : X → X) (y : Y) :
    ∀ n,(coordinateConjugate C f)^[n] y=C (f^[n] (C.symm y)) := by
  intro n
  induction n with
  | zero => exact (C.apply_symm_apply y).symm
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih]
    simp only [coordinateConjugate,C.symm_apply_apply,Function.iterate_succ_apply']

theorem coordinateConjugate_all_attracted (C : X ≃L[ℝ] Y) {f : X → X} {z : X}
    (h : ∀ x,Tendsto (fun n => f^[n] x) atTop (𝓝 z)) :
    ∀ y,Tendsto (fun n => (coordinateConjugate C f)^[n] y) atTop (𝓝 (C z)) := by
  intro y
  have hh := C.continuous.continuousAt.tendsto.comp (h (C.symm y))
  simpa only [Function.comp_def,←coordinateConjugate_iterate] using hh

theorem coordinateConjugate_hasFDerivAt (C : X ≃L[ℝ] Y) {f : X → X}
    {L : X →L[ℝ] X} {x : X} (hf : HasFDerivAt f L x) :
    HasFDerivAt (coordinateConjugate C f) (coordinateDerivative C L) (C x) := by
  have hf' : HasFDerivAt f L (C.symm (C x)) := by simpa only [C.symm_apply_apply] using hf
  exact C.toContinuousLinearMap.hasFDerivAt.comp (C x)
    (hf'.comp (C x) C.symm.toContinuousLinearMap.hasFDerivAt)

theorem coordinateDerivative_norm_le (C : X ≃L[ℝ] Y) (L : X →L[ℝ] X) {q : ℝ}
    (hq : 0≤q) (h : ∀ x,‖C (L x)‖≤q*‖C x‖) :
    ‖coordinateDerivative C L‖≤q := by
  apply ContinuousLinearMap.opNorm_le_bound _ hq
  intro y
  have hh := h (C.symm y)
  simpa only [coordinateDerivative,ContinuousLinearMap.comp_apply,
    ContinuousLinearEquiv.coe_coe,C.apply_symm_apply] using hh

#print axioms coordinateConjugate_all_attracted
#print axioms coordinateConjugate_hasFDerivAt
#print axioms coordinateDerivative_norm_le
end
end BDRS.RankTwoNeighborhood
