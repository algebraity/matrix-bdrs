import Ma36Data
import CR43Smooth
import CR43Energy

/-!
# The normalized log BDRS state map of Ma's 36×6 example

With the seed matrix `K` of Ma's construction, the mean-normalized log state map
`Φ(a, b) = (b, N(2b - a))`, where `N` is the log Sinkhorn output normalized to mean zero, commutes
with the cyclic shift `P` of the columns. Hence `Φ^[6] = G^[6]` for `G = P⁻¹ ∘ Φ`. The cycle point
`s*` is a fixed point of `G`, and the derivative of `G` at `s*` is explicit.
-/

namespace BDRS.Ma36
open BDRS.CR43 Filter
open scoped BigOperators Topology
noncomputable section

abbrev Row := Fin 6 × Fin 6
abbrev Col := Fin 6

def K : Row → Col → ℝ := fun p j => (Kq p j : ℝ)
def r : Row → ℝ := fun p => (rq p : ℝ)
def c : Col → ℝ := fun _ => 1 / 6

lemma s6_cast (f : Fin 6 → ℚ) : ((s6 f : ℚ) : ℝ) = ∑ j, (f j : ℝ) := by
  simp [s6, Fin.sum_univ_succ]; ring

lemma s6_eq (f : Fin 6 → ℚ) : s6 f = ∑ j, f j := by
  simp [s6, Fin.sum_univ_succ]; ring

lemma rs_cast (f : Row → ℚ) : ((rs f : ℚ) : ℝ) = ∑ p, (f p : ℝ) := by
  rw [Fintype.sum_prod_type]; simp only [rs, s6_cast]

lemma hK : ∀ p j, 0 < K p j := fun p j => by unfold K Kq; positivity
lemma hr : ∀ p, 0 < r p := fun p => by
  unfold r rq; have := wq_pos p.1; exact_mod_cast div_pos this (by norm_num)
lemma hrs : ∑ p, r p = 1 := by
  have h := congrArg (fun x : ℚ => (x : ℝ)) wq_sum
  simp only [s6_cast, Rat.cast_one] at h
  unfold r rq
  rw [Fintype.sum_prod_type]
  simp only [Rat.cast_div, Rat.cast_ofNat, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  rw [← h, Finset.sum_congr rfl]; intro l _; ring
lemma hc : ∀ j, 0 < c j := fun _ => by unfold c; norm_num

/-! ## Shifts -/

def shiftv (x : Col → ℝ) : Col → ℝ := fun j => x (j - 1)
def unshiftv (x : Col → ℝ) : Col → ℝ := fun j => x (j + 1)

lemma sum_shift (f : Col → ℝ) : ∑ j, f (j - 1) = ∑ j, f j :=
  Fintype.sum_equiv (Equiv.subRight 1) _ _ (fun _ => rfl)

lemma shift_unshift (x : Col → ℝ) : shiftv (unshiftv x) = x := by
  funext j; simp [shiftv, unshiftv]
lemma unshift_shift (x : Col → ℝ) : unshiftv (shiftv x) = x := by
  funext j; simp [shiftv, unshiftv]

lemma K_rot' (l i j : Fin 6) : K (l, i) j = K (l, i - 1) (j - 1) := by
  have := K_rot l (i - 1) (j - 1)
  simp only [sub_add_cancel] at this
  unfold K; rw [this]

lemma rowSum_shift (y : Col → ℝ) (l i : Fin 6) :
    rowSum K (shiftv y) (l, i) = rowSum K y (l, i - 1) := by
  unfold rowSum shiftv
  rw [← Fintype.sum_equiv (Equiv.subRight 1) (fun h => K (l, i) h * Real.exp (y (h - 1)))
    (fun h => K (l, i - 1) h * Real.exp (y h))]
  intro h; simp only [Equiv.subRight_apply]; rw [K_rot' l i h]

lemma piv_shift_rot (y : Col → ℝ) (l i j : Fin 6) :
    piv K (shiftv y) (l, i) j = piv K y (l, i - 1) (j - 1) := by
  unfold piv; rw [rowSum_shift, K_rot' l i j]; rfl

lemma pmarg_shift_rot (y : Col → ℝ) (j : Col) :
    pmarg K r (shiftv y) j = pmarg K r y (j - 1) := by
  unfold pmarg
  simp_rw [Fintype.sum_prod_type, piv_shift_rot]
  apply Finset.sum_congr rfl; intro l _
  have : r (l, 0) = r (l, 0) := rfl
  rw [← Fintype.sum_equiv (Equiv.subRight 1) (fun i => r (l, i) * piv K y (l, i - 1) (j - 1))
    (fun i => r (l, i) * piv K y (l, i) (j - 1))]
  intro i; simp [r, rq]

lemma mlog_shift_rot (y : Col → ℝ) (j : Col) :
    mlog K r c (shiftv y) j = mlog K r c y (j - 1) := by
  unfold mlog; rw [pmarg_shift_rot]; rfl

/-! ## The state map -/

/-- The log Sinkhorn output normalized to mean zero. -/
def Nm (y : Col → ℝ) : Col → ℝ := fun j => mlog K r c y j - (∑ k, mlog K r c y k) / 6

/-- One step of the mean-normalized log BDRS state. -/
def Phi (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) :=
  (s.2, Nm fun j => 2 * s.2 j - s.1 j)

def Ps (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) := (shiftv s.1, shiftv s.2)
def Pinv (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) := (unshiftv s.1, unshiftv s.2)

/-- One step followed by the inverse rotation. -/
def Gmap (s : (Col → ℝ) × (Col → ℝ)) : (Col → ℝ) × (Col → ℝ) := Pinv (Phi s)

lemma Nm_shift (y : Col → ℝ) : Nm (shiftv y) = shiftv (Nm y) := by
  funext j
  have hs : ∑ k, mlog K r c (shiftv y) k = ∑ k, mlog K r c y k := by
    calc ∑ k, mlog K r c (shiftv y) k = ∑ k, mlog K r c y (k - 1) :=
          Finset.sum_congr rfl fun k _ => mlog_shift_rot y k
      _ = ∑ k, mlog K r c y k := sum_shift (fun k => mlog K r c y k)
  show mlog K r c (shiftv y) j - (∑ k, mlog K r c (shiftv y) k) / 6 =
    mlog K r c y (j - 1) - (∑ k, mlog K r c y k) / 6
  rw [mlog_shift_rot, hs]

lemma Phi_equiv (s : (Col → ℝ) × (Col → ℝ)) : Phi (Ps s) = Ps (Phi s) := by
  simp only [Phi, Ps]
  congr 1
  rw [← Nm_shift]; rfl

lemma Ps_Gmap (s : (Col → ℝ) × (Col → ℝ)) : Ps (Gmap s) = Phi s := by
  simp only [Ps, Gmap, Pinv, shift_unshift]

lemma Gmap_Ps (s : (Col → ℝ) × (Col → ℝ)) : Gmap (Ps s) = Phi s := by
  show Pinv (Phi (Ps s)) = Phi s
  rw [Phi_equiv]; simp only [Pinv, Ps, unshift_shift]

lemma Phi_iterate (n : ℕ) : Phi^[n] = Ps^[n] ∘ Gmap^[n] := by
  have hc : Function.Commute Ps Gmap := fun s => by rw [Ps_Gmap, Gmap_Ps]
  have : Phi = Ps ∘ Gmap := funext fun s => (Ps_Gmap s).symm
  rw [this, hc.comp_iterate]

lemma shift_six (x : Col → ℝ) : shiftv (shiftv (shiftv (shiftv (shiftv (shiftv x))))) = x := by
  funext j; simp only [shiftv]; congr 1; revert j; decide

lemma Ps_six : Ps^[6] = id := by
  funext s
  simp only [Function.iterate_succ, Function.iterate_zero, Function.comp_apply, id, Ps]
  rw [shift_six, shift_six]

lemma Phi_six : Phi^[6] = Gmap^[6] := by rw [Phi_iterate, Ps_six, Function.id_comp]

end
end BDRS.Ma36
