import A34Chain
import PositiveStateRealization

/-! # Conjugacy of the reduced row map with the positive column-state map of BDRS -/

namespace BDRS.A34
noncomputable section
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle
attribute [local irreducible] U

lemma colDen_rowNext (x xp : Fin 3 → ℝ) (j : Fin 4) :
    colDen Kmat rR (fun j => qcol x j ^ 2 / qcol xp j) j =
      ∑ i, Kmat i j * Real.exp (rowNext x xp i) := by
  unfold colDen
  refine Finset.sum_congr rfl fun i _ => ?_
  unfold rowNext
  rw [Real.exp_log (div_pos (rR_pos i) (rowDen_q_pos x xp i))]

lemma sinkhorn_q (x xp : Fin 3 → ℝ) :
    sinkhorn Kmat rR cR (fun j => qcol x j ^ 2 / qcol xp j) = qcol (rowNext x xp) := by
  funext j; unfold sinkhorn; rw [colDen_rowNext]; rfl

lemma qcol_shift (x : Fin 3 → ℝ) (t : ℝ) (j : Fin 4) :
    qcol (fun i => x i + t) j = Real.exp (-t) * qcol x j := by
  unfold qcol
  have hD : 0 < ∑ i, Kmat i j * Real.exp (x i) :=
    Finset.sum_pos (fun i _ => mul_pos (Kmat_pos i j) (Real.exp_pos _)) Finset.univ_nonempty
  have e : ∑ i, Kmat i j * Real.exp (x i + t) = Real.exp t * ∑ i, Kmat i j * Real.exp (x i) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; rw [Real.exp_add]; ring
  rw [e, Real.exp_neg]; field_simp

lemma normalize_smul (q : Fin 4 → ℝ) (a : ℝ) (ha : a ≠ 0) :
    ProjectiveReduction.normalize 3 (fun j => a * q j) = ProjectiveReduction.normalize 3 q := by
  funext j; unfold ProjectiveReduction.normalize
  by_cases hq : q 3 = 0
  · simp [hq]
  · field_simp

/-- The normalized column state of a reduced row state. -/
def sOf (σ : E4) : (Fin 4 → ℝ) × (Fin 4 → ℝ) :=
  (ProjectiveReduction.normalize 3 (qcol (xOf σ)), ProjectiveReduction.normalize 3 (qcol (fun l => xOf σ l - vOf σ l)))

lemma sOf_pos (σ : E4) : (∀ j, 0 < (sOf σ).1 j) ∧ (∀ j, 0 < (sOf σ).2 j) :=
  ⟨fun j => div_pos (qcol_pos _ j) (qcol_pos _ 3), fun j => div_pos (qcol_pos _ j) (qcol_pos _ 3)⟩

lemma sOf_norm (σ : E4) : (sOf σ).1 3 = 1 ∧ (sOf σ).2 3 = 1 :=
  ⟨div_self (qcol_pos _ 3).ne', div_self (qcol_pos _ 3).ne'⟩

lemma xOf_step (σ : E4) : xOf (stepR σ) = fun l =>
    rowNext (xOf σ) (fun l => xOf σ l - vOf σ l) l - rowNext (xOf σ) (fun l => xOf σ l - vOf σ l) 2 := by
  funext l; fin_cases l <;> simp [xOf, stepR]

lemma prev_step (σ : E4) : (fun l => xOf (stepR σ) l - vOf (stepR σ) l) = xOf σ := by
  funext l; fin_cases l <;> simp [xOf, vOf, stepR]

theorem step_conj (σ : E4) : positiveStateStep Kmat rR cR 3 (sOf σ) = sOf (stepR σ) := by
  have hq3 := qcol_pos (xOf σ) 3
  have hp3 := qcol_pos (fun l => xOf σ l - vOf σ l) 3
  set x := xOf σ with hx
  set xp : Fin 3 → ℝ := fun l => xOf σ l - vOf σ l with hxp
  have hz : (fun j => (sOf σ).1 j ^ 2 / (sOf σ).2 j) =
      fun j => (qcol xp 3 / qcol x 3 ^ 2) * (qcol x j ^ 2 / qcol xp j) := by
    funext j
    have := qcol_pos xp j
    show (qcol x j / qcol x 3) ^ 2 / (qcol xp j / qcol xp 3) = _
    field_simp
  have hD : ∀ i, rowDen Kmat (fun j => qcol x j ^ 2 / qcol xp j) i ≠ 0 :=
    fun i => (rowDen_q_pos x xp i).ne'
  have hC : ∀ j, colDen Kmat rR (fun j => qcol x j ^ 2 / qcol xp j) j ≠ 0 := by
    intro j; rw [colDen_rowNext]
    exact (Finset.sum_pos (fun i _ => mul_pos (Kmat_pos i j) (Real.exp_pos _)) Finset.univ_nonempty).ne'
  have hs : qcol xp 3 / qcol x 3 ^ 2 ≠ 0 := by positivity
  have e1 : sinkhorn Kmat rR cR (fun j => (qcol xp 3 / qcol x 3 ^ 2) * (qcol x j ^ 2 / qcol xp j)) =
      fun j => (qcol xp 3 / qcol x 3 ^ 2) * qcol (rowNext x xp) j := by
    funext j
    rw [sinkhorn_homogeneous (K := Kmat) (r := rR) (c := cR) hs hD hC j, congrFun (sinkhorn_q x xp) j]
  have e2 : qcol (fun l => rowNext x xp l - rowNext x xp 2) =
      fun j => Real.exp (rowNext x xp 2) * qcol (rowNext x xp) j := by
    funext j
    rw [show (fun l => rowNext x xp l - rowNext x xp 2) = fun l => rowNext x xp l +
      (-rowNext x xp 2) by funext l; ring, qcol_shift, neg_neg]
  apply Prod.ext
  · show ProjectiveReduction.normalize 3 (sinkhorn Kmat rR cR (fun j => (sOf σ).1 j ^ 2 / (sOf σ).2 j)) =
      ProjectiveReduction.normalize 3 (qcol (xOf (stepR σ)))
    rw [hz, e1, normalize_smul _ _ hs, xOf_step, ← hx, ← hxp, e2, normalize_smul _ _ (Real.exp_pos _).ne']
  · show (sOf σ).1 = (sOf (stepR σ)).2
    simp only [sOf, prev_step]

theorem iterate_conj (n : ℕ) (σ : E4) :
    (positiveStateStep Kmat rR cR 3)^[n] (sOf σ) = sOf (stepR^[n] σ) := by
  induction n generalizing σ with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, step_conj, ih, Function.iterate_succ_apply]

/-- Normalized column factors determine row potentials with `x 2 = 0`. -/
lemma qcol_inj {x y : Fin 3 → ℝ} (hx : x 2 = 0) (hy : y 2 = 0)
    (h : ProjectiveReduction.normalize 3 (qcol x) = ProjectiveReduction.normalize 3 (qcol y)) : x = y := by
  set D := fun (z : Fin 3 → ℝ) (j : Fin 4) => ∑ i, Kmat i j * Real.exp (z i)
  have hDp : ∀ z j, 0 < D z j := fun z j =>
    Finset.sum_pos (fun i _ => mul_pos (Kmat_pos i j) (Real.exp_pos _)) Finset.univ_nonempty
  have hj : ∀ j : Fin 4, D y j = (D y 3 / D x 3) * D x j := by
    intro j
    have h1 := congrFun h j
    have c1 := cR_pos j; have c2 := cR_pos 3
    have d1 := hDp x j; have d2 := hDp y j; have d3 := hDp x 3; have d4 := hDp y 3
    change (cR j / D x j) / (cR 3 / D x 3) = (cR j / D y j) / (cR 3 / D y 3) at h1
    field_simp at h1 ⊢
    nlinarith [h1]
  set t := D y 3 / D x 3
  set ε := Real.exp (-LR)
  have hε : ε < 1 / 2 := by
    have hh : hR ≤ 1 := by
      have h1 := mem_h.2
      have h2 : hIv.hi ≤ U := by decide +kernel
      have h3 : (hIv.hi : ℝ) ≤ Ur := by show (hIv.hi : ℝ) ≤ ((U : ℤ) : ℝ); exact_mod_cast h2
      have := Ur_pos
      nlinarith
    have hL : 1 ≤ LR := by
      unfold LR; rw [le_div_iff₀ hR_pos]; linarith
    have h1 : ε ≤ Real.exp (-1) := Real.exp_le_exp.2 (by linarith)
    have h2 := Real.exp_neg_one_lt_d9
    norm_num at h2 ⊢; linarith
  -- E w = 0 with w = e^y - t e^x
  set w : Fin 3 → ℝ := fun i => Real.exp (y i) - t * Real.exp (x i)
  have hw : ∀ j : Fin 3, w j + ε * (∑ i, w i - w j) = 0 := by
    intro j
    have := hj j.castSucc
    fin_cases j <;> simp [D, Fin.sum_univ_three, Kmat_apply, w, ε] at this ⊢ <;> linarith
  have hw0 : ∀ j, w j = 0 := by
    have h0 := hw 0; have h1 := hw 1; have h2 := hw 2
    simp only [Fin.sum_univ_three] at h0 h1 h2
    have hε0 : 0 < ε := Real.exp_pos _
    intro j
    have e01 : w 0 = w 1 := by nlinarith
    have e02 : w 0 = w 2 := by nlinarith
    fin_cases j <;> simp <;> nlinarith
  have ht : t = 1 := by
    have := hw0 2; simp only [w, hx, hy, Real.exp_zero] at this; linarith
  funext i
  have := hw0 i; simp only [w, ht, one_mul, sub_eq_zero] at this
  exact (Real.exp_injective this).symm

end
end BDRS.A34
