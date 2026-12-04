import LogPath
import Oscillation
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Birkhoff contraction for the logarithmic Sinkhorn map

The finite-distance bound `tanh(d_out/4) ≤ τ tanh(d_in/4)` for a positive matrix with cross-ratios
at most `G`, where `τ = (√G-1)/(√G+1)`, proved by the elementary two-mean argument, and its
two-stage consequence for `logMap` with coefficient `κ = τ(43)^2`. Also the total-variation bound
behind the infinitesimal contraction.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section

/-- The Birkhoff coefficient of a cross-ratio bound `G`. -/
def tauOf (G : ℝ) : ℝ := (Real.sqrt G - 1) / (Real.sqrt G + 1)

/-- The contraction coefficient of the full log Sinkhorn map for cross-ratio 43. -/
def kappa : ℝ := tauOf 43 ^ 2

/-- `tanh (u/4)` written with exponentials. -/
def theta (u : ℝ) : ℝ := (Real.exp (u / 2) - 1) / (Real.exp (u / 2) + 1)

lemma tauOf_nonneg {G : ℝ} (hG : 1 ≤ G) : 0 ≤ tauOf G := by
  have h1 : 1 ≤ Real.sqrt G := by rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hG
  unfold tauOf
  exact div_nonneg (by linarith) (by linarith)

lemma tauOf_lt_one (G : ℝ) : tauOf G < 1 := by
  have h0 := Real.sqrt_nonneg G
  unfold tauOf
  rw [div_lt_one (by linarith)]
  linarith

lemma tauOf_mono {G H : ℝ} (hG : 0 ≤ G) (hGH : G ≤ H) : tauOf G ≤ tauOf H := by
  have h1 := Real.sqrt_le_sqrt hGH
  have h0 := Real.sqrt_nonneg G
  unfold tauOf
  rw [div_le_div_iff₀ (by linarith) (by linarith [Real.sqrt_nonneg H])]
  nlinarith

lemma theta_eq (u : ℝ) : theta u = 1 - 2 / (Real.exp (u / 2) + 1) := by
  have h := Real.exp_pos (u / 2)
  unfold theta
  field_simp
  ring

lemma theta_mono {u v : ℝ} (h : u ≤ v) : theta u ≤ theta v := by
  rw [theta_eq, theta_eq]
  have hu := Real.exp_pos (u / 2)
  have hv := Real.exp_le_exp.2 (show u / 2 ≤ v / 2 by linarith)
  have : 2 / (Real.exp (v / 2) + 1) ≤ 2 / (Real.exp (u / 2) + 1) :=
    div_le_div_of_nonneg_left (by norm_num) (by linarith) (by linarith)
  linarith

lemma theta_nonneg {u : ℝ} (h : 0 ≤ u) : 0 ≤ theta u := by
  have := theta_mono h
  simpa [theta] using this

lemma exp_half_log {R : ℝ} (hR : 0 < R) : Real.exp (Real.log R / 2) = Real.sqrt R := by
  have h : Real.exp (Real.log R / 2) ^ 2 = R := by
    rw [sq, ← Real.exp_add, show Real.log R / 2 + Real.log R / 2 = Real.log R by ring,
      Real.exp_log hR]
  calc Real.exp (Real.log R / 2) = Real.sqrt (Real.exp (Real.log R / 2) ^ 2) :=
        (Real.sqrt_sq (Real.exp_pos _).le).symm
    _ = Real.sqrt R := by rw [h]

lemma theta_log {R : ℝ} (hR : 0 < R) : theta (Real.log R) = (Real.sqrt R - 1) / (Real.sqrt R + 1) := by
  unfold theta
  rw [exp_half_log hR]

/-! ## The two-mean inequality -/

lemma two_var_case {s t m n : ℝ} (hs : 1 ≤ s) (ht : 1 ≤ t) (hm1 : 1 ≤ m) (hn1 : 1 ≤ n)
    (h : (s ^ 2 - 1) * (n - 1) ≤ (t ^ 2 - 1) * (m - 1)) :
    (s + t) ^ 2 * (m + s ^ 2 * n - s ^ 2) ≤ (1 + s * t) ^ 2 * (m * n) := by
  set μ := m - 1 with hμ
  set ν := n - 1 with hν
  have hμ0 : 0 ≤ μ := by linarith
  have hν0 : 0 ≤ ν := by linarith
  have hm : m = 1 + μ := by linarith
  have hn : n = 1 + ν := by linarith
  rw [hm, hn]
  have hP0 : 0 ≤ (1 + μ) * (s ^ 2 - 1) * (t ^ 2 - 1) := by
    have : 0 ≤ s ^ 2 - 1 := by nlinarith
    have : 0 ≤ t ^ 2 - 1 := by nlinarith
    positivity
  rcases eq_or_lt_of_le hs with hs1 | hs1
  · subst hs1
    have : (1 + 1 * t) ^ 2 * ((1 + μ) * (1 + ν)) - (1 + t) ^ 2 * (1 + μ + 1 ^ 2 * (1 + ν) - 1 ^ 2)
        = (1 + t) ^ 2 * (μ * ν) := by ring
    nlinarith [mul_nonneg (sq_nonneg (1 + t)) (mul_nonneg hμ0 hν0)]
  rcases eq_or_lt_of_le hν0 with hν1 | hν1
  · rw [← hν1]
    have : (1 + s * t) ^ 2 * ((1 + μ) * (1 + 0)) - (s + t) ^ 2 * (1 + μ + s ^ 2 * (1 + 0) - s ^ 2)
        = (1 + μ) * (s ^ 2 - 1) * (t ^ 2 - 1) := by ring
    linarith
  have hs2 : 0 < s ^ 2 - 1 := by nlinarith
  have h' : (s ^ 2 - 1) * ν ≤ (t ^ 2 - 1) * μ := by simp only [hμ, hν]; exact h
  have hpos : 0 < (t ^ 2 - 1) * μ := by
    have := mul_pos hs2 hν1
    linarith
  have key : (t ^ 2 - 1) * μ *
      ((1 + s * t) ^ 2 * ((1 + μ) * (1 + ν)) - (s + t) ^ 2 * (1 + μ + s ^ 2 * (1 + ν) - s ^ 2)) =
      ((t ^ 2 - 1) * μ - (s ^ 2 - 1) * ν) * ((1 + μ) * (s ^ 2 - 1) * (t ^ 2 - 1)) +
        ν * ((t ^ 2 - 1) * ((s ^ 2 - 1) - (1 + s * t) * μ) ^ 2) := by ring
  have h1 : 0 ≤ (t ^ 2 - 1) * μ - (s ^ 2 - 1) * ν := by linarith
  have ht2 : 0 ≤ t ^ 2 - 1 := by nlinarith
  have hrhs : 0 ≤ ((t ^ 2 - 1) * μ - (s ^ 2 - 1) * ν) * ((1 + μ) * (s ^ 2 - 1) * (t ^ 2 - 1)) +
      ν * ((t ^ 2 - 1) * ((s ^ 2 - 1) - (1 + s * t) * μ) ^ 2) := by
    have := mul_nonneg h1 hP0
    have := mul_nonneg hν0 (mul_nonneg ht2 (sq_nonneg ((s ^ 2 - 1) - (1 + s * t) * μ)))
    linarith
  rw [← key] at hrhs
  have := (mul_nonneg_iff_of_pos_left hpos).1 hrhs
  linarith

lemma min_le_rho {s t m n : ℝ} (hs : 1 ≤ s) (ht : 1 ≤ t) (hm1 : 1 ≤ m) (hn1 : 1 ≤ n) :
    (s + t) ^ 2 * min (m + s ^ 2 * n - s ^ 2) (n + t ^ 2 * m - t ^ 2) ≤
      (1 + s * t) ^ 2 * (m * n) := by
  have hst : 0 ≤ (s + t) ^ 2 := sq_nonneg _
  by_cases h : (s ^ 2 - 1) * (n - 1) ≤ (t ^ 2 - 1) * (m - 1)
  · exact (mul_le_mul_of_nonneg_left (min_le_left _ _) hst).trans (two_var_case hs ht hm1 hn1 h)
  · have h' : (t ^ 2 - 1) * (m - 1) ≤ (s ^ 2 - 1) * (n - 1) := le_of_lt (not_le.1 h)
    have := two_var_case ht hs hn1 hm1 h'
    calc (s + t) ^ 2 * min (m + s ^ 2 * n - s ^ 2) (n + t ^ 2 * m - t ^ 2)
        ≤ (s + t) ^ 2 * (n + t ^ 2 * m - t ^ 2) := mul_le_mul_of_nonneg_left (min_le_right _ _) hst
      _ = (t + s) ^ 2 * (n + t ^ 2 * m - t ^ 2) := by ring
      _ ≤ (1 + t * s) ^ 2 * (n * m) := this
      _ = (1 + s * t) ^ 2 * (m * n) := by ring

/-- For weights `ν`, `f ∈ [1,s²]` and `g ∈ [1,t²]`, `E(fg) ≤ ((1+st)/(s+t))² E f E g`. -/
theorem product_mean_bound {T : Type*} [Fintype T] {ν f g : T → ℝ} {s t : ℝ}
    (hs : 1 ≤ s) (ht : 1 ≤ t) (hν : ∀ k, 0 ≤ ν k) (hνs : ∑ k, ν k = 1)
    (hf : ∀ k, 1 ≤ f k ∧ f k ≤ s ^ 2) (hg : ∀ k, 1 ≤ g k ∧ g k ≤ t ^ 2) :
    (s + t) ^ 2 * ∑ k, ν k * (f k * g k) ≤ (1 + s * t) ^ 2 * ((∑ k, ν k * f k) * ∑ k, ν k * g k) := by
  set m := ∑ k, ν k * f k
  set n := ∑ k, ν k * g k
  have hm1 : 1 ≤ m := by
    calc (1:ℝ) = ∑ k, ν k * 1 := by simp [hνs]
      _ ≤ m := Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hf k).1 (hν k)
  have hn1 : 1 ≤ n := by
    calc (1:ℝ) = ∑ k, ν k * 1 := by simp [hνs]
      _ ≤ n := Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hg k).1 (hν k)
  have hA : ∑ k, ν k * (f k * g k) ≤ m + s ^ 2 * n - s ^ 2 := by
    have : ∀ k, ν k * (f k * g k) ≤ ν k * f k + s ^ 2 * (ν k * g k) - s ^ 2 * ν k := by
      intro k
      have h1 : (f k - s ^ 2) * (g k - 1) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith [(hf k).2]) (by linarith [(hg k).1])
      nlinarith [hν k, mul_nonneg (hν k) (neg_nonneg.2 h1)]
    calc ∑ k, ν k * (f k * g k) ≤ ∑ k, (ν k * f k + s ^ 2 * (ν k * g k) - s ^ 2 * ν k) :=
          Finset.sum_le_sum fun k _ => this k
      _ = m + s ^ 2 * n - s ^ 2 := by
          rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hνs]
          ring
  have hB : ∑ k, ν k * (f k * g k) ≤ n + t ^ 2 * m - t ^ 2 := by
    have : ∀ k, ν k * (f k * g k) ≤ ν k * g k + t ^ 2 * (ν k * f k) - t ^ 2 * ν k := by
      intro k
      have h1 : (g k - t ^ 2) * (f k - 1) ≤ 0 :=
        mul_nonpos_of_nonpos_of_nonneg (by linarith [(hg k).2]) (by linarith [(hf k).1])
      nlinarith [hν k, mul_nonneg (hν k) (neg_nonneg.2 h1)]
    calc ∑ k, ν k * (f k * g k) ≤ ∑ k, (ν k * g k + t ^ 2 * (ν k * f k) - t ^ 2 * ν k) :=
          Finset.sum_le_sum fun k _ => this k
      _ = n + t ^ 2 * m - t ^ 2 := by
          rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hνs]
          ring
  have hmin : ∑ k, ν k * (f k * g k) ≤ min (m + s ^ 2 * n - s ^ 2) (n + t ^ 2 * m - t ^ 2) :=
    le_min hA hB
  exact (mul_le_mul_of_nonneg_left hmin (sq_nonneg _)).trans (min_le_rho hs ht hm1 hn1)

/-! ## Finite Birkhoff bound for log-sum-exp maps -/

/-- `log ∑ₖ A i k exp (x k)`. -/
def lse {I T : Type*} [Fintype T] (A : I → T → ℝ) (x : T → ℝ) (i : I) : ℝ :=
  Real.log (∑ k, A i k * Real.exp (x k))

lemma osc_neg {T : Type*} [Fintype T] [Nonempty T] (v : T → ℝ) : osc (fun k => -v k) = osc v := by
  apply le_antisymm
  · apply osc_le; intro j l; have := difference_le_osc v l j; linarith
  · apply osc_le; intro j l; have := difference_le_osc (fun k => -v k) l j; simp at this; linarith

/-- One row pair of the finite Birkhoff bound. -/
lemma lse_pair_bound {I T : Type*} [Fintype T] [Nonempty T] {A : I → T → ℝ} {G : ℝ}
    (hA : ∀ i k, 0 < A i k) (hG1 : 1 ≤ G) (hG : ∀ i l k h, A i k * A l h ≤ G * (A i h * A l k))
    (x y : T → ℝ) (i l : I) :
    (lse A x i - lse A y i) - (lse A x l - lse A y l) ≤
      Real.log (((1 + Real.sqrt G * Real.exp (osc (x - y) / 2)) /
        (Real.sqrt G + Real.exp (osc (x - y) / 2))) ^ 2) := by
  set d : T → ℝ := x - y
  set s := Real.sqrt G
  set t := Real.exp (osc d / 2)
  have hs : 1 ≤ s := by rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hG1
  have ht : 1 ≤ t := Real.one_le_exp (by linarith [osc_nonneg d])
  have hs2 : s ^ 2 = G := Real.sq_sqrt (by linarith)
  have ht2 : t ^ 2 = Real.exp (osc d) := by
    rw [sq, ← Real.exp_add]; ring_nf
  obtain ⟨kf, _, hkf⟩ := Finset.exists_min_image Finset.univ (fun k => A i k / A l k) Finset.univ_nonempty
  obtain ⟨kd, _, hkd⟩ := Finset.exists_min_image Finset.univ d Finset.univ_nonempty
  set φ := A i kf / A l kf
  have hφ : 0 < φ := div_pos (hA i kf) (hA l kf)
  set Yl := ∑ k, A l k * Real.exp (y k)
  have hYl : 0 < Yl := Finset.sum_pos (fun k _ => mul_pos (hA l k) (Real.exp_pos _)) Finset.univ_nonempty
  let ν : T → ℝ := fun k => A l k * Real.exp (y k) / Yl
  let f : T → ℝ := fun k => A i k / A l k / φ
  let g : T → ℝ := fun k => Real.exp (d k - d kd)
  have hν : ∀ k, 0 ≤ ν k := fun k => (div_pos (mul_pos (hA l k) (Real.exp_pos _)) hYl).le
  have hνs : ∑ k, ν k = 1 := by simp only [ν]; rw [← Finset.sum_div, div_self hYl.ne']
  have hf : ∀ k, 1 ≤ f k ∧ f k ≤ s ^ 2 := by
    intro k
    constructor
    · exact (one_le_div hφ).2 (hkf k (Finset.mem_univ _))
    · rw [hs2]
      simp only [f, φ]
      rw [div_le_iff₀ hφ, div_le_iff₀ (hA l k)]
      have := hG i l k kf
      have hl := hA l kf
      calc A i k = A i k * A l kf / A l kf := by field_simp
        _ ≤ G * (A i kf * A l k) / A l kf := div_le_div_of_nonneg_right this hl.le
        _ = G * (A i kf / A l kf) * A l k := by field_simp
  have hg : ∀ k, 1 ≤ g k ∧ g k ≤ t ^ 2 := by
    intro k
    constructor
    · exact Real.one_le_exp (by linarith [hkd k (Finset.mem_univ _)])
    · rw [ht2]; exact Real.exp_le_exp.2 (difference_le_osc d k kd)
  have hb := product_mean_bound hs ht hν hνs hf hg
  -- Express the four row sums through ν, f, g.
  have hx_i : ∑ k, A i k * Real.exp (x k) = Yl * φ * Real.exp (d kd) * ∑ k, ν k * (f k * g k) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro k _
    have e1 : Real.exp (d k - d kd) * Real.exp (d kd) = Real.exp (d k) := by
      rw [← Real.exp_add]; ring_nf
    have e2 : Real.exp (y k) * Real.exp (d k) = Real.exp (x k) := by
      rw [← Real.exp_add]; simp [d]
    have := hA l k
    show A i k * Real.exp (x k) = Yl * φ * Real.exp (d kd) *
      (A l k * Real.exp (y k) / Yl * (A i k / A l k / φ * Real.exp (d k - d kd)))
    rw [← e2, ← e1]; field_simp
  have hy_i : ∑ k, A i k * Real.exp (y k) = Yl * φ * ∑ k, ν k * f k := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro k _
    simp only [ν, f]
    have := hA l k
    field_simp
  have hx_l : ∑ k, A l k * Real.exp (x k) = Yl * Real.exp (d kd) * ∑ k, ν k * g k := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl; intro k _
    have e1 : Real.exp (d k - d kd) * Real.exp (d kd) = Real.exp (d k) := by
      rw [← Real.exp_add]; ring_nf
    have e2 : Real.exp (y k) * Real.exp (d k) = Real.exp (x k) := by
      rw [← Real.exp_add]; simp [d]
    show A l k * Real.exp (x k) = Yl * Real.exp (d kd) *
      (A l k * Real.exp (y k) / Yl * Real.exp (d k - d kd))
    rw [← e2, ← e1]; field_simp
  have hm : 0 < ∑ k, ν k * f k := by
    have : (1:ℝ) ≤ ∑ k, ν k * f k := by
      calc (1:ℝ) = ∑ k, ν k * 1 := by simp [hνs]
        _ ≤ _ := Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hf k).1 (hν k)
    linarith
  have hn : 0 < ∑ k, ν k * g k := by
    have : (1:ℝ) ≤ ∑ k, ν k * g k := by
      calc (1:ℝ) = ∑ k, ν k * 1 := by simp [hνs]
        _ ≤ _ := Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (hg k).1 (hν k)
    linarith
  have hfg : 0 < ∑ k, ν k * (f k * g k) := by
    have : (1:ℝ) ≤ ∑ k, ν k * (f k * g k) := by
      calc (1:ℝ) = ∑ k, ν k * 1 := by simp [hνs]
        _ ≤ _ := Finset.sum_le_sum fun k _ =>
            mul_le_mul_of_nonneg_left (by nlinarith [(hf k).1, (hg k).1]) (hν k)
    linarith
  have hst : 0 < s + t := by linarith
  have hed := Real.exp_pos (d kd)
  unfold lse
  rw [hx_i, hy_i, hx_l, ← Real.log_div (by positivity) (by positivity),
    ← Real.log_div (by positivity) hYl.ne', ← Real.log_div (by positivity) (by positivity)]
  apply Real.log_le_log (by positivity)
  set S1 := ∑ k, ν k * f k
  set S2 := ∑ k, ν k * g k
  set S3 := ∑ k, ν k * (f k * g k)
  have h1 : Yl ≠ 0 := hYl.ne'
  have h2 : φ ≠ 0 := hφ.ne'
  have h3 : Real.exp (d kd) ≠ 0 := hed.ne'
  have h4 : S1 ≠ 0 := hm.ne'
  have h5 : S2 ≠ 0 := hn.ne'
  have e1 : (Yl * φ * Real.exp (d kd) * S3) / (Yl * φ * S1) / ((Yl * Real.exp (d kd) * S2) / Yl) =
      S3 / (S1 * S2) := by
    field_simp
  rw [e1, div_pow, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [hb]

/-- The finite Birkhoff bound for a positive matrix with cross-ratios at most `G`. -/
theorem lse_birkhoff {I T : Type*} [Fintype I] [Fintype T] [Nonempty I] [Nonempty T]
    {A : I → T → ℝ} {G : ℝ} (hA : ∀ i k, 0 < A i k) (hG1 : 1 ≤ G)
    (hG : ∀ i l k h, A i k * A l h ≤ G * (A i h * A l k)) (x y : T → ℝ) :
    theta (osc (fun i => lse A x i - lse A y i)) ≤ tauOf G * theta (osc (x - y)) := by
  set s := Real.sqrt G
  set t := Real.exp (osc (x - y) / 2)
  have hs : 1 ≤ s := by rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hG1
  have ht : 1 ≤ t := Real.one_le_exp (by linarith [osc_nonneg (x - y)])
  have hρ : 0 < ((1 + s * t) / (s + t)) ^ 2 := by positivity
  have hosc : osc (fun i => lse A x i - lse A y i) ≤ Real.log (((1 + s * t) / (s + t)) ^ 2) :=
    osc_le fun i l => lse_pair_bound hA hG1 hG x y i l
  refine (theta_mono hosc).trans (le_of_eq ?_)
  rw [theta_log hρ, Real.sqrt_sq (by positivity)]
  unfold tauOf theta
  have hst : 0 < s + t := by linarith
  field_simp
  ring

/-! ## The two-stage bound for the log Sinkhorn map -/

lemma log_rowDen_eq {I J : Type*} [Fintype J] (K : I → J → ℝ) (x : J → ℝ) (i : I) :
    Real.log (rowDen K (fun h => Real.exp (x h)) i) = lse K x i := rfl

lemma log_colDen_eq {I J : Type*} [Fintype I] [Fintype J] [Nonempty J] {K : I → J → ℝ}
    {r : I → ℝ} (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (j : J) :
    Real.log (colDen K r (fun h => Real.exp (x h)) j) =
      lse (fun j i => K i j * r i) (fun i => -lse K x i) j := by
  unfold colDen lse
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  have hpos : 0 < ∑ k, K i k * Real.exp (x k) :=
    Finset.sum_pos (fun k _ => mul_pos (hK i k) (Real.exp_pos _)) Finset.univ_nonempty
  rw [Real.exp_neg, Real.exp_log hpos]
  unfold rowDen
  field_simp

/-- The log Sinkhorn map contracts `tanh(osc/4)` by `κ` when every cross-ratio is at most 43. -/
theorem logMap_birkhoff {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (x y : J → ℝ) :
    theta (osc (logMap K r c x - logMap K r c y)) ≤ kappa * theta (osc (x - y)) := by
  have h43 : (1:ℝ) ≤ 43 := by norm_num
  have hτ := tauOf_nonneg h43
  have hA' : ∀ j i, 0 < K i j * r i := fun j i => mul_pos (hK i j) (hr i)
  have hG' : ∀ j h i l, (K i j * r i) * (K l h * r l) ≤ 43 * ((K l j * r l) * (K i h * r i)) := by
    intro j h i l
    have := hcross i l j h
    have := mul_le_mul_of_nonneg_right this (mul_pos (hr i) (hr l)).le
    nlinarith
  have stage2 := lse_birkhoff (A := fun j i => K i j * r i) hA' h43 hG'
    (fun i => -lse K x i) (fun i => -lse K y i)
  have stage1 := lse_birkhoff hK h43 hcross x y
  have heq : osc (logMap K r c x - logMap K r c y) =
      osc (fun j => lse (fun j i => K i j * r i) (fun i => -lse K x i) j -
        lse (fun j i => K i j * r i) (fun i => -lse K y i) j) := by
    rw [← osc_neg (fun j => lse (fun j i => K i j * r i) (fun i => -lse K x i) j -
        lse (fun j i => K i j * r i) (fun i => -lse K y i) j)]
    apply osc_congr
    intro j l
    simp only [Pi.sub_apply, logMap, log_colDen_eq hK]
    ring
  have heq2 : osc ((fun i => -lse K x i) - fun i => -lse K y i) =
      osc (fun i => lse K x i - lse K y i) := by
    rw [← osc_neg]; congr 1; funext i; simp; ring
  rw [heq]
  calc _ ≤ tauOf 43 * theta (osc ((fun i => -lse K x i) - fun i => -lse K y i)) := stage2
    _ = tauOf 43 * theta (osc (fun i => lse K x i - lse K y i)) := by rw [heq2]
    _ ≤ tauOf 43 * (tauOf 43 * theta (osc (x - y))) := mul_le_mul_of_nonneg_left stage1 hτ
    _ = kappa * theta (osc (x - y)) := by unfold kappa; ring

/-! ## Total variation under a ratio-spread bound -/

lemma tv_algebra {s σ G : ℝ} (hG : 1 ≤ G) (hs0 : 0 ≤ s) (hs1 : s ≤ 1) (hσ1 : σ ≤ 1)
    (h : σ * (1 - s) ≤ G * (s * (1 - σ))) : σ - s ≤ tauOf G := by
  set t := Real.sqrt G
  have ht : 1 ≤ t := by rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hG
  have ht2 : t ^ 2 = G := Real.sq_sqrt (by linarith)
  unfold tauOf
  rw [le_div_iff₀ (by linarith)]
  rw [← ht2] at h
  have hD : 0 < 1 + (t ^ 2 - 1) * s := by nlinarith
  have h' : σ * (1 + (t ^ 2 - 1) * s) ≤ t ^ 2 * s := by nlinarith
  have key : (1 + (t ^ 2 - 1) * s) * ((σ - s) * (t + 1) - (t - 1)) ≤
      -(t - 1) * (1 - (t + 1) * s) ^ 2 := by
    have := mul_le_mul_of_nonneg_left h' (show 0 ≤ t + 1 by linarith)
    nlinarith
  have hsq : -(t - 1) * (1 - (t + 1) * s) ^ 2 ≤ 0 := by
    have := mul_nonneg (show 0 ≤ t - 1 by linarith) (sq_nonneg (1 - (t + 1) * s))
    linarith
  have := (mul_nonpos_iff_pos_imp_nonpos.1 (key.trans hsq)).1 hD
  linarith

/-- Two positive probability vectors whose likelihood ratio has spread at most `G` differ in
expectation by at most `τ(G)` times the oscillation. -/
theorem tv_bound {T : Type*} [Fintype T] [Nonempty T] {μ ν : T → ℝ} {G : ℝ} (hG1 : 1 ≤ G)
    (hμ : ∀ k, 0 < μ k) (hν : ∀ k, 0 < ν k) (hμs : ∑ k, μ k = 1) (hνs : ∑ k, ν k = 1)
    (hG : ∀ k l, μ k * ν l ≤ G * (μ l * ν k)) (h : T → ℝ) :
    ∑ k, (μ k - ν k) * h k ≤ tauOf G * osc h := by
  classical
  obtain ⟨kmin, _, hkmin⟩ := Finset.exists_min_image Finset.univ h Finset.univ_nonempty
  set S := Finset.univ.filter (fun k => ν k < μ k)
  set σ := ∑ k ∈ S, μ k
  set s := ∑ k ∈ S, ν k
  have hsplit : ∀ w : T → ℝ, ∑ k, w k = ∑ k ∈ S, w k + ∑ k ∈ Sᶜ, w k := by
    intro w; rw [Finset.sum_add_sum_compl]
  have hs0 : 0 ≤ s := Finset.sum_nonneg fun k _ => (hν k).le
  have hσ1 : σ ≤ 1 := by
    rw [← hμs, hsplit μ]; linarith [Finset.sum_nonneg fun k (_ : k ∈ Sᶜ) => (hμ k).le]
  have hs1 : s ≤ 1 := by
    rw [← hνs, hsplit ν]; linarith [Finset.sum_nonneg fun k (_ : k ∈ Sᶜ) => (hν k).le]
  have hcompμ : ∑ k ∈ Sᶜ, μ k = 1 - σ := by rw [← hμs, hsplit μ]; ring
  have hcompν : ∑ k ∈ Sᶜ, ν k = 1 - s := by rw [← hνs, hsplit ν]; ring
  have hratio : σ * (1 - s) ≤ G * (s * (1 - σ)) := by
    rw [← hcompν, ← hcompμ, Finset.sum_mul_sum, Finset.sum_mul_sum, Finset.mul_sum]
    apply Finset.sum_le_sum; intro k _
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum; intro l _
    have := hG k l
    nlinarith
  have htv := tv_algebra hG1 hs0 hs1 hσ1 hratio
  have hzero : ∑ k, (μ k - ν k) = 0 := by rw [Finset.sum_sub_distrib, hμs, hνs]; ring
  have hshift : ∑ k, (μ k - ν k) * h k = ∑ k, (μ k - ν k) * (h k - h kmin) := by
    have : ∑ k, (μ k - ν k) * (h k - h kmin) = ∑ k, (μ k - ν k) * h k - (∑ k, (μ k - ν k)) * h kmin := by
      rw [Finset.sum_mul, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro k _; ring
    rw [this, hzero]; ring
  have hle : ∑ k, (μ k - ν k) * (h k - h kmin) ≤ ∑ k ∈ S, (μ k - ν k) * osc h := by
    rw [hsplit (fun k => (μ k - ν k) * (h k - h kmin))]
    have h1 : ∑ k ∈ S, (μ k - ν k) * (h k - h kmin) ≤ ∑ k ∈ S, (μ k - ν k) * osc h := by
      apply Finset.sum_le_sum; intro k hk
      have hk' : ν k < μ k := (Finset.mem_filter.1 hk).2
      exact mul_le_mul_of_nonneg_left (difference_le_osc h k kmin) (by linarith)
    have h2 : ∑ k ∈ Sᶜ, (μ k - ν k) * (h k - h kmin) ≤ 0 := by
      apply Finset.sum_nonpos; intro k hk
      have hk' : ¬ ν k < μ k := by simpa [S] using hk
      exact mul_nonpos_of_nonpos_of_nonneg (by linarith [not_lt.1 hk'])
        (by linarith [hkmin k (Finset.mem_univ _)])
    linarith
  have hS : ∑ k ∈ S, (μ k - ν k) * osc h = (σ - s) * osc h := by
    rw [← Finset.sum_mul, Finset.sum_sub_distrib]
  rw [hshift]
  calc _ ≤ (σ - s) * osc h := hle.trans (le_of_eq hS)
    _ ≤ tauOf G * osc h := mul_le_mul_of_nonneg_right htv (osc_nonneg h)

end
end BDRS.CR43
