import A34RunCn
import A34RunBx
import A34FrameCheck

/-! # The attracting fixed point of the period-`10^40` return map -/

namespace BDRS.A34
noncomputable section
open Iv Matrix
attribute [local irreducible] U

/-- The return map after `10^40` exact BDRS steps, in chart coordinates. -/
def Ret (u : V4) : V4 := unchartR (orb period u)

def c0 : V4 := fun h => (ctr h : ℝ) / Ur
def Rr : ℝ := (BxR : ℝ) / Ur

lemma ctr_eq_B : BxC = ctr := by decide
lemma ctr_eq_C : CnC = ctr := by decide

lemma box_of {u : V4} (hu : ∀ h, |u h - c0 h| ≤ Rr) : u ∈ Box BxC BxR := by
  intro h
  rw [ctr_eq_B]
  have := mul_le_mul_of_nonneg_right (hu h) Ur_pos.le
  simpa [c0, Rr, div_mul_cancel₀ _ Ur_pos.ne'] using this

lemma c0_box : c0 ∈ Box CnC CnR := by
  intro h; rw [ctr_eq_C]; simp [c0, CnR]

set_option maxRecDepth 100000 in
lemma RetBx_ok : RetBx.ok = true := by decide +kernel
set_option maxRecDepth 100000 in
lemma RetCn_ok : RetCn.ok = true := by decide +kernel

lemma Ret_box_enc {u : V4} (hu : u ∈ Box BxC BxR) : EncMem RetBx (fun k x => Ret x k) u := by
  have := unchart_mem BxAt135 hu
  rwa [RetBx_eq] at this

lemma Ret_center_enc : EncMem RetCn (fun k x => Ret x k) c0 := by
  have := unchart_mem CnAt135 c0_box
  rwa [RetCn_eq] at this

set_option maxRecDepth 100000 in
lemma frA_inv_q : ∀ i j : Fin 4, frA i 0 * frAi 0 j + frA i 1 * frAi 1 j + frA i 2 * frAi 2 j +
    frA i 3 * frAi 3 j = if i = j then 1 else 0 := by decide +kernel

lemma AR_mul_AiR : AR * AiR = 1 := by
  ext i j
  rw [Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  have := frA_inv_q i j
  simp only [AR, AiR, Matrix.of_apply]
  have h := congrArg (fun q : ℚ => (q : ℝ)) this
  push_cast at h; rw [h]; split_ifs <;> simp

set_option maxRecDepth 100000 in
lemma frame_rat : fa1 ^ 2 + fb1 ^ 2 ≤ fmb ^ 2 ∧ fa2 ^ 2 + fb2 ^ 2 ≤ fmb ^ 2 ∧ 0 ≤ fmb ∧ 0 ≤ feb ∧
    fmb + feb < 1 ∧ 0 < frho := by decide +kernel

set_option maxRecDepth 100000 in
lemma box_rat : ∀ h : Fin 4, frho ^ 2 * (frA h 0 ^ 2 + frA h 1 ^ 2 + frA h 2 ^ 2 + frA h 3 ^ 2) *
    2 ^ 1536 ≤ (BxR : ℚ) ^ 2 := by decide +kernel

lemma Ur_sq : Ur ^ 2 = (2 : ℝ) ^ 1536 := by rw [Ur_eq, ← pow_mul]

lemma hbox_real (h : Fin 4) : (frho : ℝ) ^ 2 * ∑ j, AR h j ^ 2 ≤ Rr ^ 2 := by
  have := box_rat h
  have hq : ((frho ^ 2 * (frA h 0 ^ 2 + frA h 1 ^ 2 + frA h 2 ^ 2 + frA h 3 ^ 2) * 2 ^ 1536 : ℚ) : ℝ) ≤
      ((BxR : ℚ) ^ 2 : ℚ) := by exact_mod_cast this
  push_cast at hq
  rw [Fin.sum_univ_four, Rr, div_pow, le_div_iff₀ (pow_pos Ur_pos 2), Ur_sq]
  simpa [AR] using hq

lemma dmem_get_ok {e : Enc} (hok : e.ok = true) {f : Fin 4 → V4 → ℝ} {u : V4} (he : EncMem e f u) (k : Fin 4) :
    Mem (e.get k).v (f k u) ∧ ∃ f' : V4 →L[ℝ] ℝ, HasFDerivAt (f k) f' u ∧
      ∀ h, Mem ((e.get k).tan h) (f' (Pi.single h 1)) :=
  he k (enc_get_bad_false hok k)

lemma hder_real (u : V4) (hu : ∀ h, |u h - c0 h| ≤ Rr) : ∃ J : Matrix (Fin 4) (Fin 4) ℝ,
    HasFDerivAt Ret (mvL J) u ∧
      ∑ i, ∑ j, (AiR * J * AR - blkM (fa1 : ℝ) fb1 fa2 fb2) i j ^ 2 ≤ (feb : ℝ) ^ 2 := by
  have he := Ret_box_enc (box_of hu)
  have hd := fun k => dmem_get_ok RetBx_ok he k
  choose hv f' hf' ht using hd
  refine ⟨Matrix.of fun k h => f' k (Pi.single h 1), ?_, frob_sound frob_check (fun i h => ht i h)⟩
  have hpi : HasFDerivAt Ret (ContinuousLinearMap.pi f') u := hasFDerivAt_pi.2 hf'
  convert hpi using 1
  ext w k
  simp only [mvL_apply, ContinuousLinearMap.pi_apply, mulVec, dotProduct, Matrix.of_apply]
  rw [clm_apply_sum (f' k) w]
  simp [mul_comm]

lemma mem_dvI {e : Enc} {x : V4} (hx : ∀ k, Mem (e.get k).v (x k)) (i : Fin 4) :
    Mem (dvI e ctr i) ((AiR *ᵥ (x - c0)) i) := by
  have hc : ∀ k, Mem ⟨ctr k, ctr k⟩ (c0 k) := by
    intro k; constructor <;> simp [c0, div_mul_cancel₀ _ Ur_pos.ne']
  have hd : ∀ k, Mem (Iv.sub (e.get k).v ⟨ctr k, ctr k⟩) ((x - c0) k) := fun k => mem_sub (hx k) (hc k)
  simp only [dvI, mulVec, dotProduct, Fin.sum_univ_four, AiR, Matrix.of_apply]
  exact mem_add (mem_add (mem_add (mem_mul (mem_qI _) (hd 0)) (mem_mul (mem_qI _) (hd 1)))
    (mem_mul (mem_qI _) (hd 2))) (mem_mul (mem_qI _) (hd 3))

lemma hdrift_real : eN (AiR *ᵥ (Ret c0 - c0)) ≤ (1 - ((fmb : ℝ) + feb)) * frho / 2 := by
  have he := Ret_center_enc
  have hv : ∀ k, Mem (RetCn.get k).v (Ret c0 k) := fun k => (dmem_get_ok RetCn_ok he k).1
  have hm := fun i => sq_le_of_mem (mem_dvI hv i)
  have hok := drift_check
  simp only [driftOk, decide_eq_true_eq] at hok
  have hq := (Int.cast_le (R := ℝ)).2 hok
  push_cast at hq hm
  have hden : (0 : ℝ) < (driftQ.den : ℝ) := by exact_mod_cast driftQ.pos
  have hDQ : ((1 - ((fmb : ℝ) + feb)) * frho / 2) = (driftQ : ℝ) := by unfold driftQ; push_cast; ring
  have hpos : (0 : ℝ) ≤ driftQ := by
    rw [← hDQ]; have := frame_rat
    have h1 : ((fmb + feb : ℚ) : ℝ) < 1 := by exact_mod_cast this.2.2.2.2.1
    have h2 : (0 : ℝ) < frho := by exact_mod_cast this.2.2.2.2.2
    push_cast at h1; nlinarith
  rw [hDQ, eN, Real.sqrt_le_left hpos]
  rw [Fin.sum_univ_four]
  have hQ : (driftQ : ℝ) = driftQ.num / driftQ.den := by rw [Rat.cast_def]
  rw [hQ, div_pow, le_div_iff₀ (by positivity)]
  have hU := Ur_pos
  rw [show ((U : ℤ) : ℝ) = Ur from rfl] at hq
  have hm' : ∀ i, (AiR *ᵥ (Ret c0 - c0)) i ^ 2 * Ur ^ 2 ≤ (magn (dvI RetCn ctr i) : ℝ) ^ 2 := by
    intro i; have := hm i; nlinarith
  have hs : ((AiR *ᵥ (Ret c0 - c0)) 0 ^ 2 + (AiR *ᵥ (Ret c0 - c0)) 1 ^ 2 + (AiR *ᵥ (Ret c0 - c0)) 2 ^ 2 +
      (AiR *ᵥ (Ret c0 - c0)) 3 ^ 2) * Ur ^ 2 ≤ (magn (dvI RetCn ctr 0) : ℝ) ^ 2 + magn (dvI RetCn ctr 1) ^ 2 +
      magn (dvI RetCn ctr 2) ^ 2 + magn (dvI RetCn ctr 3) ^ 2 := by
    nlinarith [hm' 0, hm' 1, hm' 2, hm' 3]
  have := mul_le_mul_of_nonneg_right hs (sq_nonneg (driftQ.den : ℝ))
  have h2 : ((AiR *ᵥ (Ret c0 - c0)) 0 ^ 2 + (AiR *ᵥ (Ret c0 - c0)) 1 ^ 2 + (AiR *ᵥ (Ret c0 - c0)) 2 ^ 2 +
      (AiR *ᵥ (Ret c0 - c0)) 3 ^ 2) * (driftQ.den : ℝ) ^ 2 * Ur ^ 2 ≤ (driftQ.num : ℝ) ^ 2 * Ur ^ 2 := by
    nlinarith
  exact le_of_mul_le_mul_right h2 (by positivity)

/-- The return map has an attracting fixed point: a unique fixed point in the box, a basin
containing an explicit ellipsoid, and a derivative conjugate to a Euclidean contraction of
rate `fmb + feb < 1`. -/
theorem ret_attracting : ∃ us : V4, (∀ h, |us h - c0 h| ≤ Rr) ∧ Ret us = us ∧
    eN (AiR *ᵥ (us - c0)) < frho ∧ (∀ u, eN (AiR *ᵥ (u - c0)) ≤ frho → Filter.Tendsto (fun j => Ret^[j] u) Filter.atTop (nhds us)) ∧
    ∃ J : Matrix (Fin 4) (Fin 4) ℝ, HasFDerivAt Ret (mvL J) us ∧
      ∀ j : ℕ, ∀ x, eN (((AiR * J * AR) ^ j) *ᵥ x) ≤ ((fmb : ℝ) + feb) ^ j * eN x := by
  obtain ⟨b1, b2, hmb, heb, hth, hrho⟩ := frame_rat
  have hR : (0 : ℝ) ≤ Rr := by
    have : (0 : ℤ) ≤ BxR := by decide
    exact div_nonneg (by exact_mod_cast this) Ur_pos.le
  have hth' : (fmb : ℝ) + feb < 1 := by exact_mod_cast hth
  have hrho' : (0 : ℝ) < frho := by exact_mod_cast hrho
  have hd := hdrift_real
  obtain ⟨us, hb, hf, hin, hbasin, hrate⟩ := frame_attract Ret c0 Rr AR AiR AR_mul_AiR fa1 fb1 fa2 fb2
    fmb feb frho (by exact_mod_cast hmb) (by exact_mod_cast heb) (by exact_mod_cast b1)
    (by exact_mod_cast b2) hth' hrho' hbox_real hR hder_real (hd.trans (by nlinarith))
  refine ⟨us, hb, hf, ?_, hbasin, hrate⟩
  have h1 : (1 - ((fmb : ℝ) + feb)) * eN (AiR *ᵥ (us - c0)) ≤ (1 - ((fmb : ℝ) + feb)) * frho / 2 :=
    hin.trans hd
  have h2 : 0 < 1 - ((fmb : ℝ) + feb) := by linarith
  have h3 : eN (AiR *ᵥ (us - c0)) ≤ frho / 2 := by
    have := (mul_le_mul_iff_of_pos_left h2).1 (by linarith : (1 - ((fmb : ℝ) + feb)) * eN (AiR *ᵥ (us - c0)) ≤
      (1 - ((fmb : ℝ) + feb)) * (frho / 2))
    exact this
  linarith

end
end BDRS.A34
