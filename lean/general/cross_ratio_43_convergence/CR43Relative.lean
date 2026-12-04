import CR43Smooth

/-!
# Relative smoothness: `D_F(y,z) ≤ λ KL(p(z)‖p(y))`
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap Filter Set
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
variable {K : I → J → ℝ} {r : I → ℝ}

/-- Inequality (ii'): with `λ (1-κ) ≥ 1`, `D_F(y,z) ≤ λ KL(p(z)‖p(y))`. -/
theorem DF_le_KL (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) {lam : ℝ}
    (hlam : 1 ≤ lam * (1 - kappa)) (y z : J → ℝ) :
    DF K r y z ≤ lam * KLd (pmarg K r z) (pmarg K r y) := by
  classical
  set j0 : J := Classical.arbitrary J
  set w := pmarg K r y
  set q := pmarg K r z
  have hw : ∀ j, 0 < w j := pmarg_pos hK hr y
  have hq : ∀ j, 0 < q j := pmarg_pos hK hr z
  have hws : ∑ j, w j = 1 := pmarg_sum hK hrs y
  have hqs : ∑ j, q j = 1 := pmarg_sum hK hrs z
  set u : J → ℝ := fun j => q j - w j
  have hu0 : ∑ j, u j = 0 := by simp only [u]; rw [Finset.sum_sub_distrib, hqs, hws]; ring
  let qs : ℝ → J → ℝ := fun s j => w j + s * u j
  have hqs_sum : ∀ s, ∑ j, qs s j = 1 := by
    intro s; simp only [qs]; rw [Finset.sum_add_distrib, ← Finset.mul_sum, hu0, hws]; ring
  have hqs_der : ∀ s j, HasDerivAt (fun t => qs t j) (u j) s := by
    intro s j
    exact (((hasDerivAt_id s).mul_const (u j)).const_add (w j)).congr_deriv (by simp)
  let S : Set ℝ := {s | ∀ j, 0 < qs s j}
  have hSopen : IsOpen S := by
    have : S = ⋂ j, {s : ℝ | 0 < qs s j} := by ext s; simp [S]
    rw [this]
    exact isOpen_iInter_of_finite fun j =>
      isOpen_lt continuous_const ((continuous_const.add (continuous_id.mul continuous_const)))
  have hIcc : Icc (0:ℝ) 1 ⊆ S := by
    intro s hs j
    have e : qs s j = (1 - s) * w j + s * q j := by simp only [qs, u]; ring
    rw [e]
    rcases eq_or_lt_of_le hs.2 with h1 | h1
    · rw [h1]; simp [hq j]
    · have := mul_pos (sub_pos.2 h1) (hw j); have := mul_nonneg hs.1 (hq j).le; linarith
  have hvalid : ∀ s ∈ S, Valid (qs s) := fun s hs => ⟨hs, hqs_sum s⟩
  let c : ℝ → J → ℝ := fun s => Zq hK hr hrs j0 (qs s)
  have hcspec : ∀ s ∈ S, c s j0 = 0 ∧ pmarg K r (c s) = qs s :=
    fun s hs => Zq_spec hK hr hrs j0 (hvalid s hs)
  -- The curve `c` is differentiable, and `F''(c) ċ = u`.
  have hcd : ∀ s ∈ S, ∃ cd : J → ℝ, HasDerivAt c cd s ∧ hessV K r (c s) cd = u := by
    intro s hs
    set a := res j0 (c s)
    have hea : emb j0 a = c s := emb_res j0 (hcspec s hs).1
    have hPhia : Phi K r j0 a = res j0 (qs s) := by unfold Phi; rw [hea, (hcspec s hs).2]
    have hg := (gInv_hasStrictFDerivAt hK hr hrs hcross j0 a).hasFDerivAt
    rw [hPhia] at hg
    let β : ℝ → Gauge j0 := fun t => res j0 (qs t)
    have hβ : HasDerivAt β (res j0 u) s := hasDerivAt_pi.2 fun k => hqs_der s k.1
    have hcomp := hg.comp_hasDerivAt s hβ
    have hemb := (embCL j0).hasFDerivAt.comp_hasDerivAt s hcomp
    have hev : (fun t => embCL j0 ((gInv hK hr hrs j0 ∘ β) t)) =ᶠ[𝓝 s] c := by
      filter_upwards [hSopen.mem_nhds hs] with t ht
      simp only [Function.comp, embCL_apply, β, gInv]
      rw [qOf_res j0 (hqs_sum t), emb_res j0 (hcspec t ht).1]
    refine ⟨_, hemb.congr_of_eventuallyEq hev.symm, ?_⟩
    set v := (LPhiEquiv hK hr hrs hcross j0 a).symm (res j0 u)
    have hLv : LPhi K r j0 a v = res j0 u := by
      rw [← LPhiEquiv_coe hK hr hrs hcross]
      simp [v]
    rw [LPhi_apply hK, hea] at hLv
    have := eq_of_res_eq j0 hLv (by rw [hessV_sum hK, hu0])
    convert this using 2
    simp [embCL_apply, v]
  -- The function and its derivative.
  let φ : ℝ → ℝ := fun s => DF K r y (c s) - lam * KLd (qs s) w
  let φ' : ℝ → ℝ := fun s =>
    ∑ j, u j * (c s j - y j) - lam * ∑ j, u j * Real.log (qs s j / w j)
  have hlogder : ∀ s ∈ S, ∀ j, HasDerivAt (fun t => Real.log (qs t j / w j)) (u j / qs s j) s := by
    intro s hs j
    have h1 := ((hqs_der s j).div_const (w j)).log (div_pos (hs j) (hw j)).ne'
    convert h1 using 1
    rw [div_div_div_cancel_right₀ (hw j).ne']
  have hφ : ∀ s ∈ S, HasDerivAt φ (φ' s) s := by
    intro s hs
    obtain ⟨cd, hc, _⟩ := hcd s hs
    have hF := ((Fpot_contDiff (r := r) hK).differentiable one_ne_zero (c s)).hasFDerivAt.comp_hasDerivAt s hc
    rw [Fpot_fderiv hK] at hF
    have hlin : HasDerivAt (fun t => ∑ j, qs t j * (y j - c t j))
        (∑ j, (u j * (y j - c s j) + qs s j * (-cd j))) s := by
      apply HasDerivAt.fun_sum; intro j _
      exact (hqs_der s j).mul ((hasDerivAt_const s (y j)).sub (hasDerivAt_pi.1 hc j)) |>.congr_deriv
        (by simp only [Pi.sub_apply]; ring)
    have hKL : HasDerivAt (fun t => KLd (qs t) w)
        (∑ j, (u j * Real.log (qs s j / w j) + qs s j * (u j / qs s j))) s := by
      unfold KLd
      apply HasDerivAt.fun_sum; intro j _
      exact (hqs_der s j).mul (hlogder s hs j)
    have hDF : (fun t => DF K r y (c t)) =ᶠ[𝓝 s]
        fun t => Fpot K r y - Fpot K r (c t) - ∑ j, qs t j * (y j - c t j) := by
      filter_upwards [hSopen.mem_nhds hs] with t ht
      simp only [DF, (hcspec t ht).2]
    have hDF' : HasDerivAt (fun t => DF K r y (c t))
        (0 - ∑ j, pmarg K r (c s) j * cd j - ∑ j, (u j * (y j - c s j) + qs s j * (-cd j))) s :=
      ((((hasDerivAt_const s (Fpot K r y)).sub hF).sub hlin)).congr_of_eventuallyEq hDF
    have hall := hDF'.sub (hKL.const_mul lam)
    convert hall using 1
    simp only [φ', (hcspec s hs).2]
    have e1 : ∑ j, qs s j * (u j / qs s j) = 0 := by
      rw [← hu0]; apply Finset.sum_congr rfl; intro j _; have := hs j; field_simp
    simp only [Finset.sum_add_distrib]
    rw [e1]
    have e2 : ∑ j, u j * (c s j - y j) = -∑ j, u j * (y j - c s j) := by
      rw [← Finset.sum_neg_distrib]; apply Finset.sum_congr rfl; intro j _; ring
    have e3 : ∑ j, qs s j * -cd j = -∑ j, qs s j * cd j := by
      rw [← Finset.sum_neg_distrib]; apply Finset.sum_congr rfl; intro j _; ring
    rw [e2, e3]; ring
  have hφ' : ∀ s ∈ S, ∃ d, HasDerivAt φ' d s ∧ d ≤ 0 := by
    intro s hs
    obtain ⟨cd, hc, hcv⟩ := hcd s hs
    refine ⟨∑ j, u j * cd j - lam * ∑ j, u j * (u j / qs s j), ?_, ?_⟩
    · have h1 : HasDerivAt (fun t => ∑ j, u j * (c t j - y j)) (∑ j, u j * cd j) s := by
        apply HasDerivAt.fun_sum; intro j _
        exact ((hasDerivAt_pi.1 hc j).sub_const (y j)).const_mul (u j)
      have h2 : HasDerivAt (fun t => ∑ j, u j * Real.log (qs t j / w j))
          (∑ j, u j * (u j / qs s j)) s := by
        apply HasDerivAt.fun_sum; intro j _
        exact (hlogder s hs j).const_mul (u j)
      exact h1.sub (h2.const_mul lam)
    · have hQ : ∑ j, u j * cd j = hessQ K r (c s) cd := by
        rw [← hessV_dot, hcv]; apply Finset.sum_congr rfl; intro j _; ring
      have hdq := dual_quad hK hr hrs hcross hlam (c s) cd
      rw [hcv, (hcspec s hs).2] at hdq
      have e : ∑ j, u j * (u j / qs s j) = ∑ j, u j ^ 2 / qs s j := by
        apply Finset.sum_congr rfl; intro j _; ring
      rw [hQ, e]; linarith
  -- Values at s = 0.
  have hc0 : c 0 = fun j => y j + -y j0 := by
    have h0 : 0 ∈ S := hIcc ⟨le_rfl, zero_le_one⟩
    have hp : pmarg K r (c 0) = pmarg K r y := by
      rw [(hcspec 0 h0).2]; funext j; simp [qs, w]
    have := pmarg_inj hK hr hrs hcross hp
    funext j
    have h := this j j0
    rw [(hcspec 0 h0).1] at h
    linarith
  have hc1 : c 1 = fun j => z j + -z j0 := by
    have h1 : (1:ℝ) ∈ S := hIcc ⟨zero_le_one, le_rfl⟩
    have hp : pmarg K r (c 1) = pmarg K r z := by
      rw [(hcspec 1 h1).2]; funext j; simp [qs, u, q]
    have := pmarg_inj hK hr hrs hcross hp
    funext j
    have h := this j j0
    rw [(hcspec 1 h1).1] at h
    linarith
  have hφ'0 : φ' 0 = 0 := by
    simp only [φ', hc0]
    have e1 : ∑ j, u j * (y j + -y j0 - y j) = 0 := by
      have : ∀ j, u j * (y j + -y j0 - y j) = -y j0 * u j := by intro j; ring
      simp_rw [this]; rw [← Finset.mul_sum, hu0, mul_zero]
    have e2 : ∑ j, u j * Real.log (qs 0 j / w j) = 0 := by
      apply Finset.sum_eq_zero; intro j _
      simp [qs, div_self (hw j).ne']
    rw [e1, e2]; ring
  -- Antitonicity on [0,1].
  have hcontφ' : ContinuousOn φ' (Icc 0 1) := fun s hs =>
    (hφ' s (hIcc hs)).choose_spec.1.continuousAt.continuousWithinAt
  have hanti' : AntitoneOn φ' (Icc 0 1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc 0 1) hcontφ'
    · intro s hs
      exact (hφ' s (hIcc (interior_subset hs))).choose_spec.1.differentiableAt.differentiableWithinAt
    · intro s hs
      obtain ⟨d, hd, hd0⟩ := hφ' s (hIcc (interior_subset hs))
      rw [hd.deriv]; exact hd0
  have hφ'nonpos : ∀ s ∈ Icc (0:ℝ) 1, φ' s ≤ 0 := by
    intro s hs
    have := hanti' ⟨le_rfl, zero_le_one⟩ hs hs.1
    rw [hφ'0] at this; exact this
  have hanti : AntitoneOn φ (Icc 0 1) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc 0 1)
    · exact fun s hs => (hφ s (hIcc hs)).continuousAt.continuousWithinAt
    · exact fun s hs => (hφ s (hIcc (interior_subset hs))).differentiableAt.differentiableWithinAt
    · intro s hs
      rw [(hφ s (hIcc (interior_subset hs))).deriv]
      exact hφ'nonpos s (interior_subset hs)
  have hmono := hanti ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩ zero_le_one
  have hφ0 : φ 0 = 0 := by
    simp only [φ, hc0]
    rw [DF_shift_right hK hrs, DF_self]
    have : KLd (qs 0) w = 0 := by
      unfold KLd; apply Finset.sum_eq_zero; intro j _
      simp [qs, div_self (hw j).ne']
    rw [this]; ring
  have hφ1 : φ 1 = DF K r y z - lam * KLd q w := by
    simp only [φ, hc1]
    rw [DF_shift_right hK hrs]
    have : qs 1 = q := by funext j; simp [qs, u]
    rw [this]
  rw [hφ0, hφ1] at hmono
  linarith

end
end BDRS.CR43
