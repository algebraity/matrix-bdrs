import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Order.MonotoneContinuity
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Order.Hom.Set
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Tactic

namespace BDRS.GlobalArc
open Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 0

theorem real_surjective_of_brackets {f : ℝ → ℝ} (hf : Continuous f)
    (hb : ∀ y,∃ a b,f a≤y ∧ y≤f b) : Function.Surjective f := by
  intro y
  obtain ⟨a,b,ha,hb⟩:=hb y
  exact intermediate_value_univ a b hf ⟨ha,hb⟩

def realIso (f : ℝ → ℝ) (hm : StrictMono f) (hs : Function.Surjective f) : ℝ ≃o ℝ :=
  StrictMono.orderIsoOfSurjective f hm hs

@[simp] theorem realIso_apply (f : ℝ → ℝ) (hm : StrictMono f)
    (hs : Function.Surjective f) (x : ℝ) : realIso f hm hs x=f x := rfl

theorem realIso_inverse_derivative (e : ℝ ≃o ℝ) {df : ℝ → ℝ}
    (hd : ∀ x,HasDerivAt e (df x) x) (hn : ∀ x,df x≠0) (y : ℝ) :
    HasDerivAt e.symm ((df (e.symm y))⁻¹) y := by
  apply (hd (e.symm y)).of_local_left_inverse e.symm.continuous.continuousAt
    (hn (e.symm y))
  exact Filter.Eventually.of_forall (fun z=>e.apply_symm_apply z)

def arcPrimitive (variance : ℝ → ℝ) (w : ℝ) : ℝ :=
  ∫ v in (0:ℝ)..w,Real.sqrt (variance v)

theorem arcPrimitive_derivative {variance : ℝ → ℝ} (hc : Continuous variance) (w : ℝ) :
    HasDerivAt (arcPrimitive variance) (Real.sqrt (variance w)) w := by
  exact ((Real.continuous_sqrt.comp hc).integral_hasStrictDerivAt 0 w).hasDerivAt

theorem arcPrimitive_strictMono {variance : ℝ → ℝ} (hc : Continuous variance)
    (hp : ∀ w,0<variance w) : StrictMono (arcPrimitive variance) :=
  strictMono_of_hasDerivAt_pos (arcPrimitive_derivative hc)
    (fun w=>Real.sqrt_pos.2 (hp w))

theorem arcPrimitive_bounds {variance : ℝ → ℝ} {gamma : ℝ}
    (hc : Continuous variance) (hl : ∀ w,gamma≤Real.sqrt (variance w)) :
    (∀ w,0≤w → gamma*w≤arcPrimitive variance w) ∧
    (∀ w,w≤0 → arcPrimitive variance w≤gamma*w) := by
  have hd : ∀ w,HasDerivAt (fun w=>arcPrimitive variance w-gamma*w)
      (Real.sqrt (variance w)-gamma) w := by
    intro w
    convert (arcPrimitive_derivative hc w).sub ((hasDerivAt_id w).const_mul gamma) using 1
    · rfl
    · simp only [id_eq,mul_one]
  have hm : Monotone (fun w=>arcPrimitive variance w-gamma*w) :=
    monotone_of_hasDerivAt_nonneg hd (fun w=>sub_nonneg.2 (hl w))
  have hzero : arcPrimitive variance 0=0 := by simp [arcPrimitive]
  constructor
  · intro w hw
    have hh:=hm hw
    simp only [hzero,mul_zero,sub_zero] at hh
    nlinarith
  · intro w hw
    have hh:=hm hw
    simp only [hzero,mul_zero,sub_zero] at hh
    nlinarith

theorem arcPrimitive_surjective {variance : ℝ → ℝ} {gamma : ℝ}
    (hc : Continuous variance) (hg : 0<gamma)
    (hl : ∀ w,gamma≤Real.sqrt (variance w)) : Function.Surjective (arcPrimitive variance) := by
  have ha : Continuous (arcPrimitive variance) :=
    continuous_iff_continuousAt.2 (fun w=>(arcPrimitive_derivative hc w).continuousAt)
  obtain ⟨hpos,hneg⟩:=arcPrimitive_bounds hc hl
  apply real_surjective_of_brackets ha
  intro y
  let b:=|y|/gamma+1
  have hb : 0<b := by dsimp [b];positivity
  have hbb : gamma*b=|y|+gamma := by dsimp [b];field_simp <;>ring
  refine ⟨-b,b,?_,?_⟩
  · have hh:=hneg (-b) (by linarith)
    rw [mul_neg,hbb] at hh
    have hy: -|y|≤y := neg_abs_le y
    linarith
  · have hh:=hpos b hb.le
    rw [hbb] at hh
    exact le_trans (le_trans (le_abs_self y) (by linarith)) hh

#print axioms realIso_inverse_derivative
#print axioms arcPrimitive_derivative
#print axioms arcPrimitive_strictMono
#print axioms arcPrimitive_surjective
end
end BDRS.GlobalArc
