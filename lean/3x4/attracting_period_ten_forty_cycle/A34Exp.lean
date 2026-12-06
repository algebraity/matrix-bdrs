import A34Sound

/-! # Soundness of the `exp` and `-log(1 - y)` enclosures -/

namespace BDRS.A34
noncomputable section
open Iv Finset
attribute [local irreducible] U
set_option exponentiation.threshold 2000

lemma taylorLoop_mem {u : Iv} {x : ℝ} (hu : Mem u x) :
    ∀ (n j : ℕ) (term s : Iv), Mem term (x ^ j / j.factorial) →
      Mem s (∑ k ∈ range (j + 1), x ^ k / k.factorial) →
      Mem (taylorLoop u n ((j : ℤ) + 1) term s) (∑ k ∈ range (j + 1 + n), x ^ k / k.factorial) := by
  intro n
  induction n with
  | zero => intro j term s _ hs; simpa [taylorLoop] using hs
  | succ n ih =>
    intro j term s ht hs
    simp only [taylorLoop]
    have hj : (0 : ℤ) < (j : ℤ) + 1 := by positivity
    have htn : Mem (divn (mul term u) ((j : ℤ) + 1)) (x ^ (j + 1) / (j + 1).factorial) := by
      have h := mem_divn (mem_mul ht hu) hj
      have e : x ^ j / ↑j.factorial * x / (((j : ℤ) + 1 : ℤ) : ℝ) =
          x ^ (j + 1) / ↑(j + 1).factorial := by
        rw [Nat.factorial_succ]; push_cast; field_simp; ring
      rwa [e] at h
    have hs' := mem_add hs htn
    rw [← sum_range_succ] at hs'
    have e2 : ((j : ℤ) + 1 + 1) = (((j + 1 : ℕ) : ℤ) + 1) := by push_cast; ring
    rw [e2]
    have := ih (j + 1) _ _ htn hs'
    rwa [show j + 1 + 1 + n = j + 1 + (n + 1) by ring] at this

lemma sqLoop_mem : ∀ (n : ℕ) {s : Iv} {y : ℝ}, Mem s y → 0 ≤ y → Mem (sqLoop n s) (y ^ (2 ^ n)) := by
  intro n
  induction n with
  | zero => intro s y hs _; simpa [sqLoop] using hs
  | succ n ih =>
    intro s y hs hy
    simp only [sqLoop]
    have h := ih (mem_sqPos hs hy) (by positivity)
    rwa [← pow_mul, ← pow_succ'] at h

lemma taylor_remainder_small :
    ((2 : ℝ)⁻¹ ^ 10) ^ 60 * ((Nat.succ 60 : ℝ) / ((Nat.factorial 60 : ℝ) * 60)) * Ur ≤ 1 := by
  rw [Ur_eq]
  have : (Nat.factorial 60 : ℝ) = 8320987112741390144276341183223364380754172606361245952449277696409600000000000000 := by
    norm_num [Nat.factorial]
  rw [this]; norm_num

lemma expPt_mem (X : ℤ) (hX : |X| ≤ 1024 * U) : Mem (expPt X) (Real.exp (X / Ur)) := by
  have hU := Ur_pos
  set x : ℝ := X / Ur / 1048576 with hxdef
  have hu : Mem ⟨X / 1048576, cdiv X 1048576⟩ x := by
    constructor
    · have := ediv_le X 1048576 (by norm_num)
      simp only [hxdef]; field_simp; push_cast at this ⊢; linarith
    · have := le_cdiv X 1048576 (by norm_num)
      simp only [hxdef]; field_simp; push_cast at this ⊢; linarith
  have hxs : |x| ≤ (2 : ℝ)⁻¹ ^ 10 := by
    have h1 : |(X : ℝ)| ≤ 1024 * Ur := by
      have : ((|X| : ℤ) : ℝ) ≤ ((1024 * U : ℤ) : ℝ) := by exact_mod_cast hX
      push_cast at this; simpa [Ur] using this
    rw [hxdef, abs_div, abs_div, abs_of_pos hU]
    rw [div_div, div_le_iff₀ (by positivity)]
    norm_num; nlinarith
  have hT := taylorLoop_mem hu 59 0 one one (by simpa using mem_one) (by simpa using mem_one)
  simp only [Nat.cast_zero, zero_add] at hT
  have hb := Real.exp_bound (x := x) (by linarith [show (2:ℝ)⁻¹ ^ 10 ≤ 1 by norm_num]) (n := 60)
    (by norm_num)
  have hrem : |Real.exp x - ∑ k ∈ range 60, x ^ k / k.factorial| * Ur ≤ 1 := by
    refine le_trans (mul_le_mul_of_nonneg_right hb hU.le) (le_trans ?_ taylor_remainder_small)
    apply mul_le_mul_of_nonneg_right _ hU.le
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    exact pow_le_pow_left₀ (abs_nonneg _) hxs 60
  set s := taylorLoop ⟨X / 1048576, cdiv X 1048576⟩ 59 1 one one
  have hs1 : Mem ⟨max (s.lo - 1) 0, s.hi + 1⟩ (Real.exp x) := by
    have h := abs_le.1 (show |Real.exp x * Ur - (∑ k ∈ range 60, x ^ k / k.factorial) * Ur| ≤ 1 by
      rw [← sub_mul, abs_mul, abs_of_pos hU]; exact hrem)
    have hT' : Mem s (∑ k ∈ range 60, x ^ k / k.factorial) := by simpa using hT
    constructor
    · push_cast; exact max_le (by linarith [hT'.1]) (by positivity)
    · push_cast; linarith [hT'.2]
  have hsq := sqLoop_mem 20 hs1 (Real.exp_pos x).le
  have he : Real.exp x ^ (2 ^ 20) = Real.exp (X / Ur) := by
    rw [← Real.exp_nat_mul]; congr 1; rw [hxdef]; push_cast; ring
  have hdef : expPt X = sqLoop 20 ⟨max (s.lo - 1) 0, s.hi + 1⟩ := rfl
  rw [hdef, ← he]; exact hsq

lemma exp_neg600_small : Real.exp (-600) * Ur ≤ 1 := by
  rw [Ur_eq, Real.exp_neg, inv_mul_le_iff₀ (Real.exp_pos _), mul_one]
  have h1 : (27 / 10 : ℝ) ≤ Real.exp 1 := by
    have := Real.exp_one_gt_d9; linarith
  have h2 : (27 / 10 : ℝ) ^ 600 ≤ Real.exp 600 := by
    have := pow_le_pow_left₀ (by norm_num) h1 600
    rwa [← Real.exp_nat_mul, show ((600 : ℕ) : ℝ) * 1 = 600 by norm_num] at this
  have h3 : (2 : ℝ) ^ 768 ≤ (27 / 10 : ℝ) ^ 600 := by norm_num
  linarith

lemma mem_expIv {a : Iv} {t : ℝ} (ht : Mem a t) (hok : expOk a = true) :
    Mem (expIv a) (Real.exp t) := by
  have hU := Ur_pos
  have hU0 := U_pos
  have hhi : a.hi ≤ 1024 * U := by simpa [expOk] using hok
  have hlohi : (a.lo : ℝ) ≤ a.hi := ht.1.trans ht.2
  have hlohi' : a.lo ≤ a.hi := by exact_mod_cast hlohi
  have hUr : ((U : ℤ) : ℝ) = Ur := rfl
  constructor
  · show (((if a.lo ≤ -600 * U then 0 else (expPt a.lo).lo) : ℤ) : ℝ) ≤ Real.exp t * Ur
    by_cases h : a.lo ≤ -600 * U
    · rw [if_pos h]; push_cast; positivity
    · rw [if_neg h]
      have h' : -600 * U < a.lo := lt_of_not_ge h
      have hX : |a.lo| ≤ 1024 * U := abs_le.2 ⟨by linarith, by linarith⟩
      have h1 := (expPt_mem a.lo hX).1
      refine h1.trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hU.le)
      rw [div_le_iff₀ hU]; exact ht.1
  · show Real.exp t * Ur ≤ (((if a.hi ≤ -600 * U then 1 else (expPt a.hi).hi) : ℤ) : ℝ)
    by_cases h : a.hi ≤ -600 * U
    · rw [if_pos h]
      have hle : t ≤ -600 := by
        have h2 : (a.hi : ℝ) ≤ -600 * Ur := by
          have := (Int.cast_le (R := ℝ)).2 h; push_cast at this; simpa [hUr] using this
        nlinarith [ht.2]
      have := exp_neg600_small
      have h2 := mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 hle) hU.le
      push_cast; linarith
    · rw [if_neg h]
      have h' : -600 * U < a.hi := lt_of_not_ge h
      have hX : |a.hi| ≤ 1024 * U := abs_le.2 ⟨by linarith, hhi⟩
      have h1 := (expPt_mem a.hi hX).2
      refine le_trans (mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) hU.le) h1
      rw [le_div_iff₀ hU]; exact ht.2

lemma logLoop_mem {y : Iv} {Y : ℝ} (hy : Mem y Y) :
    ∀ (n j : ℕ) (term s : Iv), Mem term (Y ^ j) →
      Mem s (∑ i ∈ range j, Y ^ (i + 1) / (i + 1)) →
      Mem (logLoop y n ((j : ℤ) + 1) term s) (∑ i ∈ range (j + n), Y ^ (i + 1) / (i + 1)) := by
  intro n
  induction n with
  | zero => intro j term s _ hs; simpa [logLoop] using hs
  | succ n ih =>
    intro j term s ht hs
    simp only [logLoop]
    have ht' : Mem (mul term y) (Y ^ (j + 1)) := by
      have := mem_mul ht hy; rwa [← pow_succ] at this
    have hd := mem_divn ht' (show (0 : ℤ) < (j : ℤ) + 1 by positivity)
    have hs' := mem_add hs hd
    have e : ∑ i ∈ range j, Y ^ (i + 1) / (i + 1) + Y ^ (j + 1) / (((j : ℤ) + 1 : ℤ) : ℝ) =
        ∑ i ∈ range (j + 1), Y ^ (i + 1) / (i + 1) := by
      rw [sum_range_succ]; push_cast; ring
    rw [e] at hs'
    have e2 : ((j : ℤ) + 1 + 1) = (((j + 1 : ℕ) : ℤ) + 1) := by push_cast; ring
    rw [e2]
    have := ih (j + 1) _ _ ht' hs'
    rwa [show j + 1 + n = j + (n + 1) by ring] at this

lemma logBound_le : (logBound : ℝ) ≤ Ur / 2 ^ 60 := by
  unfold logBound
  have := ediv_le U 1152921504606846976 (by norm_num)
  have hUr : ((U : ℤ) : ℝ) = Ur := rfl
  rw [hUr] at this; norm_num at this ⊢; linarith

lemma neglogPt_mem (y : ℤ) (hy : |y| ≤ logBound) :
    Mem (neglogPt y) (-Real.log (1 - y / Ur)) := by
  have hU := Ur_pos
  set Y : ℝ := y / Ur with hYdef
  have hYm : Mem ⟨y, y⟩ Y := by
    constructor <;> simp [hYdef, div_mul_cancel₀ _ hU.ne']
  have hYs : |Y| ≤ (2 : ℝ)⁻¹ ^ 60 := by
    have h1 : |(y : ℝ)| ≤ Ur / 2 ^ 60 := by
      have : ((|y| : ℤ) : ℝ) ≤ (logBound : ℝ) := by exact_mod_cast hy
      push_cast at this; exact this.trans logBound_le
    rw [hYdef, abs_div, abs_of_pos hU, div_le_iff₀ hU]
    calc |(y : ℝ)| ≤ Ur / 2 ^ 60 := h1
      _ = (2 : ℝ)⁻¹ ^ 60 * Ur := by field_simp
  have hY1 : |Y| < 1 := lt_of_le_of_lt hYs (by norm_num)
  have hL := logLoop_mem hYm 13 0 one zero (by simpa using mem_one) (by simpa using mem_zero)
  simp only [Nat.cast_zero, zero_add] at hL
  have hb := Real.abs_log_sub_add_sum_range_le hY1 13
  have hrem : |Y| ^ (13 + 1) / (1 - |Y|) * Ur ≤ 1 := by
    have h2 : 1 - |Y| ≥ 1 / 2 := by linarith [show (2:ℝ)⁻¹ ^ 60 ≤ 1 / 2 by norm_num]
    have h3 : |Y| ^ 14 ≤ ((2 : ℝ)⁻¹ ^ 60) ^ 14 := pow_le_pow_left₀ (abs_nonneg _) hYs 14
    rw [div_mul_eq_mul_div, div_le_one (by linarith), Ur_eq]
    calc |Y| ^ (13 + 1) * 2 ^ 768 ≤ ((2 : ℝ)⁻¹ ^ 60) ^ 14 * 2 ^ 768 :=
          mul_le_mul_of_nonneg_right h3 (by positivity)
      _ ≤ 1 / 2 := by norm_num
      _ ≤ 1 - |Y| := h2
  set S := ∑ i ∈ range 13, Y ^ (i + 1) / (i + 1)
  have h := abs_le.1 (show |S * Ur - (-Real.log (1 - Y)) * Ur| ≤ 1 by
    rw [← sub_mul, abs_mul, abs_of_pos hU, sub_neg_eq_add]
    exact (mul_le_mul_of_nonneg_right hb hU.le).trans hrem)
  have hL' : Mem (logLoop ⟨y, y⟩ 13 1 one zero) S := by simpa using hL
  unfold neglogPt
  constructor
  · push_cast; linarith [hL'.1]
  · push_cast; linarith [hL'.2]

lemma neglog_mono {a b : ℝ} (hab : a ≤ b) (hb : b < 1) :
    -Real.log (1 - a) ≤ -Real.log (1 - b) := by
  have := Real.log_le_log (by linarith) (show 1 - b ≤ 1 - a by linarith)
  linarith

lemma mem_neglogIv {a : Iv} {Y : ℝ} (hY : Mem a Y) (hok : neglogOk a = true) :
    Mem (neglogIv a) (-Real.log (1 - Y)) := by
  have hU := Ur_pos
  simp only [neglogOk, decide_eq_true_eq] at hok
  have habs : ∀ z : ℤ, iabs z = |z| := by
    intro z; unfold iabs; split_ifs with h
    · rw [abs_of_neg h]
    · rw [abs_of_nonneg (not_lt.1 h)]
  rw [habs, habs] at hok
  have small : ∀ z : ℤ, |z| ≤ logBound → (z : ℝ) / Ur < 1 := by
    intro z hz
    have h1 : (z : ℝ) ≤ Ur / 2 ^ 60 := by
      have : ((|z| : ℤ) : ℝ) ≤ (logBound : ℝ) := by exact_mod_cast hz
      push_cast at this; exact (le_abs_self _).trans (this.trans logBound_le)
    rw [div_lt_one hU]; have : Ur / 2 ^ 60 < Ur := by
      apply div_lt_self hU; norm_num
    linarith
  have hlo := neglogPt_mem a.lo hok.1
  have hhi := neglogPt_mem a.hi hok.2
  have h1 : (a.lo : ℝ) / Ur ≤ Y := by rw [div_le_iff₀ hU]; exact hY.1
  have h2 : Y ≤ (a.hi : ℝ) / Ur := by rw [le_div_iff₀ hU]; exact hY.2
  unfold neglogIv
  constructor
  · exact hlo.1.trans (mul_le_mul_of_nonneg_right (neglog_mono h1 (lt_of_le_of_lt h2 (small _ hok.2))) hU.le)
  · exact (mul_le_mul_of_nonneg_right (neglog_mono h2 (small _ hok.2)) hU.le).trans hhi.2

end
end BDRS.A34
