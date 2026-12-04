import CR43Dual
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# The inverse of `∇F` and relative smoothness

`p = ∇F` maps the gauge `{x | x j₀ = 0}` bijectively onto the open simplex, and its inverse is
differentiable. Along the segment from `p(y)` to `p(z)` in the simplex, the function
`D_F(y, ∇F⁻¹(q_s)) - λ KL(q_s‖p(y))` is concave, which proves `D_F(y,z) ≤ λ KL(p(z)‖p(y))`
whenever `λ(1-κ) ≥ 1`.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap Filter Set
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq J]
variable {K : I → J → ℝ} {r : I → ℝ}

/-! ## Surjectivity onto the open simplex -/

lemma Fpot_ge (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    {κm : ℝ} (hκm : 0 < κm) (hmin : ∀ i j, κm ≤ K i j) (x : J → ℝ) (m : J) :
    Real.log κm + x m ≤ Fpot K r x := by
  unfold Fpot
  calc Real.log κm + x m = ∑ i, r i * (Real.log κm + x m) := by rw [← Finset.sum_mul, hrs, one_mul]
    _ ≤ _ := by
      apply Finset.sum_le_sum; intro i _
      apply mul_le_mul_of_nonneg_left _ (hr i).le
      rw [← Real.log_exp (x m), ← Real.log_mul hκm.ne' (Real.exp_pos _).ne']
      apply Real.log_le_log (mul_pos hκm (Real.exp_pos _))
      unfold rowSum
      calc κm * Real.exp (x m) ≤ K i m * Real.exp (x m) :=
            mul_le_mul_of_nonneg_right (hmin i m) (Real.exp_pos _).le
        _ ≤ _ := Finset.single_le_sum (f := fun j => K i j * Real.exp (x j))
            (fun j _ => (mul_pos (hK i j) (Real.exp_pos _)).le) (Finset.mem_univ m)

lemma rowSum_continuous (i : I) : Continuous fun x : J → ℝ => rowSum K x i :=
  continuous_finsetSum _ fun j _ => continuous_const.mul ((continuous_apply j).rexp)

lemma Fpot_continuous (hK : ∀ i j, 0 < K i j) : Continuous fun x : J → ℝ => Fpot K r x :=
  continuous_finsetSum _ fun i _ =>
    continuous_const.mul ((rowSum_continuous i).log fun x => (rowSum_pos hK x i).ne')

/-- The gauge coordinates. -/
abbrev Gauge (j0 : J) := {j // j ≠ j0} → ℝ

def emb (j0 : J) (e : Gauge j0) : J → ℝ := fun j => if h : j = j0 then 0 else e ⟨j, h⟩
def res (j0 : J) (x : J → ℝ) : Gauge j0 := fun k => x k.1

lemma emb_j0 (j0 : J) (e : Gauge j0) : emb j0 e j0 = 0 := by simp [emb]
lemma res_emb (j0 : J) (e : Gauge j0) : res j0 (emb j0 e) = e := by
  funext k; simp [res, emb, k.2]
lemma emb_res (j0 : J) {x : J → ℝ} (hx : x j0 = 0) : emb j0 (res j0 x) = x := by
  funext j; by_cases h : j = j0
  · subst h; simp [emb, hx]
  · simp [emb, res, h]

/-- `emb` as a linear map. -/
def embL (j0 : J) : Gauge j0 →ₗ[ℝ] (J → ℝ) where
  toFun := emb j0
  map_add' a b := by funext j; by_cases h : j = j0 <;> simp [emb, h]
  map_smul' c a := by funext j; by_cases h : j = j0 <;> simp [emb, h]

def embCL (j0 : J) : Gauge j0 →L[ℝ] (J → ℝ) := LinearMap.toContinuousLinearMap (embL j0)

lemma embCL_apply (j0 : J) (e : Gauge j0) : embCL j0 e = emb j0 e := rfl

lemma emb_continuous (j0 : J) : Continuous (emb j0) := (embCL j0).continuous

lemma abs_le_of_emb (j0 : J) (e : Gauge j0) (k : {j // j ≠ j0}) :
    ∃ a b : J, |e k| ≤ emb j0 e a - emb j0 e b := by
  have hk : emb j0 e k.1 = e k := by simp [emb, k.2]
  rcases le_or_gt 0 (e k) with h | h
  · exact ⟨k.1, j0, by rw [abs_of_nonneg h, hk, emb_j0]; ring_nf; rfl⟩
  · exact ⟨j0, k.1, by rw [abs_of_neg h, hk, emb_j0]; linarith⟩

/-- Every positive probability vector is a marginal `p(x)` with `x j₀ = 0`. -/
theorem pmarg_surj (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (j0 : J) {q : J → ℝ} (hq : ∀ j, 0 < q j) (hqs : ∑ j, q j = 1) :
    ∃ x : J → ℝ, x j0 = 0 ∧ pmarg K r x = q := by
  let G : (J → ℝ) → ℝ := fun x => Fpot K r x - ∑ j, q j * x j
  obtain ⟨κm, hκm, hmin⟩ : ∃ κm, 0 < κm ∧ ∀ i j, κm ≤ K i j := by
    obtain ⟨p, _, hp⟩ := Finset.exists_min_image (Finset.univ : Finset (I × J))
      (fun p => K p.1 p.2) Finset.univ_nonempty
    exact ⟨K p.1 p.2, hK _ _, fun i j => hp (i, j) (Finset.mem_univ _)⟩
  obtain ⟨jq, _, hjq⟩ := Finset.exists_min_image Finset.univ q Finset.univ_nonempty
  have hqm : 0 < q jq := hq jq
  -- Lower bound: G x ≥ log κm + q_min (x a - x b).
  have hlow : ∀ x : J → ℝ, ∀ a b : J, Real.log κm + q jq * (x a - x b) ≤ G x := by
    intro x a b
    obtain ⟨m, _, hm⟩ := Finset.exists_max_image Finset.univ x Finset.univ_nonempty
    have hF := Fpot_ge hK hr hrs hκm hmin x m
    have hsum : q jq * (x a - x b) ≤ x m - ∑ j, q j * x j := by
      have e : x m - ∑ j, q j * x j = ∑ j, q j * (x m - x j) := by
        rw [show ∑ j, q j * (x m - x j) = (∑ j, q j) * x m - ∑ j, q j * x j by
          rw [Finset.sum_mul, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring]
        rw [hqs]; ring
      rw [e]
      have hb : q jq * (x a - x b) ≤ q b * (x m - x b) := by
        have h1 : x a - x b ≤ x m - x b := by linarith [hm a (Finset.mem_univ _)]
        have h2 : 0 ≤ x m - x b := by linarith [hm b (Finset.mem_univ _)]
        have h3 : q jq ≤ q b := hjq b (Finset.mem_univ _)
        rcases le_or_gt (x a - x b) 0 with h4 | h4
        · nlinarith [hq b]
        · nlinarith
      exact hb.trans (Finset.single_le_sum (f := fun j => q j * (x m - x j))
        (fun j _ => mul_nonneg (hq j).le (by linarith [hm j (Finset.mem_univ _)])) (Finset.mem_univ b))
    simp only [G]; linarith
  have hcont : Continuous fun e : Gauge j0 => G (emb j0 e) :=
    ((Fpot_continuous hK).sub (continuous_finsetSum _ fun j _ =>
      continuous_const.mul (continuous_apply j))).comp (emb_continuous j0)
  have hcoer : Tendsto (fun e : Gauge j0 => G (emb j0 e)) (cocompact _) atTop := by
    have h1 : Tendsto (fun e : Gauge j0 => Real.log κm + q jq * ‖e‖) (cocompact _) atTop :=
      tendsto_atTop_add_const_left _ _ (tendsto_norm_cocompact_atTop.const_mul_atTop hqm)
    refine tendsto_atTop_mono (fun e => ?_) h1
    have hn : ‖e‖ ≤ (G (emb j0 e) - Real.log κm) / q jq := by
      apply (pi_norm_le_iff_of_nonneg (div_nonneg (by
        have := hlow (emb j0 e) j0 j0; simp at this; linarith) hqm.le)).2
      intro k
      obtain ⟨a, b, hab⟩ := abs_le_of_emb j0 e k
      rw [Real.norm_eq_abs, le_div_iff₀ hqm]
      have := hlow (emb j0 e) a b
      nlinarith
    rw [le_div_iff₀ hqm] at hn
    linarith
  obtain ⟨e0, he0⟩ := hcont.exists_forall_le hcoer
  set x0 := emb j0 e0
  have hshiftG : ∀ x : J → ℝ, ∀ a, G (fun j => x j + a) = G x := by
    intro x a
    simp only [G]
    rw [Fpot_shift hK hrs]
    have : ∑ j, q j * (x j + a) = ∑ j, q j * x j + a := by
      rw [show ∑ j, q j * (x j + a) = ∑ j, q j * x j + (∑ j, q j) * a by
        rw [Finset.sum_mul, ← Finset.sum_add_distrib]; apply Finset.sum_congr rfl; intro j _; ring, hqs]
      ring
    rw [this]; ring
  have hglob : ∀ x : J → ℝ, G x0 ≤ G x := by
    intro x
    have h1 : G x = G (fun j => x j + -x j0) := (hshiftG x _).symm
    have h2 : (fun j => x j + -x j0) = emb j0 (res j0 (fun j => x j + -x j0)) :=
      (emb_res j0 (by simp)).symm
    rw [h1, h2]; exact he0 _
  refine ⟨x0, emb_j0 j0 e0, ?_⟩
  funext k
  let δ : J → ℝ := fun j => if j = k then 1 else 0
  have hd : HasDerivAt (fun t => G (lineAt x0 δ t)) (pmarg K r x0 k - q k) 0 := by
    have h1 := Fpot_line_deriv (r := r) hK x0 δ 0
    have h2 : HasDerivAt (fun t => ∑ j, q j * lineAt x0 δ t j) (∑ j, q j * δ j) 0 := by
      apply HasDerivAt.fun_sum; intro j _
      exact (((hasDerivAt_id (0:ℝ)).mul_const (δ j)).const_add (x0 j)).const_mul (q j) |>.congr_deriv
        (by simp)
    have h3 := h1.sub h2
    have hl0 : lineAt x0 δ 0 = x0 := by funext j; simp [lineAt]
    convert h3 using 1
    simp only [hl0, δ, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  have hmin0 : IsLocalMin (fun t => G (lineAt x0 δ t)) 0 := by
    apply Filter.Eventually.of_forall
    intro t
    have hl0 : lineAt x0 δ 0 = x0 := by funext j; simp [lineAt]
    simp only [hl0]; exact hglob _
  have := hmin0.hasDerivAt_eq_zero hd
  linarith

end
end BDRS.CR43
