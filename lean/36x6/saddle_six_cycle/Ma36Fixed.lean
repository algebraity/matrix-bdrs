import Ma36Dynamics

/-!
# The fixed point of the rotated map and its derivative

The cycle point `s* = (a*, b*)`, the mean-normalized logs of the seed-matrix scalings
`u₁ = (8192, 32768, 2048, 1, 4, 256)` and `u₂ = 64 R u₁`, is a fixed point of `G = P⁻¹ ∘ Φ`.
The derivative of `G` at `s*` is `(h₁, h₂) ↦ (P⁻¹h₂, P⁻¹ Γ (2h₂ - h₁))`, where `Γ` is the exact
rational matrix `Gt`.
-/

namespace BDRS.Ma36
open BDRS.CR43 Filter
open scoped BigOperators Topology
noncomputable section

def u1r (j : Col) : ℝ := (u1q j : ℝ)
def u2r (j : Col) : ℝ := (u2q j : ℝ)
def zr (j : Col) : ℝ := (zq j : ℝ)
def meanv (x : Col → ℝ) : ℝ := (∑ j, x j) / 6

lemma u1_pos (j : Col) : 0 < u1r j := by
  have : 0 < u1q j := by revert j; decide
  unfold u1r; exact_mod_cast this
lemma u2_pos (j : Col) : 0 < u2r j := by
  have : 0 < u2q j := by revert j; decide
  unfold u2r; exact_mod_cast this
lemma zr_eq (j : Col) : zr j = u2r j ^ 2 / u1r j := by unfold zr zq u2r u1r; push_cast; rfl
lemma zr_pos (j : Col) : 0 < zr j := by rw [zr_eq]; have := u1_pos j; have := u2_pos j; positivity

def astar : Col → ℝ := fun j => Real.log (u1r j) - meanv (fun k => Real.log (u1r k))
def bstar : Col → ℝ := fun j => Real.log (u2r j) - meanv (fun k => Real.log (u2r k))
def sstar : (Col → ℝ) × (Col → ℝ) := (astar, bstar)

lemma u2_rot_r (j : Col) : u2r (j + 1) = 64 * u1r j := by
  have := u2_rot (j + 1); simp only [add_sub_cancel_right] at this
  unfold u2r u1r; rw [this]; push_cast; ring

lemma meanv_shift (x : Col → ℝ) : meanv (fun j => x (j - 1)) = meanv x := by
  unfold meanv; rw [sum_shift]

lemma unshift_bstar : unshiftv bstar = astar := by
  have hm : meanv (fun k => Real.log (u2r k)) = Real.log 64 + meanv (fun k => Real.log (u1r k)) := by
    have : (fun k => Real.log (u2r k)) = fun k => Real.log 64 + Real.log (u1r (k - 1)) := by
      funext k
      have := u2_rot_r (k - 1); simp only [sub_add_cancel] at this
      rw [this, Real.log_mul (by norm_num) (u1_pos _).ne']
    rw [this]; unfold meanv
    rw [Finset.sum_add_distrib, sum_shift (fun k => Real.log (u1r k))]
    simp; ring
  funext j
  simp only [unshiftv, bstar, astar, hm, u2_rot_r, Real.log_mul (by norm_num : (64:ℝ) ≠ 0) (u1_pos j).ne']
  ring

/-! ## The Sinkhorn output at the cycle input -/

lemma rowSum_logz (p : Row) : rowSum K (fun h => Real.log (zr h)) p = (rowSumQ p : ℝ) := by
  unfold rowSum rowSumQ; rw [s6_cast]
  apply Finset.sum_congr rfl; intro h _
  rw [Real.exp_log (zr_pos h)]; unfold K zr; push_cast; rfl

lemma piv_logz (p : Row) (j : Col) : piv K (fun h => Real.log (zr h)) p j = (piQ p j : ℝ) := by
  unfold piv piQ; rw [rowSum_logz, Real.exp_log (zr_pos j)]; unfold K zr; push_cast; rfl

lemma pmarg_logz (j : Col) : pmarg K r (fun h => Real.log (zr h)) j = (pQ j : ℝ) := by
  unfold pmarg pQ; rw [rs_cast]
  apply Finset.sum_congr rfl; intro p _
  rw [piv_logz]; unfold r; push_cast; rfl

lemma pQ_pos (j : Col) : 0 < (pQ j : ℝ) := by rw [← pmarg_logz]; exact pmarg_pos hK hr _ j

lemma alpha_r_pos : 0 < (alphaQ : ℝ) := by exact_mod_cast alpha_pos

lemma mlog_logz (j : Col) :
    mlog K r c (fun h => Real.log (zr h)) j = Real.log (alphaQ : ℝ) + Real.log (u2r (j - 1)) := by
  have hs := congrArg (fun x : ℚ => (x : ℝ)) (sinkhorn_identity j)
  push_cast at hs
  unfold mlog; rw [pmarg_logz]
  have hz := zr_pos j
  have hp := pQ_pos j
  have e : Real.log (zr j) - Real.log ((pQ j : ℝ) / c j) = Real.log (1 / 6 * zr j / (pQ j : ℝ)) := by
    unfold c
    rw [Real.log_div (by positivity) hp.ne', Real.log_mul (by norm_num) hz.ne',
      Real.log_div hp.ne' (by norm_num)]
    simp [Real.log_div]; ring
  rw [e]; unfold zr u2r; rw [hs, Real.log_mul alpha_r_pos.ne' (by have := u2_pos (j - 1); exact this.ne')]

/-! ## Constant shifts -/

lemma mlog_const (y : Col → ℝ) (t : ℝ) (j : Col) :
    mlog K r c (fun k => y k + t) j = mlog K r c y j + t := by
  unfold mlog; rw [pmarg_shift hK]; ring

lemma Nm_const (y : Col → ℝ) (t : ℝ) : Nm (fun k => y k + t) = Nm y := by
  funext j
  simp only [Nm, mlog_const, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  ring

lemma ystar_eq : (fun j => 2 * bstar j - astar j) =
    fun j => Real.log (zr j) + (meanv (fun k => Real.log (u1r k)) - 2 * meanv (fun k => Real.log (u2r k))) := by
  funext j
  rw [zr_eq, Real.log_div (by have := u2_pos j; positivity) (u1_pos j).ne', Real.log_pow]
  unfold bstar astar; push_cast; ring

lemma Nm_ystar : Nm (fun j => 2 * bstar j - astar j) = shiftv bstar := by
  rw [ystar_eq, Nm_const]
  funext j
  simp only [Nm, mlog_logz, shiftv, bstar]
  have hsum : ∑ k, (Real.log (alphaQ : ℝ) + Real.log (u2r (k - 1))) =
      6 * Real.log (alphaQ : ℝ) + 6 * meanv (fun k => Real.log (u2r k)) := by
    rw [Finset.sum_add_distrib, sum_shift (fun k => Real.log (u2r k))]
    unfold meanv; simp; ring
  rw [hsum]; ring

theorem Gmap_fixed : Gmap sstar = sstar := by
  show (unshiftv bstar, unshiftv (Nm fun j => 2 * bstar j - astar j)) = (astar, bstar)
  rw [Nm_ystar, unshift_shift, unshift_bstar]

end
end BDRS.Ma36
