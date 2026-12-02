import AttractingFiveFourReturnData
import FiniteNewtonBounds
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Normed.Algebra.Spectrum

namespace BDRS.AttractingFiveFour
open scoped BigOperators Matrix.Norms.Operator NNReal ENNReal
noncomputable section

abbrev State := Fin 6
abbrev RealMatrix := Matrix State State ℝ
abbrev IntMatrix := Matrix State State ℤ

def scale : ℤ := (L64 : ℤ)^2
def stepCap : Times → ℕ := ![6, 3, 3, 3, 5, 2]
def prefixCap : Fin 7 → ℕ := ![1, 6, 11, 16, 20, 20, 10]
def powerCap : Fin 4 → ℕ := ![100000, 72400, 56200, 7562]

set_option maxHeartbeats 0 in
private theorem step_bound_int : ∀ t i, (∑ j, |stepNum t i j|) ≤ stepCap t * scale := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem prefix_bound_int :
    ∀ t i, (∑ j, |prefixNum t i j|) ≤ prefixCap t * scale^t.val := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem power_bound_int :
    ∀ t i, 10000*(∑ j, |powerNum t i j|) ≤ powerCap t * scale^(6*2^t.val) := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem prefix_product_int :
    ∀ (t : Fin 6) i j, prefixNum t.succ i j = ∑ k, stepNum t i k * prefixNum t.castSucc k j := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem power_product_int :
    ∀ (t : Fin 3) i j, powerNum t.succ i j = ∑ k, powerNum t.castSucc i k * powerNum t.castSucc k j := by
  decide +kernel

private lemma scale_pos : 0 < scale := by norm_num [scale, L64]

def scaled (s : ℤ) (a : IntMatrix) : RealMatrix := Matrix.of fun i j => (a i j : ℝ)/s
def approxStep (t : Times) : RealMatrix := scaled scale (Matrix.of (stepNum t))
def approxPrefix (t : Fin 7) : RealMatrix := scaled (scale^t.val) (Matrix.of (prefixNum t))
def approxPower (t : Fin 4) : RealMatrix := scaled (scale^(6*2^t.val)) (Matrix.of (powerNum t))

private lemma row_norm_le {a : RealMatrix} {n : ℝ} (hn : 0 ≤ n)
    (h : ∀ i, ∑ j, |a i j| ≤ n) : ‖a‖ ≤ n := by
  rw [Matrix.linfty_opNorm_eq_opNorm]
  exact ContinuousLinearMap.opNorm_le_bound _ hn (BDRS.FiniteNewton.matVec_norm_bound hn h)

lemma scaled_norm_le {a : IntMatrix} {s m n : ℤ}
    (hs : 0 < s) (hn : 0 < n) (hm : 0 ≤ m)
    (h : ∀ i, n*(∑ j, |a i j|) ≤ m*s) : ‖scaled s a‖ ≤ (m : ℝ)/n := by
  have hs' : (0 : ℝ) < s := by exact_mod_cast hs
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  apply row_norm_le (div_nonneg (by exact_mod_cast hm) hn'.le)
  intro i
  simp only [scaled, Matrix.of_apply, abs_div, abs_of_pos hs']
  rw [← Finset.sum_div]
  apply (div_le_div_iff₀ hs' hn').2
  have hi : (n : ℝ)*(∑ j, |(a i j : ℝ)|) ≤ (m : ℝ)*s := by exact_mod_cast h i
  simpa only [mul_comm] using hi

lemma approxStep_norm (t : Times) : ‖approxStep t‖ ≤ stepCap t := by
  simpa [approxStep] using scaled_norm_le (a := Matrix.of (stepNum t))
    scale_pos (by norm_num : (0 : ℤ) < 1)
    (by positivity : (0 : ℤ) ≤ stepCap t) (by simpa using step_bound_int t)

private lemma approxPrefix_norm (t : Fin 7) : ‖approxPrefix t‖ ≤ prefixCap t := by
  simpa [approxPrefix] using scaled_norm_le (a := Matrix.of (prefixNum t))
    (pow_pos scale_pos t.val) (by norm_num : (0 : ℤ) < 1)
    (by positivity : (0 : ℤ) ≤ prefixCap t) (by simpa using prefix_bound_int t)

private lemma approxPower_norm (t : Fin 4) : ‖approxPower t‖ ≤ (powerCap t : ℝ)/10000 := by
  simpa [approxPower] using scaled_norm_le (a := Matrix.of (powerNum t))
    (pow_pos scale_pos (6*2^t.val)) (by norm_num : (0 : ℤ) < 10000)
    (by positivity : (0 : ℤ) ≤ powerCap t) (power_bound_int t)

private lemma scaled_mul (d e : ℤ) (a b : IntMatrix) :
    scaled (d*e) (a*b) = scaled d a * scaled e b := by
  ext i j
  simp only [scaled, Matrix.of_apply, Matrix.mul_apply, Int.cast_sum, Int.cast_mul, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k _
  rw [div_mul_div_comm]

private lemma approxPrefix_succ (t : Fin 6) :
    approxPrefix t.succ = approxStep t * approxPrefix t.castSucc := by
  unfold approxPrefix approxStep
  change scaled (scale^(t.val+1)) _ = scaled scale _ * scaled (scale^t.val) _
  rw [← scaled_mul, pow_succ', show Matrix.of (prefixNum t.succ) =
      Matrix.of (stepNum t) * Matrix.of (prefixNum t.castSucc) from Matrix.ext (prefix_product_int t)]

private lemma approxPower_succ (t : Fin 3) :
    approxPower t.succ = approxPower t.castSucc * approxPower t.castSucc := by
  unfold approxPower
  change scaled (scale^(6*2^(t.val+1))) _ = scaled (scale^(6*2^t.val)) _ * scaled (scale^(6*2^t.val)) _
  rw [← scaled_mul, ← pow_add, show 6*2^(t.val+1) = 6*2^t.val+6*2^t.val by rw [pow_succ]; ring,
    show Matrix.of (powerNum t.succ) = Matrix.of (powerNum t.castSucc) * Matrix.of (powerNum t.castSucc)
      from Matrix.ext (power_product_int t)]

lemma product_error {a b a' b' : RealMatrix} {da db na nb : ℝ}
    (ha : ‖a-a'‖ ≤ da) (hb : ‖b-b'‖ ≤ db) (hna : ‖a'‖ ≤ na) (hnb : ‖b'‖ ≤ nb) :
    ‖a*b-a'*b'‖ ≤ da*nb+(na+da)*db := by
  have han : ‖a‖ ≤ na+da := by
    calc
      ‖a‖ = ‖a'+(a-a')‖ := by rw [add_sub_cancel]
      _ ≤ ‖a'‖+‖a-a'‖ := norm_add_le _ _
      _ ≤ na+da := add_le_add hna ha
  have hid : a*b-a'*b' = (a-a')*b'+a*(b-b') := by noncomm_ring
  calc
    ‖a*b-a'*b'‖ ≤ ‖(a-a')*b'‖+‖a*(b-b')‖ := by rw [hid]; apply norm_add_le
    _ ≤ ‖a-a'‖*‖b'‖+‖a‖*‖b-b'‖ :=
      add_le_add (norm_mul_le _ _) (norm_mul_le _ _)
    _ ≤ da*nb+(na+da)*db := add_le_add
      (mul_le_mul ha hnb (norm_nonneg _) ((norm_nonneg _).trans ha))
      (mul_le_mul han hb (norm_nonneg _) ((norm_nonneg _).trans han))

def matrixPrefix (m : Times → RealMatrix) : ℕ → RealMatrix
  | 0 => 1
  | k+1 => m ⟨k%6, by omega⟩ * matrixPrefix m k

private def prefixError : Fin 7 → ℕ := ![0, 1, 10, 50, 200, 1100, 2300]

private lemma prefix_error_step (t : Fin 6) :
    (1/10^11 : ℝ)*prefixCap t.castSucc+
      (stepCap t+1/10^11)*((prefixError t.castSucc : ℝ)/10^11) ≤
      (prefixError t.succ : ℝ)/10^11 := by
  fin_cases t <;> norm_num [prefixCap, stepCap, prefixError, Fin.castSucc, Fin.succ]

private lemma approxPrefix_zero : approxPrefix 0 = 1 := by
  have h : ∀ i j : State, prefixNum 0 i j = if i = j then 1 else 0 := by decide +kernel
  ext i j
  simp [approxPrefix, scaled, h, Matrix.one_apply]

private lemma prefix_error {m : Times → RealMatrix}
    (hm : ∀ t, ‖m t-approxStep t‖ ≤ 1/10^11) (t : Fin 7) :
    ‖matrixPrefix m t.val-approxPrefix t‖ ≤ (prefixError t : ℝ)/10^11 := by
  induction t using Fin.induction with
  | zero => simp [matrixPrefix, approxPrefix_zero, prefixError]
  | succ k ih =>
    rw [approxPrefix_succ]
    change ‖m ⟨k.val%6, _⟩ * matrixPrefix m k.val -
      approxStep k * approxPrefix k.castSucc‖ ≤ _
    rw [show (⟨k.val%6, by omega⟩ : Times) = k from Fin.ext (Nat.mod_eq_of_lt k.isLt)]
    exact (product_error (hm k) ih (approxStep_norm k) (approxPrefix_norm k.castSucc)).trans
      (prefix_error_step k)

/-- Perturbing each step by at most 10⁻¹¹ in row norm preserves a strict
eighth-power bound for the six-step return. -/
theorem return_power_bound {m : Times → RealMatrix}
    (hm : ∀ t, ‖m t-approxStep t‖ ≤ 1/10^11) :
    ‖(matrixPrefix m 6)^8‖ ≤ 7563/10000 := by
  let a := matrixPrefix m 6
  have h0 : approxPower 0 = approxPrefix 6 := rfl
  have h1 : approxPower 1 = approxPower 0 * approxPower 0 := approxPower_succ 0
  have h2 : approxPower 2 = approxPower 1 * approxPower 1 := approxPower_succ 1
  have h3 : approxPower 3 = approxPower 2 * approxPower 2 := approxPower_succ 2
  have e0 : ‖a-approxPower 0‖ ≤ 23/10^9 := by
    rw [h0]
    exact (prefix_error hm 6).trans (by norm_num [prefixError])
  have e1 : ‖a^2-approxPower 1‖ ≤ 5/10^7 := by
    rw [h1, pow_two]
    refine (product_error e0 e0 (approxPower_norm 0) (approxPower_norm 0)).trans ?_
    norm_num [powerCap]
  have e2 : ‖(a^2)^2-approxPower 2‖ ≤ 8/10^6 := by
    rw [h2, pow_two (a^2)]
    refine (product_error e1 e1 (approxPower_norm 1) (approxPower_norm 1)).trans ?_
    norm_num [powerCap]
  have e3 : ‖((a^2)^2)^2-approxPower 3‖ ≤ 1/10000 := by
    rw [h3, pow_two ((a^2)^2)]
    refine (product_error e2 e2 (approxPower_norm 2) (approxPower_norm 2)).trans ?_
    norm_num [powerCap]
  rw [← show ((a^2)^2)^2 = a^8 by simp [← pow_mul]]
  calc
    ‖((a^2)^2)^2‖ = ‖(((a^2)^2)^2-approxPower 3)+approxPower 3‖ := by rw [sub_add_cancel]
    _ ≤ ‖((a^2)^2)^2-approxPower 3‖ + ‖approxPower 3‖ := norm_add_le _ _
    _ ≤ 7563/10000 := (add_le_add e3 (approxPower_norm 3)).trans (by norm_num [powerCap])

def complexMatrix : RealMatrix →+* Matrix State State ℂ := Complex.ofRealHom.mapMatrix

theorem spectral_radius_of_power_bound {a : RealMatrix} (ha : ‖a^8‖ ≤ 7563/10000) :
    spectralRadius ℂ (complexMatrix a) < (483/500 : ℝ≥0∞) := by
  have hnorm (b : RealMatrix) : ‖complexMatrix b‖ = ‖b‖ := by
    simp [Matrix.linfty_opNorm_def, complexMatrix, Complex.nnnorm_real]
  have hb : ‖(complexMatrix a)^8‖ ≤ 7563/10000 := by
    rw [← map_pow, hnorm]
    exact ha
  have hc : (‖(complexMatrix a)^8‖₊ : ℝ≥0∞) ≤ ((7563/10000 : ℝ≥0) : ℝ≥0∞) := by
    exact_mod_cast hb
  have hd : ((7563/10000 : ℝ≥0) : ℝ≥0∞) < (483/500 : ℝ≥0∞)^8 := by
    have hq : (7563/10000 : ℝ≥0) < (483/500)^8 := by norm_num
    have hn : (500 : ℝ≥0) ≠ 0 := by norm_num
    have hpow : ((((483/500 : ℝ≥0)^8 : ℝ≥0) : ℝ≥0∞)) = (483/500 : ℝ≥0∞)^8 := by
      simp only [ENNReal.coe_pow, ENNReal.coe_div hn, ENNReal.coe_ofNat]
    rw [← hpow]
    exact ENNReal.coe_lt_coe.mpr hq
  have h := (spectrum.spectralRadius_pow_le (𝕜 := ℂ) (complexMatrix a) 8 (by decide)).trans
    ((spectralRadius_le_nnnorm (complexMatrix a ^ 8)).trans hc)
  by_contra! he
  exact (h.trans_lt hd).not_ge (pow_le_pow_left' he 8)

#print axioms return_power_bound
#print axioms spectral_radius_of_power_bound
end
end BDRS.AttractingFiveFour
