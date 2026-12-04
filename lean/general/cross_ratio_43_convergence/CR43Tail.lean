import CR43Scalar

/-!
# The eventual oscillation bound

If `θ(a_{n+2}) ≤ κ θ(2a_{n+1} + a_n)` with `θ(u) = tanh(u/4)`, then eventually `a_n ≤ L = 443/200`.
The key fact is `κ θ(3B) < θ(B)` for `B ≥ L`, by the triple-angle formula.
-/

namespace BDRS.CR43
open Filter
open scoped BigOperators Topology Nat
noncomputable section

lemma exp_L_lower : (∑ i ∈ Finset.range 8, (443 / 400 : ℝ) ^ i / i !) ≤ Real.exp (Lc / 2) := by
  have : Lc / 2 = 443 / 400 := by unfold Lc; norm_num
  rw [this]; exact Real.sum_le_exp_of_nonneg (by norm_num) 8

lemma theta_eq_s (u : ℝ) : theta u = (Real.exp (u / 2) - 1) / (Real.exp (u / 2) + 1) := rfl

/-- `κ θ(3B) < θ(B)` for every `B ≥ L`. -/
lemma triple_strict {B : ℝ} (hB : Lc ≤ B) : kappa * theta (3 * B) < theta B := by
  set s := Real.exp (B / 2)
  have hs0 : (∑ i ∈ Finset.range 8, (443 / 400 : ℝ) ^ i / i !) ≤ s :=
    exp_L_lower.trans (Real.exp_le_exp.2 (by linarith))
  have hsum : (∑ i ∈ Finset.range 8, (443 / 400 : ℝ) ^ i / i !) =
      (∑ i ∈ Finset.range 8, (443 / 400 : ℝ) ^ i / i !) := rfl
  set s0 := (∑ i ∈ Finset.range 8, (443 / 400 : ℝ) ^ i / i !)
  have hs0v : s0 = 3 + (s0 - 3) := by ring
  have hs0num : (3:ℝ) < s0 := by simp only [s0]; norm_num [Finset.sum_range_succ, Nat.factorial]
  have hs1 : 1 < s := by linarith
  have h3 : Real.exp (3 * B / 2) = s ^ 3 := by
    rw [show 3 * B / 2 = B / 2 + B / 2 + B / 2 by ring, Real.exp_add, Real.exp_add]; ring
  have hk := kappa_le
  have hk0 := kappa_pos
  set kh : ℝ := ((65574386 / 10000000 - 1) / (65574386 / 10000000 + 1)) ^ 2
  -- q(s) = (1-κ)s² - (1+κ)s + (1-κ) > 0.
  have hq0 : 0 < (1 - kh) * s0 ^ 2 - (1 + kh) * s0 + (1 - kh) := by
    simp only [kh, s0]; norm_num [Finset.sum_range_succ, Nat.factorial]
  have hvert : (1 + kh) ≤ 2 * (1 - kh) * s0 := by
    simp only [kh, s0]; norm_num [Finset.sum_range_succ, Nat.factorial]
  have hkh1 : kh < 1 := by simp only [kh]; norm_num
  have hq : 0 < (1 - kh) * s ^ 2 - (1 + kh) * s + (1 - kh) := by
    have : (1 - kh) * s ^ 2 - (1 + kh) * s + (1 - kh) -
        ((1 - kh) * s0 ^ 2 - (1 + kh) * s0 + (1 - kh)) = (s - s0) * ((1 - kh) * (s + s0) - (1 + kh)) := by
      ring
    have h1 : 0 ≤ (s - s0) * ((1 - kh) * (s + s0) - (1 + kh)) :=
      mul_nonneg (by linarith) (by nlinarith)
    linarith
  have hqk : 0 < (1 - kappa) * s ^ 2 - (1 + kappa) * s + (1 - kappa) := by
    have : (1 - kappa) * s ^ 2 - (1 + kappa) * s + (1 - kappa) ≥
        (1 - kh) * s ^ 2 - (1 + kh) * s + (1 - kh) := by nlinarith
    linarith
  rw [theta_eq_s, theta_eq_s, show 3 * B / 2 = 3 * B / 2 from rfl, h3]
  rw [mul_div_assoc', div_lt_div_iff₀ (by positivity) (by positivity)]
  nlinarith [mul_pos (mul_pos (sub_pos.2 hs1) (show (0:ℝ) < s + 1 by linarith)) hqk]

/-- Inverse of `θ`: `θ(u) ≤ c < 1` implies `u ≤ 2 log((1+c)/(1-c))`. -/
def thetaInv (c : ℝ) : ℝ := 2 * Real.log ((1 + c) / (1 - c))

lemma le_thetaInv {u c : ℝ} (hc0 : 0 ≤ c) (hc : c < 1) (h : theta u ≤ c) : u ≤ thetaInv c := by
  unfold thetaInv
  have hs := Real.exp_pos (u / 2)
  rw [theta_eq_s, div_le_iff₀ (by linarith)] at h
  have : Real.exp (u / 2) ≤ (1 + c) / (1 - c) := by rw [le_div_iff₀ (by linarith)]; nlinarith
  have := Real.log_le_log hs this
  rw [Real.log_exp] at this
  linarith

lemma theta_thetaInv {c : ℝ} (hc0 : 0 ≤ c) (hc : c < 1) : theta (thetaInv c) = c := by
  unfold thetaInv
  rw [theta_eq_s, show 2 * Real.log ((1 + c) / (1 - c)) / 2 = Real.log ((1 + c) / (1 - c)) by ring,
    Real.exp_log (div_pos (by linarith) (by linarith))]
  field_simp
  ring

lemma theta_lt_one (u : ℝ) : theta u < 1 := by
  rw [theta_eq]; have := Real.exp_pos (u / 2); have : 0 < 2 / (Real.exp (u / 2) + 1) := by positivity
  linarith

lemma theta_strict {u v : ℝ} (h : u < v) : theta u < theta v := by
  rw [theta_eq, theta_eq]
  have hu := Real.exp_pos (u / 2)
  have hv := Real.exp_lt_exp.2 (show u / 2 < v / 2 by linarith)
  have : 2 / (Real.exp (v / 2) + 1) < 2 / (Real.exp (u / 2) + 1) :=
    div_lt_div_of_pos_left (by norm_num) (by linarith) (by linarith)
  linarith

lemma theta_continuous : Continuous theta := by
  unfold theta
  exact ((Real.continuous_exp.comp (continuous_id.div_const 2)).sub continuous_const).div
    ((Real.continuous_exp.comp (continuous_id.div_const 2)).add continuous_const)
    fun x => by have := Real.exp_pos (x / 2); linarith

/-- The improvement map. -/
def gmap (B : ℝ) : ℝ := thetaInv (kappa * theta (3 * B))

lemma gmap_aux {B : ℝ} (hB : 0 ≤ B) : 0 ≤ kappa * theta (3 * B) ∧ kappa * theta (3 * B) < 1 := by
  have h1 := theta_nonneg (show 0 ≤ 3 * B by linarith)
  have h2 := theta_lt_one (3 * B)
  have := kappa_lt_one; have := kappa_pos
  constructor
  · positivity
  · nlinarith

lemma gmap_lt {B : ℝ} (hB : Lc ≤ B) : gmap B < B := by
  have hB0 : 0 ≤ B := le_trans Lc_pos.le hB
  obtain ⟨h0, h1⟩ := gmap_aux hB0
  by_contra hc; push_neg at hc
  have := theta_mono hc
  unfold gmap at this
  rw [theta_thetaInv h0 h1] at this
  linarith [triple_strict hB]

lemma gmap_continuousAt {B : ℝ} (hB : 0 ≤ B) : ContinuousAt gmap B := by
  unfold gmap thetaInv
  obtain ⟨h0, h1⟩ := gmap_aux hB
  have hc : Continuous fun B => kappa * theta (3 * B) :=
    continuous_const.mul (theta_continuous.comp (continuous_const.mul continuous_id))
  apply ContinuousAt.mul continuousAt_const
  apply ContinuousAt.log
  · exact (continuousAt_const.add hc.continuousAt).div (continuousAt_const.sub hc.continuousAt)
      (by linarith)
  · exact (div_pos (by linarith) (by linarith)).ne'

/-- If `θ(a_{n+2}) ≤ κ θ(2a_{n+1} + a_n)` then eventually `a_n ≤ L`. -/
theorem eventually_osc_le {a : ℕ → ℝ} (h0 : ∀ n, 0 ≤ a n)
    (hrec : ∀ n, theta (a (n + 2)) ≤ kappa * theta (2 * a (n + 1) + a n)) :
    ∃ N, ∀ n ≥ N, a n ≤ Lc := by
  have hk := kappa_lt_one
  have hk0 := kappa_pos
  -- A uniform bound.
  have hstep : ∀ n B, 0 ≤ B → a n ≤ B → a (n + 1) ≤ B → a (n + 2) ≤ gmap B := by
    intro n B hB h1 h2
    obtain ⟨g0, g1⟩ := gmap_aux hB
    apply le_thetaInv g0 g1
    calc theta (a (n + 2)) ≤ kappa * theta (2 * a (n + 1) + a n) := hrec n
      _ ≤ kappa * theta (3 * B) := mul_le_mul_of_nonneg_left (theta_mono (by linarith)) hk0.le
  set M := thetaInv kappa
  have hM : ∀ n, a (n + 2) ≤ M := by
    intro n
    apply le_thetaInv hk0.le hk
    calc theta (a (n + 2)) ≤ kappa * theta (2 * a (n + 1) + a n) := hrec n
      _ ≤ kappa * 1 := mul_le_mul_of_nonneg_left (theta_lt_one _).le hk0.le
      _ = kappa := mul_one _
  set B0 := max (max (a 0) (a 1)) (max M Lc)
  have hB0 : ∀ n, a n ≤ B0 := by
    intro n
    rcases n with _ | _ | n
    · exact (le_max_left _ _).trans (le_max_left _ _)
    · exact (le_max_right _ _).trans (le_max_left _ _)
    · exact (hM n).trans ((le_max_left _ _).trans (le_max_right _ _))
  have hB0L : Lc ≤ B0 := (le_max_right _ _).trans (le_max_right _ _)
  set Bs : ℕ → ℝ := fun k => gmap^[k] B0
  -- Every bound in the sequence is nonnegative.
  have hBs0 : ∀ k, 0 ≤ Bs k := by
    intro k; induction k with
    | zero => exact le_trans Lc_pos.le hB0L
    | succ k ih =>
      have e : Bs (k + 1) = gmap (Bs k) := Function.iterate_succ_apply' _ _ _
      rw [e]
      unfold gmap thetaInv
      obtain ⟨g0, g1⟩ := gmap_aux ih
      have : 1 ≤ (1 + kappa * theta (3 * Bs k)) / (1 - kappa * theta (3 * Bs k)) := by
        rw [le_div_iff₀ (by linarith)]; linarith
      have := Real.log_nonneg this
      linarith
  have hbound : ∀ k n, 2 * k ≤ n → a n ≤ Bs k := by
    intro k; induction k with
    | zero => intro n _; exact hB0 n
    | succ k ih =>
      intro n hn
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
      have := hstep m (Bs k) (hBs0 k) (ih m (by omega)) (ih (m + 1) (by omega))
      simpa [Bs, Function.iterate_succ_apply'] using this
  by_contra hcon
  push_neg at hcon
  have hall : ∀ k, Lc < Bs k := by
    intro k
    by_contra hk'
    push_neg at hk'
    obtain ⟨n, hn, hgt⟩ := hcon (2 * k)
    linarith [hbound k n hn]
  have hanti : Antitone Bs := by
    apply antitone_nat_of_succ_le
    intro k
    simp only [Bs, Function.iterate_succ_apply']
    exact (gmap_lt (hall k).le).le
  have hbdd : BddBelow (Set.range Bs) := ⟨Lc, by rintro _ ⟨k, rfl⟩; exact (hall k).le⟩
  have ht := tendsto_atTop_ciInf hanti hbdd
  set Bstar := ⨅ k, Bs k
  have hstarL : Lc ≤ Bstar := le_ciInf fun k => (hall k).le
  have ht1 : Tendsto (fun k => Bs (k + 1)) atTop (𝓝 Bstar) := ht.comp (tendsto_add_atTop_nat 1)
  have ht2 : Tendsto (fun k => gmap (Bs k)) atTop (𝓝 (gmap Bstar)) :=
    (gmap_continuousAt (le_trans Lc_pos.le hstarL)).tendsto.comp ht
  have heq : (fun k => Bs (k + 1)) = fun k => gmap (Bs k) := by
    funext k; simp [Bs, Function.iterate_succ_apply']
  rw [heq] at ht1
  have := tendsto_nhds_unique ht2 ht1
  linarith [gmap_lt hstarL]

end
end BDRS.CR43
