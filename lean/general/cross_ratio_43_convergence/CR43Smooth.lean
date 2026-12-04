import CR43Inverse
import Mathlib.Analysis.Calculus.Deriv.Prod

/-!
# Relative smoothness through the inverse of `∇F`

The reduced gradient map on gauge coordinates has an invertible derivative, so its global inverse
(from surjectivity and injectivity) is differentiable. Along the straight segment from `p(y)` to
`p(z)` in the simplex the function `D_F(y, ∇F⁻¹(q_s)) - λ KL(q_s‖p(y))` is concave, with value and
slope zero at `s = 0`. This proves `D_F(y,z) ≤ λ KL(p(z)‖p(y))` when `λ (1-κ) ≥ 1`.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap Filter Set
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq J]
variable {K : I → J → ℝ} {r : I → ℝ}

lemma sum_gauge (j0 : J) (f : J → ℝ) : ∑ k : {j // j ≠ j0}, f k.1 = ∑ j, f j - f j0 := by
  rw [← Finset.sum_erase_eq_sub (Finset.mem_univ j0)]
  exact (Finset.sum_subtype (Finset.univ.erase j0) (fun x => by simp) f).symm

lemma eq_of_res_eq (j0 : J) {f g : J → ℝ} (hfg : res j0 f = res j0 g)
    (hs : ∑ j, f j = ∑ j, g j) : f = g := by
  have hk : ∀ k : {j // j ≠ j0}, f k.1 = g k.1 := fun k => congrFun hfg k
  have h0 : f j0 = g j0 := by
    have h1 := sum_gauge j0 f; have h2 := sum_gauge j0 g
    have : ∑ k : {j // j ≠ j0}, f k.1 = ∑ k : {j // j ≠ j0}, g k.1 :=
      Finset.sum_congr rfl fun k _ => hk k
    linarith
  funext j; by_cases h : j = j0
  · subst h; exact h0
  · exact hk ⟨j, h⟩

/-! ## Smoothness and derivatives -/

lemma rowSum_contDiff (i : I) : ContDiff ℝ 1 fun x : J → ℝ => rowSum K x i :=
  ContDiff.sum fun j _ => contDiff_const.mul ((contDiff_apply ℝ (fun _ => ℝ) j).exp)

lemma pmarg_contDiff (hK : ∀ i j, 0 < K i j) : ContDiff ℝ 1 fun x : J → ℝ => pmarg K r x := by
  apply contDiff_pi.2; intro j
  apply ContDiff.sum; intro i _
  exact contDiff_const.mul ((contDiff_const.mul ((contDiff_apply ℝ (fun _ => ℝ) j).exp)).div
    (rowSum_contDiff i) fun x => (rowSum_pos hK x i).ne')

lemma Fpot_contDiff (hK : ∀ i j, 0 < K i j) : ContDiff ℝ 1 fun x : J → ℝ => Fpot K r x :=
  ContDiff.sum fun i _ => contDiff_const.mul ((rowSum_contDiff i).log fun x => (rowSum_pos hK x i).ne')

lemma lineAt_eq (x v : J → ℝ) (t : ℝ) : lineAt x v t = x + t • v := by
  funext j; simp [lineAt]

lemma line_hasDerivAt (x v : J → ℝ) (t : ℝ) : HasDerivAt (fun t : ℝ => x + t • v) v t := by
  simpa using ((hasDerivAt_id t).smul_const v).const_add x

lemma pmarg_fderiv (hK : ∀ i j, 0 < K i j) (x v : J → ℝ) :
    fderiv ℝ (fun x => pmarg K r x) x v = hessV K r x v := by
  have h1 := ((pmarg_contDiff (r := r) hK).differentiable one_ne_zero
    (x + (0:ℝ) • v)).hasFDerivAt.comp_hasDerivAt (0:ℝ) (line_hasDerivAt x v 0)
  simp only [zero_smul, add_zero] at h1
  funext j
  have h2 := (hasDerivAt_pi.1 h1) j
  have h3 := pmarg_line_deriv (r := r) hK x v 0 j
  have hl0 : lineAt x v 0 = x := by funext j; simp [lineAt]
  rw [hl0] at h3
  have hfun : (fun u => pmarg K r (lineAt x v u) j) =
      fun t => ((fun x => pmarg K r x) ∘ fun t => x + t • v) t j := by
    funext t; simp [lineAt_eq]
  rw [hfun] at h3
  exact h2.unique h3

lemma Fpot_fderiv (hK : ∀ i j, 0 < K i j) (x v : J → ℝ) :
    fderiv ℝ (fun x => Fpot K r x) x v = ∑ j, pmarg K r x j * v j := by
  have h1 := ((Fpot_contDiff (r := r) hK).differentiable one_ne_zero
    (x + (0:ℝ) • v)).hasFDerivAt.comp_hasDerivAt (0:ℝ) (line_hasDerivAt x v 0)
  simp only [zero_smul, add_zero] at h1
  have h3 := Fpot_line_deriv (r := r) hK x v 0
  have hl0 : lineAt x v 0 = x := by funext j; simp [lineAt]
  rw [hl0] at h3
  have hfun : (fun u => Fpot K r (lineAt x v u)) = (fun x => Fpot K r x) ∘ fun t => x + t • v := by
    funext t; simp [lineAt_eq]
  rw [hfun] at h3
  exact h1.unique h3

/-! ## The reduced gradient map -/

def resL (j0 : J) : (J → ℝ) →ₗ[ℝ] Gauge j0 where
  toFun := res j0
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

def resCL (j0 : J) : (J → ℝ) →L[ℝ] Gauge j0 := LinearMap.toContinuousLinearMap (resL j0)

/-- The reduced gradient map. -/
def Phi (K : I → J → ℝ) (r : I → ℝ) (j0 : J) (e : Gauge j0) : Gauge j0 :=
  res j0 (pmarg K r (emb j0 e))

/-- Its derivative. -/
def LPhi (K : I → J → ℝ) (r : I → ℝ) (j0 : J) (e : Gauge j0) : Gauge j0 →L[ℝ] Gauge j0 :=
  (resCL j0).comp ((fderiv ℝ (fun x => pmarg K r x) (emb j0 e)).comp (embCL j0))

lemma LPhi_apply (hK : ∀ i j, 0 < K i j) (j0 : J) (e v : Gauge j0) :
    LPhi K r j0 e v = res j0 (hessV K r (emb j0 e) (emb j0 v)) := by
  simp only [LPhi, ContinuousLinearMap.comp_apply, embCL_apply]
  rw [pmarg_fderiv hK]; rfl

lemma Phi_contDiff (hK : ∀ i j, 0 < K i j) (j0 : J) : ContDiff ℝ 1 (Phi K r j0) :=
  (resCL j0).contDiff.comp ((pmarg_contDiff hK).comp (embCL j0).contDiff)

lemma Phi_hasFDerivAt (hK : ∀ i j, 0 < K i j) (j0 : J) (e : Gauge j0) :
    HasFDerivAt (Phi K r j0) (LPhi K r j0 e) e := by
  have h := ((pmarg_contDiff (r := r) hK).differentiable one_ne_zero (emb j0 e)).hasFDerivAt
  exact (resCL j0).hasFDerivAt.comp e (h.comp e (embCL j0).hasFDerivAt)

lemma LPhi_injective (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (e : Gauge j0) :
    Function.Injective (LPhi K r j0 e) := by
  suffices hz : ∀ v, LPhi K r j0 e v = 0 → v = 0 by
    intro v w hvw
    exact sub_eq_zero.1 (hz (v - w) (by rw [map_sub, hvw, sub_self]))
  intro v hv
  have hv' : res j0 (hessV K r (emb j0 e) (emb j0 v)) = res j0 (fun _ => 0) := by
    rw [← LPhi_apply hK]; exact hv
  have hzero := eq_of_res_eq j0 hv' (by rw [hessV_sum hK]; simp)
  have hQ : hessQ K r (emb j0 e) (emb j0 v) = 0 := by
    rw [← hessV_dot, hzero]; simp
  have hl := hess_lower hK hr hrs hcross (emb j0 e) (emb j0 v)
  rw [hQ] at hl
  have hκ : 0 < 1 - kappa := by linarith [kappa_lt_one]
  have hp := pmarg_pos hK hr (emb j0 e)
  have hps := pmarg_sum hK hrs (emb j0 e)
  have hvar : wvar (pmarg K r (emb j0 e)) (emb j0 v) ≤ 0 := by nlinarith
  rw [wvar_eq hps] at hvar
  set m := wmean (pmarg K r (emb j0 e)) (emb j0 v)
  have hconst : ∀ j, emb j0 v j = m := by
    intro j
    have hnn : ∀ k, 0 ≤ pmarg K r (emb j0 e) k * (emb j0 v k - m) ^ 2 :=
      fun k => mul_nonneg (hp k).le (sq_nonneg _)
    have h0 := le_antisymm hvar (Finset.sum_nonneg fun k _ => hnn k)
    have := (Finset.sum_eq_zero_iff_of_nonneg fun k _ => hnn k).1 h0 j (Finset.mem_univ _)
    have := (mul_eq_zero.1 this).resolve_left (hp j).ne'
    nlinarith [sq_nonneg (emb j0 v j - m)]
  funext k
  have h1 := hconst k.1
  have h2 := hconst j0
  rw [emb_j0] at h2
  have hk : emb j0 v k.1 = v k := by simp [emb, k.2]
  rw [hk] at h1
  simp only [Pi.zero_apply]; linarith

/-- The derivative as a continuous linear equivalence. -/
def LPhiEquiv (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (e : Gauge j0) :
    Gauge j0 ≃L[ℝ] Gauge j0 :=
  (LinearEquiv.ofInjectiveEndo (LPhi K r j0 e : Gauge j0 →ₗ[ℝ] Gauge j0)
    (LPhi_injective hK hr hrs hcross j0 e)).toContinuousLinearEquiv

lemma LPhiEquiv_coe (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (e : Gauge j0) :
    (LPhiEquiv hK hr hrs hcross j0 e : Gauge j0 →L[ℝ] Gauge j0) = LPhi K r j0 e := by
  ext v; rfl

/-! ## The global inverse -/

def Valid (q : J → ℝ) : Prop := (∀ j, 0 < q j) ∧ ∑ j, q j = 1

open Classical in
/-- The inverse of `p` on the open simplex, normalized by `x j₀ = 0`. -/
def Zq (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1) (j0 : J)
    (q : J → ℝ) : J → ℝ :=
  if h : Valid q then Classical.choose (pmarg_surj hK hr hrs j0 h.1 h.2) else 0

lemma Zq_spec (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1) (j0 : J)
    {q : J → ℝ} (hq : Valid q) :
    Zq hK hr hrs j0 q j0 = 0 ∧ pmarg K r (Zq hK hr hrs j0 q) = q := by
  unfold Zq; rw [dif_pos hq]
  exact Classical.choose_spec (pmarg_surj hK hr hrs j0 hq.1 hq.2)

lemma eq_of_pmarg_eq (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) {x y : J → ℝ}
    (hx : x j0 = 0) (hy : y j0 = 0) (h : pmarg K r x = pmarg K r y) : x = y := by
  have := pmarg_inj hK hr hrs hcross h
  funext j; have := this j j0; rw [hx, hy] at this; linarith

lemma valid_pmarg (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (x : J → ℝ) : Valid (pmarg K r x) := ⟨pmarg_pos hK hr x, pmarg_sum hK hrs x⟩

/-- Rebuild a probability vector from its gauge coordinates. -/
def qOf (j0 : J) (e : Gauge j0) : J → ℝ :=
  fun j => if h : j = j0 then 1 - ∑ k, e k else e ⟨j, h⟩

lemma qOf_res (j0 : J) {q : J → ℝ} (hq : ∑ j, q j = 1) : qOf j0 (res j0 q) = q := by
  funext j; by_cases h : j = j0
  · subst h; simp only [qOf, dif_pos rfl, res]; rw [sum_gauge]; linarith
  · simp [qOf, h, res]

/-- The global left inverse of `Phi`. -/
def gInv (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1) (j0 : J)
    (e : Gauge j0) : Gauge j0 :=
  res j0 (Zq hK hr hrs j0 (qOf j0 e))

lemma gInv_Phi (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (e : Gauge j0) :
    gInv hK hr hrs j0 (Phi K r j0 e) = e := by
  unfold gInv Phi
  rw [qOf_res j0 (pmarg_sum hK hrs _)]
  have hv := valid_pmarg hK hr hrs (emb j0 e)
  obtain ⟨h0, hp⟩ := Zq_spec hK hr hrs j0 hv
  rw [eq_of_pmarg_eq hK hr hrs hcross j0 h0 (emb_j0 j0 e) hp, res_emb]

lemma gInv_hasStrictFDerivAt (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (j0 : J) (a : Gauge j0) :
    HasStrictFDerivAt (gInv hK hr hrs j0)
      ((LPhiEquiv hK hr hrs hcross j0 a).symm : Gauge j0 →L[ℝ] Gauge j0) (Phi K r j0 a) := by
  have hs : HasStrictFDerivAt (Phi K r j0)
      ((LPhiEquiv hK hr hrs hcross j0 a : Gauge j0 →L[ℝ] Gauge j0)) a := by
    rw [LPhiEquiv_coe]
    exact (Phi_contDiff hK j0).contDiffAt.hasStrictFDerivAt' (Phi_hasFDerivAt hK j0 a) one_ne_zero
  exact hs.to_local_left_inverse (Filter.Eventually.of_forall fun e => gInv_Phi hK hr hrs hcross j0 e)

/-! ## The dual quadratic bound -/

lemma dual_quad (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) {lam : ℝ}
    (hlam : 1 ≤ lam * (1 - kappa)) (x h : J → ℝ) :
    hessQ K r x h ≤ lam * ∑ j, hessV K r x h j ^ 2 / pmarg K r x j := by
  set p := pmarg K r x
  set u := hessV K r x h
  have hp := pmarg_pos hK hr x
  have hps := pmarg_sum hK hrs x
  set Q := hessQ K r x h
  have hQ0 : 0 ≤ Q := hessQ_nonneg hK hr x h
  have hl := hess_lower hK hr hrs hcross x h
  have hκ : 0 < 1 - kappa := by linarith [kappa_lt_one]
  have hu0 : ∑ j, u j = 0 := hessV_sum hK x h
  have hQu : ∑ j, h j * u j = Q := hessV_dot x h
  -- Σ u²/p ≥ 2 s Q - s² Var for every s.
  have hcs : ∀ s, 2 * s * Q - s ^ 2 * wvar p h ≤ ∑ j, u j ^ 2 / p j := by
    intro s
    have hj := weighted_var_nonneg (fun j => (hp j).le) hps (fun j => u j / p j - s * h j)
    have e1 : ∑ j, p j * (u j / p j - s * h j) = -(s * wmean p h) := by
      have : ∀ j, p j * (u j / p j - s * h j) = u j - s * (p j * h j) := by
        intro j; rw [mul_sub, mul_div_cancel₀ _ (hp j).ne']; ring
      simp_rw [this]; rw [Finset.sum_sub_distrib, hu0, ← Finset.mul_sum]; unfold wmean; ring
    have e2 : ∑ j, p j * (u j / p j - s * h j) ^ 2 =
        ∑ j, u j ^ 2 / p j - 2 * s * ∑ j, h j * u j + s ^ 2 * ∑ j, p j * h j ^ 2 := by
      have : ∀ j, p j * (u j / p j - s * h j) ^ 2 =
          u j ^ 2 / p j - 2 * s * (h j * u j) + s ^ 2 * (p j * h j ^ 2) := by
        intro j
        rw [show p j * (u j / p j - s * h j) ^ 2 = (p j * (u j / p j)) * (u j / p j) -
          2 * s * (h j * (p j * (u j / p j))) + s ^ 2 * (p j * h j ^ 2) by ring,
          mul_div_cancel₀ _ (hp j).ne']
        ring
      simp_rw [this]
      rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
    rw [e1, e2, hQu] at hj
    unfold wvar
    nlinarith [hj]
  have h1 := hcs (1 - kappa)
  have hvar : (1 - kappa) * wvar p h ≤ Q := hl
  have h2 : (1 - kappa) * Q ≤ ∑ j, u j ^ 2 / p j := by nlinarith
  have hlam0 : 0 ≤ lam := by
    by_contra hc; push_neg at hc; nlinarith
  calc Q ≤ lam * (1 - kappa) * Q := by nlinarith
    _ = lam * ((1 - kappa) * Q) := by ring
    _ ≤ lam * ∑ j, u j ^ 2 / p j := mul_le_mul_of_nonneg_left h2 hlam0

end
end BDRS.CR43
