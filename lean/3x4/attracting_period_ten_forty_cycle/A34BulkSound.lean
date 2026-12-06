import A34Guard

/-! # Soundness of a long plateau skip -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

def pI : Fin 2 → Fin 4 := ![0, 1]
def vI : Fin 2 → Fin 4 := ![2, 3]
def cI : Fin 2 → Fin 3 := ![0, 1]

lemma xOf_pI (σ : E4) (k : Fin 2) : xOf σ (cI k) = σ (pI k) := by fin_cases k <;> rfl
lemma vOf_vI (σ : E4) (k : Fin 2) : vOf σ (cI k) = σ (vI k) := by fin_cases k <;> rfl

/-- The step as plateau + error. -/
lemma stepR_plateau (m : Fin 3) (σ : E4) (k : Fin 2) :
    stepR σ (pI k) = σ (pI k) + σ (vI k) + aPR m (cI k) + deltaS σ m (cI k) ∧
    stepR σ (vI k) = σ (vI k) + aPR m (cI k) + deltaS σ m (cI k) := by
  have h := stepR_referenced σ m
  have e : ∀ k : Fin 2, AccS σ m (cI k) - AccS σ m 2 = aPR m (cI k) + deltaS σ m (cI k) := by
    intro k; fin_cases k <;> simp [aPR, deltaS, cI] <;> ring
  fin_cases k
  · constructor
    · rw [h]; have := e 0; simp [pI, vI, cI] at this ⊢; linarith
    · rw [h]; have := e 0; simp [pI, vI, cI] at this ⊢; linarith
  · constructor
    · rw [h]; have := e 1; simp [pI, vI, cI] at this ⊢; linarith
    · rw [h]; have := e 1; simp [pI, vI, cI] at this ⊢; linarith

/-- The step map written globally through the plateau error. -/
lemma stepR_fun (m : Fin 3) : stepR = fun σ => ![σ 0 + σ 2 + aPR m 0 + deltaS σ m 0,
    σ 1 + σ 3 + aPR m 1 + deltaS σ m 1, σ 2 + aPR m 0 + deltaS σ m 0, σ 3 + aPR m 1 + deltaS σ m 1] := by
  funext σ k
  have h0 := stepR_plateau m σ 0
  have h1 := stepR_plateau m σ 1
  simp only [pI, vI, cI, Matrix.cons_val_zero, Matrix.cons_val_one] at h0 h1
  fin_cases k
  · simpa using h0.1
  · simpa using h1.1
  · simpa using h0.2
  · simpa using h1.2

def Tn (n : ℕ) : ℝ := (n : ℝ) * (n + 1) / 2

lemma Tn_succ (n : ℕ) : Tn (n + 1) = Tn n + (n + 1) := by unfold Tn; push_cast; ring
lemma Tn_mono {a b : ℕ} (h : a ≤ b) : Tn a ≤ Tn b := by
  unfold Tn
  have : (a : ℝ) ≤ b := by exact_mod_cast h
  have : (0 : ℝ) ≤ a := by positivity
  nlinarith
lemma le_Tn (n : ℕ) : (n : ℝ) ≤ Tn n := by
  unfold Tn
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp
  · have : (1 : ℝ) ≤ n := by exact_mod_cast h
    nlinarith

lemma clm_apply_sum (L : E4 →L[ℝ] ℝ) (t : E4) : L t = ∑ j, t j * L (Pi.single j 1) := by
  conv_lhs => rw [show t = ∑ j, t j • (Pi.single j 1 : E4) by
    funext i; simp [Finset.sum_apply, Pi.single_apply]]
  simp [map_sum, map_smul]

lemma clm_bound (L : E4 →L[ℝ] ℝ) (t : E4) (c : ℝ) (hc : ∀ j, |L (Pi.single j 1)| ≤ c) :
    |L t| ≤ c * ∑ j, |t j| := by
  rw [clm_apply_sum, Finset.mul_sum]
  refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun j _ => ?_)
  rw [abs_mul, mul_comm c]
  exact mul_le_mul_of_nonneg_left (hc j) (abs_nonneg _)

section core
variable (m : Fin 3) (N : ℕ) (S : ℕ → E4 → E4) (hS : ∀ n z, S (n + 1) z = stepR (S n z)) (z : E4)
  (eps epsd beta E : ℝ)
  (hreg : ∀ σ, InG m σ → ∀ k : Fin 2, |deltaS σ m (cI k)| ≤ eps ∧
    ∃ δ' : E4 →L[ℝ] ℝ, HasFDerivAt (fun τ => deltaS τ m (cI k)) δ' σ ∧
      ∀ j, |δ' (Pi.single j 1)| ≤ epsd)
  (D0 : Fin 4 → E4 →L[ℝ] ℝ) (hD0 : ∀ k, HasFDerivAt (fun x => S 0 x k) (D0 k) z)

/-- Predicted state and tangents along the plateau. -/
def py (n : ℕ) (k : Fin 2) : ℝ := S 0 z (pI k) + n * S 0 z (vI k) + Tn n * aPR m (cI k)
def pv (n : ℕ) (k : Fin 2) : ℝ := S 0 z (vI k) + n * aPR m (cI k)
def pty (n : ℕ) (k : Fin 2) (h : Fin 4) : ℝ :=
  D0 (pI k) (Pi.single h 1) + n * D0 (vI k) (Pi.single h 1)
def ptv (k : Fin 2) (h : Fin 4) : ℝ := D0 (vI k) (Pi.single h 1)

/-- The invariant of the skip after `n` steps. -/
def BulkInv (n : ℕ) : Prop :=
  (∀ k : Fin 2, |S n z (pI k) - py m S z n k| ≤ eps * Tn n ∧ |S n z (vI k) - pv m S z n k| ≤ eps * n) ∧
  ∃ Dc : Fin 4 → E4 →L[ℝ] ℝ, (∀ k, HasFDerivAt (fun x => S n x k) (Dc k) z) ∧
    ∀ (k : Fin 2) (h : Fin 4), |Dc (pI k) (Pi.single h 1) - pty D0 n k h| ≤ beta * Tn n ∧
      |Dc (vI k) (Pi.single h 1) - ptv D0 k h| ≤ beta * n

lemma sum4 (f : Fin 4 → ℝ) : ∑ j, f j = f (pI 0) + f (pI 1) + f (vI 0) + f (vI 1) := by
  simp [Fin.sum_univ_four, pI, vI]

include hS hreg hD0 in
theorem bulk_core (Mload : ℝ)
    (hM : ∀ n ≤ N, ∀ h, ∑ k : Fin 2, (|pty D0 n k h| + |ptv D0 k h|) ≤ Mload)
    (hbeta : epsd * (Mload + 4 * E) ≤ beta) (hE1 : beta * Tn N ≤ E) (hE2 : beta * N ≤ E)
    (hβ0 : 0 ≤ beta) (heps0 : 0 ≤ eps) (hepsd0 : 0 ≤ epsd)
    (htube : ∀ n ≤ N, ∀ σ, (∀ k : Fin 2, |σ (pI k) - py m S z n k| ≤ eps * Tn n ∧
      |σ (vI k) - pv m S z n k| ≤ eps * n) → InG m σ) :
    ∀ n ≤ N, BulkInv m S z eps beta D0 n := by
  intro n
  induction n with
  | zero =>
    intro _
    refine ⟨fun k => ?_, D0, hD0, fun k h => ?_⟩
    · simp [py, pv, Tn]
    · simp [pty, ptv, Tn]
  | succ n ih =>
    intro hn
    obtain ⟨hval, Dc, hDc, htan⟩ := ih (by omega)
    have hG : InG m (S n z) := htube n (by omega) _ hval
    have hst := fun k => stepR_plateau m (S n z) k
    have hS1 : ∀ i, S (n + 1) z i = stepR (S n z) i := fun i => by rw [hS]
    obtain ⟨hd0, δ0, hδ0, hδ0b⟩ := hreg _ hG 0
    obtain ⟨hd1, δ1, hδ1, hδ1b⟩ := hreg _ hG 1
    -- values
    refine ⟨fun k => ?_, ?_⟩
    · obtain ⟨hp, hv⟩ := hval k
      have hdk : |deltaS (S n z) m (cI k)| ≤ eps := by fin_cases k; exact hd0; exact hd1
      rw [hS1, hS1, (hst k).1, (hst k).2]
      have ev : S n z (vI k) + aPR m (cI k) + deltaS (S n z) m (cI k) - pv m S z (n + 1) k =
          (S n z (vI k) - pv m S z n k) + deltaS (S n z) m (cI k) := by unfold pv; push_cast; ring
      have ep : S n z (pI k) + S n z (vI k) + aPR m (cI k) + deltaS (S n z) m (cI k) - py m S z (n + 1) k =
          (S n z (pI k) - py m S z n k) + ((S n z (vI k) - pv m S z n k) + deltaS (S n z) m (cI k)) := by
        unfold py pv; rw [Tn_succ]; push_cast; ring
      rw [ev, ep]
      constructor
      · refine (abs_add_le _ _).trans ((add_le_add hp ((abs_add_le _ _).trans (add_le_add hv hdk))).trans ?_)
        rw [Tn_succ]; push_cast; nlinarith
      · refine (abs_add_le _ _).trans ((add_le_add hv hdk).trans ?_)
        push_cast; nlinarith
    · -- derivatives
      have hvec : HasFDerivAt (S n) (ContinuousLinearMap.pi Dc) z := hasFDerivAt_pi.2 hDc
      have hc0 : HasFDerivAt (fun x => deltaS (S n x) m 0) (δ0.comp (ContinuousLinearMap.pi Dc)) z :=
        hδ0.comp z hvec
      have hc1 : HasFDerivAt (fun x => deltaS (S n x) m 1) (δ1.comp (ContinuousLinearMap.pi Dc)) z :=
        hδ1.comp z hvec
      have hfun : ∀ i, (fun x => S (n + 1) x i) = fun x => stepR (S n x) i := fun i => by
        funext x; rw [hS]
      have hsf := stepR_fun m
      let Dn : Fin 4 → E4 →L[ℝ] ℝ := ![Dc 0 + Dc 2 + δ0.comp (ContinuousLinearMap.pi Dc),
        Dc 1 + Dc 3 + δ1.comp (ContinuousLinearMap.pi Dc), Dc 2 + δ0.comp (ContinuousLinearMap.pi Dc),
        Dc 3 + δ1.comp (ContinuousLinearMap.pi Dc)]
      refine ⟨Dn, fun i => ?_, fun k h => ?_⟩
      · rw [hfun, hsf]
        fin_cases i
        · exact (((hDc 0).add (hDc 2)).add_const _).add hc0
        · exact (((hDc 1).add (hDc 3)).add_const _).add hc1
        · exact ((hDc 2).add_const _).add hc0
        · exact ((hDc 3).add_const _).add hc1
      · -- tangent errors
        set t : E4 := fun j => Dc j (Pi.single h 1) with ht
        have hpi : (ContinuousLinearMap.pi Dc) (Pi.single h 1) = t := rfl
        have hsum : ∑ j, |t j| ≤ Mload + 4 * E := by
          rw [sum4]
          have a0 := htan 0 h
          have a1 := htan 1 h
          have m0 := hM n (by omega) h
          simp only [Fin.sum_univ_two] at m0
          have b1 : beta * Tn n ≤ E := (mul_le_mul_of_nonneg_left (Tn_mono (by omega : n ≤ N)) hβ0).trans hE1
          have b2 : beta * n ≤ E := (mul_le_mul_of_nonneg_left (by exact_mod_cast (by omega : n ≤ N)) hβ0).trans hE2
          have r1 := abs_sub_abs_le_abs_sub (t (pI 0)) (pty D0 n 0 h)
          have r2 := abs_sub_abs_le_abs_sub (t (pI 1)) (pty D0 n 1 h)
          have r3 := abs_sub_abs_le_abs_sub (t (vI 0)) (ptv D0 0 h)
          have r4 := abs_sub_abs_le_abs_sub (t (vI 1)) (ptv D0 1 h)
          simp only [ht] at r1 r2 r3 r4 ⊢
          linarith [a0.1, a0.2, a1.1, a1.2]
        have hδk : ∀ k : Fin 2, |(if k = 0 then δ0 else δ1) t| ≤ beta := by
          intro k
          have hb : ∀ j, |(if k = 0 then δ0 else δ1) (Pi.single j 1)| ≤ epsd := by
            intro j; fin_cases k; exact hδ0b j; exact hδ1b j
          exact (clm_bound _ t epsd hb).trans ((mul_le_mul_of_nonneg_left hsum hepsd0).trans hbeta)
        obtain ⟨hp, hv⟩ := htan k h
        have e1 : Dn (pI k) (Pi.single h 1) = t (pI k) + t (vI k) + (if k = 0 then δ0 else δ1) t := by
          fin_cases k <;> simp [Dn, pI, vI, hpi, ht]
        have e2 : Dn (vI k) (Pi.single h 1) = t (vI k) + (if k = 0 then δ0 else δ1) t := by
          fin_cases k <;> simp [Dn, pI, vI, hpi, ht]
        rw [e1, e2]
        have q1 : t (pI k) + t (vI k) + (if k = 0 then δ0 else δ1) t - pty D0 (n + 1) k h =
            (t (pI k) - pty D0 n k h) + ((t (vI k) - ptv D0 k h) + (if k = 0 then δ0 else δ1) t) := by
          unfold pty ptv; push_cast; ring
        have q2 : t (vI k) + (if k = 0 then δ0 else δ1) t - ptv D0 k h =
            (t (vI k) - ptv D0 k h) + (if k = 0 then δ0 else δ1) t := by ring
        rw [q1, q2]
        constructor
        · refine (abs_add_le _ _).trans ((add_le_add hp ((abs_add_le _ _).trans (add_le_add hv (hδk k)))).trans ?_)
          rw [Tn_succ]; push_cast; nlinarith
        · refine (abs_add_le _ _).trans ((add_le_add hv (hδk k)).trans ?_)
          push_cast; nlinarith
end core

lemma T2_cast (N : ℕ) : (((N : ℤ) * ((N : ℤ) + 1) / 2 : ℤ) : ℝ) = Tn N := by
  have h2 : (2 : ℤ) ∣ (N : ℤ) * ((N : ℤ) + 1) := by
    rcases Int.even_mul_succ_self (N : ℤ) with ⟨k, hk⟩
    exact ⟨k, by rw [hk]; ring⟩
  obtain ⟨k, hk⟩ := h2
  rw [hk, Int.mul_ediv_cancel_left k (by norm_num)]
  unfold Tn
  have : ((N : ℤ) * ((N : ℤ) + 1) : ℝ) = 2 * k := by exact_mod_cast hk
  push_cast at this ⊢; linarith

lemma ne_m_cases (m l : Fin 3) (h : l ≠ m) : l = oAi m ∨ l = oBi m := by
  fin_cases m <;> fin_cases l <;> simp_all [oAi, oBi]

lemma tan_advY (y v : Dl) (a : Iv) (N T2 ex Ey : ℤ) (h : Fin 4) :
    (advY y v a N T2 ex Ey).tan h = pad (Iv.add (y.tan h) (scaleN (v.tan h) N)) Ey := by
  fin_cases h <;> rfl
lemma tan_advV (v : Dl) (a : Iv) (N ev Ev : ℤ) (h : Fin 4) :
    (advV v a N ev Ev).tan h = pad (v.tan h) Ev := by
  fin_cases h <;> rfl

lemma enc_get_bad_false {e : Enc} (h : e.ok = true) (k : Fin 4) : (e.get k).bad = false := by
  simp only [Enc.ok, Bool.and_eq_true, Bool.not_eq_true'] at h
  fin_cases k
  · exact h.1.1.1
  · exact h.1.1.2
  · exact h.1.2
  · exact h.2

lemma magn_nonneg (a : Iv) : 0 ≤ magn a := by unfold magn iabs; split_ifs <;> omega
lemma tanLoad_nonneg (e : Enc) (N : ℕ) (h : Fin 4) : 0 ≤ tanLoad e N h := by
  unfold tanLoad tanMag
  have := magn_nonneg (e.y0.tan h); have := magn_nonneg (e.y1.tan h)
  have := magn_nonneg (e.v0.tan h); have := magn_nonneg (e.v1.tan h)
  positivity
lemma rb_eps_nonneg (m : Fin 3) : 0 ≤ (regionBound m).2.1 := by
  unfold regionBound; exact le_max_of_le_left (magn_nonneg _)
lemma rb_epsd_nonneg (m : Fin 3) : 0 ≤ (regionBound m).2.2 := by
  unfold regionBound tanMax; exact le_max_of_le_left (le_max_of_le_left (le_max_of_le_left (magn_nonneg _)))
lemma cdiv_nonneg' (a : ℤ) (ha : 0 ≤ a) : 0 ≤ cdiv a U := by
  have h1 := le_cdiv a U U_pos
  have h2 : (0 : ℝ) ≤ (a : ℝ) / U := div_nonneg (by exact_mod_cast ha) (by exact_mod_cast U_pos.le)
  exact_mod_cast h2.trans h1
lemma cdiv_ge (a : ℤ) : (a : ℝ) / Ur ≤ cdiv a U := le_cdiv a U U_pos

/-- Tangent load: the predicted tangents stay within `tanLoad / U`. -/
lemma tan_load_bound {e : Enc} {D0 : Fin 4 → E4 →L[ℝ] ℝ}
    (htan : ∀ k h, Mem ((e.get k).tan h) (D0 k (Pi.single h 1))) (N n : ℕ) (hn : n ≤ N) (h : Fin 4) :
    ∑ k : Fin 2, (|pty D0 n k h| + |ptv D0 k h|) ≤ (tanLoad e N h : ℝ) / Ur := by
  have hU := Ur_pos
  rw [Fin.sum_univ_two, le_div_iff₀ hU]
  have hnN : (n : ℝ) ≤ N := by exact_mod_cast hn
  have g : ∀ k : Fin 2, (|pty D0 n k h| + |ptv D0 k h|) * Ur ≤
      (magn ((e.get (pI k)).tan h) : ℝ) + (N + 1) * magn ((e.get (vI k)).tan h) := by
    intro k
    have a1 := mem_abs_le (htan (pI k) h)
    have a2 := mem_abs_le (htan (vI k) h)
    have m2 : (0 : ℝ) ≤ magn ((e.get (vI k)).tan h) := by exact_mod_cast magn_nonneg _
    unfold pty ptv
    have := abs_add_le (D0 (pI k) (Pi.single h 1)) (n * D0 (vI k) (Pi.single h 1))
    rw [abs_mul (n : ℝ), abs_of_nonneg (Nat.cast_nonneg (α := ℝ) n)] at this
    have hb : |D0 (vI k) (Pi.single h 1)| * Ur * n ≤ (magn ((e.get (vI k)).tan h) : ℝ) * N :=
      mul_le_mul a2 hnN (Nat.cast_nonneg n) m2
    nlinarith [abs_nonneg (D0 (vI k) (Pi.single h 1))]
  have := add_le_add (g 0) (g 1)
  unfold tanLoad tanMag
  simp only [Enc.get, pI, vI, Matrix.cons_val_zero, Matrix.cons_val_one] at this ⊢
  push_cast
  nlinarith

/-- A state in the tube around the predicted path lies in the guard region. -/
lemma tube_InG (m : Fin 3) {e : Enc} {N : ℕ} {ex ev : ℤ} (hok : platOk m = true)
    (hg1 : guardOk m (oAi m) e N ex ev = true) (hg2 : guardOk m (oBi m) e N ex ev = true)
    {σ0 : E4} (hy0 : Mem e.y0.v (σ0 0)) (hy1 : Mem e.y1.v (σ0 1)) (hv0 : Mem e.v0.v (σ0 2))
    (hv1 : Mem e.v1.v (σ0 3)) (n : ℕ) (hn : n ≤ N) (σ : E4)
    (hp : ∀ k : Fin 2, |σ (pI k) - (σ0 (pI k) + n * σ0 (vI k) + Tn n * aPR m (cI k))| * Ur ≤ ex)
    (hv : ∀ k : Fin 2, |σ (vI k) - (σ0 (vI k) + n * aPR m (cI k))| * Ur ≤ ev) : InG m σ := by
  have hex0 : (0 : ℝ) ≤ ex := le_trans (mul_nonneg (abs_nonneg _) Ur_pos.le) (hp 0)
  have hev0 : (0 : ℝ) ≤ ev := le_trans (mul_nonneg (abs_nonneg _) Ur_pos.le) (hv 0)
  have hx : ∀ j, |xOf σ j - pyF m σ0 n j| * Ur ≤ ex := by
    intro j; fin_cases j
    · simpa [pyF, xOf, vOf, Tn, pI, vI, cI] using hp 0
    · simpa [pyF, xOf, vOf, Tn, pI, vI, cI] using hp 1
    · simpa [pyF, xOf, vOf, aPR] using hex0
  have hvv : ∀ j, |vOf σ j - pvF m σ0 n j| * Ur ≤ ev := by
    intro j; fin_cases j
    · simpa [pvF, vOf, pI, vI, cI] using hv 0
    · simpa [pvF, vOf, pI, vI, cI] using hv 1
    · simpa [pvF, vOf, aPR] using hev0
  intro l hl
  rcases ne_m_cases m l hl with h | h <;> subst h
  · exact guard_one m _ hg1 hok hy0 hy1 hv0 hv1 n hn σ hx hvv
  · exact guard_one m _ hg2 hok hy0 hy1 hv0 hv1 n hn σ hx hvv

lemma out_pos {y v : Dl} {a : Iv} {N : ℕ} {T2 ex Ey : ℤ} (hT2 : (T2 : ℝ) = Tn N) (hT0 : 0 ≤ T2)
    {y0 v0 a0 yN : ℝ} {ty tv : Fin 4 → ℝ} {tN : Fin 4 → ℝ}
    (hy : Mem y.v y0) (hv : Mem v.v v0) (ha : Mem a a0)
    (hty : ∀ h, Mem (y.tan h) (ty h)) (htv : ∀ h, Mem (v.tan h) (tv h))
    (hval : |yN - (y0 + N * v0 + Tn N * a0)| * Ur ≤ ex)
    (htan : ∀ h, |tN h - (ty h + N * tv h)| * Ur ≤ Ey) :
    Mem (advY y v a N T2 ex Ey).v yN ∧ ∀ h, Mem ((advY y v a N T2 ex Ey).tan h) (tN h) := by
  have hN0 : (0 : ℤ) ≤ (N : ℤ) := Nat.cast_nonneg N
  constructor
  · have inner := mem_add (mem_add hy (mem_scaleN hv hN0)) (mem_scaleN ha hT0)
    rw [hT2] at inner
    exact mem_pad (by simpa using inner) hval
  · intro h
    rw [tan_advY]
    have inner := mem_add (hty h) (mem_scaleN (htv h) hN0)
    exact mem_pad (by simpa using inner) (htan h)

lemma out_vel {v : Dl} {a : Iv} {N : ℕ} {ev Ev : ℤ} {v0 a0 vN : ℝ} {tv tN : Fin 4 → ℝ}
    (hv : Mem v.v v0) (ha : Mem a a0) (htv : ∀ h, Mem (v.tan h) (tv h))
    (hval : |vN - (v0 + N * a0)| * Ur ≤ ev) (htan : ∀ h, |tN h - tv h| * Ur ≤ Ev) :
    Mem (advV v a N ev Ev).v vN ∧ ∀ h, Mem ((advV v a N ev Ev).tan h) (tN h) := by
  have hN0 : (0 : ℤ) ≤ (N : ℤ) := Nat.cast_nonneg N
  constructor
  · exact mem_pad (by simpa using mem_add hv (mem_scaleN ha hN0)) hval
  · intro h; rw [tan_advV]; exact mem_pad (htv h) (htan h)

theorem bulkEnc_sound (m : Fin 3) (N : ℕ) (S : ℕ → E4 → E4) (hS : ∀ n z, S (n + 1) z = stepR (S n z))
    {e : Enc} {z : E4} (he : EncMem e (fun k x => S 0 x k) z) :
    EncMem (bulkEnc m N e) (fun k x => S N x k) z := by
  have hU := Ur_pos
  unfold bulkEnc
  simp only []
  set eps := (regionBound m).2.1 with heps
  set epsd := (regionBound m).2.2 with hepsd
  set T2 : ℤ := (N : ℤ) * ((N : ℤ) + 1) / 2 with hT2
  set ex := eps * T2 + 1 with hex
  set ev := eps * (N : ℤ) + 1 with hev
  set M := max (max (tanLoad e N 0) (tanLoad e N 1)) (max (tanLoad e N 2) (tanLoad e N 3)) with hMdef
  set E := 2 * cdiv (epsd * M) U * T2 + 1 with hE
  set beta := cdiv (epsd * (M + 4 * E)) U with hbeta
  split_ifs with hok
  swap
  · intro k hbad; exfalso
    fin_cases k <;> simp [bad4, Enc.get] at hbad
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hok
  obtain ⟨⟨⟨⟨⟨hrb1, heok⟩, -⟩, hbt⟩, hg1⟩, hg2⟩ := hok
  have hplat : platOk m = true := by
    have := hrb1; unfold regionBound at this; simp only [Bool.and_eq_true] at this; exact this.2
  have hin := fun k => he k (enc_get_bad_false heok k)
  choose hval D0 hD0 htan0 using hin
  have T2c : (T2 : ℝ) = Tn N := T2_cast N
  have T20 : (0 : ℤ) ≤ T2 := by
    have : (0 : ℝ) ≤ Tn N := by unfold Tn; positivity
    exact_mod_cast (T2c ▸ this)
  have eps0 := rb_eps_nonneg m
  have epsd0 := rb_epsd_nonneg m
  have M0 : (0 : ℤ) ≤ M := le_max_of_le_left (le_max_of_le_left (tanLoad_nonneg e N 0))
  have E0 : (0 : ℤ) ≤ E := by have := cdiv_nonneg' _ (mul_nonneg epsd0 M0); positivity
  have beta0 : (0 : ℤ) ≤ beta := cdiv_nonneg' _ (mul_nonneg epsd0 (by omega))
  have hMh : ∀ h, (tanLoad e N h : ℝ) ≤ M := by
    intro h; have : tanLoad e N h ≤ M := by rw [hMdef]; fin_cases h <;> simp
    exact_mod_cast this
  have core := bulk_core m N S hS z ((eps : ℝ) / Ur) ((epsd : ℝ) / Ur) ((beta : ℝ) / Ur) ((E : ℝ) / Ur)
    (by
      intro σ hσ k
      have hk2 : cI k ≠ 2 := by fin_cases k <;> decide
      obtain ⟨h1, δ', hδ, hδb⟩ := region_sound m hrb1 hσ (cI k) hk2
      exact ⟨by rw [le_div_iff₀ hU]; exact h1, δ', hδ, fun j => by rw [le_div_iff₀ hU]; exact hδb j⟩)
    D0 hD0 ((M : ℝ) / Ur)
    (fun n hn h => (tan_load_bound htan0 N n hn h).trans (div_le_div_of_nonneg_right (hMh h) hU.le))
    (by
      have h1 := cdiv_ge (epsd * (M + 4 * E))
      have e2 : (epsd : ℝ) / Ur * ((M : ℝ) / Ur + 4 * ((E : ℝ) / Ur)) =
          ((epsd * (M + 4 * E) : ℤ) : ℝ) / Ur / Ur := by push_cast; field_simp
      rw [e2]; exact div_le_div_of_nonneg_right h1 hU.le)
    (by
      rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hU, ← T2c]; exact_mod_cast hbt)
    (by
      rw [div_mul_eq_mul_div, div_le_div_iff_of_pos_right hU]
      have h1 : (beta : ℝ) * T2 ≤ E := by exact_mod_cast hbt
      have h2 : (beta : ℝ) * N ≤ beta * T2 := by
        rw [T2c]; exact mul_le_mul_of_nonneg_left (le_Tn N) (by exact_mod_cast beta0)
      linarith)
    (div_nonneg (by exact_mod_cast beta0) hU.le) (div_nonneg (by exact_mod_cast eps0) hU.le)
    (div_nonneg (by exact_mod_cast epsd0) hU.le)
    (by
      intro n hn σ hσ
      refine tube_InG m hplat hg1 hg2 (hval 0) (hval 1) (hval 2) (hval 3) n hn σ (fun k => ?_) (fun k => ?_)
      · have := (hσ k).1
        have hb : (eps : ℝ) / Ur * Tn n * Ur ≤ ex := by
          rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne']
          have : (eps : ℝ) * Tn n ≤ eps * T2 := by
            rw [T2c]; exact mul_le_mul_of_nonneg_left (Tn_mono hn) (by exact_mod_cast eps0)
          rw [hex]; push_cast; linarith
        have h2 := mul_le_mul_of_nonneg_right this hU.le
        simp only [py, pI, vI, cI] at h2 ⊢
        exact h2.trans hb
      · have := (hσ k).2
        have hb : (eps : ℝ) / Ur * n * Ur ≤ ev := by
          rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne']
          have : (eps : ℝ) * n ≤ eps * N :=
            mul_le_mul_of_nonneg_left (by exact_mod_cast hn) (by exact_mod_cast eps0)
          rw [hev]; push_cast; linarith
        have h2 := mul_le_mul_of_nonneg_right this hU.le
        simp only [pv, pI, vI, cI] at h2 ⊢
        exact h2.trans hb)
  obtain ⟨hvalN, Dc, hDc, htanN⟩ := core N le_rfl
  have hEy : ∀ k h, |Dc (pI k) (Pi.single h 1) - pty D0 N k h| * Ur ≤ beta * T2 := by
    intro k h
    have := mul_le_mul_of_nonneg_right (htanN k h).1 hU.le
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne', ← T2c] at this; exact this
  have hEv : ∀ k h, |Dc (vI k) (Pi.single h 1) - ptv D0 k h| * Ur ≤ beta * (N : ℤ) := by
    intro k h
    have := mul_le_mul_of_nonneg_right (htanN k h).2 hU.le
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne'] at this; push_cast; exact this
  have hex' : ∀ k, |S N z (pI k) - py m S z N k| * Ur ≤ ex := by
    intro k
    have := mul_le_mul_of_nonneg_right (hvalN k).1 hU.le
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne', ← T2c] at this
    rw [hex]; push_cast; linarith
  have hev' : ∀ k, |S N z (vI k) - pv m S z N k| * Ur ≤ ev := by
    intro k
    have := mul_le_mul_of_nonneg_right (hvalN k).2 hU.le
    rw [div_mul_eq_mul_div, div_mul_cancel₀ _ hU.ne'] at this
    rw [hev]; push_cast; linarith
  have ha := mem_aPlat m hplat
  intro k hbad
  fin_cases k
  · obtain ⟨h1, h2⟩ := out_pos (y := e.y0) (v := e.v0) (a := aPlat m 0) T2c T20 (hval 0) (hval 2)
      (ha 0) (htan0 0) (htan0 2) (hex' 0)
      (tN := fun h => Dc 0 (Pi.single h 1)) (Ey := beta * T2)
      (fun h => by have := hEy 0 h; simp only [pty, pI, vI] at this; push_cast; simpa using this)
    exact ⟨h1, Dc 0, hDc 0, h2⟩
  · obtain ⟨h1, h2⟩ := out_pos (y := e.y1) (v := e.v1) (a := aPlat m 1) T2c T20 (hval 1) (hval 3)
      (ha 1) (htan0 1) (htan0 3) (hex' 1)
      (tN := fun h => Dc 1 (Pi.single h 1)) (Ey := beta * T2)
      (fun h => by have := hEy 1 h; simp only [pty, pI, vI] at this; push_cast; simpa using this)
    exact ⟨h1, Dc 1, hDc 1, h2⟩
  · obtain ⟨h1, h2⟩ := out_vel (v := e.v0) (a := aPlat m 0) (hval 2) (ha 0) (htan0 2) (hev' 0)
      (tN := fun h => Dc 2 (Pi.single h 1)) (Ev := beta * (N : ℤ))
      (fun h => by have := hEv 0 h; simp only [ptv, pI, vI] at this; push_cast; simpa using this)
    exact ⟨h1, Dc 2, hDc 2, h2⟩
  · obtain ⟨h1, h2⟩ := out_vel (v := e.v1) (a := aPlat m 1) (hval 3) (ha 1) (htan0 3) (hev' 1)
      (tN := fun h => Dc 3 (Pi.single h 1)) (Ev := beta * (N : ℤ))
      (fun h => by have := hEv 1 h; simp only [ptv, pI, vI] at this; push_cast; simpa using this)
    exact ⟨h1, Dc 3, hDc 3, h2⟩

end
end BDRS.A34
