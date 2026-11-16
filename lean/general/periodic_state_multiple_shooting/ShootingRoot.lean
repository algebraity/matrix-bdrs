import ShootingVariation
import ShootingDerivative
import FiniteNewtonRoot

namespace BDRS.Shooting
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

structure Data (I J H : Type*) where
  p : H → I → J → ℝ
  wa : H → I → ℝ
  wb : H → I → ℝ
  cur : H → J → Option H
  prev : H → J → Option H
  next : H → Option H
  A : H → ℝ

def Data.F (m : Data I J H) (t : H → ℝ) (o : H) : ℝ :=
  equation (m.p o) (m.wa o) (m.wb o) (m.cur o) (m.prev o) (m.next o) (m.A o) t
def Data.jacobian (m : Data I J H) (t : H → ℝ) (o h : H) : ℝ :=
  equationPartial (m.p o) (m.wa o) (m.wb o) (m.cur o) (m.prev o) (m.next o) (m.A o) t h
def Data.centerJacobian (m : Data I J H) (o h : H) : ℝ :=
  equationCenter (m.p o) (m.wa o) (m.wb o) (m.cur o) (m.prev o) (m.next o) (m.A o) h

/-- The complete analytic Newton theorem for normalized one-step multiple shooting.
Only finite center calibration and probability data remain to be supplied. -/
theorem shooting_root_of_finite_bounds (m : Data I J H) (C Jhat : H → H → ℝ)
    (N S r δ δA e₀ : ℝ)
    (hp : ∀ o i j, 0 ≤ m.p o i j) (hps : ∀ o i, ∑ j, m.p o i j = 1)
    (hwa : ∀ o i, 0 ≤ m.wa o i) (hwas : ∀ o, ∑ i, m.wa o i = 1)
    (hwb : ∀ o i, 0 ≤ m.wb o i) (hwbs : ∀ o, ∑ i, m.wb o i = 1)
    (hA : ∀ o, 0 ≤ m.A o) (hA2 : ∀ o, m.A o ≤ 2)
    (hN : 0 ≤ N) (hS : 0 ≤ S) (hr : 0 ≤ r) (hr2 : r ≤ 1/100)
    (hδA : 0 ≤ δA) (he₀ : 0 ≤ e₀)
    (hC : ∀ i, ∑ j, |C i j| ≤ N)
    (hdef : ∀ i, ∑ h, |BDRS.FiniteNewton.defect C Jhat i h| ≤ S)
    (hcenter : ∀ o h, |m.centerJacobian o h-Jhat o h| ≤ e₀)
    (hAcenter : ∀ o, |m.A o-1| ≤ δA) (hδ : N*δA ≤ δ)
    (hκ : S+(Fintype.card H : ℝ)*(8000*r+e₀)*N < 1)
    (hmove : δ ≤ (1-(S+(Fintype.card H : ℝ)*(8000*r+e₀)*N))*r) :
    ∃ t : H → ℝ, (∀ h, |t h-1| ≤ r) ∧ (∀ o, m.F t o = 0) := by
  apply BDRS.FiniteNewton.root_of_finite_jacobian_bounds m.F m.jacobian C Jhat N S r δ
    (8000*r+e₀) hN hS hr (by positivity) hC hdef
  · intro i
    have hnorm : ‖m.F (fun _ => 1)‖ ≤ δA := by
      apply (pi_norm_le_iff_of_nonneg hδA).2
      intro o
      have he : m.F (fun _ => 1) o = m.A o-1 :=
        equation_one (hps o) (hwas o) (hwbs o) _ _ _ _
      simpa only [he, Real.norm_eq_abs] using hAcenter o
    have hh := (BDRS.FiniteNewton.dot_bound (C i) (m.F (fun _ => 1))).trans
      (mul_le_mul (hC i) hnorm (norm_nonneg _) hN)
    exact hh.trans hδ
  · intro t ht o h
    exact (abs_sub_le (m.jacobian t o h) (m.centerJacobian o h) (Jhat o h)).trans
      (add_le_add (equationPartial_variation (hp o) (hps o) (hwa o) (hwas o)
        (hwb o) (hwbs o) ht hr hr2 (hA o) (hA2 o) _ _ _ h) (hcenter o h))
  · intro x v u hbox o
    apply equation_line_derivative
    · intro j
      have hh := (denominator_bounds hr (by linarith)
        (factor_variation hbox hr (m.prev o j))).1
      exact ne_of_gt (by linarith)
    · intro i
      exact ne_of_gt (rowD_pos (hp o i) (hps o i) hbox hr hr2 _ _)
    · exact ne_of_gt (mix_pos (hp o) (hps o) (hwb o) (hwbs o) hbox hr hr2 _ _)
  · exact hκ
  · exact hmove

#print axioms shooting_root_of_finite_bounds
end
end BDRS.Shooting
