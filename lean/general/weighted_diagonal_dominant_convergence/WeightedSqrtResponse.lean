import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic

namespace BDRS.WeightedDiagonalDominant
noncomputable section
set_option maxHeartbeats 500000

def sqrtResponse (b V x : ℝ) : ℝ :=
  x * Real.sqrt (V + b / (1 + b * x ^ 2))

def sqrtResponseSlope (b V x : ℝ) : ℝ :=
  (V + b / (1 + b * x ^ 2) ^ 2) / Real.sqrt (V + b / (1 + b * x ^ 2))

private lemma base_pos {b : ℝ} (hb : 0 ≤ b) (x : ℝ) : 0 < 1 + b * x ^ 2 := by
  nlinarith [mul_nonneg hb (sq_nonneg x)]

private lemma radicand_pos {b V : ℝ} (hb : 0 ≤ b) (hV : 1 / (1 + b) ≤ V) (x : ℝ) :
    0 < V + b / (1 + b * x ^ 2) := by
  have hS : 0 < 1 + b := by linarith
  have hVp : 0 < V := (one_div_pos.2 hS).trans_le hV
  exact add_pos_of_pos_of_nonneg hVp (div_nonneg hb (base_pos hb x).le)

/-- The literal response has its displayed derivative on ALL of the real line. -/
theorem sqrtResponse_hasDerivAt {b V : ℝ} (hb : 0 ≤ b)
    (hV : 1 / (1 + b) ≤ V) (x : ℝ) :
    HasDerivAt (sqrtResponse b V) (sqrtResponseSlope b V x) x := by
  have hu := base_pos hb x
  have hD := radicand_pos hb hV x
  have hs := Real.sqrt_pos.2 hD
  have hden : HasDerivAt (fun y : ℝ => 1 + b * y ^ 2) (2 * b * x) x := by
    convert (((hasDerivAt_id' x).fun_pow 2).const_mul b).const_add 1 using 1; ring
  have hrad : HasDerivAt (fun y : ℝ => V + b / (1 + b * y ^ 2))
      (-2 * b ^ 2 * x / (1 + b * x ^ 2) ^ 2) x := by
    convert ((hasDerivAt_const x b).div hden (ne_of_gt hu)).const_add V using 1; ring
  have hraw := (hasDerivAt_id' x).mul (hrad.sqrt (ne_of_gt hD))
  have hsquare : (Real.sqrt (V + b / (1 + b * x ^ 2))) ^ 2 * (1 + b * x ^ 2) ^ 2 =
      V * (1 + b * x ^ 2) ^ 2 + b * (1 + b * x ^ 2) := by
    rw [Real.sq_sqrt hD.le]
    field_simp [ne_of_gt hu]
  convert hraw using 1
  · rfl
  · unfold sqrtResponseSlope
    let u : ℝ := 1 + b * x ^ 2
    let r : ℝ := Real.sqrt (V + b / u)
    have hu0 : u ≠ 0 := ne_of_gt hu
    have hr0 : r ≠ 0 := ne_of_gt hs
    change (V + b / u ^ 2) / r =
      1 * r + x * (-2 * b ^ 2 * x / u ^ 2 / (2 * r))
    change r ^ 2 * u ^ 2 = V * u ^ 2 + b * u at hsquare
    have hbu : b * u = b + b ^ 2 * x ^ 2 := by dsimp [u]; ring
    field_simp [hu0, hr0]
    nlinarith [hsquare, hbu]

/-- Exact scalar coercivity from the completed-square endpoint and a quadratic difference. -/
theorem sqrtResponseSlope_lower {b V : ℝ} (hb : 0 ≤ b)
    (hV : 1 / (1 + b) ≤ V) (x : ℝ) :
    1 / (1 + b) ≤ sqrtResponseSlope b V x := by
  let S : ℝ := 1 + b
  let v : ℝ := (1 + b * x ^ 2)⁻¹
  have hS : 0 < S := by dsimp [S]; linarith
  have hS1 : 1 ≤ S := by dsimp [S]; linarith
  have hV0 : 1 / S ≤ V := hV
  have hVp : 0 < V := (one_div_pos.2 hS).trans_le hV0
  have hv : 0 < v := inv_pos.2 (base_pos hb x)
  have hbeta : 0 ≤ b / S := div_nonneg hb hS.le
  have hendpoint : S ^ 2 * (1 / S + b * v ^ 2) ^ 2 - (1 / S + b * v) =
      (b / S) * (2 * (S * v - 1 / 4) ^ 2 + 7 / 8 + (b / S) * (S * v) ^ 4) := by
    dsimp [S]
    field_simp [ne_of_gt hS]
    ring
  have hq0 : 0 ≤ S ^ 2 * (1 / S + b * v ^ 2) ^ 2 - (1 / S + b * v) := by
    rw [hendpoint]
    positivity
  have hdiff :
      (S ^ 2 * (V + b * v ^ 2) ^ 2 - (V + b * v)) -
        (S ^ 2 * (1 / S + b * v ^ 2) ^ 2 - (1 / S + b * v)) =
      (V - 1 / S) * (S ^ 2 * (V + 1 / S + 2 * b * v ^ 2) - 1) := by ring
  have harg : 2 / S ≤ V + 1 / S + 2 * b * v ^ 2 := by
    have hh := mul_nonneg hb (sq_nonneg v)
    rw [show (2 : ℝ) / S = 2 * (1 / S) by ring]
    linarith
  have hmul := mul_le_mul_of_nonneg_left harg (sq_nonneg S)
  have hid : S ^ 2 * (2 / S) = 2 * S := by
    field_simp [ne_of_gt hS]
  have hbracket : 0 ≤ S ^ 2 * (V + 1 / S + 2 * b * v ^ 2) - 1 := by
    nlinarith [hmul, hid]
  have hqdiff : 0 ≤
      (S ^ 2 * (V + b * v ^ 2) ^ 2 - (V + b * v)) -
        (S ^ 2 * (1 / S + b * v ^ 2) ^ 2 - (1 / S + b * v)) := by
    rw [hdiff]
    exact mul_nonneg (sub_nonneg.2 hV0) hbracket
  have hq : 0 ≤ S ^ 2 * (V + b * v ^ 2) ^ 2 - (V + b * v) := by linarith
  have hN : 0 < V + b * v ^ 2 :=
    add_pos_of_pos_of_nonneg hVp (mul_nonneg hb (sq_nonneg v))
  have hD : 0 < V + b * v := add_pos_of_pos_of_nonneg hVp (mul_nonneg hb hv.le)
  have hroot : Real.sqrt (V + b * v) ≤ S * (V + b * v ^ 2) := by
    apply (sq_le_sq₀ (Real.sqrt_nonneg _) (mul_nonneg hS.le hN.le)).1
    rw [Real.sq_sqrt hD.le, mul_pow]
    linarith
  have hfrac : 1 / S ≤ (V + b * v ^ 2) / Real.sqrt (V + b * v) := by
    apply (div_le_div_iff₀ hS (Real.sqrt_pos.2 hD)).2
    simpa only [one_mul, mul_comm] using hroot
  simpa only [sqrtResponseSlope, S, v, div_eq_mul_inv, one_mul, inv_pow] using hfrac

theorem sqrtResponse_strictMono {b V : ℝ} (hb : 0 ≤ b)
    (hV : 1 / (1 + b) ≤ V) : StrictMono (sqrtResponse b V) := by
  have hS : 0 < 1 + b := by linarith
  apply strictMono_of_deriv_pos
  intro x
  rw [(sqrtResponse_hasDerivAt hb hV x).deriv]
  exact (one_div_pos.2 hS).trans_le (sqrtResponseSlope_lower hb hV x)

/-- The all-real squared-gap estimate, later summed with fixed positive weights. -/
theorem sqrtResponse_sq_gap {b V : ℝ} (hb : 0 ≤ b)
    (hV : 1 / (1 + b) ≤ V) (x y : ℝ) :
    (x - y) ^ 2 / (1 + b) ^ 2 ≤ (sqrtResponse b V x - sqrtResponse b V y) ^ 2 := by
  have hS : 0 < 1 + b := by linarith
  have hf : Differentiable ℝ (sqrtResponse b V) :=
    fun u => (sqrtResponse_hasDerivAt hb hV u).differentiableAt
  have hlower (u : ℝ) : 1 / (1 + b) ≤ deriv (sqrtResponse b V) u := by
    rw [(sqrtResponse_hasDerivAt hb hV u).deriv]
    exact sqrtResponseSlope_lower hb hV u
  have hgrowth {u v : ℝ} (huv : u ≤ v) :
      (v - u) / (1 + b) ≤ sqrtResponse b V v - sqrtResponse b V u := by
    simpa only [div_eq_mul_inv, one_mul, mul_comm] using
      mul_sub_le_image_sub_of_le_deriv hf hlower huv
  by_cases hxy : x ≤ y
  · have hg := hgrowth hxy
    have hl : 0 ≤ (y - x) / (1 + b) := div_nonneg (sub_nonneg.2 hxy) hS.le
    have hr : 0 ≤ sqrtResponse b V y - sqrtResponse b V x := hl.trans hg
    have hh := (sq_le_sq₀ hl hr).2 hg
    rw [div_pow] at hh
    calc
      (x - y) ^ 2 / (1 + b) ^ 2 = (y - x) ^ 2 / (1 + b) ^ 2 := by congr 1; ring
      _ ≤ (sqrtResponse b V y - sqrtResponse b V x) ^ 2 := hh
      _ = (sqrtResponse b V x - sqrtResponse b V y) ^ 2 := by ring
  · have hyx : y ≤ x := (lt_of_not_ge hxy).le
    have hg := hgrowth hyx
    have hl : 0 ≤ (x - y) / (1 + b) := div_nonneg (sub_nonneg.2 hyx) hS.le
    have hr : 0 ≤ sqrtResponse b V x - sqrtResponse b V y := hl.trans hg
    have hh := (sq_le_sq₀ hl hr).2 hg
    simpa only [div_pow] using hh

#print axioms sqrtResponse_hasDerivAt
#print axioms sqrtResponseSlope_lower
#print axioms sqrtResponse_strictMono
#print axioms sqrtResponse_sq_gap
end
end BDRS.WeightedDiagonalDominant
