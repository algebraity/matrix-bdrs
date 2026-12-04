import CR43Series
import Mathlib.Analysis.Convex.Deriv

/-!
# Secant defects and the curvature fallback

For a function `h` with `h'' ≤ m` on `[a,b]` and `x ∈ [a,b]`,
`(b-x) h(a) + (x-a) h(b) - (b-a) h(x) ≤ m (x-a)(b-x)(b-a)/2`. Applied to the pieces of the scalar
function in the variable `T`, with `E1(T) = ∫₀¹ e^{sT} ds`, this proves the curvature bound used by
the checker when the direct interval evaluation is not conclusive.
-/

namespace BDRS.CR43
open intervalIntegral MeasureTheory Set
noncomputable section

lemma secant_identity (a b x : ℝ) :
    (b - x) * a ^ 2 + (x - a) * b ^ 2 - (b - a) * x ^ 2 = (b - a) * (x - a) * (b - x) := by ring

lemma secant_upper {h h' h'' : ℝ → ℝ} (hd : ∀ t, HasDerivAt h (h' t) t)
    (hd2 : ∀ t, HasDerivAt h' (h'' t) t) {a b x m : ℝ} (hax : a ≤ x) (hxb : x ≤ b)
    (hm : ∀ t, a ≤ t → t ≤ b → h'' t ≤ m) :
    (b - x) * h a + (x - a) * h b - (b - a) * h x ≤ m * ((x - a) * (b - x) * (b - a)) / 2 := by
  rcases eq_or_lt_of_le (hax.trans hxb) with hab | hab
  · have hx1 : x = a := by linarith
    have hb1 : b = a := hab.symm
    rw [hx1, hb1]; simp
  set ψ : ℝ → ℝ := fun t => h t - m * t ^ 2 / 2
  have hconc : ConcaveOn ℝ (Icc a b) ψ := by
    apply concaveOn_of_hasDerivWithinAt2_nonpos (convex_Icc a b) (f' := fun t => h' t - m * t)
      (f'' := fun t => h'' t - m)
    · exact fun t _ => ((hd t).continuousAt.sub (by fun_prop)).continuousWithinAt
    · intro t _
      have := (hd t).sub (((hasDerivAt_pow 2 t).const_mul m).div_const 2)
      exact (this.congr_deriv (by push_cast; ring)).hasDerivWithinAt
    · intro t _
      exact ((hd2 t).sub ((hasDerivAt_id' t).const_mul m) |>.congr_deriv (by ring)).hasDerivWithinAt
    · intro t ht
      rw [interior_Icc] at ht
      have := hm t ht.1.le ht.2.le
      linarith
  have hba : 0 < b - a := by linarith
  have hlam : 0 ≤ (b - x) / (b - a) := div_nonneg (by linarith) hba.le
  have hmu : 0 ≤ (x - a) / (b - a) := div_nonneg (by linarith) hba.le
  have hsum : (b - x) / (b - a) + (x - a) / (b - a) = 1 := by field_simp; ring
  have h := hconc.2 (left_mem_Icc.2 hab.le) (right_mem_Icc.2 hab.le) hlam hmu hsum
  have hpt : ((b - x) / (b - a)) • a + ((x - a) / (b - a)) • b = x := by
    simp only [smul_eq_mul]; field_simp; ring
  rw [hpt] at h
  simp only [smul_eq_mul] at h
  have h2 : (b - x) * ψ a + (x - a) * ψ b ≤ (b - a) * ψ x := by
    have h3 := mul_le_mul_of_nonneg_left h hba.le
    have e : (b - a) * ((b - x) / (b - a) * ψ a + (x - a) / (b - a) * ψ b) =
        (b - x) * ψ a + (x - a) * ψ b := by field_simp
    linarith
  simp only [ψ] at h2
  have := secant_identity a b x
  nlinarith

lemma secant_lower {h h' h'' : ℝ → ℝ} (hd : ∀ t, HasDerivAt h (h' t) t)
    (hd2 : ∀ t, HasDerivAt h' (h'' t) t) {a b x : ℝ} (hax : a ≤ x) (hxb : x ≤ b)
    (hm : ∀ t, a ≤ t → t ≤ b → 0 ≤ h'' t) :
    0 ≤ (b - x) * h a + (x - a) * h b - (b - a) * h x := by
  have := secant_upper (h := fun t => -h t) (h' := fun t => -h' t) (h'' := fun t => -h'' t)
    (fun t => (hd t).neg) (fun t => (hd2 t).neg) hax hxb (m := 0) (fun t h1 h2 => by
      linarith [hm t h1 h2])
  linarith

/-! ## Elementary pieces -/

lemma exp_scaled_defect (s : ℝ) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) {a b x : ℝ} (hax : a ≤ x) (hxb : x ≤ b) :
    0 ≤ (b - x) * Real.exp (s * a) + (x - a) * Real.exp (s * b) - (b - a) * Real.exp (s * x) ∧
      (b - x) * Real.exp (s * a) + (x - a) * Real.exp (s * b) - (b - a) * Real.exp (s * x) ≤
        s ^ 2 * max 1 (Real.exp b) * ((x - a) * (b - x) * (b - a)) / 2 := by
  have hd : ∀ t, HasDerivAt (fun t => Real.exp (s * t)) (s * Real.exp (s * t)) t := by
    intro t
    have := ((hasDerivAt_id' t).const_mul s).exp
    exact this.congr_deriv (by ring)
  have hd2 : ∀ t, HasDerivAt (fun t => s * Real.exp (s * t)) (s ^ 2 * Real.exp (s * t)) t := by
    intro t; exact ((hd t).const_mul s).congr_deriv (by ring)
  refine ⟨secant_lower hd hd2 hax hxb fun t _ _ => by positivity,
    secant_upper hd hd2 hax hxb fun t _ htb => ?_⟩
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg s)
  rcases le_total 0 t with ht | ht
  · exact (Real.exp_le_exp.2 (by nlinarith)).trans (le_max_right _ _)
  · exact (Real.exp_le_one_iff.2 (by nlinarith)).trans (le_max_left _ _)

lemma E1_defect {a b x : ℝ} (hax : a ≤ x) (hxb : x ≤ b) :
    0 ≤ (b - x) * E1 a + (x - a) * E1 b - (b - a) * E1 x ∧
      (b - x) * E1 a + (x - a) * E1 b - (b - a) * E1 x ≤
        max 1 (Real.exp b) / 3 * ((x - a) * (b - x) * (b - a)) / 2 := by
  have hint : (b - x) * E1 a + (x - a) * E1 b - (b - a) * E1 x =
      ∫ s in (0:ℝ)..1, ((b - x) * Real.exp (s * a) + (x - a) * Real.exp (s * b) -
        (b - a) * Real.exp (s * x)) := by
    rw [E1_integral, E1_integral, E1_integral]
    rw [intervalIntegral.integral_sub (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop),
      intervalIntegral.integral_add (by apply Continuous.intervalIntegrable; fun_prop)
      (by apply Continuous.intervalIntegrable; fun_prop),
      intervalIntegral.integral_const_mul, intervalIntegral.integral_const_mul,
      intervalIntegral.integral_const_mul]
  rw [hint]
  constructor
  · apply intervalIntegral.integral_nonneg (by norm_num)
    intro s hs; exact (exp_scaled_defect s hs.1 hs.2 hax hxb).1
  · have hs2 : ∫ s in (0:ℝ)..1, s ^ 2 * max 1 (Real.exp b) * ((x - a) * (b - x) * (b - a)) / 2 =
        max 1 (Real.exp b) / 3 * ((x - a) * (b - x) * (b - a)) / 2 := by
      have : (fun s : ℝ => s ^ 2 * max 1 (Real.exp b) * ((x - a) * (b - x) * (b - a)) / 2) =
          fun s => (max 1 (Real.exp b) * ((x - a) * (b - x) * (b - a)) / 2) * s ^ 2 := by
        funext s; ring
      rw [this, intervalIntegral.integral_const_mul, integral_pow]; ring
    rw [← hs2]
    apply intervalIntegral.integral_mono_on (by norm_num)
    · apply Continuous.intervalIntegrable; fun_prop
    · apply Continuous.intervalIntegrable; fun_prop
    · intro s hs; exact (exp_scaled_defect s hs.1 hs.2 hax hxb).2

lemma texp_mono {t b : ℝ} (ht : -3 ≤ t) (htb : t ≤ b) :
    Real.exp t * (2 + t) ≤ Real.exp b * (2 + b) := by
  have hmono : MonotoneOn (fun t => Real.exp t * (2 + t)) (Ici (-3)) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici _)
    · exact (by fun_prop : Continuous fun t : ℝ => Real.exp t * (2 + t)).continuousOn
    · exact (by fun_prop : Differentiable ℝ fun t : ℝ => Real.exp t * (2 + t)).differentiableOn
    · intro u hu
      rw [interior_Ici] at hu
      have hd : HasDerivAt (fun t => Real.exp t * (2 + t)) (Real.exp u * (2 + u) + Real.exp u * 1) u :=
        (Real.hasDerivAt_exp u).mul ((hasDerivAt_id' u).const_add 2)
      rw [hd.deriv]
      have := Real.exp_pos u
      have : -3 < u := hu
      nlinarith
  exact hmono ht (le_trans ht htb) htb

/-- The curvature fallback for the scalar function in `T`. -/
theorem fallback_real {first rem diff dshift a b x M3 : ℝ} (hrem : 0 ≤ rem) (hds : 0 ≤ dshift)
    (hM3 : ∀ t, a ≤ t → t ≤ b → Real.exp t * (2 + t) ≤ M3) (hax : a ≤ x) (hxb : x ≤ b) :
    let g : ℝ → ℝ := fun T => first - Real.exp T * rem - diff * (E1 T * (1 + xi * T)) +
      dshift * (T ^ 2 * E1 T)
    (b - x) * g a + (x - a) * g b - (b - a) * g x ≤
      (max 0 (-diff) * (max 1 (Real.exp b) / 3 + xi * Real.exp b) +
        dshift * M3) * ((x - a) * (b - x) * (b - a)) / 2 := by
  intro g
  have hxi : 0 < xi := by unfold xi; norm_num
  set P := (x - a) * (b - x) * (b - a)
  have hP : 0 ≤ P := mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
  have hg : ∀ T, g T = first - Real.exp T * rem - diff * E1 T - diff * xi * (Real.exp T - 1) +
      dshift * (T * Real.exp T - T) := by
    intro T
    simp only [g]
    have := E1_mul T
    have e : T ^ 2 * E1 T = T * (Real.exp T - 1) := by rw [← this]; ring
    rw [e]
    have e2 : E1 T * (1 + xi * T) = E1 T + xi * (Real.exp T - 1) := by rw [← this]; ring
    rw [e2]; ring
  -- Defects of the pieces.
  have hdexp : ∀ t, HasDerivAt Real.exp (Real.exp t) t := Real.hasDerivAt_exp
  have dexp := secant_upper hdexp hdexp hax hxb (m := Real.exp b)
    (fun t _ htb => Real.exp_le_exp.2 htb)
  have dexp0 := secant_lower hdexp hdexp hax hxb (fun t _ _ => (Real.exp_pos t).le)
  obtain ⟨dE0, dE1⟩ := E1_defect hax hxb
  have hdt : ∀ t, HasDerivAt (fun t => t * Real.exp t - t) ((1 + t) * Real.exp t - 1) t := by
    intro t
    exact (((hasDerivAt_id' t).mul (Real.hasDerivAt_exp t)).sub (hasDerivAt_id' t)).congr_deriv
      (by ring)
  have hdt2 : ∀ t, HasDerivAt (fun t => (1 + t) * Real.exp t - 1) (Real.exp t * (2 + t)) t := by
    intro t
    exact ((((hasDerivAt_id' t).const_add 1).mul (Real.hasDerivAt_exp t)).sub_const 1).congr_deriv
      (by ring)
  have dT := secant_upper hdt hdt2 hax hxb (m := M3) hM3
  -- Assemble.
  have hdef : (b - x) * g a + (x - a) * g b - (b - a) * g x =
      -rem * ((b - x) * Real.exp a + (x - a) * Real.exp b - (b - a) * Real.exp x) -
      diff * ((b - x) * E1 a + (x - a) * E1 b - (b - a) * E1 x) -
      diff * xi * ((b - x) * Real.exp a + (x - a) * Real.exp b - (b - a) * Real.exp x) +
      dshift * ((b - x) * (a * Real.exp a - a) + (x - a) * (b * Real.exp b - b) -
        (b - a) * (x * Real.exp x - x)) := by
    rw [hg, hg, hg]; ring
  rw [hdef]
  have t1 : -rem * ((b - x) * Real.exp a + (x - a) * Real.exp b - (b - a) * Real.exp x) ≤ 0 := by
    nlinarith
  have t23 : -diff * ((b - x) * E1 a + (x - a) * E1 b - (b - a) * E1 x) -
      diff * xi * ((b - x) * Real.exp a + (x - a) * Real.exp b - (b - a) * Real.exp x) ≤
      max 0 (-diff) * (max 1 (Real.exp b) / 3 + xi * Real.exp b) * P / 2 := by
    rcases le_total 0 diff with hd | hd
    · rw [max_eq_left (by linarith)]
      have := mul_nonneg hd dE0
      have := mul_nonneg (mul_nonneg hd hxi.le) dexp0
      nlinarith
    · rw [max_eq_right (by linarith)]
      have h1 := mul_le_mul_of_nonneg_left dE1 (neg_nonneg.2 hd)
      have h2 := mul_le_mul_of_nonneg_left dexp (mul_nonneg (neg_nonneg.2 hd) hxi.le)
      nlinarith
  have t4 := mul_le_mul_of_nonneg_left dT hds
  nlinarith

end
end BDRS.CR43
