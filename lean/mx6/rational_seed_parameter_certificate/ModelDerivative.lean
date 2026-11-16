import ModelBounds
import Mathlib.Analysis.Calculus.Deriv.Inv

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I H J : Type*} [Fintype I] [Fintype H] [DecidableEq H] [Fintype J]

lemma selector_dot (c : Option H) (v : H → ℝ) :
    (∑ h, selector c h*v h)=(match c with | none => 0 | some h => v h) := by
  cases c <;> simp [selector,eq_comm]

lemma factor_line_derivative (c : Option H) (x v : H → ℝ) (t : ℝ) :
    HasDerivAt (fun u => factor c (fun h => x h+u*v h)) (∑ h, selector c h*v h) t := by
  rw [selector_dot]
  cases c with
  | none => exact hasDerivAt_const t 1
  | some h =>
    change HasDerivAt (fun u => x h+u*v h) (v h) t
    convert (hasDerivAt_const t (x h)).add ((hasDerivAt_id t).mul_const (v h)) using 1
    · rfl
    · simp

lemma quotient_dot_identity (a d v : H → ℝ) (A D : ℝ) (hD : D≠0) :
    (∑ h, (a h/D-A*d h/D^2)*v h)=
      ((∑ h, a h*v h)*D-A*(∑ h, d h*v h))/D^2 := by
  have hsum : (∑ h, A*d h*v h)=A*(∑ h, d h*v h) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro h _
    ring
  simp_rw [sub_mul,div_mul_eq_mul_div]
  rw [Finset.sum_sub_distrib,←Finset.sum_div,←Finset.sum_div,hsum]
  field_simp
  <;> ring

lemma numerator_line_derivative (p : J → ℝ) (c : J → Option H) (x v : H → ℝ)
    (t : ℝ) (j : J) :
    HasDerivAt (fun u => numerator p c (fun h => x h+u*v h) j)
      (∑ h, (p j*selector (c j) h)*v h) t := by
  convert (factor_line_derivative (c j) x v t).const_mul (p j) using 1
  · rfl
  · rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro h _
    ring

lemma denominator_line_derivative (p : J → ℝ) (c : J → Option H) (x v : H → ℝ)
    (t : ℝ) :
    HasDerivAt (fun u => denominator p c (fun h => x h+u*v h))
      (∑ h, denominatorPartial p c h*v h) t := by
  convert HasDerivAt.fun_sum (u:=Finset.univ) (fun j _ => numerator_line_derivative p c x v t j) using 1
  · rfl
  · unfold denominatorPartial
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro h _
    rw [Finset.sum_mul]

lemma posterior_line_derivative (p : J → ℝ) (c : J → Option H) (x v : H → ℝ)
    (t : ℝ) (j : J) (hD : denominator p c (fun h => x h+t*v h)≠0) :
    HasDerivAt (fun u => posterior p c (fun h => x h+u*v h) j)
      (∑ h, posteriorPartial p c (fun h => x h+t*v h) j h*v h) t := by
  convert (numerator_line_derivative p c x v t j).div (denominator_line_derivative p c x v t) hD using 1
  · rfl
  · exact quotient_dot_identity _ _ _ _ _ hD

/-- Exact directional derivative of the actual normalized affine finite mixture. -/
theorem model_line_derivative (p : I → J → ℝ) (cs : I → J → Option H)
    (b : I → ℝ) (cm : I → Option H) (target : J → ℝ) (x v : H → ℝ)
    (t : ℝ) (j : J) (hD : ∀ i, denominator (p i) (cs i) (fun h => x h+t*v h)≠0) :
    HasDerivAt (fun u => model p cs b cm target (fun h => x h+u*v h) j)
      (∑ h, modelPartial p cs b cm (fun h => x h+t*v h) j h*v h) t := by
  have hh := (HasDerivAt.fun_sum (u:=Finset.univ) (fun i _ =>
    (((factor_line_derivative (cm i) x v t).mul
      (posterior_line_derivative (p i) (cs i) x v t j (hD i))).const_mul (b i)))).sub_const (target j)
  convert hh using 1
  · ext u
    unfold model
    simp only [Pi.mul_apply]
    congr 1
    apply Finset.sum_congr rfl
    intro i _
    ring
  · unfold modelPartial
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro i _
    simp_rw [mul_add,add_mul]
    rw [Finset.sum_add_distrib]
    congr 1
    · rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro h _
      ring
    · rw [Finset.mul_sum,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro h _
      ring

#print axioms model_line_derivative
end
end BDRS.RationalRoot
