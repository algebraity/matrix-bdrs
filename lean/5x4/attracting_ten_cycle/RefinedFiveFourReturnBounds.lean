import RefinedFiveFourReturnData
import FiniteNewtonBounds
import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Normed.Algebra.Spectrum

namespace BDRS.RefinedFiveFour
open scoped BigOperators Matrix.Norms.Operator NNReal ENNReal
noncomputable section

abbrev State := Fin 6
abbrev RealMatrix := Matrix State State ℝ
abbrev IntMatrix := Matrix State State ℤ

def scale : ℤ := (L96 : ℤ)^2
set_option maxHeartbeats 0 in
private theorem step_bound_int : ∀ t i, (∑ j, |stepNum t i j|) ≤ stepCap t * scale := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem prefix_bound_int :
    ∀ t i, (∑ j, |prefixNum t i j|) ≤ prefixCap t * scale^t.val := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem prefix_product_int :
    ∀ (t : Fin 10) i j, prefixNum t.succ i j = ∑ k, stepNum t i k * prefixNum t.castSucc k j := by
  decide +kernel

private lemma scale_pos : 0 < scale := by norm_num [scale, L96]

def scaled (s : ℤ) (a : IntMatrix) : RealMatrix := Matrix.of fun i j => (a i j : ℝ)/s
def approxStep (t : Times) : RealMatrix := scaled scale (Matrix.of (stepNum t))
def approxPrefix (t : Fin 11) : RealMatrix := scaled (scale^t.val) (Matrix.of (prefixNum t))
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

private lemma approxPrefix_norm (t : Fin 11) : ‖approxPrefix t‖ ≤ prefixCap t := by
  simpa [approxPrefix] using scaled_norm_le (a := Matrix.of (prefixNum t))
    (pow_pos scale_pos t.val) (by norm_num : (0 : ℤ) < 1)
    (by positivity : (0 : ℤ) ≤ prefixCap t) (by simpa using prefix_bound_int t)

private lemma scaled_mul (d e : ℤ) (a b : IntMatrix) :
    scaled (d*e) (a*b) = scaled d a * scaled e b := by
  ext i j
  simp only [scaled, Matrix.of_apply, Matrix.mul_apply, Int.cast_sum, Int.cast_mul, Finset.sum_div]
  apply Finset.sum_congr rfl
  intro k _
  rw [div_mul_div_comm]

private lemma approxPrefix_succ (t : Fin 10) :
    approxPrefix t.succ = approxStep t * approxPrefix t.castSucc := by
  unfold approxPrefix approxStep
  change scaled (scale^(t.val+1)) _ = scaled scale _ * scaled (scale^t.val) _
  rw [← scaled_mul, pow_succ', show Matrix.of (prefixNum t.succ) =
      Matrix.of (stepNum t) * Matrix.of (prefixNum t.castSucc) from Matrix.ext (prefix_product_int t)]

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
  | k+1 => m ⟨k%10, by omega⟩ * matrixPrefix m k

private lemma prefix_error_step (t : Fin 10) :
    (1/10^17 : ℝ)*prefixCap t.castSucc+
      (stepCap t+1/10^17)*((prefixError t.castSucc : ℝ)/10^17) ≤
      (prefixError t.succ : ℝ)/10^17 := by
  fin_cases t <;> norm_num [prefixCap, stepCap, prefixError, Fin.castSucc, Fin.succ]

private lemma approxPrefix_zero : approxPrefix 0 = 1 := by
  have h : ∀ i j : State, prefixNum 0 i j = if i = j then 1 else 0 := by decide +kernel
  ext i j
  simp [approxPrefix, scaled, h, Matrix.one_apply]

private lemma prefix_error {m : Times → RealMatrix}
    (hm : ∀ t, ‖m t-approxStep t‖ ≤ 1/10^17) (t : Fin 11) :
    ‖matrixPrefix m t.val-approxPrefix t‖ ≤ (prefixError t : ℝ)/10^17 := by
  induction t using Fin.induction with
  | zero => simp [matrixPrefix, approxPrefix_zero, prefixError]
  | succ k ih =>
    rw [approxPrefix_succ]
    change ‖m ⟨k.val%10, _⟩ * matrixPrefix m k.val -
      approxStep k * approxPrefix k.castSucc‖ ≤ _
    rw [show (⟨k.val%10, by omega⟩ : Times) = k from Fin.ext (Nat.mod_eq_of_lt k.isLt)]
    exact (product_error (hm k) ih (approxStep_norm k) (approxPrefix_norm k.castSucc)).trans
      (prefix_error_step k)


def chart : RealMatrix := scaled chartDen (Matrix.of chartNum)
def invChart : RealMatrix := scaled invChartDen (Matrix.of invChartNum)
def approxConjugate : RealMatrix :=
  scaled (invChartDen * scale^10 * chartDen) (Matrix.of conjugateNum)

private theorem chartDen_pos : 0 < chartDen := by decide +kernel
private theorem invChartDen_pos : 0 < invChartDen := by decide +kernel

set_option maxHeartbeats 0 in
private theorem chart_product_int : ∀ i j : State,
    (∑ k, chartNum i k * invChartNum k j) =
      if i = j then chartDen * invChartDen else 0 := by decide +kernel

set_option maxHeartbeats 0 in
private theorem inv_chart_product_int : ∀ i j : State,
    (∑ k, invChartNum i k * chartNum k j) =
      if i = j then invChartDen * chartDen else 0 := by decide +kernel

private lemma scaled_diagonal {d : ℤ} (hd : 0 < d) :
    scaled d (Matrix.of fun i j => if i = j then d else 0) = 1 := by
  have hd' : (d : ℝ) ≠ 0 := ne_of_gt (by exact_mod_cast hd)
  ext i j
  by_cases hij : i = j <;> simp [scaled, Matrix.one_apply, hij, hd']

theorem chart_inverse : chart * invChart = 1 := by
  rw [chart, invChart, ← scaled_mul]
  rw [show Matrix.of chartNum * Matrix.of invChartNum =
      Matrix.of (fun i j => if i = j then chartDen * invChartDen else 0) from
        Matrix.ext chart_product_int]
  exact scaled_diagonal (mul_pos chartDen_pos invChartDen_pos)

theorem inv_chart_inverse : invChart * chart = 1 := by
  rw [chart, invChart, ← scaled_mul]
  rw [show Matrix.of invChartNum * Matrix.of chartNum =
      Matrix.of (fun i j => if i = j then invChartDen * chartDen else 0) from
        Matrix.ext inv_chart_product_int]
  exact scaled_diagonal (mul_pos invChartDen_pos chartDen_pos)

set_option maxHeartbeats 0 in
private theorem chart_bound_int : ∀ i : State, ∑ j, |chartNum i j| ≤ 5 * chartDen := by
  decide +kernel

set_option maxHeartbeats 0 in
private theorem inv_chart_bound_int : ∀ i : State,
    ∑ j, |invChartNum i j| ≤ 26000000 * invChartDen := by decide +kernel

set_option maxHeartbeats 0 in
private theorem conjugate_bound_int : ∀ i : State,
    10000 * (∑ j, |conjugateNum i j|) ≤ 9701 * (invChartDen * scale^10 * chartDen) := by
  decide +kernel

private theorem chart_norm : ‖chart‖ ≤ 5 := by
  simpa [chart] using scaled_norm_le (a := Matrix.of chartNum)
    chartDen_pos (by norm_num : (0 : ℤ) < 1) (by norm_num : (0 : ℤ) ≤ 5)
    (by simpa using chart_bound_int)

private theorem inv_chart_norm : ‖invChart‖ ≤ 26000000 := by
  simpa [invChart] using scaled_norm_le (a := Matrix.of invChartNum)
    invChartDen_pos (by norm_num : (0 : ℤ) < 1) (by norm_num : (0 : ℤ) ≤ 26000000)
    (by simpa using inv_chart_bound_int)

private theorem conjugate_norm : ‖approxConjugate‖ ≤ 9701/10000 := by
  simpa [approxConjugate] using scaled_norm_le (a := Matrix.of conjugateNum)
    (mul_pos (mul_pos invChartDen_pos (pow_pos scale_pos _)) chartDen_pos)
    (by norm_num : (0 : ℤ) < 10000) (by norm_num : (0 : ℤ) ≤ 9701) conjugate_bound_int

set_option maxHeartbeats 0 in
private theorem conjugate_product_int : ∀ i j : State,
    ((Matrix.of invChartNum * Matrix.of (prefixNum 10)) * Matrix.of chartNum : IntMatrix) i j =
      conjugateNum i j := by decide +kernel

private lemma approx_conjugate_actual :
    invChart * approxPrefix 10 * chart = approxConjugate := by
  rw [invChart, approxPrefix, chart, ← scaled_mul, ← scaled_mul]
  rw [show (Matrix.of invChartNum * Matrix.of (prefixNum 10)) * Matrix.of chartNum =
    Matrix.of conjugateNum from Matrix.ext conjugate_product_int]
  rfl

/-- The exact ten-step derivative is strictly contractive in the rational chart. -/
theorem return_chart_bound {m : Times → RealMatrix}
    (hm : ∀ t, ‖m t - approxStep t‖ ≤ 1/10^17) :
    ‖invChart * matrixPrefix m 10 * chart‖ ≤ 1941/2000 := by
  have h := (prefix_error hm 10).trans (by norm_num [prefixError] :
    (prefixError 10 : ℝ)/10^17 ≤ 259768/10^17)
  have hd : ‖invChart * (matrixPrefix m 10 - approxPrefix 10) * chart‖ ≤
      (26000000 : ℝ)*(259768/10^17)*5 := by
    calc
      _ ≤ ‖invChart * (matrixPrefix m 10 - approxPrefix 10)‖ * ‖chart‖ := norm_mul_le _ _
      _ ≤ (‖invChart‖ * ‖matrixPrefix m 10 - approxPrefix 10‖) * ‖chart‖ :=
        mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _)
      _ ≤ _ := by gcongr <;> first | exact inv_chart_norm | exact h | exact chart_norm
  calc
    ‖invChart * matrixPrefix m 10 * chart‖ =
        ‖invChart * (matrixPrefix m 10 - approxPrefix 10) * chart + approxConjugate‖ := by
      rw [← approx_conjugate_actual, mul_sub, sub_mul, sub_add_cancel]
    _ ≤ ‖invChart * (matrixPrefix m 10 - approxPrefix 10) * chart‖ + ‖approxConjugate‖ :=
      norm_add_le _ _
    _ ≤ _ := (add_le_add hd conjugate_norm).trans (by norm_num)

def complexMatrix : RealMatrix →+* Matrix State State ℂ := Complex.ofRealHom.mapMatrix

theorem spectral_radius_of_chart_bound {a : RealMatrix}
    (ha : ‖invChart * a * chart‖ ≤ 1941/2000) :
    spectralRadius ℂ (complexMatrix a) < (971/1000 : ℝ≥0∞) := by
  let v : (Matrix State State ℂ)ˣ :=
    ⟨complexMatrix invChart, complexMatrix chart,
      by rw [← map_mul, inv_chart_inverse, map_one],
      by rw [← map_mul, chart_inverse, map_one]⟩
  have hs : spectrum ℂ (complexMatrix (invChart * a * chart)) = spectrum ℂ (complexMatrix a) := by
    simp only [map_mul]
    exact spectrum.units_conjugate (u := v)
  have hr : spectralRadius ℂ (complexMatrix (invChart * a * chart)) =
      spectralRadius ℂ (complexMatrix a) := by
    simp only [spectralRadius_eq_of_unital, hs]
  have hb : ‖complexMatrix (invChart * a * chart)‖ ≤ (1941/2000 : ℝ) := by
    have hn (b : RealMatrix) : ‖complexMatrix b‖ = ‖b‖ := by
      simp [Matrix.linfty_opNorm_def, complexMatrix, Complex.nnnorm_real]
    rwa [hn]
  have hc : (‖complexMatrix (invChart * a * chart)‖₊ : ℝ≥0∞) ≤
      ((1941/2000 : ℝ≥0) : ℝ≥0∞) := by exact_mod_cast hb
  rw [← hr]
  have hq : (1941/2000 : ℝ≥0) < 971/1000 := by norm_num
  have hn : (1000 : ℝ≥0) ≠ 0 := by norm_num
  have he : ((971/1000 : ℝ≥0) : ℝ≥0∞) = (971/1000 : ℝ≥0∞) := by
    simp only [ENNReal.coe_div hn, ENNReal.coe_ofNat]
  rw [← he]
  exact ((spectralRadius_le_nnnorm _).trans hc).trans_lt (ENNReal.coe_lt_coe.mpr hq)

#print axioms return_chart_bound
#print axioms spectral_radius_of_chart_bound
end
end BDRS.RefinedFiveFour
