import CR43Relative

/-!
# The energy inequality

With `m(y) = y - log(p(y)/c)` the log Sinkhorn output, `P(y) = D_F(y, z_c) - KL(c‖p(y))` is
nonnegative and, for consecutive inputs `y, y'` with `b = m(y') - m(y)` and `w = p(y')`,
`P(y') - P(y) ≤ -∑ c b - β⁻¹ log ∑ w e^{-β b}` with `β = 2123/2500`.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap Filter Set
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
variable {K : I → J → ℝ} {r : I → ℝ}

/-- The constant `β`. -/
def beta : ℝ := 2123 / 2500

lemma sqrt43_le : Real.sqrt 43 ≤ 65574386 / 10000000 := by
  rw [show (65574386 / 10000000 : ℝ) = Real.sqrt ((65574386 / 10000000) ^ 2) by
    rw [Real.sqrt_sq (by norm_num)]]
  exact Real.sqrt_le_sqrt (by norm_num)

lemma kappa_le : kappa ≤ ((65574386 / 10000000 - 1) / (65574386 / 10000000 + 1)) ^ 2 := by
  have h1 : 1 ≤ Real.sqrt 43 := by
    rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt (by norm_num)
  have hτ : tauOf 43 ≤ (65574386 / 10000000 - 1) / (65574386 / 10000000 + 1) := by
    unfold tauOf
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]
    nlinarith [sqrt43_le]
  unfold kappa
  exact pow_le_pow_left₀ (tauOf_nonneg (by norm_num)) hτ 2

lemma kappa_beta : kappa * (1 + beta) ≤ 1 := by
  have := kappa_le
  unfold beta
  have h : ((65574386 / 10000000 - 1) / (65574386 / 10000000 + 1) : ℝ) ^ 2 * (1 + 2123 / 2500) ≤ 1 := by
    norm_num
  nlinarith

lemma lam_ok : 1 ≤ (1 + 1 / beta) * (1 - kappa) := by
  have := kappa_beta
  have hb : 0 < beta := by unfold beta; norm_num
  rw [show (1 + 1 / beta) * (1 - kappa) = (1 + beta) * (1 - kappa) / beta by field_simp; ring]
  rw [le_div_iff₀ hb]
  nlinarith

/-- The log Sinkhorn output `y - log (p(y)/c)`. -/
def mlog (K : I → J → ℝ) (r : I → ℝ) (c y : J → ℝ) (j : J) : ℝ :=
  y j - Real.log (pmarg K r y j / c j)

/-- The conditional information `D_F(y,y') - KL(p(y')‖p(y))`. -/
def CI (K : I → J → ℝ) (r : I → ℝ) (y y' : J → ℝ) : ℝ :=
  DF K r y y' - KLd (pmarg K r y') (pmarg K r y)

/-- The energy potential `D_F(y, z_c) - KL(c‖p(y))`. -/
def Pot (K : I → J → ℝ) (r : I → ℝ) (c zc y : J → ℝ) : ℝ :=
  DF K r y zc - KLd c (pmarg K r y)

lemma Pot_nonneg (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) {c zc : J → ℝ}
    (hzc : pmarg K r zc = c) (y : J → ℝ) : 0 ≤ Pot K r c zc y := by
  have := DF_ge_KL hK hr y zc
  rw [hzc] at this
  unfold Pot; linarith

lemma log_div' {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : Real.log (a / b) = Real.log a - Real.log b :=
  Real.log_div ha.ne' hb.ne'

/-- The increment identity `P(y') - P(y) = (w - c)·b - CI(y,y')`. -/
lemma Pot_increment (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) {c zc : J → ℝ}
    (hc : ∀ j, 0 < c j) (hzc : pmarg K r zc = c) (y y' : J → ℝ) :
    Pot K r c zc y' - Pot K r c zc y =
      ∑ j, (pmarg K r y' j - c j) * (mlog K r c y' j - mlog K r c y j) - CI K r y y' := by
  have hp := pmarg_pos hK hr y
  have hw := pmarg_pos hK hr y'
  set p := pmarg K r y
  set w := pmarg K r y'
  have hL : Pot K r c zc y' - Pot K r c zc y = Fpot K r y' - Fpot K r y +
      ∑ j, (-(c j * (y' j - zc j)) - c j * Real.log (c j / w j) + c j * (y j - zc j) +
        c j * Real.log (c j / p j)) := by
    unfold Pot DF KLd
    rw [hzc]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib]
    ring
  have hR : ∑ j, (w j - c j) * (mlog K r c y' j - mlog K r c y j) - CI K r y y' =
      Fpot K r y' - Fpot K r y + ∑ j, ((w j - c j) * (mlog K r c y' j - mlog K r c y j) +
        w j * (y j - y' j) + w j * Real.log (w j / p j)) := by
    unfold CI DF KLd
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib]
    ring
  rw [hL, hR]
  congr 1
  apply Finset.sum_congr rfl; intro j _
  unfold mlog
  rw [log_div' (hc j) (hw j), log_div' (hc j) (hp j), log_div' (hw j) (hp j),
    log_div' (hw j) (hc j), log_div' (hp j) (hc j)]
  ring

/-- The three-point identity for `D_Ψ`, written in primal variables. -/
lemma three_point (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) {c : J → ℝ}
    (hc : ∀ j, 0 < c j) (y y' z : J → ℝ) :
    DF K r y z - KLd (pmarg K r z) (pmarg K r y) =
      (DF K r y' z - KLd (pmarg K r z) (pmarg K r y')) + CI K r y y' +
        ∑ j, (mlog K r c y' j - mlog K r c y j) * (pmarg K r z j - pmarg K r y' j) := by
  have hp := pmarg_pos hK hr y
  have hw := pmarg_pos hK hr y'
  have hq := pmarg_pos hK hr z
  set p := pmarg K r y
  set w := pmarg K r y'
  set q := pmarg K r z
  have hL : DF K r y z - KLd q p = Fpot K r y - Fpot K r z +
      ∑ j, (-(q j * (y j - z j)) - q j * Real.log (q j / p j)) := by
    unfold DF KLd
    simp only [Finset.sum_sub_distrib, Finset.sum_neg_distrib]
    ring
  have hR : (DF K r y' z - KLd q w) + CI K r y y' +
      ∑ j, (mlog K r c y' j - mlog K r c y j) * (q j - w j) =
      Fpot K r y - Fpot K r z + ∑ j, (-(q j * (y' j - z j)) - q j * Real.log (q j / w j) -
        w j * (y j - y' j) - w j * Real.log (w j / p j) +
        (mlog K r c y' j - mlog K r c y j) * (q j - w j)) := by
    unfold CI DF KLd
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_neg_distrib]
    ring
  rw [hL, hR]
  congr 1
  apply Finset.sum_congr rfl; intro j _
  unfold mlog
  rw [log_div' (hq j) (hp j), log_div' (hq j) (hw j), log_div' (hw j) (hp j),
    log_div' (hw j) (hc j), log_div' (hp j) (hc j)]
  ring

/-- Inequality (3): `CI(y,y') ≥ E_w b + β⁻¹ log E_w e^{-βb}`. -/
theorem CI_lower (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) {c : J → ℝ}
    (hc : ∀ j, 0 < c j) (y y' : J → ℝ) :
    ∑ j, pmarg K r y' j * (mlog K r c y' j - mlog K r c y j) +
        (1 / beta) * Real.log (∑ j, pmarg K r y' j *
          Real.exp (-(beta * (mlog K r c y' j - mlog K r c y j)))) ≤ CI K r y y' := by
  classical
  set w := pmarg K r y'
  set b : J → ℝ := fun j => mlog K r c y' j - mlog K r c y j
  have hw : ∀ j, 0 < w j := pmarg_pos hK hr y'
  have hws : ∑ j, w j = 1 := pmarg_sum hK hrs y'
  set Z := ∑ j, w j * Real.exp (-(beta * b j))
  have hZ : 0 < Z := Finset.sum_pos (fun j _ => mul_pos (hw j) (Real.exp_pos _)) Finset.univ_nonempty
  set qs : J → ℝ := fun j => w j * Real.exp (-(beta * b j)) / Z
  have hqs : ∀ j, 0 < qs j := fun j => div_pos (mul_pos (hw j) (Real.exp_pos _)) hZ
  have hqss : ∑ j, qs j = 1 := by simp only [qs]; rw [← Finset.sum_div, div_self hZ.ne']
  obtain ⟨z, _, hz⟩ := pmarg_surj hK hr hrs (Classical.arbitrary J) hqs hqss
  have htp := three_point (c := c) hK hr hc y y' z
  have h1 := DF_ge_KL hK hr y z
  have h2 := DF_le_KL hK hr hrs hcross lam_ok y' z
  rw [hz] at htp h1 h2
  have hb : 0 < beta := by unfold beta; norm_num
  -- KL(q*‖w) = -β ∑ q* b - log Z.
  have hKL : KLd qs w = -(beta * ∑ j, qs j * b j) - Real.log Z := by
    unfold KLd
    have e : ∀ j, qs j * Real.log (qs j / w j) = -(beta * (qs j * b j)) - qs j * Real.log Z := by
      intro j
      have : qs j / w j = Real.exp (-(beta * b j)) / Z := by
        simp only [qs]; have := hw j; field_simp
      rw [this, Real.log_div (Real.exp_pos _).ne' hZ.ne', Real.log_exp]; ring
    simp_rw [e]
    rw [Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum, ← Finset.sum_mul, hqss]
    ring
  have hkey : CI K r y y' ≥ -(1 / beta) * KLd qs w - ∑ j, b j * (qs j - w j) := by
    have : DF K r y' z - KLd qs w ≤ (1 / beta) * KLd qs w := by linarith
    simp only [b] at *
    linarith
  rw [hKL] at hkey
  have e2 : ∑ j, b j * (qs j - w j) = ∑ j, qs j * b j - ∑ j, w j * b j := by
    rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring
  rw [e2] at hkey
  have : -(1 / beta) * (-(beta * ∑ j, qs j * b j) - Real.log Z) =
      ∑ j, qs j * b j + (1 / beta) * Real.log Z := by field_simp; ring
  rw [this] at hkey
  show ∑ j, w j * b j + 1 / beta * Real.log Z ≤ CI K r y y'
  linarith

/-- Inequality (4) in primal form. -/
theorem Pot_step (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) {c zc : J → ℝ}
    (hc : ∀ j, 0 < c j) (hzc : pmarg K r zc = c) (y y' : J → ℝ) :
    Pot K r c zc y' - Pot K r c zc y ≤
      -∑ j, c j * (mlog K r c y' j - mlog K r c y j) -
        (1 / beta) * Real.log (∑ j, pmarg K r y' j *
          Real.exp (-(beta * (mlog K r c y' j - mlog K r c y j)))) := by
  rw [Pot_increment hK hr hc hzc]
  have := CI_lower hK hr hrs hcross hc y y'
  have e : ∑ j, (pmarg K r y' j - c j) * (mlog K r c y' j - mlog K r c y j) =
      ∑ j, pmarg K r y' j * (mlog K r c y' j - mlog K r c y j) -
        ∑ j, c j * (mlog K r c y' j - mlog K r c y j) := by
    rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring
  rw [e]; linarith

end
end BDRS.CR43
