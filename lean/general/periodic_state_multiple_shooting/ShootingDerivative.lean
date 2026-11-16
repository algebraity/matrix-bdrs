import ShootingModel
import ModelDerivative
import Mathlib.Analysis.Calculus.Deriv.Pow

namespace BDRS.Shooting
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

lemma linear_dot (A B : ℝ) (a b v : H → ℝ) :
    (∑ h, (A*a h-B*b h)*v h) = A*(∑ h, a h*v h)-B*(∑ h, b h*v h) := by
  simp_rw [sub_mul, mul_assoc]
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum]

lemma raw_line_derivative (cur prev : Option H) (x v : H → ℝ) (u : ℝ)
    (hprev : factor prev (fun h => x h+u*v h) ≠ 0) :
    HasDerivAt (fun t => raw cur prev (fun h => x h+t*v h))
      (∑ h, rawPartial cur prev (fun h => x h+u*v h) h*v h) u := by
  have hd := ((factor_line_derivative cur x v u).pow 2).div
    (factor_line_derivative prev x v u) hprev
  convert hd using 1
  · rfl
  · simp only [rawPartial, Nat.cast_ofNat, Pi.pow_apply, Nat.reduceSub, pow_one]
    rw [linear_dot]
    field_simp [hprev]
    <;> ring

lemma rowD_line_derivative (p : J → ℝ) (cur prev : J → Option H)
    (x v : H → ℝ) (u : ℝ)
    (hprev : ∀ j, factor (prev j) (fun h => x h+u*v h) ≠ 0) :
    HasDerivAt (fun t => rowD p cur prev (fun h => x h+t*v h))
      (∑ h, rowDPartial p cur prev (fun h => x h+u*v h) h*v h) u := by
  have hd := HasDerivAt.fun_sum (u := Finset.univ) (fun j _ =>
    (raw_line_derivative (cur j) (prev j) x v u (hprev j)).const_mul (p j))
  convert hd using 1
  · rfl
  · unfold rowDPartial
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro h _
    ring

lemma inverse_mix_dot (w D : I → ℝ) (d : I → H → ℝ) (v : H → ℝ) :
    (∑ h, (-(∑ i, w i*d i h/(D i)^2))*v h) =
      ∑ i, (0*D i-w i*(∑ h, d i h*v h))/(D i)^2 := by
  calc
    (∑ h, (-(∑ i, w i*d i h/(D i)^2))*v h) =
        -(∑ h, ∑ i, (w i*d i h/(D i)^2)*v h) := by
      simp only [neg_mul, Finset.sum_mul, Finset.sum_neg_distrib]
    _ = -(∑ i, ∑ h, (w i*d i h/(D i)^2)*v h) := by rw [Finset.sum_comm]
    _ = -(∑ i, w i*(∑ h, d i h*v h)/(D i)^2) := by
      congr 1
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.mul_sum, Finset.sum_div]
      apply Finset.sum_congr rfl
      intro h _
      ring
    _ = _ := by simp only [zero_mul, zero_sub, neg_div, Finset.sum_neg_distrib]

lemma mix_line_derivative (p : I → J → ℝ) (w : I → ℝ) (cur prev : J → Option H)
    (x v : H → ℝ) (u : ℝ)
    (hprev : ∀ j, factor (prev j) (fun h => x h+u*v h) ≠ 0)
    (hD : ∀ i, rowD (p i) cur prev (fun h => x h+u*v h) ≠ 0) :
    HasDerivAt (fun t => mix p w cur prev (fun h => x h+t*v h))
      (∑ h, mixPartial p w cur prev (fun h => x h+u*v h) h*v h) u := by
  have hd := HasDerivAt.fun_sum (u := Finset.univ) (fun i _ =>
    (hasDerivAt_const u (w i)).div (rowD_line_derivative (p i) cur prev x v u hprev) (hD i))
  convert hd using 1
  · rfl
  · exact inverse_mix_dot w (fun i => rowD (p i) cur prev (fun h => x h+u*v h))
      (fun i h => rowDPartial (p i) cur prev (fun h => x h+u*v h) h) v

/-- Exact directional derivative of the positive multiple-shooting equation. -/
theorem equation_line_derivative (p : I → J → ℝ) (wa wb : I → ℝ)
    (cur prev : J → Option H) (next : Option H) (A : ℝ) (x v : H → ℝ) (u : ℝ)
    (hprev : ∀ j, factor (prev j) (fun h => x h+u*v h) ≠ 0)
    (hD : ∀ i, rowD (p i) cur prev (fun h => x h+u*v h) ≠ 0)
    (hG : mix p wb cur prev (fun h => x h+u*v h) ≠ 0) :
    HasDerivAt (fun t => equation p wa wb cur prev next A (fun h => x h+t*v h))
      (∑ h, equationPartial p wa wb cur prev next A (fun h => x h+u*v h) h*v h) u := by
  have hd := (((mix_line_derivative p wa cur prev x v u hprev hD).div
    (mix_line_derivative p wb cur prev x v u hprev hD) hG).const_mul A).sub
      (factor_line_derivative next x v u)
  convert hd using 1
  · rfl
  · unfold equationPartial
    have hlin := linear_dot A 1
      (fun h => mixPartial p wa cur prev (fun h => x h+u*v h) h/mix p wb cur prev (fun h => x h+u*v h)-
        mix p wa cur prev (fun h => x h+u*v h)*mixPartial p wb cur prev (fun h => x h+u*v h) h/
          (mix p wb cur prev (fun h => x h+u*v h))^2)
      (fun h => selector next h) v
    simp only [one_mul] at hlin
    rw [hlin]
    rw [quotient_dot_identity _ _ _ _ _ hG]

#print axioms equation_line_derivative
end
end BDRS.Shooting
