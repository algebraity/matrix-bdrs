import FiniteNewtonBounds
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.FiniteNewton
open scoped BigOperators
noncomputable section
variable {H : Type*} [Fintype H] [DecidableEq H]

lemma cube_line {x y : H → ℝ} {r u : ℝ} (hr : 0 ≤ r)
    (hx : ∀ h, |x h-1| ≤ r) (hy : ∀ h, |y h-1| ≤ r)
    (hu0 : 0 ≤ u) (hu1 : u ≤ 1) (h : H) :
    |(x h+u*(y h-x h))-1| ≤ r := by
  have hid : (x h+u*(y h-x h))-1 = (1-u)*(x h-1)+u*(y h-1) := by ring
  rw [hid]
  calc
    |(1-u)*(x h-1)+u*(y h-1)| ≤ |(1-u)*(x h-1)|+|u*(y h-1)| := abs_add_le _ _
    _ ≤ (1-u)*r+u*r := by
      rw [abs_mul, abs_of_nonneg (by linarith : 0 ≤ 1-u), abs_mul, abs_of_nonneg hu0]
      exact add_le_add (mul_le_mul_of_nonneg_left (hx h) (by linarith))
        (mul_le_mul_of_nonneg_left (hy h) hu0)
    _ = r := by ring

lemma preconditioned_line_derivative
    (F : (H → ℝ) → H → ℝ) (J : (H → ℝ) → H → H → ℝ)
    (C : H → H → ℝ) (x v : H → ℝ) (u : ℝ) (i : H)
    (hF : ∀ j, HasDerivAt (fun t => F (fun h => x h+t*v h) j)
      (∑ h, J (fun h => x h+u*v h) j h*v h) u) :
    HasDerivAt (fun t => (x i+t*v i)-matVec C (F (fun h => x h+t*v h)) i)
      (∑ h, defect C (J (fun h => x h+u*v h)) i h*v h) u := by
  have hd := ((hasDerivAt_const u (x i)).add ((hasDerivAt_id u).mul_const (v i))).sub
    (HasDerivAt.fun_sum (u := Finset.univ) (fun j _ => (hF j).const_mul (C i j)))
  convert hd using 1
  · rfl
  · simp only [zero_add, one_mul]
    exact defect_dot_identity C _ v i

/-- A generic finite-dimensional Newton certificate. Only actual line derivatives,
their uniform Jacobian bounds and finite center arithmetic remain hypotheses. -/
theorem root_of_finite_jacobian_bounds
    (F : (H → ℝ) → H → ℝ) (J : (H → ℝ) → H → H → ℝ)
    (C J₀ : H → H → ℝ) (N S r δ e : ℝ)
    (hN : 0 ≤ N) (hS : 0 ≤ S) (hr : 0 ≤ r) (he : 0 ≤ e)
    (hC : ∀ i, ∑ j, |C i j| ≤ N)
    (hdef : ∀ i, ∑ h, |defect C J₀ i h| ≤ S)
    (hdis : ∀ i, |matVec C (F (fun _ => 1)) i| ≤ δ)
    (hvar : ∀ t, (∀ h, |t h-1| ≤ r) → ∀ i h, |J t i h-J₀ i h| ≤ e)
    (hline : ∀ (x v : H → ℝ) (u : ℝ), (∀ h, |(x h+u*v h)-1| ≤ r) → ∀ i,
      HasDerivAt (fun t => F (fun h => x h+t*v h) i)
        (∑ h, J (fun h => x h+u*v h) i h*v h) u)
    (hκ : S+(Fintype.card H : ℝ)*e*N < 1)
    (hmove : δ ≤ (1-(S+(Fintype.card H : ℝ)*e*N))*r) :
    ∃ t : H → ℝ, (∀ h, |t h-1| ≤ r) ∧ (∀ i, F t i = 0) := by
  let G : (H → ℝ) → H → ℝ := fun t => t-matVec C (F t)
  let κ := S+(Fintype.card H : ℝ)*e*N
  have hκ0 : 0 ≤ κ := by dsimp [κ]; positivity
  have hS1 : S < 1 := by
    have hh : S ≤ S+(Fintype.card H : ℝ)*e*N := le_add_of_nonneg_right (by positivity)
    exact hh.trans_lt hκ
  have hcontract : ∀ x, ‖x-(fun _ => 1)‖ ≤ r → ∀ y, ‖y-(fun _ => 1)‖ ≤ r →
      ‖G x-G y‖ ≤ κ*‖x-y‖ := by
    intro x hx y hy
    have hxb : ∀ h, |x h-1| ≤ r := fun h => by
      have hh : |x h-1| ≤ ‖x-(fun _ => 1)‖ := by
        have hn := norm_le_pi_norm (x-(fun _ => 1)) h
        change ‖x h-1‖ ≤ ‖x-(fun _ => 1)‖ at hn
        exact hn
      exact hh.trans hx
    have hyb : ∀ h, |y h-1| ≤ r := fun h => by
      have hh : |y h-1| ≤ ‖y-(fun _ => 1)‖ := by
        have hn := norm_le_pi_norm (y-(fun _ => 1)) h
        change ‖y h-1‖ ≤ ‖y-(fun _ => 1)‖ at hn
        exact hn
      exact hh.trans hy
    apply (pi_norm_le_iff_of_nonneg (mul_nonneg hκ0 (norm_nonneg _))).2
    intro i
    let v : H → ℝ := y-x
    let f : ℝ → ℝ := fun u => (x i+u*v i)-matVec C (F (fun h => x h+u*v h)) i
    let df : ℝ → ℝ := fun u => ∑ h, defect C (J (fun h => x h+u*v h)) i h*v h
    have hbox : ∀ u ∈ Set.Icc (0:ℝ) 1, ∀ h, |(x h+u*v h)-1| ≤ r := by
      intro u hu h
      exact cube_line hr hxb hyb hu.1 hu.2 h
    have hderiv : ∀ u ∈ Set.Icc (0:ℝ) 1, HasDerivAt f (df u) u := by
      intro u hu
      exact preconditioned_line_derivative F J C x v u i (hline x v u (hbox u hu))
    have hbound : ∀ u ∈ Set.Ico (0:ℝ) 1, ‖df u‖ ≤ κ*‖v‖ := by
      intro u hu
      have hrow := defect_row_bound hN he hC hdef
        (hvar (fun h => x h+u*v h) (hbox u ⟨hu.1, hu.2.le⟩)) i
      have hh := (dot_bound (defect C (J (fun h => x h+u*v h)) i) v).trans
        (mul_le_mul_of_nonneg_right hrow (norm_nonneg v))
      simpa only [df, Real.norm_eq_abs] using hh
    have hv := norm_image_sub_le_of_norm_deriv_le_segment_01'
      (fun u hu => (hderiv u hu).hasDerivWithinAt) hbound
    have hzero : f 0 = G x i := by simp [f, G, v, matVec]
    have hone : f 1 = G y i := by simp [f, G, v, matVec]
    rw [hzero, hone] at hv
    simpa only [Pi.sub_apply, norm_sub_rev, show v=y-x by rfl] using hv
  have hdisp : ‖matVec C (F (fun _ => 1))‖ ≤ (1-κ)*r := by
    apply (pi_norm_le_iff_of_nonneg (by nlinarith [hκ])).2
    intro i
    exact (hdis i).trans hmove
  obtain ⟨t, ht, ht0⟩ := BDRS.RationalRoot.root_of_closed_ball_contraction
    F (matVec C) (fun _ => 1) r κ hr hκ0 hκ
    (matVec_injective_of_defect hS hS1 hdef) (by ext i; simp [matVec]) hcontract hdisp
  refine ⟨t, ?_, ?_⟩
  · intro h
    have hh : |t h-1| ≤ ‖t-(fun _ => 1)‖ := by
      have hn := norm_le_pi_norm (t-(fun _ => 1)) h
      change ‖t h-1‖ ≤ ‖t-(fun _ => 1)‖ at hn
      exact hn
    exact hh.trans ht
  · intro i
    exact congrFun ht0 i

#print axioms root_of_finite_jacobian_bounds
end
end BDRS.FiniteNewton
