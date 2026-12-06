import Mathlib

/-! # Contraction in a spectral frame: fixed point, basin, and rate -/

namespace BDRS.A34
noncomputable section
open Matrix

abbrev E2 := EuclideanSpace ℝ (Fin 4)
abbrev V4 := Fin 4 → ℝ

lemma e2_norm_sq (ξ : E2) : ‖ξ‖ ^ 2 = ∑ i, ξ i ^ 2 := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)]
  simp [Real.norm_eq_abs, sq_abs]

/-- Euclidean norm of a vector given by coordinates. -/
def eN (x : V4) : ℝ := Real.sqrt (∑ i, x i ^ 2)

lemma eN_nonneg (x : V4) : 0 ≤ eN x := Real.sqrt_nonneg _

lemma eN_toE (x : V4) : ‖(WithLp.toLp 2 x : E2)‖ = eN x := by
  rw [EuclideanSpace.norm_eq]; simp [eN, Real.norm_eq_abs, sq_abs]

/-- Cauchy–Schwarz for a matrix row. -/
lemma mulVec_sq_le (M : Matrix (Fin 4) (Fin 4) ℝ) (x : V4) :
    ∑ i, (M *ᵥ x) i ^ 2 ≤ (∑ i, ∑ j, M i j ^ 2) * ∑ j, x j ^ 2 := by
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  simp only [mulVec, dotProduct]
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

/-- Block rotation–scaling matrix. -/
def blkM (a1 b1 a2 b2 : ℝ) : Matrix (Fin 4) (Fin 4) ℝ :=
  !![a1, b1, 0, 0; -b1, a1, 0, 0; 0, 0, a2, b2; 0, 0, -b2, a2]

lemma blk_sq (a1 b1 a2 b2 : ℝ) (x : V4) :
    ∑ i, (blkM a1 b1 a2 b2 *ᵥ x) i ^ 2 =
      (a1 ^ 2 + b1 ^ 2) * (x 0 ^ 2 + x 1 ^ 2) + (a2 ^ 2 + b2 ^ 2) * (x 2 ^ 2 + x 3 ^ 2) := by
  simp [blkM, mulVec, dotProduct, Fin.sum_univ_four]; ring

lemma eN_add_le (x y : V4) : eN (x + y) ≤ eN x + eN y := by
  have := norm_add_le (WithLp.toLp 2 x : E2) (WithLp.toLp 2 y)
  rw [← WithLp.toLp_add, eN_toE, eN_toE, eN_toE] at this
  exact this

/-- A matrix within Frobenius distance `eb` of a block matrix of moduli at most `mb`
contracts the Euclidean norm by `mb + eb`. -/
lemma frame_bound (M : Matrix (Fin 4) (Fin 4) ℝ) (a1 b1 a2 b2 mb eb : ℝ) (hmb : 0 ≤ mb) (heb : 0 ≤ eb)
    (h1 : a1 ^ 2 + b1 ^ 2 ≤ mb ^ 2) (h2 : a2 ^ 2 + b2 ^ 2 ≤ mb ^ 2)
    (hF : ∑ i, ∑ j, (M - blkM a1 b1 a2 b2) i j ^ 2 ≤ eb ^ 2) (x : V4) :
    eN (M *ᵥ x) ≤ (mb + eb) * eN x := by
  have hsplit : M *ᵥ x = blkM a1 b1 a2 b2 *ᵥ x + (M - blkM a1 b1 a2 b2) *ᵥ x := by
    rw [← add_mulVec]; congr 1; abel
  rw [hsplit]
  refine (eN_add_le _ _).trans ?_
  have hb : eN (blkM a1 b1 a2 b2 *ᵥ x) ≤ mb * eN x := by
    unfold eN
    rw [blk_sq, ← Real.sqrt_sq hmb, ← Real.sqrt_mul (sq_nonneg _)]
    apply Real.sqrt_le_sqrt
    simp only [Fin.sum_univ_four]
    nlinarith [sq_nonneg (x 0), sq_nonneg (x 1), sq_nonneg (x 2), sq_nonneg (x 3)]
  have he : eN ((M - blkM a1 b1 a2 b2) *ᵥ x) ≤ eb * eN x := by
    unfold eN
    rw [← Real.sqrt_sq heb, ← Real.sqrt_mul (sq_nonneg _)]
    apply Real.sqrt_le_sqrt
    exact (mulVec_sq_le _ x).trans (mul_le_mul_of_nonneg_right hF (Finset.sum_nonneg fun j _ => sq_nonneg _))
  linarith

def mvL (M : Matrix (Fin 4) (Fin 4) ℝ) : V4 →L[ℝ] V4 := LinearMap.toContinuousLinearMap (Matrix.toLin' M)
lemma mvL_apply (M : Matrix (Fin 4) (Fin 4) ℝ) (x : V4) : mvL M x = M *ᵥ x := rfl

def eqv : E2 ≃L[ℝ] V4 := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 4 => ℝ)
lemma eqv_apply (ξ : E2) : eqv ξ = WithLp.ofLp ξ := rfl
lemma eqv_symm_apply (x : V4) : eqv.symm x = WithLp.toLp 2 x := rfl
lemma norm_eq_eN (ξ : E2) : ‖ξ‖ = eN (eqv ξ) := by
  rw [eqv_apply, ← eN_toE]

lemma frame_pow (M : Matrix (Fin 4) (Fin 4) ℝ) (θ : ℝ) (hθ : 0 ≤ θ) (hM : ∀ x, eN (M *ᵥ x) ≤ θ * eN x) :
    ∀ j : ℕ, ∀ x, eN ((M ^ j) *ᵥ x) ≤ θ ^ j * eN x := by
  intro j
  induction j with
  | zero => intro x; simp
  | succ j ih =>
    intro x
    rw [pow_succ', ← mulVec_mulVec]
    calc eN (M *ᵥ (M ^ j *ᵥ x)) ≤ θ * eN (M ^ j *ᵥ x) := hM _
      _ ≤ θ * (θ ^ j * eN x) := mul_le_mul_of_nonneg_left (ih x) hθ
      _ = θ ^ (j + 1) * eN x := by ring

lemma row_bound (A : Matrix (Fin 4) (Fin 4) ℝ) (x : V4) (h : Fin 4) :
    (A *ᵥ x) h ^ 2 ≤ (∑ j, A h j ^ 2) * eN x ^ 2 := by
  rw [eN, Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)]
  simp only [mulVec, dotProduct]
  exact Finset.sum_mul_sq_le_sq_mul_sq _ _ _

/-- Frame contraction: a fixed point of `Ret` in the box, its basin, and its rate. -/
theorem frame_attract (Ret : V4 → V4) (c0 : V4) (Rr : ℝ) (A Ai : Matrix (Fin 4) (Fin 4) ℝ)
    (hAAi : A * Ai = 1) (a1 b1 a2 b2 mb eb ρ : ℝ) (hmb : 0 ≤ mb) (heb : 0 ≤ eb)
    (h1 : a1 ^ 2 + b1 ^ 2 ≤ mb ^ 2) (h2 : a2 ^ 2 + b2 ^ 2 ≤ mb ^ 2) (hθ : mb + eb < 1) (hρ : 0 < ρ)
    (hbox : ∀ h, ρ ^ 2 * ∑ j, A h j ^ 2 ≤ Rr ^ 2) (hR : 0 ≤ Rr)
    (hder : ∀ u : V4, (∀ h, |u h - c0 h| ≤ Rr) → ∃ J : Matrix (Fin 4) (Fin 4) ℝ,
      HasFDerivAt Ret (mvL J) u ∧ ∑ i, ∑ j, (Ai * J * A - blkM a1 b1 a2 b2) i j ^ 2 ≤ eb ^ 2)
    (hdrift : eN (Ai *ᵥ (Ret c0 - c0)) ≤ (1 - (mb + eb)) * ρ) :
    ∃ us : V4, (∀ h, |us h - c0 h| ≤ Rr) ∧ Ret us = us ∧
      (1 - (mb + eb)) * eN (Ai *ᵥ (us - c0)) ≤ eN (Ai *ᵥ (Ret c0 - c0)) ∧
      (∀ u, eN (Ai *ᵥ (u - c0)) ≤ ρ → Filter.Tendsto (fun j => Ret^[j] u) Filter.atTop (nhds us)) ∧
      ∃ J : Matrix (Fin 4) (Fin 4) ℝ, HasFDerivAt Ret (mvL J) us ∧
        ∀ j : ℕ, ∀ x, eN (((Ai * J * A) ^ j) *ᵥ x) ≤ (mb + eb) ^ j * eN x := by
  set θ := mb + eb with hθdef
  have hθ0 : 0 ≤ θ := by positivity
  -- the frame map
  let uOf : E2 → V4 := fun ξ => c0 + A *ᵥ eqv ξ
  let T : E2 → E2 := fun ξ => eqv.symm (Ai *ᵥ (Ret (uOf ξ) - c0))
  let s : Set E2 := Metric.closedBall 0 ρ
  have hin : ∀ ξ ∈ s, ∀ h, |uOf ξ h - c0 h| ≤ Rr := by
    intro ξ hξ h
    have hn : eN (eqv ξ) ≤ ρ := by rw [← norm_eq_eN]; simpa [s] using hξ
    have hrow := row_bound A (eqv ξ) h
    have e : uOf ξ h - c0 h = (A *ᵥ eqv ξ) h := by simp [uOf]
    rw [e]
    apply abs_le_of_sq_le_sq _ hR
    calc (A *ᵥ eqv ξ) h ^ 2 ≤ (∑ j, A h j ^ 2) * eN (eqv ξ) ^ 2 := hrow
      _ ≤ (∑ j, A h j ^ 2) * ρ ^ 2 := mul_le_mul_of_nonneg_left
          (pow_le_pow_left₀ (eN_nonneg _) hn 2) (Finset.sum_nonneg fun j _ => sq_nonneg _)
      _ ≤ Rr ^ 2 := by linarith [hbox h]
  choose! Jf hJd hJF using hder
  let T' : E2 → (E2 →L[ℝ] E2) := fun ξ =>
    eqv.symm.toContinuousLinearMap.comp ((mvL Ai).comp ((mvL (Jf (uOf ξ))).comp
      ((mvL A).comp eqv.toContinuousLinearMap)))
  have hTd : ∀ ξ ∈ s, HasFDerivAt T (T' ξ) ξ := by
    intro ξ hξ
    have hu : HasFDerivAt uOf ((mvL A).comp eqv.toContinuousLinearMap) ξ :=
      ((mvL A).hasFDerivAt.comp ξ eqv.toContinuousLinearMap.hasFDerivAt).const_add c0
    have hR' := (hJd (uOf ξ) (hin ξ hξ)).comp ξ hu
    have h3 := (mvL Ai).hasFDerivAt.comp ξ (hR'.sub_const c0)
    exact eqv.symm.toContinuousLinearMap.hasFDerivAt.comp ξ h3
  have hT'b : ∀ ξ ∈ s, ‖T' ξ‖ ≤ θ := by
    intro ξ hξ
    refine ContinuousLinearMap.opNorm_le_bound _ hθ0 fun ζ => ?_
    have e : T' ξ ζ = eqv.symm ((Ai * Jf (uOf ξ) * A) *ᵥ eqv ζ) := by
      simp [T', mvL_apply, mulVec_mulVec, Matrix.mul_assoc]
    rw [e, norm_eq_eN, norm_eq_eN, ContinuousLinearEquiv.apply_symm_apply]
    exact frame_bound _ a1 b1 a2 b2 mb eb hmb heb h1 h2 (hJF _ (hin ξ hξ)) _
  have hconv : Convex ℝ s := convex_closedBall 0 ρ
  have hlip : ∀ ξ ∈ s, ∀ η ∈ s, ‖T η - T ξ‖ ≤ θ * ‖η - ξ‖ := fun ξ hξ η hη =>
    hconv.norm_image_sub_le_of_norm_hasFDerivWithin_le (fun x hx => (hTd x hx).hasFDerivWithinAt)
      hT'b hξ hη
  have hT0 : ‖T 0‖ ≤ (1 - θ) * ρ := by
    have : T 0 = eqv.symm (Ai *ᵥ (Ret c0 - c0)) := by simp [T, uOf]
    rw [this, norm_eq_eN, ContinuousLinearEquiv.apply_symm_apply]; exact hdrift
  have hmaps : Set.MapsTo T s s := by
    intro ξ hξ
    have hξ' : ‖ξ‖ ≤ ρ := by simpa [s] using hξ
    have := hlip 0 (by simp [s, hρ.le]) ξ hξ
    simp only [s, Metric.mem_closedBall, dist_zero_right]
    have h3 : ‖T ξ‖ ≤ ‖T 0‖ + ‖T ξ - T 0‖ := by
      have := norm_add_le (T 0) (T ξ - T 0); simpa using this
    simp only [sub_zero] at this
    nlinarith
  set K : NNReal := ⟨θ, hθ0⟩
  have hK : K < 1 := by rw [← NNReal.coe_lt_coe, NNReal.coe_one]; exact hθ
  have hcontr : ContractingWith K (hmaps.restrict T s s) := by
    refine ⟨hK, LipschitzWith.of_dist_le_mul fun x y => ?_⟩
    simp only [Subtype.dist_eq, Set.MapsTo.val_restrict_apply, dist_eq_norm]
    exact hlip y y.2 x x.2
  have hsc : IsComplete s := Metric.isClosed_closedBall.isComplete
  have h0s : (0 : E2) ∈ s := by simp [s, hρ.le]
  obtain ⟨ξs, hξs, hfix, -, -⟩ := hcontr.exists_fixedPoint' hsc hmaps h0s (edist_ne_top _ _)
  have huniq : ∀ η ∈ s, T η = η → η = ξs := by
    intro η hη hfη
    have := hlip ξs hξs η hη
    rw [hfη, hfix.eq] at this
    have hn : ‖η - ξs‖ = 0 := by nlinarith [norm_nonneg (η - ξs)]
    exact sub_eq_zero.1 (norm_eq_zero.1 hn)
  -- back to the original coordinates
  have hback : ∀ w : V4, uOf (eqv.symm (Ai *ᵥ (w - c0))) = w := by
    intro w
    simp only [uOf, ContinuousLinearEquiv.apply_symm_apply, mulVec_mulVec, hAAi, one_mulVec]
    abel
  have hiter : ∀ (j : ℕ) (u : V4), T^[j] (eqv.symm (Ai *ᵥ (u - c0))) =
      eqv.symm (Ai *ᵥ (Ret^[j] u - c0)) := by
    intro j
    induction j with
    | zero => intro u; rfl
    | succ j ih =>
      intro u
      rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
      simp only [T, hback]
  have hT0' : ‖T 0‖ = eN (Ai *ᵥ (Ret c0 - c0)) := by
    have : T 0 = eqv.symm (Ai *ᵥ (Ret c0 - c0)) := by simp [T, uOf]
    rw [this, norm_eq_eN, ContinuousLinearEquiv.apply_symm_apply]
  have hξsn : ‖ξs‖ = eN (Ai *ᵥ (uOf ξs - c0)) := by
    rw [norm_eq_eN]; congr 1
    simp only [uOf, add_sub_cancel_left, mulVec_mulVec, mul_eq_one_comm.1 hAAi, one_mulVec]
  refine ⟨uOf ξs, hin ξs hξs, ?_, ?_, ?_, ?_⟩
  · have h := hfix.eq
    have e : T ξs = eqv.symm (Ai *ᵥ (Ret (uOf ξs) - c0)) := rfl
    have := congrArg uOf h
    rw [e, hback] at this
    exact this
  · rw [← hξsn, ← hT0']
    have h1 := hlip 0 h0s ξs hξs
    rw [hfix.eq, sub_zero] at h1
    have h2 : ‖ξs‖ ≤ ‖T 0‖ + ‖ξs - T 0‖ := by
      have := norm_add_le (T 0) (ξs - T 0); simpa using this
    nlinarith
  · intro u hu
    have hx : eqv.symm (Ai *ᵥ (u - c0)) ∈ s := by
      simp only [s, Metric.mem_closedBall, dist_zero_right, norm_eq_eN,
        ContinuousLinearEquiv.apply_symm_apply]; exact hu
    obtain ⟨η, hη, hfη, htend, -⟩ := hcontr.exists_fixedPoint' hsc hmaps hx (edist_ne_top _ _)
    have hηs := huniq η hη hfη.eq
    subst hηs
    have hc : Continuous uOf := by
      exact continuous_const.add ((mvL A).continuous.comp eqv.continuous)
    have := (hc.tendsto _).comp htend
    refine this.congr fun j => ?_
    simp only [Function.comp, hiter, hback]
  · refine ⟨Jf (uOf ξs), hJd _ (hin ξs hξs), frame_pow _ θ hθ0 fun x => ?_⟩
    exact frame_bound _ a1 b1 a2 b2 mb eb hmb heb h1 h2 (hJF _ (hin ξs hξs)) _

end
end BDRS.A34
