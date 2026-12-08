import A34Main
import AttractingLifts
import AttractingSpectral

/-!
# The 3×4 cycle as an attracting counterexample, and its lifts to every larger shape

`three_by_four_attracting_cycle` proves attraction for the `10^40`-step return map `Ret` of the
reduced row state `σ = (y, increment) ∈ ℝ⁴`, in the chart `chartR`. Here that bound is moved to
the shape-independent predicate `BDRS.Attracting.IsAttractingCounterexample`, which is stated for
the normalized log column-state map `Φ(a, b) = (P₀ b, P₀ N(2b - a))` on `(Fin 4 → ℝ)²` of the
input matrix `M = K diag(w)`.

The reduced state has 4 coordinates and the normalized log state has 6, so the 4×3 argument
(a smooth right inverse of the coordinate map) does not apply. Instead:

* `psiS w σ = (P₀(log q(x - v) - log w), P₀(log q(x) - log w))`, with `x = xOf σ`,
  `v = vOf σ` and `q = qcol`, conjugates `stepR` to `Φ` (`psiS_conj`) and is injective
  (`psiS_injective`, from `sOf_injective`).
* With three rows every column factor is `q(x)` for row potentials `x`, so two steps of `Φ`
  land in the image of `psiS`: `Φ² = psiS ∘ HS` for an explicit smooth `HS` (`psiS_HS`).
  Hence `Φ^p = psiS ∘ G` with `G = (HS ∘ psiS)^[p/2 - 1] ∘ HS`, and `G` maps the cycle point
  `psiS σ₀` to `σ₀`.
* If `D`, `B`, `Y`, `A` are the derivatives of `Φ^p`, `psiS`, `G` at the cycle and of
  `stepR^[p] = chartR ∘ Ret ∘ unchartR` at `σ₀`, then `D = B Y` and `D B = B A`, so
  `D^(k+1) = B A^k Y`. The frame bound `‖(A_R⁻¹ J A_R)^k x‖₂ ≤ θ^k ‖x‖₂` bounds `‖A^k‖`, which
  gives `‖D^k‖ ≤ C θ^k` with the same `θ = fmb + feb = 1 - 1.39·10⁻³⁵`.

The matrix phases are not all equal because the BDRS matrices do not converge. The general lift
and persistence theorems then give an attracting counterexample of period `10^40` at every shape
`m × n` with `m ≥ 3`, `n ≥ 4` (`three_by_four_attracting_every_shape`), and an open set of data at
every such shape on which BDRS does not converge (`three_by_four_theorem_A`).
-/

namespace BDRS.A34
noncomputable section
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.ProjectiveCycle Filter Matrix
open scoped Topology BigOperators
attribute [local irreducible] U

/-! ## Log coordinates of the reduced state -/

lemma kden_pos (x : Fin 3 → ℝ) (j : Fin 4) : 0 < ∑ i, Kmat i j * Real.exp (x i) :=
  Finset.sum_pos (fun i _ => mul_pos (Kmat_pos i j) (Real.exp_pos _)) Finset.univ_nonempty

/-- `log q(x)_j - log w_j`, where `q(x) = qcol x` is the column factor of row potentials `x`. -/
def lcol (w : Fin 4 → ℝ) (x : Fin 3 → ℝ) (j : Fin 4) : ℝ :=
  Real.log (cR j) - Real.log (∑ i, Kmat i j * Real.exp (x i)) - Real.log (w j)

lemma lcol_eq (w : Fin 4 → ℝ) (x : Fin 3 → ℝ) (j : Fin 4) :
    lcol w x j = Real.log (qcol x j) - Real.log (w j) := by
  unfold lcol qcol
  rw [Real.log_div (cR_pos j).ne' (kden_pos x j).ne']

lemma lcol_shift (w : Fin 4 → ℝ) (x : Fin 3 → ℝ) (t : ℝ) :
    lcol w (fun i => x i + t) = fun j => lcol w x j + (-t) := by
  funext j
  have e : ∑ i, Kmat i j * Real.exp (x i + t) = Real.exp t * ∑ i, Kmat i j * Real.exp (x i) := by
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_; rw [Real.exp_add]; ring
  unfold lcol
  rw [e, Real.log_mul (Real.exp_pos t).ne' (kden_pos x j).ne', Real.log_exp]
  ring

/-- The normalized log state of a reduced state `σ`, relative to the column scaling `w`. -/
def psiS (w : Fin 4 → ℝ) (σ : E4) : Attracting.LogState (Fin 4) :=
  (Attracting.meanZero (lcol w (fun l => xOf σ l - vOf σ l)), Attracting.meanZero (lcol w (xOf σ)))

/-- Normalized log coordinates of a positive state `(cur, prev)`, relative to `w`. -/
def toLogS (w : Fin 4 → ℝ) (x : (Fin 4 → ℝ) × (Fin 4 → ℝ)) : Attracting.LogState (Fin 4) :=
  (Attracting.meanZero (fun j => Real.log (x.2 j) - Real.log (w j)),
   Attracting.meanZero (fun j => Real.log (x.1 j) - Real.log (w j)))

lemma meanZero_lognorm (w : Fin 4 → ℝ) (x : Fin 3 → ℝ) :
    Attracting.meanZero (fun j => Real.log (ProjectiveReduction.normalize 3 (qcol x) j) -
      Real.log (w j)) = Attracting.meanZero (lcol w x) := by
  have : (fun j => Real.log (ProjectiveReduction.normalize 3 (qcol x) j) - Real.log (w j)) =
      fun j => lcol w x j + (-Real.log (qcol x 3)) := by
    funext j
    unfold ProjectiveReduction.normalize
    rw [Real.log_div (qcol_pos x j).ne' (qcol_pos x 3).ne', lcol_eq]
    ring
  rw [this, Attracting.meanZero_add_const]

lemma psiS_eq (w : Fin 4 → ℝ) (σ : E4) : psiS w σ = toLogS w (sOf σ) :=
  Prod.ext (meanZero_lognorm w _).symm (meanZero_lognorm w _).symm

/-- The input matrix `K diag(w)`. -/
def Mw (w : Fin 4 → ℝ) : Fin 3 → Fin 4 → ℝ := fun i j => Kmat i j * w j

/-- Row potentials produced from the log column vector `y`. -/
def rhoS (w : Fin 4 → ℝ) (y : Fin 4 → ℝ) (i : Fin 3) : ℝ :=
  Real.log (rR i) - Real.log (rowDen (Mw w) (fun j => Real.exp (y j)) i)

section
variable {w : Fin 4 → ℝ} (hw : ∀ j, 0 < w j)
include hw

lemma Mw_pos : ∀ i j, 0 < Mw w i j := fun i j => mul_pos (Kmat_pos i j) (hw j)

lemma sinkhorn_Mw {z : Fin 4 → ℝ} (hz : ∀ j, 0 < z j) (j : Fin 4) :
    sinkhorn (Mw w) rR cR (fun j => z j / w j) j = sinkhorn Kmat rR cR z j / w j := by
  have hrow : ∀ i, rowDen (Mw w) (fun j => z j / w j) i = rowDen Kmat z i := by
    intro i; unfold rowDen Mw
    apply Finset.sum_congr rfl; intro h _
    have := (hw h).ne'
    field_simp
  unfold sinkhorn colDen
  simp only [hrow]
  have he : ∑ i, Mw w i j * (rR i / rowDen Kmat z i) =
      w j * ∑ i, Kmat i j * (rR i / rowDen Kmat z i) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; unfold Mw; ring
  rw [he]
  have hC := (colDen_pos (fun i j => Kmat_pos i j) rR_pos hz j).ne'
  unfold colDen at hC
  have := (hw j).ne'
  field_simp

lemma toLogS_conj {x : (Fin 4 → ℝ) × (Fin 4 → ℝ)} (hcur : ∀ j, 0 < x.1 j)
    (hprev : ∀ j, 0 < x.2 j) :
    Attracting.stateMap (Mw w) rR cR (toLogS w x) =
      toLogS w (positiveStateStep Kmat rR cR 3 x) := by
  have hM := Mw_pos hw
  set z : Fin 4 → ℝ := fun j => (x.1 j) ^ 2 / x.2 j with hz_def
  have hz : ∀ j, 0 < z j := fun j => div_pos (pow_pos (hcur j) 2) (hprev j)
  have hS : ∀ j, 0 < sinkhorn Kmat rR cR z j :=
    fun j => div_pos (cR_pos j) (colDen_pos Kmat_pos rR_pos hz j)
  obtain ⟨t1, h1⟩ := Attracting.ex_add (fun j => Real.log (x.2 j) - Real.log (w j))
  obtain ⟨t2, h2⟩ := Attracting.ex_add (fun j => Real.log (x.1 j) - Real.log (w j))
  unfold toLogS Attracting.stateMap positiveStateStep
  simp only
  refine Prod.ext ?_ ?_
  · simp only [Attracting.meanZero_meanZero]
  · simp only
    rw [h1, h2]
    have harg : (fun j => 2 * (Real.log (x.1 j) - Real.log (w j) + t2) -
        (Real.log (x.2 j) - Real.log (w j) + t1)) =
        fun j => Real.log (z j / w j) + (2 * t2 - t1) := by
      funext j
      rw [Real.log_div (hz j).ne' (hw j).ne', hz_def]
      simp only
      rw [Real.log_div (pow_pos (hcur j) 2).ne' (hprev j).ne', Real.log_pow]
      push_cast; ring
    rw [harg, Attracting.logSinkhorn_add_const hM rR_pos cR_pos,
      Attracting.meanZero_add_const,
      Attracting.logSinkhorn_log hM rR_pos cR_pos (fun j => div_pos (hz j) (hw j))]
    simp only [sinkhorn_Mw hw hz]
    have he : (fun j => Real.log (sinkhorn Kmat rR cR z j / w j)) =
        fun j => (Real.log (ProjectiveReduction.normalize 3 (sinkhorn Kmat rR cR z) j) -
          Real.log (w j)) + Real.log (sinkhorn Kmat rR cR z 3) := by
      funext j
      unfold ProjectiveReduction.normalize
      rw [Real.log_div (hS j).ne' (hw j).ne', Real.log_div (hS j).ne' (hS 3).ne']
      ring
    rw [he, Attracting.meanZero_add_const]

/-- `psiS` conjugates the reduced step to the normalized log state map. -/
lemma psiS_conj (σ : E4) :
    Attracting.stateMap (Mw w) rR cR (psiS w σ) = psiS w (stepR σ) := by
  rw [psiS_eq, psiS_eq, toLogS_conj hw (sOf_pos σ).1 (sOf_pos σ).2, step_conj]

lemma psiS_conj_iterate (n : ℕ) (σ : E4) :
    (Attracting.stateMap (Mw w) rR cR)^[n] (psiS w σ) = psiS w (stepR^[n] σ) := by
  induction n generalizing σ with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply, psiS_conj hw, ih, Function.iterate_succ_apply]

lemma rowDen_Mw_pos (y : Fin 4 → ℝ) (i : Fin 3) :
    0 < rowDen (Mw w) (fun j => Real.exp (y j)) i :=
  rowDen_pos (Mw_pos hw) (fun j => Real.exp_pos _) i

/-- The log Sinkhorn map of `K diag(w)` is `lcol w ∘ rhoS w`. -/
lemma logSinkhorn_Mw (y : Fin 4 → ℝ) :
    Attracting.logSinkhorn (Mw w) rR cR y = lcol w (rhoS w y) := by
  funext j
  have hD := rowDen_Mw_pos hw y
  have he : colDen (Mw w) rR (fun j => Real.exp (y j)) j =
      w j * ∑ i, Kmat i j * Real.exp (rhoS w y i) := by
    unfold colDen; rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    unfold rhoS
    rw [← Real.log_div (rR_pos i).ne' (hD i).ne', Real.exp_log (div_pos (rR_pos i) (hD i))]
    unfold Mw; ring
  unfold Attracting.logSinkhorn sinkhorn lcol
  rw [he, Real.log_div (cR_pos j).ne' (mul_pos (hw j) (kden_pos _ j)).ne',
    Real.log_mul (hw j).ne' (kden_pos _ j).ne']
  ring

end

/-! ## Two steps of `Φ` factor through `psiS` -/

/-- Row potentials after the first step. -/
def x1S (w : Fin 4 → ℝ) (s : Attracting.LogState (Fin 4)) : Fin 3 → ℝ :=
  rhoS w (fun j => 2 * s.2 j - s.1 j)

/-- Row potentials after the second step. -/
def x2S (w : Fin 4 → ℝ) (s : Attracting.LogState (Fin 4)) : Fin 3 → ℝ :=
  rhoS w (fun j => 2 * Attracting.meanZero (lcol w (x1S w s)) j - Attracting.meanZero s.2 j)

/-- The reduced state reached after two steps of `Φ`. -/
def HS (w : Fin 4 → ℝ) (s : Attracting.LogState (Fin 4)) : E4 :=
  ![x2S w s 0 - x2S w s 2, x2S w s 1 - x2S w s 2,
    (x2S w s 0 - x2S w s 2) - (x1S w s 0 - x1S w s 2),
    (x2S w s 1 - x2S w s 2) - (x1S w s 1 - x1S w s 2)]

section
variable {w : Fin 4 → ℝ} (hw : ∀ j, 0 < w j)
include hw

lemma stateMap_two (s : Attracting.LogState (Fin 4)) :
    (Attracting.stateMap (Mw w) rR cR)^[2] s =
      (Attracting.meanZero (lcol w (x1S w s)), Attracting.meanZero (lcol w (x2S w s))) := by
  show Attracting.stateMap (Mw w) rR cR (Attracting.stateMap (Mw w) rR cR s) = _
  unfold Attracting.stateMap
  simp only [logSinkhorn_Mw hw, Attracting.meanZero_meanZero]
  rfl

lemma psiS_HS (s : Attracting.LogState (Fin 4)) :
    psiS w (HS w s) = (Attracting.stateMap (Mw w) rR cR)^[2] s := by
  rw [stateMap_two hw]
  have e1 : (fun l => xOf (HS w s) l - vOf (HS w s) l) = fun l => x1S w s l + (-x1S w s 2) := by
    funext l; fin_cases l <;> simp [xOf, vOf, HS] <;> ring
  have e2 : xOf (HS w s) = fun l => x2S w s l + (-x2S w s 2) := by
    funext l; fin_cases l <;> simp [xOf, HS] <;> ring
  unfold psiS
  rw [e1, e2, lcol_shift, lcol_shift, Attracting.meanZero_add_const,
    Attracting.meanZero_add_const]

end

/-! ## Smoothness -/

lemma lcol_differentiable (w : Fin 4 → ℝ) : Differentiable ℝ (lcol w) := by
  rw [differentiable_pi]
  intro j
  unfold lcol
  have h : Differentiable ℝ (fun x : Fin 3 → ℝ => ∑ i, Kmat i j * Real.exp (x i)) := by fun_prop
  exact ((differentiable_const _).sub (h.log fun x => (kden_pos x j).ne')).sub
    (differentiable_const _)

lemma xOf_differentiable : Differentiable ℝ xOf := by
  rw [differentiable_pi]; intro l; fin_cases l <;> simp [xOf] <;> fun_prop

lemma vOf_differentiable : Differentiable ℝ vOf := by
  rw [differentiable_pi]; intro l; fin_cases l <;> simp [vOf] <;> fun_prop

lemma psiS_differentiable (w : Fin 4 → ℝ) : Differentiable ℝ (psiS w) := by
  have h1 : Differentiable ℝ (fun σ : E4 => lcol w (fun l => xOf σ l - vOf σ l)) :=
    (lcol_differentiable w).comp (xOf_differentiable.sub vOf_differentiable)
  have h2 : Differentiable ℝ (fun σ : E4 => lcol w (xOf σ)) :=
    (lcol_differentiable w).comp xOf_differentiable
  exact ((Attracting.meanZeroL (J := Fin 4)).differentiable.comp h1).prodMk
    ((Attracting.meanZeroL (J := Fin 4)).differentiable.comp h2)

section
variable {w : Fin 4 → ℝ} (hw : ∀ j, 0 < w j)
include hw

lemma rhoS_differentiable : Differentiable ℝ (rhoS w) := by
  rw [differentiable_pi]; intro i
  unfold rhoS
  have h : Differentiable ℝ (fun y : Fin 4 → ℝ => rowDen (Mw w) (fun j => Real.exp (y j)) i) := by
    unfold rowDen; fun_prop
  exact (differentiable_const _).sub (h.log fun y => (rowDen_Mw_pos hw y i).ne')

lemma x1S_differentiable : Differentiable ℝ (x1S w) := by
  have h : Differentiable ℝ (fun s : Attracting.LogState (Fin 4) => fun j => 2 * s.2 j - s.1 j) := by
    fun_prop
  exact (rhoS_differentiable hw).comp h

lemma x2S_differentiable : Differentiable ℝ (x2S w) := by
  have hm1 : Differentiable ℝ (fun s => Attracting.meanZero (lcol w (x1S w s))) :=
    (Attracting.meanZeroL (J := Fin 4)).differentiable.comp
      ((lcol_differentiable w).comp (x1S_differentiable hw))
  have hm2 : Differentiable ℝ (fun s : Attracting.LogState (Fin 4) => Attracting.meanZero s.2) :=
    (Attracting.meanZeroL (J := Fin 4)).differentiable.comp differentiable_snd
  have hin : Differentiable ℝ (fun s => fun j =>
      2 * Attracting.meanZero (lcol w (x1S w s)) j - Attracting.meanZero s.2 j) := by
    rw [differentiable_pi]; intro j
    have a1 : Differentiable ℝ (fun s => Attracting.meanZero (lcol w (x1S w s)) j) :=
      differentiable_pi.1 hm1 j
    have a2 : Differentiable ℝ (fun s : Attracting.LogState (Fin 4) => Attracting.meanZero s.2 j) :=
      differentiable_pi.1 hm2 j
    exact (a1.const_mul 2).sub a2
  exact (rhoS_differentiable hw).comp hin

lemma HS_differentiable : Differentiable ℝ (HS w) := by
  rw [differentiable_pi]; intro l
  have a := fun i => (differentiable_apply i).comp (x2S_differentiable hw)
  have b := fun i => (differentiable_apply i).comp (x1S_differentiable hw)
  fin_cases l
  · exact (a 0).sub (a 2)
  · exact (a 1).sub (a 2)
  · exact ((a 0).sub (a 2)).sub ((b 0).sub (b 2))
  · exact ((a 1).sub (a 2)).sub ((b 1).sub (b 2))

end

/-! ## Injectivity of `psiS` -/

lemma eq_of_meanZero_eq {f g : Fin 4 → ℝ} (h : Attracting.meanZero f = Attracting.meanZero g)
    (h3 : f 3 = g 3) : f = g := by
  funext j
  have hj := congrFun h j
  have h3' := congrFun h 3
  unfold Attracting.meanZero at hj h3'
  linarith

lemma vec_eq_of_toLog {w a b : Fin 4 → ℝ} (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j)
    (na : a 3 = 1) (nb : b 3 = 1)
    (h : Attracting.meanZero (fun j => Real.log (a j) - Real.log (w j)) =
      Attracting.meanZero (fun j => Real.log (b j) - Real.log (w j))) : a = b := by
  have he := eq_of_meanZero_eq h (by simp [na, nb])
  funext j
  have hj : Real.log (a j) - Real.log (w j) = Real.log (b j) - Real.log (w j) := congrFun he j
  have hl : Real.log (a j) = Real.log (b j) := by linarith
  rw [← Real.exp_log (ha j), ← Real.exp_log (hb j), hl]

lemma psiS_injective (w : Fin 4 → ℝ) : Function.Injective (psiS w) := by
  intro σ τ h
  rw [psiS_eq, psiS_eq] at h
  apply sOf_injective
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  exact Prod.ext (vec_eq_of_toLog (sOf_pos σ).1 (sOf_pos τ).1 (sOf_norm σ).1 (sOf_norm τ).1 h2)
    (vec_eq_of_toLog (sOf_pos σ).2 (sOf_pos τ).2 (sOf_norm σ).2 (sOf_norm τ).2 h1)

/-! ## The chart and the frame bound -/

/-- The chart `u ↦ (λu₀, λu₁, h u₂, h u₃)` as a continuous linear map. -/
def chartL : E4 →L[ℝ] E4 := mvL (Matrix.diagonal ![lamR, lamR, hR, hR])

/-- The inverse chart as a continuous linear map. -/
def unchartL : E4 →L[ℝ] E4 := mvL (Matrix.diagonal ![1 / lamR, 1 / lamR, 1 / hR, 1 / hR])

lemma chartL_eq : ⇑chartL = chartR := by
  funext u k; fin_cases k <;> simp [chartL, mvL_apply, chartR, Matrix.mulVec_diagonal]

lemma unchartL_eq : ⇑unchartL = unchartR := by
  funext u k; fin_cases k <;> simp [unchartL, mvL_apply, unchartR, Matrix.mulVec_diagonal] <;> ring

lemma unchart_chart (u : E4) : unchartR (chartR u) = u := by
  have h1 := lam_pos.ne'; have h2 := hR_pos.ne'
  funext k; fin_cases k <;> simp [chartR, unchartR] <;> field_simp

lemma chartL_unchartL (x : E4) : chartL (unchartL x) = x := by
  rw [chartL_eq, unchartL_eq, chart_unchart]

lemma unchartL_chartL (x : E4) : unchartL (chartL x) = x := by
  rw [chartL_eq, unchartL_eq, unchart_chart]

lemma AiR_mul_AR : AiR * AR = 1 := mul_eq_one_comm.1 AR_mul_AiR

lemma pow_frame (J : Matrix (Fin 4) (Fin 4) ℝ) (k : ℕ) :
    J ^ k = AR * (AiR * J * AR) ^ k * AiR := by
  induction k with
  | zero => simp [AR_mul_AiR]
  | succ k ih =>
    rw [pow_succ J, ih, pow_succ (AiR * J * AR)]
    simp only [mul_assoc]
    rw [AR_mul_AiR, mul_one]

lemma norm_le_eN (x : V4) : ‖x‖ ≤ eN x := by
  refine (pi_norm_le_iff_of_nonneg (eN_nonneg x)).2 fun i => ?_
  rw [Real.norm_eq_abs]
  exact Real.abs_le_sqrt (Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg _)
    (Finset.mem_univ i))

lemma eN_le_two_norm (x : V4) : eN x ≤ 2 * ‖x‖ := by
  have hb : ∀ i, x i ^ 2 ≤ ‖x‖ ^ 2 := fun i => by
    have h := norm_le_pi_norm x i
    rw [Real.norm_eq_abs] at h
    nlinarith [abs_nonneg (x i), sq_abs (x i)]
  have hs : ∑ i, x i ^ 2 ≤ (2 * ‖x‖) ^ 2 := by
    rw [Fin.sum_univ_four]; nlinarith [hb 0, hb 1, hb 2, hb 3]
  unfold eN
  calc Real.sqrt (∑ i, x i ^ 2) ≤ Real.sqrt ((2 * ‖x‖) ^ 2) := Real.sqrt_le_sqrt hs
    _ = 2 * ‖x‖ := Real.sqrt_sq (by positivity)

lemma mvL_pow_apply (J : Matrix (Fin 4) (Fin 4) ℝ) (k : ℕ) (x : V4) :
    (mvL J ^ k) x = (J ^ k) *ᵥ x := by
  induction k generalizing x with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, ContinuousLinearMap.mul_apply, ih, mvL_apply, Matrix.mulVec_mulVec, ← pow_succ]

/-- The Euclidean frame bound gives an operator bound on the powers of `J`. -/
lemma frame_power_bound {J : Matrix (Fin 4) (Fin 4) ℝ} {θ : ℝ} (hθ : 0 ≤ θ)
    (hJ : ∀ j : ℕ, ∀ x, eN (((AiR * J * AR) ^ j) *ᵥ x) ≤ θ ^ j * eN x) (k : ℕ) (x : V4) :
    ‖(mvL J ^ k) x‖ ≤ 2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * ‖x‖ := by
  rw [mvL_pow_apply, pow_frame J k, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec]
  have hy : ‖AiR *ᵥ x‖ ≤ ‖mvL AiR‖ * ‖x‖ := (mvL AiR).le_opNorm x
  have h1 : ‖AR *ᵥ ((AiR * J * AR) ^ k *ᵥ (AiR *ᵥ x))‖ ≤
      ‖mvL AR‖ * ‖(AiR * J * AR) ^ k *ᵥ (AiR *ᵥ x)‖ := (mvL AR).le_opNorm _
  have h2 : ‖(AiR * J * AR) ^ k *ᵥ (AiR *ᵥ x)‖ ≤ θ ^ k * (2 * ‖AiR *ᵥ x‖) :=
    (norm_le_eN _).trans ((hJ k _).trans
      (mul_le_mul_of_nonneg_left (eN_le_two_norm _) (pow_nonneg hθ k)))
  calc ‖AR *ᵥ ((AiR * J * AR) ^ k *ᵥ (AiR *ᵥ x))‖
      ≤ ‖mvL AR‖ * (θ ^ k * (2 * ‖AiR *ᵥ x‖)) := h1.trans (by gcongr)
    _ ≤ ‖mvL AR‖ * (θ ^ k * (2 * (‖mvL AiR‖ * ‖x‖))) := by gcongr
    _ = 2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * ‖x‖ := by ring

/-! ## The attracting counterexample -/

lemma frame_rate_pos : (0 : ℝ) < (fmb : ℝ) + feb := by
  have h := frame_rat
  have h1 : (0 : ℝ) ≤ fmb := by exact_mod_cast h.2.2.1
  have h2 : (0 : ℝ) < feb := by
    have : (0 : ℚ) < feb := by unfold feb; norm_num
    exact_mod_cast this
  linarith

/-- **The 3×4 input `(K diag(w), r, c, v)` as an attracting counterexample**, with its run: the
BDRS matrices are periodic from the first update with least period `10^40` and do not converge,
the normalized log states of the run are `Φ^[n] s` for a cycle point `s`, and the cycle is
attracting with rate `θ = fmb + feb = 1 - 1.387·10⁻³⁵` in the shape-independent sense. -/
theorem three_by_four_attracting_full :
    ∃ w v : Fin 4 → ℝ, ∃ s : Attracting.LogState (Fin 4), (∀ j, 0 < w j) ∧ (∀ j, 0 < v j) ∧
      (∀ n, ((bdrsStep rR cR)^[n+period+1] (Mw w, v)).1 = ((bdrsStep rR cR)^[n+1] (Mw w, v)).1) ∧
      (∀ d, 0 < d → (∀ n, ((bdrsStep rR cR)^[n+d+1] (Mw w, v)).1 =
        ((bdrsStep rR cR)^[n+1] (Mw w, v)).1) → period ≤ d) ∧
      (¬ ∃ L : Fin 3 → Fin 4 → ℝ,
        Tendsto (fun n => ((bdrsStep rR cR)^[n] (Mw w, v)).1) atTop (𝓝 L)) ∧
      (∀ n, Attracting.runState (Mw w) rR cR v n = (Attracting.stateMap (Mw w) rR cR)^[n] s) ∧
      Attracting.IsAttractingCounterexample period ((fmb : ℝ) + feb) (Mw w) rR cR v ∧
      Attracting.IsAttractingCycle period ((fmb : ℝ) + feb) (Mw w) rR cR v s := by
  obtain ⟨us, J, -, -, -, -, -, -, hperX, hleastX, hnc, hfix, -, -, hJ, hθ1, hrate⟩ :=
    three_by_four_attracting_cycle
  set θ : ℝ := (fmb : ℝ) + feb with hθ_def
  have hθ0 : 0 < θ := frame_rate_pos
  set σ0 : E4 := chartR us with hσ0
  set w : Fin 4 → ℝ := (sOf σ0).1 with hw_def
  have hw : ∀ j, 0 < w j := (sOf_pos σ0).1
  set v : Fin 4 → ℝ := fun j => (sOf σ0).1 j / (sOf σ0).2 j with hv_def
  have hM : ∀ i j, 0 < Mw w i j := Mw_pos hw
  have hv : ∀ j, 0 < v j := fun j => div_pos ((sOf_pos σ0).1 j) ((sOf_pos σ0).2 j)
  have hnc' : ¬ ∃ L : Fin 3 → Fin 4 → ℝ,
      Tendsto (fun n => ((bdrsStep rR cR)^[n] (Mw w, v)).1) atTop (𝓝 L) := hnc
  set s0 := psiS w σ0 with hs0
  -- The reduced orbit is periodic, hence so is the log state.
  have hstep : stepR^[period] σ0 = σ0 := by
    have h : chartR (unchartR (orb period us)) = chartR us := congrArg chartR hfix
    rw [chart_unchart] at h
    exact h
  have hper : (Attracting.stateMap (Mw w) rR cR)^[period] s0 = s0 := by rw [hs0, psiS_conj_iterate hw, hstep]
  -- The run starts on the cycle.
  have hrun0 : Attracting.runState (Mw w) rR cR v 0 = s0 := by
    rw [Attracting.runState_zero hM rR_pos cR_pos hv, hs0, psiS_eq]
    unfold toLogS
    refine Prod.ext ?_ ?_
    · show Attracting.meanZero (fun j => -Real.log (v j)) =
        Attracting.meanZero (fun j => Real.log ((sOf σ0).2 j) - Real.log (w j))
      refine congrArg Attracting.meanZero (funext fun j => ?_)
      show -Real.log ((sOf σ0).1 j / (sOf σ0).2 j) =
        Real.log ((sOf σ0).2 j) - Real.log ((sOf σ0).1 j)
      rw [Real.log_div ((sOf_pos σ0).1 j).ne' ((sOf_pos σ0).2 j).ne']; ring
    · show (fun _ => (0 : ℝ)) = Attracting.meanZero (fun j => Real.log ((sOf σ0).1 j) - Real.log (w j))
      have h0 : (fun j => Real.log ((sOf σ0).1 j) - Real.log (w j)) = fun _ => 0 := by
        funext j; exact sub_self _
      rw [h0, Attracting.meanZero_zero]
  have hrunk : ∀ k, Attracting.runState (Mw w) rR cR v k = (Attracting.stateMap (Mw w) rR cR)^[k] s0 := by
    intro k
    have h := Attracting.runState_iterate hM rR_pos cR_pos hv 0 k
    rw [zero_add, hrun0] at h
    exact h
  -- The derivative of `(Attracting.stateMap (Mw w) rR cR)^[p]` at the cycle point.
  have hθd : ((Mw w, rR, cR, v) : Attracting.Data (Fin 3) (Fin 4)) ∈ Attracting.posData :=
    ⟨hM, rR_pos, cR_pos, hv⟩
  set D := Attracting.pderiv period ((Mw w, rR, cR, v) : Attracting.Data (Fin 3) (Fin 4)) s0
  have hD : HasFDerivAt ((Attracting.stateMap (Mw w) rR cR)^[period]) D s0 := Attracting.iterate_hasFDerivAt period hθd s0
  -- `(Attracting.stateMap (Mw w) rR cR)^[p] = psiS ∘ G`.
  obtain ⟨G, hG⟩ : ∃ G : Attracting.LogState (Fin 4) → E4,
      G = (HS w ∘ psiS w)^[period / 2 - 1] ∘ HS w := ⟨_, rfl⟩
  have hfac : ∀ n s, (Attracting.stateMap (Mw w) rR cR)^[2 * (n + 1)] s = psiS w ((HS w ∘ psiS w)^[n] (HS w s)) := by
    intro n
    induction n with
    | zero => intro s; simpa using (psiS_HS hw s).symm
    | succ n ih =>
      intro s
      rw [show 2 * (n + 1 + 1) = 2 + 2 * (n + 1) by ring, Function.iterate_add_apply, ih,
        ← psiS_HS hw, Function.iterate_succ_apply']
      rfl
  have hperiod2 : 2 * (period / 2 - 1 + 1) = period := by rw [period_val]; norm_num
  have hΦG : ∀ s, (Attracting.stateMap (Mw w) rR cR)^[period] s = psiS w (G s) := by
    intro s
    have h := hfac (period / 2 - 1) s
    rw [hperiod2] at h
    rw [hG, Function.comp_apply]
    exact h
  have hG_diff : Differentiable ℝ G := by
    rw [hG]
    exact (((HS_differentiable hw).comp (psiS_differentiable w)).iterate (period / 2 - 1)).comp
      (HS_differentiable hw)
  have hGs0 : G s0 = σ0 := psiS_injective w ((hΦG s0).symm.trans hper)
  set B := fderiv ℝ (psiS w) σ0
  have hB : HasFDerivAt (psiS w) B σ0 := (psiS_differentiable w σ0).hasFDerivAt
  set Y := fderiv ℝ G s0
  have hY : HasFDerivAt G Y s0 := (hG_diff s0).hasFDerivAt
  have hDBY : D = B.comp Y := by
    have hB' : HasFDerivAt (psiS w) B (G s0) := by rw [hGs0]; exact hB
    have h1 : HasFDerivAt (psiS w ∘ G) (B.comp Y) s0 := hB'.comp s0 hY
    have hfun : psiS w ∘ G = (Attracting.stateMap (Mw w) rR cR)^[period] := funext fun s => (hΦG s).symm
    rw [hfun] at h1
    exact hD.unique h1
  -- The derivative of `stepR^[p] = chartR ∘ Ret ∘ unchartR` at `σ₀`.
  set A : E4 →L[ℝ] E4 := chartL.comp ((mvL J).comp unchartL) with hA_def
  have hstepfun : stepR^[period] = chartR ∘ Ret ∘ unchartR := by
    funext σ
    simp only [Function.comp, Ret, orb]
    rw [chart_unchart, chart_unchart]
  have hA : HasFDerivAt (stepR^[period]) A σ0 := by
    rw [hstepfun]
    have hu : HasFDerivAt unchartR unchartL σ0 := by rw [← unchartL_eq]; exact unchartL.hasFDerivAt
    have hus : unchartR σ0 = us := unchart_chart us
    have hR : HasFDerivAt Ret (mvL J) (unchartR σ0) := by rw [hus]; exact hJ
    have hc : HasFDerivAt chartR chartL ((Ret ∘ unchartR) σ0) := by
      rw [← chartL_eq]; exact chartL.hasFDerivAt
    exact hc.comp σ0 (hR.comp σ0 hu)
  -- `D ∘ B = B ∘ A`.
  have hDB : D.comp B = B.comp A := by
    have h1 : HasFDerivAt ((Attracting.stateMap (Mw w) rR cR)^[period] ∘ psiS w) (D.comp B) σ0 := hD.comp σ0 hB
    have hB' : HasFDerivAt (psiS w) B (stepR^[period] σ0) := by rw [hstep]; exact hB
    have h2 : HasFDerivAt (psiS w ∘ stepR^[period]) (B.comp A) σ0 := hB'.comp σ0 hA
    have hfun : (Attracting.stateMap (Mw w) rR cR)^[period] ∘ psiS w = psiS w ∘ stepR^[period] :=
      funext fun σ => by
        rw [Function.comp_apply, Function.comp_apply]
        exact psiS_conj_iterate hw period σ
    rw [hfun] at h1
    exact h1.unique h2
  -- Powers.
  have hDBk : ∀ k : ℕ, ∀ x, (D ^ k) (B x) = B ((A ^ k) x) := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih =>
      intro x
      rw [pow_succ, pow_succ, ContinuousLinearMap.mul_apply, ContinuousLinearMap.mul_apply]
      have h1 : D (B x) = B (A x) := by
        have := congrArg (fun L => L x) hDB; simpa using this
      rw [h1, ih]
  have hDk1 : ∀ k : ℕ, ∀ y, (D ^ (k + 1)) y = B ((A ^ k) (Y y)) := by
    intro k y
    have h1 : D y = B (Y y) := by rw [hDBY]; rfl
    rw [pow_succ, ContinuousLinearMap.mul_apply, h1, hDBk]
  have hAk : ∀ k : ℕ, ∀ x, (A ^ k) x = chartL ((mvL J ^ k) (unchartL x)) := by
    intro k
    induction k with
    | zero => intro x; simp [chartL_unchartL]
    | succ k ih =>
      intro x
      rw [pow_succ, ContinuousLinearMap.mul_apply, ih, pow_succ (mvL J),
        ContinuousLinearMap.mul_apply]
      simp only [hA_def, ContinuousLinearMap.comp_apply, unchartL_chartL]
  have hAx : ∀ k : ℕ, ∀ x, ‖(A ^ k) x‖ ≤
      ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * (‖unchartL‖ * ‖x‖)) := by
    intro k x
    rw [hAk]
    calc ‖chartL ((mvL J ^ k) (unchartL x))‖ ≤ ‖chartL‖ * ‖(mvL J ^ k) (unchartL x)‖ :=
          chartL.le_opNorm _
      _ ≤ ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * ‖unchartL x‖) := by
          gcongr; exact frame_power_bound hθ0.le hrate k _
      _ ≤ ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * (‖unchartL‖ * ‖x‖)) := by
          gcongr; exact unchartL.le_opNorm x
  have hrateD : ∃ D' : Attracting.LogState (Fin 4) →L[ℝ] Attracting.LogState (Fin 4),
      HasFDerivAt ((Attracting.stateMap (Mw w) rR cR)^[period]) D' s0 ∧ ∃ C : ℝ, ∀ k : ℕ, ‖D' ^ k‖ ≤ C * θ ^ k := by
    refine ⟨D, hD, max 1 ((‖B‖ * ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖) * ‖unchartL‖ * ‖Y‖) / θ),
      fun k => ?_⟩
    have hC1 : (0 : ℝ) ≤
        max 1 ((‖B‖ * ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖) * ‖unchartL‖ * ‖Y‖) / θ) :=
      le_trans zero_le_one (le_max_left _ _)
    cases k with
    | zero =>
      simp only [pow_zero, mul_one]
      exact ContinuousLinearMap.norm_id_le.trans (le_max_left _ _)
    | succ k =>
      apply ContinuousLinearMap.opNorm_le_bound _ (mul_nonneg hC1 (by positivity))
      intro y
      rw [hDk1 k y]
      calc ‖B ((A ^ k) (Y y))‖ ≤ ‖B‖ * ‖(A ^ k) (Y y)‖ := B.le_opNorm _
        _ ≤ ‖B‖ * (‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k * (‖unchartL‖ * ‖Y y‖))) := by
            gcongr; exact hAx k _
        _ ≤ ‖B‖ * (‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖ * θ ^ k *
              (‖unchartL‖ * (‖Y‖ * ‖y‖)))) := by
            gcongr; exact Y.le_opNorm y
        _ = (‖B‖ * ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖) * ‖unchartL‖ * ‖Y‖) / θ *
              θ ^ (k + 1) * ‖y‖ := by
            rw [pow_succ]; field_simp
        _ ≤ max 1 ((‖B‖ * ‖chartL‖ * (2 * ‖mvL AR‖ * ‖mvL AiR‖) * ‖unchartL‖ * ‖Y‖) / θ) *
              θ ^ (k + 1) * ‖y‖ := by
            gcongr; exact le_max_right _ _
  have hperX' : ∀ n, ((bdrsStep rR cR)^[n+period+1] (Mw w, v)).1 =
      ((bdrsStep rR cR)^[n+1] (Mw w, v)).1 := hperX
  have hleastX' : ∀ d, 0 < d → (∀ n, ((bdrsStep rR cR)^[n+d+1] (Mw w, v)).1 =
      ((bdrsStep rR cR)^[n+1] (Mw w, v)).1) → period ≤ d := hleastX
  have hcyc : Attracting.IsAttractingCycle period θ (Mw w) rR cR v s0 := by
    refine ⟨hper, hrateD, ⟨0, ?_⟩, ?_⟩
    · have hconst : ∀ j : ℕ, Attracting.runState (Mw w) rR cR v (0 + period * j) = s0 := by
        intro j
        rw [hrunk, zero_add, Function.iterate_mul]
        exact Function.iterate_fixed hper j
      simp only [hconst]
      exact tendsto_const_nhds
    · -- The phases are not all equal: otherwise the BDRS matrices would be eventually constant.
      by_contra hall
      push_neg at hall
      have hp : 0 < period := periodN_pos
      apply hnc'
      refine ⟨Attracting.phase (Mw w) rR cR s0, ?_⟩
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_ge_atTop 1] with n hn
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      rw [Attracting.matrix_eq_phase hM rR_pos cR_pos hv, hrunk]
      have hmod : (Attracting.stateMap (Mw w) rR cR)^[m] s0 = (Attracting.stateMap (Mw w) rR cR)^[m % period] s0 := by
        conv_lhs => rw [← Nat.mod_add_div m period]
        rw [Function.iterate_add_apply, Function.iterate_mul, Function.iterate_fixed hper]
      rw [hmod]
      have := hall ⟨m % period, Nat.mod_lt _ hp⟩ ⟨0, hp⟩
      simpa using this.symm
  refine ⟨w, v, s0, hw, hv, hperX', hleastX', hnc', hrunk,
    ⟨Mw_pos hw, rR_pos, cR_pos, hv, rR_sum, cR_sum, ?_, hθ0, hθ1, s0, hcyc⟩, hcyc⟩
  rw [period_val]; norm_num

/-- **The 3×4 input is an attracting counterexample** of period `10^40` with rate
`θ = fmb + feb = 1 - 1.387·10⁻³⁵` in the shape-independent sense of
`BDRS.Attracting.IsAttractingCounterexample`. -/
theorem three_by_four_attracting_counterexample :
    ∃ M : Fin 3 → Fin 4 → ℝ, ∃ v : Fin 4 → ℝ,
      Attracting.IsAttractingCounterexample period ((fmb : ℝ) + feb) M rR cR v := by
  obtain ⟨w, v, -, -, -, -, -, -, -, h, -⟩ := three_by_four_attracting_full
  exact ⟨Mw w, v, h⟩

/-! ## The largest cross-ratio -/

lemma LR_pos : 0 < LR := div_pos (by norm_num) hR_pos

lemma Kmat_le_one (i : Fin 3) (j : Fin 4) : Kmat i j ≤ 1 := by
  unfold Kmat
  split_ifs
  · exact le_rfl
  · rw [Real.exp_le_one_iff]; linarith [LR_pos]

lemma exp_neg_LR_le_Kmat (i : Fin 3) (j : Fin 4) : Real.exp (-LR) ≤ Kmat i j := by
  unfold Kmat
  split_ifs
  · rw [Real.exp_le_one_iff]; linarith [LR_pos]
  · exact le_rfl

lemma crossRatio_Mw {w : Fin 4 → ℝ} (hw : ∀ j, 0 < w j) (i l : Fin 3) (j k : Fin 4) :
    Attracting.crossRatio (Mw w) i l j k = Attracting.crossRatio Kmat i l j k := by
  unfold Attracting.crossRatio Mw
  rw [show Kmat i j * w j * (Kmat l k * w k) = (w j * w k) * (Kmat i j * Kmat l k) by ring,
    show Kmat i k * w k * (Kmat l j * w j) = (w j * w k) * (Kmat i k * Kmat l j) by ring,
    mul_div_mul_left _ _ (mul_pos (hw j) (hw k)).ne']

lemma exp_LR_mul : Real.exp (100000 / hR) * (Real.exp (-LR) * Real.exp (-LR)) = 1 := by
  rw [← Real.exp_add, ← Real.exp_add]
  have h : 100000 / hR + (-LR + -LR) = 0 := by unfold LR; ring
  rw [h, Real.exp_zero]

/-- The largest cross-ratio of `K diag(w)` is `exp(100000/h)`, attained at rows `0, 1` and
columns `0, 1`. -/
theorem largestCrossRatio_Mw {w : Fin 4 → ℝ} (hw : ∀ j, 0 < w j) :
    Attracting.largestCrossRatio (Mw w) = Real.exp (100000 / hR) := by
  apply Attracting.largestCrossRatio_eq
  · intro i l j k
    rw [crossRatio_Mw hw, Attracting.crossRatio,
      div_le_iff₀ (mul_pos (Kmat_pos i k) (Kmat_pos l j))]
    have h1 : Kmat i j * Kmat l k ≤ 1 :=
      mul_le_one₀ (Kmat_le_one i j) (Kmat_pos l k).le (Kmat_le_one l k)
    have h2 : Real.exp (-LR) * Real.exp (-LR) ≤ Kmat i k * Kmat l j :=
      mul_le_mul (exp_neg_LR_le_Kmat i k) (exp_neg_LR_le_Kmat l j) (Real.exp_pos _).le
        (Kmat_pos i k).le
    have h3 := mul_le_mul_of_nonneg_left h2 (Real.exp_pos (100000 / hR)).le
    rw [exp_LR_mul] at h3
    linarith
  · refine ⟨0, 1, 0, 1, ?_⟩
    rw [crossRatio_Mw hw, Attracting.crossRatio]
    have h00 : Kmat 0 0 = 1 := by unfold Kmat; rw [if_pos (by decide)]
    have h11 : Kmat 1 1 = 1 := by unfold Kmat; rw [if_pos (by decide)]
    have h01 : Kmat 0 1 = Real.exp (-LR) := by unfold Kmat; rw [if_neg (by decide)]
    have h10 : Kmat 1 0 = Real.exp (-LR) := by unfold Kmat; rw [if_neg (by decide)]
    rw [h00, h11, h01, h10, one_mul, eq_comm, eq_div_iff (mul_pos (Real.exp_pos _)
      (Real.exp_pos _)).ne']
    exact exp_LR_mul

lemma frame_rate_le : (fmb : ℝ) + feb ≤ 1 - 138 / 10 ^ 37 := by
  have h : (fmb + feb : ℚ) ≤ 1 - 138 / 10 ^ 37 := by unfold fmb feb; norm_num
  have h' := (Rat.cast_le (K := ℝ)).2 h
  push_cast at h'
  exact h'

/-- **Theorem 4.3.** For the explicit kernel `Kmat = K` (`ε = exp(-50000/h)`) and marginals
`rR = r`, `cR = (r - h b, h)`, there are a positive column scaling `w` and a positive start `v`
such that, for `M = K diag(w)`: the BDRS matrices are periodic from the first update with least
period `10^40` and do not converge; the normalized log states of the run are `Φ^[n] s` for a
cycle point `s` that is attracting with rate `fmb + feb ≤ 1 - 1.38·10⁻³⁵`; every multiplier of
the cycle has modulus at most `1 - 1.38·10⁻³⁵`; the phases of the cycle are not all equal; and
the largest cross-ratio of `M` is exactly `exp(100000/h)`. -/
theorem three_by_four_theorem :
    ∃ w v : Fin 4 → ℝ, ∃ s : Attracting.LogState (Fin 4), (∀ j, 0 < w j) ∧ (∀ j, 0 < v j) ∧
      (∀ i, 0 < rR i) ∧ (∀ j, 0 < cR j) ∧ (∑ i, rR i = 1) ∧ (∑ j, cR j = 1) ∧
      (∀ n, ((bdrsStep rR cR)^[n+period+1] (Mw w, v)).1 = ((bdrsStep rR cR)^[n+1] (Mw w, v)).1) ∧
      (∀ d, 0 < d → (∀ n, ((bdrsStep rR cR)^[n+d+1] (Mw w, v)).1 =
        ((bdrsStep rR cR)^[n+1] (Mw w, v)).1) → period ≤ d) ∧
      (¬ ∃ L : Fin 3 → Fin 4 → ℝ,
        Tendsto (fun n => ((bdrsStep rR cR)^[n] (Mw w, v)).1) atTop (𝓝 L)) ∧
      (∀ n, Attracting.runState (Mw w) rR cR v n = (Attracting.stateMap (Mw w) rR cR)^[n] s) ∧
      Attracting.IsAttractingCycle period ((fmb : ℝ) + feb) (Mw w) rR cR v s ∧
      (fmb : ℝ) + feb ≤ 1 - 138 / 10 ^ 37 ∧
      Attracting.cycleRadius period (Mw w) rR cR s ≤ ENNReal.ofReal (1 - 138 / 10 ^ 37) ∧
      Attracting.largestCrossRatio (Mw w) = Real.exp (100000 / hR) := by
  obtain ⟨w, v, s, hw, hv, hperX, hleastX, hnc, hrun, -, hcyc⟩ := three_by_four_attracting_full
  refine ⟨w, v, s, hw, hv, rR_pos, cR_pos, rR_sum, cR_sum, hperX, hleastX, hnc, hrun, hcyc,
    frame_rate_le, ?_, largestCrossRatio_Mw hw⟩
  exact (hcyc.cycleRadius_le frame_rate_pos.le).trans (ENNReal.ofReal_le_ofReal frame_rate_le)

/-! ## Lifts and persistence -/

/-- **Lemmas 4.5–4.7 for the 3×4 example.** For every `m ≥ 3` and `n ≥ 4` there are data of
shape `m × n` forming an attracting counterexample of period `10^40` with rate `fmb + feb`. -/
theorem three_by_four_attracting_every_shape {m n : ℕ} (hm : 3 ≤ m) (hn : 4 ≤ n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v' : Fin n → ℝ,
      Attracting.IsAttractingCounterexample period ((fmb : ℝ) + feb) M r' c' v' := by
  obtain ⟨M, v, h⟩ := three_by_four_attracting_counterexample
  exact Attracting.attracting_counterexample_lift' hm hn h

/-- **Theorem A for three rows.** For every `m ≥ 3` and `n ≥ 4` there is an open set `U` of data
meeting `𝒟_{m,n}` such that for every `θ ∈ U ∩ 𝒟_{m,n}` the BDRS matrices satisfy
`X^{pj+i} → Y_i(θ)` (`p = 10^40`) for positive matrices `Y_i(θ)` that depend continuously on `θ`
and are not all equal, and the BDRS matrices do not converge. The set `U ∩ 𝒟_{m,n}` has positive
Lebesgue measure in the coordinates `probChart`. -/
theorem three_by_four_theorem_A {m n : ℕ} (hm : 3 ≤ m) (hn : 4 ≤ n) :
    ∃ U : Set (Attracting.Data (Fin m) (Fin n)), IsOpen U ∧ (U ∩ Attracting.probData).Nonempty ∧
      (∀ (i₀ : Fin m) (j₀ : Fin n), 0 < MeasureTheory.volume
        (Attracting.probChart i₀ j₀ ⁻¹' (U ∩ Attracting.probData))) ∧
      ∃ Y : Fin period → Attracting.Data (Fin m) (Fin n) → Fin m → Fin n → ℝ,
        (∀ i, ContinuousOn (Y i) (U ∩ Attracting.probData)) ∧
        ∀ θ ∈ U ∩ Attracting.probData, (∀ i a b, 0 < Y i θ a b) ∧ (∃ a b, Y a θ ≠ Y b θ) ∧
          (∀ i : Fin period, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[period * j + i]
            (θ.1, θ.2.2.2)).1) atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : Fin m → Fin n → ℝ,
            Tendsto (fun k => ((bdrsStep θ.2.1 θ.2.2.1)^[k] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have : NeZero m := ⟨by omega⟩
  have : NeZero n := ⟨by omega⟩
  obtain ⟨M, r', c', v', h⟩ := three_by_four_attracting_every_shape hm hn
  obtain ⟨U, hU, hθ, Y, hY, hall⟩ :=
    Attracting.attracting_persistence_prob (θ₀ := ((M, r', c', v') : Attracting.Data (Fin m) (Fin n))) h
  exact ⟨U, hU, ⟨_, hθ⟩, fun i₀ j₀ => Attracting.probChart_measure_pos hU ⟨_, hθ⟩ i₀ j₀, Y, hY,
    hall⟩

#print axioms three_by_four_attracting_full
#print axioms three_by_four_attracting_counterexample
#print axioms largestCrossRatio_Mw
#print axioms three_by_four_theorem
#print axioms three_by_four_attracting_every_shape
#print axioms three_by_four_theorem_A

end
end BDRS.A34
