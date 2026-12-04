import CR43Potential
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Order.Compact
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# Duality facts for the Sinkhorn potential

The Bregman divergence `D_F(y,z)` of the potential equals `∑ rᵢ KL(πᵢ(z)‖πᵢ(y))`, so it dominates
`KL(p(z)‖p(y))` (joint convexity). The gradient `p = ∇F` is injective modulo constants and maps onto
the open simplex.
-/

namespace BDRS.CR43
open BDRS.Cycle BDRS.Oscillation BDRS.PosteriorOverlap Filter
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Relative entropy of positive vectors. -/
def KLd (q w : J → ℝ) : ℝ := ∑ j, q j * Real.log (q j / w j)

/-- The Bregman divergence of the Sinkhorn potential. -/
def DF (K : I → J → ℝ) (r : I → ℝ) (y z : J → ℝ) : ℝ :=
  Fpot K r y - Fpot K r z - ∑ j, pmarg K r z j * (y j - z j)

variable {K : I → J → ℝ} {r : I → ℝ}

/-- The log-sum inequality, from `log x ≥ 1 - 1/x`. -/
lemma log_sum_ineq {a b w : I → ℝ} (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hw : ∀ i, 0 ≤ w i)
    (hA : 0 < ∑ i, w i * a i) (hB : 0 < ∑ i, w i * b i) :
    (∑ i, w i * a i) * Real.log ((∑ i, w i * a i) / ∑ i, w i * b i) ≤
      ∑ i, w i * (a i * Real.log (a i / b i)) := by
  set A := ∑ i, w i * a i
  set B := ∑ i, w i * b i
  have key : ∀ i, w i * a i * (1 - b i * A / (a i * B)) ≤
      w i * (a i * Real.log (a i / b i)) - w i * a i * Real.log (A / B) := by
    intro i
    have hx : 0 < a i * B / (b i * A) := by have := ha i; have := hb i; positivity
    have hl := Real.one_sub_inv_le_log_of_pos hx
    rw [inv_div] at hl
    have hlog : Real.log (a i * B / (b i * A)) = Real.log (a i / b i) - Real.log (A / B) := by
      rw [← Real.log_div (by have := ha i; have := hb i; positivity) (by positivity)]
      congr 1; field_simp [(hb i).ne', (ha i).ne']
    rw [hlog] at hl
    have hwa : 0 ≤ w i * a i := mul_nonneg (hw i) (ha i).le
    nlinarith [mul_le_mul_of_nonneg_left hl hwa]
  have hsum : ∑ i, w i * a i * (1 - b i * A / (a i * B)) = 0 := by
    have e : ∀ i, w i * a i * (1 - b i * A / (a i * B)) = w i * a i - (A / B) * (w i * b i) := by
      intro i; have := ha i; field_simp
    simp_rw [e]
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum]
    field_simp
    ring
  have := Finset.sum_le_sum fun i (_ : i ∈ Finset.univ) => key i
  rw [hsum, Finset.sum_sub_distrib, ← Finset.sum_mul] at this
  linarith

lemma DF_eq (hK : ∀ i j, 0 < K i j) (y z : J → ℝ) :
    DF K r y z = ∑ i, r i * KLd (fun j => piv K z i j) (fun j => piv K y i j) := by
  have hrow : ∀ i, KLd (fun j => piv K z i j) (fun j => piv K y i j) =
      (∑ j, piv K z i j * (z j - y j)) + (Real.log (rowSum K y i) - Real.log (rowSum K z i)) := by
    intro i
    unfold KLd
    have e : ∀ j, piv K z i j * Real.log (piv K z i j / piv K y i j) =
        piv K z i j * (z j - y j) + piv K z i j * (Real.log (rowSum K y i) - Real.log (rowSum K z i)) := by
      intro j
      have hratio : piv K z i j / piv K y i j =
          Real.exp (z j - y j) * (rowSum K y i / rowSum K z i) := by
        unfold piv
        have := hK i j; have := rowSum_pos hK z i; have := rowSum_pos hK y i
        rw [Real.exp_sub]; field_simp
      rw [hratio, Real.log_mul (Real.exp_pos _).ne' (div_pos (rowSum_pos hK y i) (rowSum_pos hK z i)).ne',
        Real.log_exp, Real.log_div (rowSum_pos hK y i).ne' (rowSum_pos hK z i).ne']
      ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, ← Finset.sum_mul, piv_sum hK, one_mul]
  simp_rw [hrow]
  unfold DF Fpot pmarg
  simp_rw [mul_add, Finset.sum_add_distrib, Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm (f := fun j i => r i * piv K z i j * (y j - z j))]
  have e2 : ∑ i, r i * (Real.log (rowSum K y i) - Real.log (rowSum K z i)) =
      ∑ i, r i * Real.log (rowSum K y i) - ∑ i, r i * Real.log (rowSum K z i) := by
    rw [← Finset.sum_sub_distrib]; apply Finset.sum_congr rfl; intro i _; ring
  rw [e2]
  have e3 : ∑ i, ∑ j, r i * (piv K z i j * (z j - y j)) = -∑ i, ∑ j, r i * piv K z i j * (y j - z j) := by
    rw [← Finset.sum_neg_distrib]; apply Finset.sum_congr rfl; intro i _
    rw [← Finset.sum_neg_distrib]; apply Finset.sum_congr rfl; intro j _; ring
  rw [e3]; ring

/-- Inequality (i'): `D_F(y,z) ≥ KL(p(z)‖p(y))`. -/
theorem DF_ge_KL (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (y z : J → ℝ) :
    KLd (pmarg K r z) (pmarg K r y) ≤ DF K r y z := by
  rw [DF_eq hK]
  unfold KLd
  calc ∑ j, pmarg K r z j * Real.log (pmarg K r z j / pmarg K r y j)
      ≤ ∑ j, ∑ i, r i * (piv K z i j * Real.log (piv K z i j / piv K y i j)) := by
        apply Finset.sum_le_sum; intro j _
        exact log_sum_ineq (fun i => piv_pos hK z i j) (fun i => piv_pos hK y i j)
          (fun i => (hr i).le) (pmarg_pos hK hr z j) (pmarg_pos hK hr y j)
    _ = ∑ i, r i * ∑ j, piv K z i j * Real.log (piv K z i j / piv K y i j) := by
        rw [Finset.sum_comm]; apply Finset.sum_congr rfl; intro i _; rw [Finset.mul_sum]

lemma KLd_nonneg {q w : J → ℝ} (hq : ∀ j, 0 < q j) (hw : ∀ j, 0 < w j)
    (hqs : ∑ j, q j = 1) (hws : ∑ j, w j = 1) : 0 ≤ KLd q w := by
  have := log_sum_ineq (I := J) (w := fun _ => (1:ℝ)) hq hw (fun _ => zero_le_one)
    (by simpa using hqs ▸ zero_lt_one) (by simpa using hws ▸ zero_lt_one)
  simp only [one_mul] at this
  rw [hqs, hws] at this
  simpa [KLd] using this

/-! ## Constant shifts -/

lemma rowSum_shift (x : J → ℝ) (a : ℝ) (i : I) :
    rowSum K (fun j => x j + a) i = Real.exp a * rowSum K x i := by
  unfold rowSum; rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro j _
  rw [Real.exp_add]; ring

lemma piv_shift (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (a : ℝ) (i : I) (j : J) :
    piv K (fun j => x j + a) i j = piv K x i j := by
  unfold piv; rw [rowSum_shift, Real.exp_add]
  have := rowSum_pos hK x i; have := Real.exp_pos a
  field_simp

lemma pmarg_shift (hK : ∀ i j, 0 < K i j) (x : J → ℝ) (a : ℝ) :
    pmarg K r (fun j => x j + a) = pmarg K r x := by
  funext j; unfold pmarg; simp_rw [piv_shift hK]

lemma Fpot_shift (hK : ∀ i j, 0 < K i j) (hrs : ∑ i, r i = 1) (x : J → ℝ) (a : ℝ) :
    Fpot K r (fun j => x j + a) = Fpot K r x + a := by
  unfold Fpot
  simp_rw [rowSum_shift, Real.log_mul (Real.exp_pos _).ne' (rowSum_pos hK x _).ne', Real.log_exp,
    mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hrs]
  ring

lemma DF_shift_right (hK : ∀ i j, 0 < K i j) (hrs : ∑ i, r i = 1) (y z : J → ℝ) (a : ℝ) :
    DF K r y (fun j => z j + a) = DF K r y z := by
  unfold DF
  rw [Fpot_shift hK hrs, pmarg_shift hK]
  have : ∑ j, pmarg K r z j * (y j - (z j + a)) = ∑ j, pmarg K r z j * (y j - z j) - a := by
    have e : ∀ j, pmarg K r z j * (y j - (z j + a)) = pmarg K r z j * (y j - z j) - a * pmarg K r z j := by
      intro j; ring
    simp_rw [e]; rw [Finset.sum_sub_distrib, ← Finset.mul_sum, pmarg_sum hK hrs]; ring
  rw [this]; ring

lemma DF_self (y : J → ℝ) : DF K r y y = 0 := by simp [DF]

/-! ## Injectivity modulo constants -/

lemma wvar_eq {p : J → ℝ} (hp1 : ∑ j, p j = 1) (h : J → ℝ) :
    wvar p h = ∑ j, p j * (h j - wmean p h) ^ 2 := by
  unfold wvar
  have e : ∀ j, p j * (h j - wmean p h) ^ 2 =
      p j * h j ^ 2 - 2 * wmean p h * (p j * h j) + wmean p h ^ 2 * p j := by intro j; ring
  simp_rw [e]
  rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hp1]
  unfold wmean; ring

lemma kappa_lt_one : kappa < 1 := by
  have h0 := tauOf_nonneg (show (1:ℝ) ≤ 43 by norm_num)
  have h1 := tauOf_lt_one 43
  unfold kappa; nlinarith

/-- `p(x) = p(y)` forces `x - y` to be constant. -/
theorem pmarg_inj (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hrs : ∑ i, r i = 1)
    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) {x y : J → ℝ}
    (hxy : pmarg K r x = pmarg K r y) : ∀ j l, x j - y j = x l - y l := by
  set d : J → ℝ := fun j => x j - y j
  let g : ℝ → ℝ := fun t => ∑ j, pmarg K r (lineAt y d t) j * d j
  have hg : ∀ t, HasDerivAt g (hessQ K r (lineAt y d t) d) t := by
    intro t
    have := HasDerivAt.fun_sum (u := Finset.univ) fun j _ =>
      (pmarg_line_deriv (r := r) hK y d t j).mul_const (d j)
    rw [← hessV_dot (r := r) (lineAt y d t) d] at *
    convert this using 1
    apply Finset.sum_congr rfl; intro j _; ring
  have h1 : lineAt y d 1 = x := by funext j; simp [lineAt, d]
  have h0 : lineAt y d 0 = y := by funext j; simp [lineAt]
  have hg01 : g 1 - g 0 = 0 := by
    simp only [g, h1, h0, hxy]; ring
  obtain ⟨c, _, hc⟩ := exists_hasDerivAt_eq_slope g (fun t => hessQ K r (lineAt y d t) d)
    (show (0:ℝ) < 1 by norm_num) (fun t _ => (hg t).continuousAt.continuousWithinAt)
    (fun t _ => hg t)
  rw [hg01] at hc
  simp only [sub_zero, div_one] at hc
  have hl := hess_lower hK hr hrs hcross (lineAt y d c) d
  rw [hc] at hl
  have hκ : 0 < 1 - kappa := by linarith [kappa_lt_one]
  have hp := pmarg_pos hK hr (lineAt y d c)
  have hps := pmarg_sum hK hrs (lineAt y d c)
  have hv : wvar (pmarg K r (lineAt y d c)) d ≤ 0 := by nlinarith
  rw [wvar_eq hps] at hv
  have hzero : ∀ j, d j = wmean (pmarg K r (lineAt y d c)) d := by
    intro j
    have hnn : ∀ k, 0 ≤ pmarg K r (lineAt y d c) k * (d k - wmean (pmarg K r (lineAt y d c)) d) ^ 2 :=
      fun k => mul_nonneg (hp k).le (sq_nonneg _)
    have hsum0 := le_antisymm hv (Finset.sum_nonneg fun k _ => hnn k)
    have := (Finset.sum_eq_zero_iff_of_nonneg fun k _ => hnn k).1 hsum0 j (Finset.mem_univ _)
    have := (mul_eq_zero.1 this).resolve_left (hp j).ne'
    nlinarith [sq_nonneg (d j - wmean (pmarg K r (lineAt y d c)) d)]
  intro j l
  show d j = d l
  rw [hzero j, hzero l]

end
end BDRS.CR43
