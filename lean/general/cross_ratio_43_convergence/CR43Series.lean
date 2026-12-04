import CR43Interval
import CR43Scalar
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Exponential

/-!
# Enclosures of `exp`, `E1` and `E2`

`E1 t = (eᵗ-1)/t` and `E2 t = (eᵗ-1-t)/t²` (with their values 1 and 1/2 at 0) are integrals of
increasing functions of `t`, hence increasing. The checker's `seriesAt` encloses `exp`, `E1` and
`E2` at `x/U` for `|x| ≤ 7U`: thirteen Taylor terms at `x/(16U)` with an explicit tail bound, then
four doublings.
-/

namespace BDRS.CR43
open scoped BigOperators Nat
open intervalIntegral MeasureTheory
noncomputable section

def E2 (t : ℝ) : ℝ := if t = 0 then 1 / 2 else (Real.exp t - 1 - t) / t ^ 2

lemma E1_zero : E1 0 = 1 := by simp [E1]
lemma E2_zero : E2 0 = 1 / 2 := by simp [E2]

lemma E1_integral (t : ℝ) : E1 t = ∫ s in (0:ℝ)..1, Real.exp (s * t) := by
  by_cases ht : t = 0
  · subst ht; simp [E1]
  · have hd : ∀ s ∈ Set.uIcc (0:ℝ) 1, HasDerivAt (fun s => Real.exp (s * t) / t) (Real.exp (s * t)) s := by
      intro s _
      have he : HasDerivAt (fun s => Real.exp (s * t)) (Real.exp (s * t) * t) s := by
        simpa using ((hasDerivAt_id' s).mul_const t).exp
      have := he.div_const t
      rwa [mul_div_cancel_right₀ _ ht] at this
    rw [integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
    simp [E1, ht]; field_simp

lemma E2_integral (t : ℝ) : E2 t = ∫ s in (0:ℝ)..1, (1 - s) * Real.exp (s * t) := by
  by_cases ht : t = 0
  · subst ht
    have hd : ∀ s ∈ Set.uIcc (0:ℝ) 1, HasDerivAt (fun s => s - s * s / 2) (1 - s) s := by
      intro s _
      have := (hasDerivAt_id' s).sub (((hasDerivAt_id' s).mul (hasDerivAt_id' s)).div_const 2)
      convert this using 1; ring
    simp only [mul_zero, Real.exp_zero, mul_one]
    rw [integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
    simp [E2]; norm_num
  · have hd : ∀ s ∈ Set.uIcc (0:ℝ) 1, HasDerivAt
        (fun s => (1 - s) * Real.exp (s * t) / t + Real.exp (s * t) / t ^ 2)
        ((1 - s) * Real.exp (s * t)) s := by
      intro s _
      have he : HasDerivAt (fun s => Real.exp (s * t)) (Real.exp (s * t) * t) s := by
        simpa using ((hasDerivAt_id' s).mul_const t).exp
      have h1 := (((hasDerivAt_const s (1:ℝ)).sub (hasDerivAt_id' s)).mul he).div_const t
      have h2 := he.div_const (t ^ 2)
      convert h1.add h2 using 1
      simp only [Pi.sub_apply]; field_simp; ring
    rw [integral_eq_sub_of_hasDerivAt hd (by apply Continuous.intervalIntegrable; fun_prop)]
    simp only [E2, ht, ite_false]
    simp; field_simp; ring

lemma E1_mono {t t' : ℝ} (h : t ≤ t') : E1 t ≤ E1 t' := by
  rw [E1_integral, E1_integral]
  apply integral_mono_on (by norm_num)
  · apply Continuous.intervalIntegrable; fun_prop
  · apply Continuous.intervalIntegrable; fun_prop
  · intro s hs; exact Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left h hs.1)

lemma E2_mono {t t' : ℝ} (h : t ≤ t') : E2 t ≤ E2 t' := by
  rw [E2_integral, E2_integral]
  apply integral_mono_on (by norm_num)
  · apply Continuous.intervalIntegrable; fun_prop
  · apply Continuous.intervalIntegrable; fun_prop
  · intro s hs
    exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left h hs.1))
      (by linarith [hs.2])

lemma E1_double (w : ℝ) : E1 (2 * w) = 1 / 2 * (E1 w * (1 + Real.exp w)) := by
  by_cases hw : w = 0
  · subst hw; simp [E1]; norm_num
  · have h2 : 2 * w ≠ 0 := by positivity
    simp only [E1, hw, h2, ite_false]
    rw [show 2 * w = w + w by ring, Real.exp_add]
    field_simp; ring

lemma E2_double (w : ℝ) : E2 (2 * w) = 1 / 2 * E2 w + E1 w ^ 2 / 4 := by
  by_cases hw : w = 0
  · subst hw; simp [E1, E2]; norm_num
  · have h2 : 2 * w ≠ 0 := by positivity
    simp only [E1, E2, hw, h2, ite_false]
    rw [show 2 * w = w + w by ring, Real.exp_add]
    field_simp; ring

lemma Rf_eq (y : ℝ) : Rf y = y ^ 2 * E2 y := by
  unfold Rf E2
  by_cases hy : y = 0
  · subst hy; simp
  · simp only [hy, ite_false]; field_simp

/-! ## Taylor tails -/

def pexp (z : ℝ) (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, z ^ i / i !
def pE1 (z : ℝ) (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, z ^ i / (i + 1) !
def pE2 (z : ℝ) (n : ℕ) : ℝ := ∑ i ∈ Finset.range n, z ^ i / (i + 2) !

lemma pE1_mul (z : ℝ) (n : ℕ) : z * pE1 z n = pexp z (n + 1) - 1 := by
  induction n with
  | zero => simp [pE1, pexp]
  | succ n ih =>
    simp only [pE1, pexp, Finset.sum_range_succ] at *
    rw [mul_add, ih]
    have : (n + 1 : ℕ)! = (n + 1) * n ! := Nat.factorial_succ n
    field_simp
    ring

lemma pE2_mul (z : ℝ) (n : ℕ) : z ^ 2 * pE2 z n = pexp z (n + 2) - 1 - z := by
  induction n with
  | zero => simp [pE2, pexp, Finset.sum_range_succ]
  | succ n ih =>
    simp only [pE2, pexp, Finset.sum_range_succ] at *
    rw [mul_add, ih]
    field_simp
    ring

lemma Ur_val : (281474976710656 : ℝ) = Checker.Ur := rfl

lemma exp_tail {z : ℝ} (hz : |z| ≤ 7 / 16) : |Real.exp z - pexp z 14| * Checker.Ur ≤ 1 := by
  have h := Real.exp_bound (x := z) (by linarith) (n := 14) (by norm_num)
  have hp : |z| ^ 14 ≤ (7 / 16) ^ 14 := pow_le_pow_left₀ (abs_nonneg _) hz 14
  unfold pexp Checker.Ur
  have : |z| ^ 14 * ((14 : ℕ).succ / ((14 : ℕ)! * 14)) * 281474976710656 ≤ 1 := by
    have : (7 / 16 : ℝ) ^ 14 * ((14 : ℕ).succ / ((14 : ℕ)! * 14)) * 281474976710656 ≤ 1 := by
      norm_num [Nat.factorial]
    nlinarith [pow_nonneg (abs_nonneg z) 14]
  nlinarith

lemma E1_tail {z : ℝ} (hz : |z| ≤ 7 / 16) : |E1 z - pE1 z 14| * Checker.Ur ≤ 1 := by
  by_cases h0 : z = 0
  · subst h0; simp [E1, pE1, Finset.sum_range_succ]
  · have h := Real.exp_bound (x := z) (by linarith) (n := 15) (by norm_num)
    have hm := pE1_mul z 14
    have hE : E1 z - pE1 z 14 = (Real.exp z - pexp z 15) / z := by
      simp only [E1, h0, ite_false]; field_simp; linarith
    have hzpos : 0 < |z| := abs_pos.2 h0
    rw [hE, abs_div]
    have hp : |z| ^ 14 ≤ (7 / 16) ^ 14 := pow_le_pow_left₀ (abs_nonneg _) hz 14
    have key : |Real.exp z - pexp z 15| / |z| ≤ |z| ^ 14 * ((15 : ℕ).succ / ((15 : ℕ)! * 15)) := by
      rw [div_le_iff₀ hzpos]; unfold pexp; calc _ ≤ _ := h
        _ = _ := by ring
    have : (7 / 16 : ℝ) ^ 14 * ((15 : ℕ).succ / ((15 : ℕ)! * 15)) * 281474976710656 ≤ 1 := by
      norm_num [Nat.factorial]
    unfold Checker.Ur
    nlinarith [pow_nonneg (abs_nonneg z) 14]

lemma E2_tail {z : ℝ} (hz : |z| ≤ 7 / 16) : |E2 z - pE2 z 14| * Checker.Ur ≤ 1 := by
  by_cases h0 : z = 0
  · subst h0; simp [E2, pE2, Finset.sum_range_succ]
  · have h := Real.exp_bound (x := z) (by linarith) (n := 16) (by norm_num)
    have hm := pE2_mul z 14
    have hz2 : 0 < z ^ 2 := by positivity
    have hE : E2 z - pE2 z 14 = (Real.exp z - pexp z 16) / z ^ 2 := by
      simp only [E2, h0, ite_false]; field_simp; linarith
    have hzpos : 0 < |z| ^ 2 := by positivity
    rw [hE, abs_div, abs_pow]
    have hp : |z| ^ 14 ≤ (7 / 16) ^ 14 := pow_le_pow_left₀ (abs_nonneg _) hz 14
    have key : |Real.exp z - pexp z 16| / |z| ^ 2 ≤ |z| ^ 14 * ((16 : ℕ).succ / ((16 : ℕ)! * 16)) := by
      rw [div_le_iff₀ hzpos]; unfold pexp; calc _ ≤ _ := h
        _ = _ := by ring
    have : (7 / 16 : ℝ) ^ 14 * ((16 : ℕ).succ / ((16 : ℕ)! * 16)) * 281474976710656 ≤ 1 := by
      norm_num [Nat.factorial]
    unfold Checker.Ur
    nlinarith [pow_nonneg (abs_nonneg z) 14]

end
end BDRS.CR43

namespace BDRS.CR43.Checker
open BDRS.CR43
open scoped BigOperators Nat
noncomputable section

lemma mem_ONE : Mem ONE 1 := mem_const (by unfold Ur; norm_num)
lemma mem_HALF : Mem HALF (1 / 2) := mem_const (by unfold Ur; norm_num)
lemma mem_TWO : Mem TWO 2 := mem_const (by unfold Ur; norm_num)
lemma mem_ZERO : Mem ZERO 0 := mem_const (by simp)

/-- The invariant of the Taylor loop after `k` steps. -/
def TayInv (z : ℝ) (k : ℕ) (term e f s : Iv) : Prop :=
  Mem term (z ^ k / k !) ∧ Mem e (pexp z (k + 1)) ∧ Mem f (pE1 z (k + 1)) ∧ Mem s (pE2 z (k + 1))

lemma tay_step {red : Iv} {z : ℝ} (hred : Mem red z) {k : ℕ} {term e f s : Iv}
    (h : TayInv z k term e f s) :
    TayInv z (k + 1) (divInt (mul red term) ((k : ℤ) + 1))
      (add e (divInt (mul red term) ((k : ℤ) + 1)))
      (add f (divInt (divInt (mul red term) ((k : ℤ) + 1)) ((k : ℤ) + 1 + 1)))
      (add s (divInt (divInt (divInt (mul red term) ((k : ℤ) + 1)) ((k : ℤ) + 1 + 1)) ((k : ℤ) + 1 + 2))) := by
  obtain ⟨ht, he, hf, hs⟩ := h
  have hk1 : (0:ℤ) < (k : ℤ) + 1 := by omega
  have hk2 : (0:ℤ) < (k : ℤ) + 1 + 1 := by omega
  have hk3 : (0:ℤ) < (k : ℤ) + 1 + 2 := by omega
  have hT := mem_divInt (mem_mul hred ht) hk1
  have hT2 := mem_divInt hT hk2
  have hT3 := mem_divInt hT2 hk3
  have v1 : z * (z ^ k / k !) / (((k : ℤ) + 1 : ℤ) : ℝ) = z ^ (k + 1) / (k + 1)! := by
    rw [Nat.factorial_succ]; push_cast; field_simp; ring
  have v2 : z ^ (k + 1) / (k + 1)! / (((k : ℤ) + 1 + 1 : ℤ) : ℝ) = z ^ (k + 1) / (k + 1 + 1)! := by
    rw [Nat.factorial_succ (k + 1)]; push_cast; field_simp
  have v3 : z ^ (k + 1) / (k + 1 + 1)! / (((k : ℤ) + 1 + 2 : ℤ) : ℝ) = z ^ (k + 1) / (k + 1 + 2)! := by
    rw [show k + 1 + 2 = (k + 1 + 1) + 1 by ring, Nat.factorial_succ (k + 1 + 1)]; push_cast
    field_simp; ring
  rw [v1] at hT
  rw [v1, v2] at hT2
  rw [v1, v2, v3] at hT3
  refine ⟨hT, ?_, ?_, ?_⟩
  · have := mem_add he hT
    unfold pexp at *; rwa [Finset.sum_range_succ _ (k + 1)]
  · have := mem_add hf hT2
    unfold pE1 at *; rwa [Finset.sum_range_succ _ (k + 1)]
  · have := mem_add hs hT3
    unfold pE2 at *; rwa [Finset.sum_range_succ _ (k + 1)]

lemma tay_loop {red : Iv} {z : ℝ} (hred : Mem red z) :
    ∀ n k term e f s, TayInv z k term e f s →
      Mem (taylorLoop red n ((k : ℤ) + 1) term e f s).1 (pexp z (n + k + 1)) ∧
      Mem (taylorLoop red n ((k : ℤ) + 1) term e f s).2.1 (pE1 z (n + k + 1)) ∧
      Mem (taylorLoop red n ((k : ℤ) + 1) term e f s).2.2 (pE2 z (n + k + 1)) := by
  intro n
  induction n with
  | zero => intro k term e f s h; simpa [taylorLoop] using ⟨h.2.1, h.2.2.1, h.2.2.2⟩
  | succ n ih =>
    intro k term e f s h
    have h' := tay_step hred h
    have := ih (k + 1) _ _ _ _ h'
    simp only [taylorLoop]
    push_cast at this
    rw [show n + 1 + k + 1 = n + (k + 1) + 1 by ring]
    exact this

lemma mem_double {e f s : Iv} {w : ℝ} (he : Mem e (Real.exp w)) (hf : Mem f (E1 w)) (hs : Mem s (E2 w)) :
    Mem (doubleStep (e, f, s)).1 (Real.exp (2 * w)) ∧ Mem (doubleStep (e, f, s)).2.1 (E1 (2 * w)) ∧
      Mem (doubleStep (e, f, s)).2.2 (E2 (2 * w)) := by
  refine ⟨?_, ?_, ?_⟩
  · have := mem_sq he
    rwa [← Real.exp_nat_mul, show ((2:ℕ):ℝ) * w = 2 * w by norm_num] at this
  · rw [E1_double]; exact mem_mul mem_HALF (mem_mul hf (mem_add mem_ONE he))
  · rw [E2_double]
    have h4 := mem_divInt (mem_sq hf) (show (0:ℤ) < 4 by norm_num)
    push_cast at h4
    exact mem_add (mem_mul mem_HALF hs) h4

lemma mem_squareLoop : ∀ n (x : Iv × Iv × Iv) (w : ℝ),
    Mem x.1 (Real.exp w) → Mem x.2.1 (E1 w) → Mem x.2.2 (E2 w) →
    Mem (squareLoop n x).1 (Real.exp (2 ^ n * w)) ∧ Mem (squareLoop n x).2.1 (E1 (2 ^ n * w)) ∧
      Mem (squareLoop n x).2.2 (E2 (2 ^ n * w)) := by
  intro n
  induction n with
  | zero => intro x w h1 h2 h3; simpa [squareLoop] using ⟨h1, h2, h3⟩
  | succ n ih =>
    intro x w h1 h2 h3
    obtain ⟨d1, d2, d3⟩ := mem_double (e := x.1) (f := x.2.1) (s := x.2.2) h1 h2 h3
    have := ih (doubleStep x) (2 * w) d1 d2 d3
    simp only [squareLoop]
    rw [show (2:ℝ) ^ (n + 1) * w = 2 ^ n * (2 * w) by ring]
    exact this

/-- `seriesAt x` encloses `exp`, `E1` and `E2` at `x/U` when `|x| ≤ 7U`. -/
theorem mem_seriesAt {x : ℤ} (hx : |x| ≤ 7 * U) :
    Mem (seriesAt x).1 (Real.exp (x / Ur)) ∧ Mem (seriesAt x).2.1 (E1 (x / Ur)) ∧
      Mem (seriesAt x).2.2 (E2 (x / Ur)) := by
  set z : ℝ := (x : ℝ) / Ur / 16
  have hU := Ur_pos
  have hred : Mem ⟨x / 16, cdiv x 16⟩ z := by
    unfold Mem; simp only [z]
    have e : (x : ℝ) / Ur / 16 * Ur = (x : ℝ) / ((16 : ℤ) : ℝ) := by field_simp; norm_num
    rw [e]
    exact ⟨ediv_le x 16 (by norm_num), le_cdiv x 16 (by norm_num)⟩
  have hz : |z| ≤ 7 / 16 := by
    have hx' : |(x : ℝ)| ≤ 7 * Ur := by rw [← U_cast]; exact_mod_cast hx
    simp only [z]; rw [abs_div, abs_div, abs_of_pos hU, abs_of_pos (by norm_num : (0:ℝ) < 16),
      div_div, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hinit : TayInv z 0 ONE ONE ONE HALF := by
    refine ⟨by simpa using mem_ONE, by simpa [pexp] using mem_ONE, by simpa [pE1] using mem_ONE,
      by simpa [pE2] using mem_HALF⟩
  have hl := tay_loop hred 13 0 ONE ONE ONE HALF hinit
  simp only [Nat.cast_zero, zero_add, add_zero, show 13 + 1 = 14 from rfl] at hl
  have w1 := mem_widen (y := Real.exp z) hl.1 (exp_tail hz)
  have w2 := mem_widen (y := E1 z) hl.2.1 (E1_tail hz)
  have w3 := mem_widen (y := E2 z) hl.2.2 (E2_tail hz)
  have := mem_squareLoop 4 (widen (taylorLoop ⟨x / 16, cdiv x 16⟩ 13 1 ONE ONE ONE HALF).1,
    widen (taylorLoop ⟨x / 16, cdiv x 16⟩ 13 1 ONE ONE ONE HALF).2.1,
    widen (taylorLoop ⟨x / 16, cdiv x 16⟩ 13 1 ONE ONE ONE HALF).2.2) z w1 w2 w3
  have e : (2:ℝ) ^ 4 * z = x / Ur := by simp only [z]; ring
  rw [e] at this
  unfold seriesAt
  exact this

end
end BDRS.CR43.Checker
