import CR43Birkhoff
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The Sinkhorn potential and its Hessian sandwich

`F(x) = ∑ᵢ rᵢ log ∑ⱼ Kᵢⱼ e^{xⱼ}` has gradient the intermediate column marginal `p(x)` and Hessian
quadratic form `∑ᵢ rᵢ Var_{πᵢ}(h)`. With cross-ratios at most 43 it lies between
`(1-κ) Var_p(h)` and `Var_p(h)`.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def rowSum (K : I → J → ℝ) (x : J → ℝ) (i : I) : ℝ := ∑ j, K i j * Real.exp (x j)
def piv (K : I → J → ℝ) (x : J → ℝ) (i : I) (j : J) : ℝ := K i j * Real.exp (x j) / rowSum K x i
def pmarg (K : I → J → ℝ) (r : I → ℝ) (x : J → ℝ) (j : J) : ℝ := ∑ i, r i * piv K x i j
def Fpot (K : I → J → ℝ) (r : I → ℝ) (x : J → ℝ) : ℝ := ∑ i, r i * Real.log (rowSum K x i)
def rowMean (K : I → J → ℝ) (x h : J → ℝ) (i : I) : ℝ := ∑ j, piv K x i j * h j
def hessQ (K : I → J → ℝ) (r : I → ℝ) (x h : J → ℝ) : ℝ :=
  ∑ i, r i * (∑ j, piv K x i j * h j ^ 2 - rowMean K x h i ^ 2)
def hessV (K : I → J → ℝ) (r : I → ℝ) (x h : J → ℝ) (j : J) : ℝ :=
  ∑ i, r i * piv K x i j * (h j - rowMean K x h i)
def wmean (p h : J → ℝ) : ℝ := ∑ j, p j * h j
def wvar (p h : J → ℝ) : ℝ := ∑ j, p j * h j ^ 2 - wmean p h ^ 2

section basic
variable {K : I → J → ℝ} {r : I → ℝ}

lemma rowSum_pos (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (i : I) : 0 < rowSum K x i :=
  Finset.sum_pos (fun j _ => mul_pos (hK i j) (Real.exp_pos _)) Finset.univ_nonempty

lemma piv_pos (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (i : I) (j : J) : 0 < piv K x i j :=
  div_pos (mul_pos (hK i j) (Real.exp_pos _)) (rowSum_pos hK x i)

lemma piv_sum (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (i : I) : ∑ j, piv K x i j = 1 := by
  unfold piv; rw [← Finset.sum_div]; exact div_self (rowSum_pos hK x i).ne'

lemma pmarg_pos (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x : J → ℝ) (j : J) :
    0 < pmarg K r x j :=
  Finset.sum_pos (fun i _ => mul_pos (hr i) (piv_pos hK x i j)) Finset.univ_nonempty

lemma pmarg_sum (hK : ∀ i j, 0 < K i j) (hrs : ∑ i, r i = 1) (x : J → ℝ) :
    ∑ j, pmarg K r x j = 1 := by
  unfold pmarg
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, piv_sum hK, mul_one, hrs]

lemma piv_ratio (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (i l : I) (j h : J) :
    piv K x i j * piv K x l h = K i j * K l h / (K i h * K l j) * (piv K x i h * piv K x l j) := by
  have := hK i h; have := hK l j
  unfold piv
  have := rowSum_pos hK x i; have := rowSum_pos hK x l
  field_simp

lemma hessV_sum (hK : ∀ i j, 0 < K i j) (x h : J → ℝ) : ∑ j, hessV K r x h j = 0 := by
  unfold hessV
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro i _
  have e1 : r i * rowMean K x h i = ∑ j, r i * piv K x i j * h j := by
    unfold rowMean; rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  have e2 : r i * rowMean K x h i * ∑ j, piv K x i j = ∑ j, r i * piv K x i j * rowMean K x h i := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _; ring
  have : ∑ j, r i * piv K x i j * (h j - rowMean K x h i) =
      r i * rowMean K x h i - r i * rowMean K x h i * ∑ j, piv K x i j := by
    rw [e2, e1, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring
  rw [this, piv_sum hK]; ring

lemma hessV_dot (x h : J → ℝ) :
    ∑ j, h j * hessV K r x h j = hessQ K r x h := by
  calc ∑ j, h j * hessV K r x h j
      = ∑ i, ∑ j, h j * (r i * piv K x i j * (h j - rowMean K x h i)) := by
        unfold hessV; simp_rw [Finset.mul_sum]; rw [Finset.sum_comm]
    _ = hessQ K r x h := by
        unfold hessQ
        apply Finset.sum_congr rfl
        intro i _
        have : ∑ j, h j * (r i * piv K x i j * (h j - rowMean K x h i)) =
            r i * (∑ j, piv K x i j * h j ^ 2) - r i * rowMean K x h i * (∑ j, piv K x i j * h j) := by
          rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_sub_distrib]
          apply Finset.sum_congr rfl; intro j _; ring
        rw [this]; simp only [rowMean]; ring

/-- The law of total variance: `Var_p(h) = ∑ rᵢ Var_{πᵢ}(h) + Var_r(E_{πᵢ} h)`. -/
lemma total_variance (hK : ∀ i j, 0 < K i j) (hrs : ∑ i, r i = 1) (x h : J → ℝ) :
    wvar (pmarg K r x) h = hessQ K r x h +
      (∑ i, r i * rowMean K x h i ^ 2 - (∑ i, r i * rowMean K x h i) ^ 2) := by
  have h1 : ∑ j, pmarg K r x j * h j ^ 2 = ∑ i, r i * ∑ j, piv K x i j * h j ^ 2 := by
    unfold pmarg; simp_rw [Finset.sum_mul, Finset.mul_sum]; rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _; ring
  have h2 : wmean (pmarg K r x) h = ∑ i, r i * rowMean K x h i := by
    unfold wmean pmarg rowMean; simp_rw [Finset.sum_mul, Finset.mul_sum]; rw [Finset.sum_comm]
    apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _; ring
  unfold wvar hessQ
  rw [h1, h2]
  have : ∑ i, r i * (∑ j, piv K x i j * h j ^ 2 - rowMean K x h i ^ 2) =
      ∑ i, r i * ∑ j, piv K x i j * h j ^ 2 - ∑ i, r i * rowMean K x h i ^ 2 := by
    rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro i _; ring
  rw [this]; ring

lemma weighted_var_nonneg {w : I → ℝ} (hw : ∀ i, 0 ≤ w i) (hws : ∑ i, w i = 1) (a : I → ℝ) :
    0 ≤ ∑ i, w i * a i ^ 2 - (∑ i, w i * a i) ^ 2 := by
  have : ∑ i, w i * a i ^ 2 - (∑ i, w i * a i) ^ 2 =
      ∑ i, w i * (a i - ∑ k, w k * a k) ^ 2 := by
    have e : ∀ i, w i * (a i - ∑ k, w k * a k) ^ 2 =
        w i * a i ^ 2 - 2 * (∑ k, w k * a k) * (w i * a i) + (∑ k, w k * a k) ^ 2 * w i := by
      intro i; ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hws]
    ring
  rw [this]
  exact Finset.sum_nonneg fun i _ => mul_nonneg (hw i) (sq_nonneg _)

lemma hessQ_le_var (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (x h : J → ℝ) : hessQ K r x h ≤ wvar (pmarg K r x) h := by
  rw [total_variance hK hrs]
  linarith [weighted_var_nonneg (fun i => (hr i).le) hrs (rowMean K x h)]

lemma hessQ_nonneg (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x h : J → ℝ) :
    0 ≤ hessQ K r x h := by
  unfold hessQ
  apply Finset.sum_nonneg; intro i _
  apply mul_nonneg (hr i).le
  have := weighted_var_nonneg (fun j => (piv_pos hK x i j).le) (piv_sum hK x i) h
  simpa [rowMean] using this

/-! ## Derivatives along lines -/

/-- The point `x + t h`. -/
def lineAt (x h : J → ℝ) (t : ℝ) : J → ℝ := fun j => x j + t * h j

lemma rowSum_lineAt (x h : J → ℝ) (t : ℝ) (i : I) :
    rowSum K (lineAt x h t) i = rowDen K (expPath x h t) i := rfl

lemma rowChange_div (hK : ∀ i j, 0 < K i j) (x h : J → ℝ) (t : ℝ) (i : I) :
    rowChange K (expPath x h t) h i / rowSum K (lineAt x h t) i = rowMean K (lineAt x h t) h i := by
  unfold rowChange rowMean piv
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl; intro j _
  simp only [expPath, lineAt]
  ring

lemma rowSum_line_deriv (x h : J → ℝ) (t : ℝ) (i : I) :
    HasDerivAt (fun u => rowSum K (lineAt x h u) i) (rowChange K (expPath x h t) h i) t :=
  rowPath_derivative K x h t i

theorem Fpot_line_deriv (hK : ∀ i j, 0 < K i j) (x h : J → ℝ) (t : ℝ) :
    HasDerivAt (fun u => Fpot K r (lineAt x h u))
      (∑ j, pmarg K r (lineAt x h t) j * h j) t := by
  have hd : HasDerivAt (fun u => Fpot K r (lineAt x h u))
      (∑ i, r i * (rowChange K (expPath x h t) h i / rowSum K (lineAt x h t) i)) t := by
    unfold Fpot
    apply HasDerivAt.fun_sum
    intro i _
    exact ((rowSum_line_deriv x h t i).log (rowSum_pos hK _ i).ne').const_mul (r i)
  convert hd using 1
  simp_rw [rowChange_div hK]
  unfold pmarg rowMean
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _; ring

theorem pmarg_line_deriv (hK : ∀ i j, 0 < K i j) (x h : J → ℝ) (t : ℝ) (j : J) :
    HasDerivAt (fun u => pmarg K r (lineAt x h u) j) (hessV K r (lineAt x h t) h j) t := by
  unfold pmarg hessV
  apply HasDerivAt.fun_sum
  intro i _
  have hnum : HasDerivAt (fun u => K i j * Real.exp (x j + u * h j))
      (K i j * (Real.exp (x j + t * h j) * h j)) t := by
    have := ((hasDerivAt_id t).mul_const (h j)).const_add (x j)
    exact (this.exp.const_mul (K i j)).congr_deriv (by simp)
  have hq := (hnum.div (rowSum_line_deriv x h t i) (rowSum_pos hK (lineAt x h t) i).ne').const_mul (r i)
  show HasDerivAt (fun u => r i * (K i j * Real.exp (x j + u * h j) / rowSum K (lineAt x h u) i)) _ t
  convert hq using 1
  have hR := rowSum_pos hK (lineAt x h t) i
  rw [← rowChange_div hK x h t i]
  simp only [piv, lineAt]
  field_simp


end basic

/-! ## The Hessian lower bound -/

section sandwich
variable (K : I → J → ℝ) (r : I → ℝ)

/-- The row averaging operator. -/
def Pop (x u : J → ℝ) (i : I) : ℝ := ∑ j, piv K x i j * u j
/-- The log Sinkhorn Jacobian `J = diag(p)⁻¹ ∑ rᵢ πᵢ πᵢᵀ`. -/
def Jop (x u : J → ℝ) (j : J) : ℝ := ∑ i, (r i * piv K x i j / pmarg K r x j) * Pop K x u i
/-- The `p`-weighted inner product. -/
def ip (x u v : J → ℝ) : ℝ := ∑ j, pmarg K r x j * u j * v j

variable {K r}

lemma ip_Jop (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x u v : J → ℝ) :
    ip K r x u (Jop K r x v) = ∑ i, r i * Pop K x u i * Pop K x v i := by
  unfold ip Jop
  calc ∑ j, pmarg K r x j * u j * ∑ i, r i * piv K x i j / pmarg K r x j * Pop K x v i
      = ∑ j, ∑ i, r i * piv K x i j * u j * Pop K x v i := by
        apply Finset.sum_congr rfl; intro j _
        rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _
        have := pmarg_pos hK hr x j
        field_simp
    _ = ∑ i, ∑ j, r i * piv K x i j * u j * Pop K x v i := Finset.sum_comm
    _ = ∑ i, r i * Pop K x u i * Pop K x v i := by
        apply Finset.sum_congr rfl; intro i _
        rw [show Pop K x u i = ∑ j, piv K x i j * u j from rfl, Finset.mul_sum, Finset.sum_mul]
        apply Finset.sum_congr rfl; intro j _; ring

lemma ip_comm (x u v : J → ℝ) : ip K r x u v = ip K r x v u := by
  unfold ip; apply Finset.sum_congr rfl; intro j _; ring

lemma ip_adjoint (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x u v : J → ℝ) :
    ip K r x u (Jop K r x v) = ip K r x (Jop K r x u) v := by
  rw [ip_comm x (Jop K r x u) v, ip_Jop hK hr, ip_Jop hK hr]
  apply Finset.sum_congr rfl; intro i _; ring

lemma ip_iterate (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x : J → ℝ) :
    ∀ n (u v : J → ℝ), ip K r x u ((Jop K r x)^[n] v) = ip K r x ((Jop K r x)^[n] u) v := by
  intro n
  induction n with
  | zero => intro u v; rfl
  | succ n ih =>
    intro u v
    rw [Function.iterate_succ_apply', ip_adjoint hK hr, ih, ← Function.iterate_succ_apply]

lemma ip_self_nonneg (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x u : J → ℝ) :
    0 ≤ ip K r x u u := by
  unfold ip
  exact Finset.sum_nonneg fun j _ => by
    have := pmarg_pos hK hr x j; nlinarith [sq_nonneg (u j)]

lemma ip_cauchy (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x u v : J → ℝ) :
    ip K r x u v ^ 2 ≤ ip K r x u u * ip K r x v v := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ
    (fun j => Real.sqrt (pmarg K r x j) * u j) (fun j => Real.sqrt (pmarg K r x j) * v j)
  have hs : ∀ j, Real.sqrt (pmarg K r x j) ^ 2 = pmarg K r x j :=
    fun j => Real.sq_sqrt (pmarg_pos hK hr x j).le
  have e1 : ∑ j, Real.sqrt (pmarg K r x j) * u j * (Real.sqrt (pmarg K r x j) * v j) = ip K r x u v := by
    unfold ip; apply Finset.sum_congr rfl; intro j _
    rw [show Real.sqrt (pmarg K r x j) * u j * (Real.sqrt (pmarg K r x j) * v j) =
      Real.sqrt (pmarg K r x j) ^ 2 * u j * v j by ring, hs j]
  have e2 : ∑ j, (Real.sqrt (pmarg K r x j) * u j) ^ 2 = ip K r x u u := by
    unfold ip; apply Finset.sum_congr rfl; intro j _; rw [mul_pow, hs j]; ring
  have e3 : ∑ j, (Real.sqrt (pmarg K r x j) * v j) ^ 2 = ip K r x v v := by
    unfold ip; apply Finset.sum_congr rfl; intro j _; rw [mul_pow, hs j]; ring
  rw [e1, e2, e3] at h
  exact h

lemma Jop_mean (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (x u : J → ℝ) :
    wmean (pmarg K r x) (Jop K r x u) = wmean (pmarg K r x) u := by
  have h1 : wmean (pmarg K r x) (Jop K r x u) = ip K r x (fun _ => 1) (Jop K r x u) := by
    unfold wmean ip; apply Finset.sum_congr rfl; intro j _; ring
  rw [h1, ip_Jop hK hr]
  have hP1 : ∀ i, Pop K x (fun _ => (1:ℝ)) i = 1 := by
    intro i; simp only [Pop, mul_one]; exact piv_sum hK x i
  simp_rw [hP1, mul_one]
  unfold wmean pmarg Pop
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl; intro j _; ring

lemma Pop_osc (hK : ∀ i j, 0 < K i j)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (x u : J → ℝ) :
    osc (Pop K x u) ≤ tauOf 43 * osc u := by
  apply osc_le
  intro i l
  have := tv_bound (μ := fun j => piv K x i j) (ν := fun j => piv K x l j) (G := 43) (by norm_num)
    (piv_pos hK x i) (piv_pos hK x l) (piv_sum hK x i) (piv_sum hK x l) (fun j h => by
      rw [piv_ratio hK x i l j h]
      have hpos : 0 < K i h * K l j := mul_pos (hK i h) (hK l j)
      have hq : K i j * K l h / (K i h * K l j) ≤ 43 := (div_le_iff₀ hpos).2 (hcross i l j h)
      exact mul_le_mul_of_nonneg_right hq (mul_pos (piv_pos hK x i h) (piv_pos hK x l j)).le) u
  unfold Pop
  calc _ = ∑ j, (piv K x i j - piv K x l j) * u j := by
          rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring
    _ ≤ _ := this

lemma Jop_osc (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (x u : J → ℝ) :
    osc (Jop K r x u) ≤ kappa * osc u := by
  have hτ := tauOf_nonneg (show (1:ℝ) ≤ 43 by norm_num)
  have h2 : osc (Jop K r x u) ≤ tauOf 43 * osc (Pop K x u) := by
    apply osc_le
    intro j h
    let ρ : J → I → ℝ := fun j i => r i * piv K x i j / pmarg K r x j
    have hρ : ∀ j i, 0 < ρ j i := fun j i =>
      div_pos (mul_pos (hr i) (piv_pos hK x i j)) (pmarg_pos hK hr x j)
    have hρs : ∀ j, ∑ i, ρ j i = 1 := by
      intro j; simp only [ρ]; rw [← Finset.sum_div]; exact div_self (pmarg_pos hK hr x j).ne'
    have := tv_bound (μ := ρ j) (ν := ρ h) (G := 43) (by norm_num) (hρ j) (hρ h) (hρs j) (hρs h)
      (fun i l => by
        simp only [ρ]
        have hpj := pmarg_pos hK hr x j; have hph := pmarg_pos hK hr x h
        rw [div_mul_div_comm, div_mul_div_comm, mul_comm (pmarg K r x j) (pmarg K r x h),
          ← mul_div_assoc, div_le_div_iff_of_pos_right (mul_pos hph hpj)]
        have hr2 : 0 < r i * r l := mul_pos (hr i) (hr l)
        have hp := piv_ratio hK x i l j h
        have hpos : 0 < K i h * K l j := mul_pos (hK i h) (hK l j)
        have hq : K i j * K l h / (K i h * K l j) ≤ 43 := (div_le_iff₀ hpos).2 (hcross i l j h)
        have hb : piv K x i j * piv K x l h ≤ 43 * (piv K x i h * piv K x l j) := by
          rw [hp]; exact mul_le_mul_of_nonneg_right hq
            (mul_pos (piv_pos hK x i h) (piv_pos hK x l j)).le
        nlinarith [mul_le_mul_of_nonneg_left hb hr2.le]) (Pop K x u)
    unfold Jop
    calc _ = ∑ i, (ρ j i - ρ h i) * Pop K x u i := by
            rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro i _; simp only [ρ]; ring
      _ ≤ _ := this
  calc _ ≤ tauOf 43 * osc (Pop K x u) := h2
    _ ≤ tauOf 43 * (tauOf 43 * osc u) := mul_le_mul_of_nonneg_left (Pop_osc hK hcross x u) hτ
    _ = kappa * osc u := by unfold kappa; ring

lemma kappa_pos : 0 < kappa := by
  have h1 : 1 < Real.sqrt 43 := by
    rw [show (1:ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_lt_sqrt (by norm_num) (by norm_num)
  unfold kappa tauOf
  exact pow_pos (div_pos (by linarith) (by linarith)) 2

lemma abs_le_osc_of_mean_zero {p v : J → ℝ} (hp : ∀ j, 0 < p j) (hps : ∑ j, p j = 1)
    (hv : wmean p v = 0) (j : J) : |v j| ≤ osc v := by
  obtain ⟨jm, _, hjm⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  obtain ⟨jM, _, hjM⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  have hmin : v jm ≤ 0 := by
    by_contra hc; push_neg at hc
    have : 0 < wmean p v := by
      unfold wmean
      exact Finset.sum_pos (fun k _ => mul_pos (hp k)
        (lt_of_lt_of_le hc (hjm k (Finset.mem_univ _)))) Finset.univ_nonempty
    linarith
  have hmax : 0 ≤ v jM := by
    by_contra hc; push_neg at hc
    have : wmean p v < 0 := by
      unfold wmean
      exact Finset.sum_neg (fun k _ => mul_neg_of_pos_of_neg (hp k)
        (lt_of_le_of_lt (hjM k (Finset.mem_univ _)) hc)) Finset.univ_nonempty
    linarith
  rw [abs_le]
  constructor
  · have := difference_le_osc v jM j; linarith
  · have := difference_le_osc v j jm; linarith

/-- The Hessian lower bound `(1-κ) Var_p(h) ≤ ∑ rᵢ Var_{πᵢ}(h)`. -/
theorem hess_lower (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) (x h : J → ℝ) :
    (1 - kappa) * wvar (pmarg K r x) h ≤ hessQ K r x h := by
  set p := pmarg K r x
  have hp := pmarg_pos hK hr x
  have hps := pmarg_sum hK hrs x
  set E := wmean p h
  let g : J → ℝ := fun j => h j - E
  have hg0 : wmean p g = 0 := by
    simp only [g, wmean]
    rw [show (∑ j, p j * (h j - E)) = (∑ j, p j * h j) - E * ∑ j, p j by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring]
    rw [hps]; simp [E, wmean]
  -- W is the conditional variance, equal to ⟨g, J g⟩.
  set W := ∑ i, r i * rowMean K x h i ^ 2 - (∑ i, r i * rowMean K x h i) ^ 2
  have hE : ∑ i, r i * rowMean K x h i = E := by
    simp only [E, wmean, p, pmarg, rowMean]; simp_rw [Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro i _; apply Finset.sum_congr rfl
    intro j _; ring
  have hPg : ∀ i, Pop K x g i = rowMean K x h i - E := by
    intro i; simp only [Pop, g, rowMean]
    rw [show (∑ j, piv K x i j * (h j - E)) = (∑ j, piv K x i j * h j) - E * ∑ j, piv K x i j by
      rw [Finset.mul_sum, ← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro j _; ring]
    rw [piv_sum hK]; ring
  have hW : W = ip K r x g (Jop K r x g) := by
    rw [ip_Jop hK hr]
    simp_rw [hPg]
    have e : ∀ i, r i * (rowMean K x h i - E) * (rowMean K x h i - E) =
        r i * rowMean K x h i ^ 2 - 2 * E * (r i * rowMean K x h i) + E ^ 2 * r i := by
      intro i; ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hE, hrs]
    simp only [W, hE]; ring
  have hV : wvar p h = ip K r x g g := by
    have hg : ip K r x g g = ∑ j, p j * (h j - E) * (h j - E) := rfl
    rw [hg]
    unfold wvar
    have e : ∀ j, p j * (h j - E) * (h j - E) = p j * h j ^ 2 - 2 * E * (p j * h j) + E ^ 2 * p j := by
      intro j; ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hps]
    simp only [E, wmean]; ring
  have hWle : W ≤ kappa * wvar p h := by
    rw [hW, hV]
    set G2 := ip K r x g g
    set Jg := fun n => (Jop K r x)^[n] g
    have hmean : ∀ n, wmean p (Jg n) = 0 := by
      intro n; induction n with
      | zero => exact hg0
      | succ n ih => simp only [Jg] at ih ⊢; rw [Function.iterate_succ_apply', Jop_mean hK hr, ih]
    have hosc : ∀ n, osc (Jg n) ≤ kappa ^ n * osc g := by
      intro n; induction n with
      | zero => show osc ((Jop K r x)^[0] g) ≤ kappa ^ 0 * osc g; simp
      | succ n ih =>
        simp only [Jg] at ih ⊢
        rw [Function.iterate_succ_apply', pow_succ]
        calc _ ≤ kappa * osc ((Jop K r x)^[n] g) := Jop_osc hK hr hcross x _
          _ ≤ kappa * (kappa ^ n * osc g) := mul_le_mul_of_nonneg_left ih kappa_pos.le
          _ = _ := by ring
    set S := ∑ j, p j * |g j|
    have hS : 0 ≤ S := Finset.sum_nonneg fun j _ => mul_nonneg (hp j).le (abs_nonneg _)
    have hbound : ∀ n, ip K r x g (Jg n) ≤ S * (kappa ^ n * osc g) := by
      intro n
      unfold ip
      calc ∑ j, p j * g j * Jg n j ≤ ∑ j, p j * |g j| * (kappa ^ n * osc g) := by
            apply Finset.sum_le_sum; intro j _
            have h1 := abs_le_osc_of_mean_zero hp hps (hmean n) j
            have h2 : |Jg n j| ≤ kappa ^ n * osc g := h1.trans (hosc n)
            calc p j * g j * Jg n j ≤ |p j * g j * Jg n j| := le_abs_self _
              _ = p j * |g j| * |Jg n j| := by rw [abs_mul, abs_mul, abs_of_pos (hp j)]
              _ ≤ p j * |g j| * (kappa ^ n * osc g) :=
                  mul_le_mul_of_nonneg_left h2 (mul_nonneg (hp j).le (abs_nonneg _))
        _ = S * (kappa ^ n * osc g) := by rw [Finset.sum_mul]
    set b : ℕ → ℝ := fun m => ip K r x g (Jg (2 ^ m))
    have hb0 : b 0 = ip K r x g (Jop K r x g) := by simp [b, Jg]
    have hW0 : 0 ≤ b 0 := by
      rw [hb0, ip_Jop hK hr]
      exact Finset.sum_nonneg fun i _ => by
        have := hr i; nlinarith [sq_nonneg (Pop K x g i)]
    have hstep : ∀ m, b m ^ 2 ≤ G2 * b (m + 1) := by
      intro m
      have e : b (m + 1) = ip K r x (Jg (2 ^ m)) (Jg (2 ^ m)) := by
        simp only [b, Jg]
        rw [pow_succ, mul_two, Function.iterate_add_apply, ip_iterate hK hr]
      rw [e]
      exact ip_cauchy hK hr x g (Jg (2 ^ m))
    have hG2 : 0 ≤ G2 := ip_self_nonneg hK hr x g
    have hind : ∀ m, b 0 ^ (2 ^ m) ≤ G2 ^ (2 ^ m - 1) * b m := by
      intro m; induction m with
      | zero => simp
      | succ m ih =>
        have hbm : 0 ≤ b 0 ^ (2 ^ m) := pow_nonneg hW0 _
        have h1 : b 0 ^ (2 ^ (m + 1)) = (b 0 ^ (2 ^ m)) ^ 2 := by rw [pow_succ, pow_mul]
        have h2 : (b 0 ^ (2 ^ m)) ^ 2 ≤ (G2 ^ (2 ^ m - 1) * b m) ^ 2 :=
          pow_le_pow_left₀ hbm ih 2
        have h3 : (G2 ^ (2 ^ m - 1) * b m) ^ 2 ≤ G2 ^ (2 * (2 ^ m - 1)) * (G2 * b (m + 1)) := by
          rw [mul_pow, ← pow_mul, mul_comm (2 ^ m - 1) 2]
          exact mul_le_mul_of_nonneg_left (hstep m) (pow_nonneg hG2 _)
        have h4 : G2 ^ (2 * (2 ^ m - 1)) * (G2 * b (m + 1)) = G2 ^ (2 ^ (m + 1) - 1) * b (m + 1) := by
          have : 2 ^ (m + 1) - 1 = 2 * (2 ^ m - 1) + 1 := by
            have := Nat.one_le_two_pow (n := m); rw [pow_succ]; omega
          rw [this, pow_succ]; ring
        rw [h1]; linarith
    by_contra hcon
    push_neg at hcon
    -- hcon : kappa * G2 < b 0
    have hG2pos : 0 < G2 := by
      rcases eq_or_lt_of_le hG2 with h0 | h0
      · exfalso
        have := hind 1
        rw [← h0] at this
        simp at this
        have h5 : b 0 ^ 2 ≤ 0 := by simpa using this
        have : b 0 = 0 := by nlinarith [sq_nonneg (b 0)]
        rw [← h0] at hcon; linarith
      · exact h0
    set y := b 0 / (kappa * G2)
    have hky : 0 < kappa * G2 := mul_pos kappa_pos hG2pos
    have hy : 1 < y := (one_lt_div hky).2 hcon
    set C := S * osc g / G2
    have hC : ∀ m, y ^ (2 ^ m) ≤ C := by
      intro m
      have h1 := hind m
      have h2 := hbound (2 ^ m)
      have hb : b m ≤ S * (kappa ^ (2 ^ m) * osc g) := h2
      have e1 : y ^ (2 ^ m) = b 0 ^ (2 ^ m) / (kappa ^ (2 ^ m) * G2 ^ (2 ^ m)) := by
        simp only [y]; rw [div_pow, mul_pow]
      rw [e1, div_le_iff₀ (mul_pos (pow_pos kappa_pos _) (pow_pos hG2pos _))]
      have hpow : G2 ^ (2 ^ m) = G2 ^ (2 ^ m - 1) * G2 := by
        rw [← pow_succ]; congr 1; have := Nat.one_le_two_pow (n := m); omega
      calc b 0 ^ (2 ^ m) ≤ G2 ^ (2 ^ m - 1) * b m := h1
        _ ≤ G2 ^ (2 ^ m - 1) * (S * (kappa ^ (2 ^ m) * osc g)) :=
            mul_le_mul_of_nonneg_left hb (pow_nonneg hG2 _)
        _ = C * (kappa ^ (2 ^ m) * G2 ^ (2 ^ m)) := by
            rw [hpow]; simp only [C]; field_simp
    have ht := tendsto_pow_atTop_atTop_of_one_lt hy
    obtain ⟨N, hN⟩ := (Filter.tendsto_atTop.1 ht (C + 1)).exists_forall_of_atTop
    have hNle : N ≤ 2 ^ N := (Nat.lt_two_pow_self).le
    have := pow_le_pow_right₀ hy.le hNle
    have := hN N le_rfl
    have := hC N
    linarith
  have htv := total_variance hK hrs x h
  have : wvar p h = hessQ K r x h + W := htv
  nlinarith [this, hWle]

end sandwich
end
end BDRS.CR43
