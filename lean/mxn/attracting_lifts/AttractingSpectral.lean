import AttractingLifts
import Mathlib.Analysis.Matrix.Normed
import Mathlib.Analysis.Normed.Algebra.Spectrum
import Mathlib.FieldTheory.IsAlgClosed.Spectrum
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Multipliers, the largest cross-ratio, and positive measure

This file states the parts of Lemmas 4.6 and 4.7 and of Corollary 4.8 and Theorem A of the paper
that the rest of `lean/mxn/attracting_lifts` proves only in a weaker form.

* **Multipliers.** For a linear endomorphism `T` of a finite-dimensional real normed space,
  `multRadius T` is the largest modulus of a complex eigenvalue of `T`: the spectral radius of
  its matrix in `Module.finBasis`, viewed as a complex matrix. `cycleRadius p M r c s` is
  `multRadius` of the derivative of `Φ^[p]` at `s`, i.e. the largest modulus of a multiplier of
  the cycle through `s`.
  - `multRadius_le_of_pow_le`: a bound `‖T^k‖ ≤ C q^k` for every `k` gives `multRadius T ≤ q`.
    Hence `IsAttractingCycle.cycleRadius_le`: every multiplier of an attracting cycle with rate
    `q` has modulus at most `q`.
  - `multRadius_comp_comm`: `T ∘ S` and `S ∘ T` have the same largest multiplier modulus
    (their nonzero eigenvalues agree, by `det (1 - A B) = det (1 - B A)`).
  - **Lemma 4.7** (`row_split_cycle_radius`, `column_split_cycle_radius`): a row split or a
    column split keeps an attracting cycle attracting, and the largest modulus of a multiplier
    of the new cycle equals that of the original cycle.
* **Lemma 4.6** (`row_split_largestCrossRatio`, `column_split_largestCrossRatio`): the largest
  cross-ratio `largestCrossRatio K` (a maximum over all pairs of rows and pairs of columns) is
  unchanged by row and column splits.
* **Positive measure** (`probChart_measure_pos`): the data set `𝒟_{m,n}` is parametrized by
  `probChart i₀ j₀`, which forgets `r i₀` and `c j₀` (they are `1` minus the sum of the other
  entries). A nonempty relatively open subset `U ∩ 𝒟_{m,n}` has positive Lebesgue measure in
  these coordinates. `attracting_persistence_measure` and
  `attracting_persistence_distinct_measure` add this to Corollary 4.8.

Remark on the state space. The derivative is taken on the whole space `(J → ℝ)²`, not on the
subspace `W` of pairs with mean zero used in the paper. Since `Φ` maps into `W`, its derivative
`D` maps into `W`, so `D = ι ∘ D₀` for the inclusion `ι : W → (J → ℝ)²`, and the derivative on
`W` is `D₀ ∘ ι`. By `multRadius_comp_comm` both have the same largest multiplier modulus; this is
`cycleRadius_eq_restrict`.
-/

namespace BDRS.Attracting
open BDRS.Cycle BDRS.ProjectiveReduction Filter Set Module
open scoped BigOperators Topology NNReal ENNReal
noncomputable section

/-! ## Multipliers of a linear map -/

section Multipliers
variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']

/-- The matrix of a linear map in the bases `Module.finBasis`, viewed as a complex matrix. -/
def cMat (T : E →ₗ[ℝ] E') : Matrix (Fin (finrank ℝ E')) (Fin (finrank ℝ E)) ℂ :=
  (LinearMap.toMatrix (Module.finBasis ℝ E) (Module.finBasis ℝ E') T).map Complex.ofRealHom

/-- The largest modulus of a complex eigenvalue (multiplier) of a linear endomorphism. -/
def multRadius (T : E →ₗ[ℝ] E) : ℝ≥0∞ := spectralRadius ℂ (cMat T)

lemma cMat_comp {E'' : Type*} [NormedAddCommGroup E''] [NormedSpace ℝ E'']
    [FiniteDimensional ℝ E''] (f : E' →ₗ[ℝ] E'') (g : E →ₗ[ℝ] E') :
    cMat (f ∘ₗ g) = cMat f * cMat g := by
  unfold cMat
  rw [LinearMap.toMatrix_comp _ (Module.finBasis ℝ E'), Matrix.map_mul]

lemma cMat_pow (T : E →ₗ[ℝ] E) (k : ℕ) : cMat (T ^ k) = cMat T ^ k := by
  induction k with
  | zero =>
    unfold cMat
    rw [pow_zero, pow_zero, Module.End.one_eq_id, LinearMap.toMatrix_id]
    exact Matrix.map_one _ (map_zero _) (map_one _)
  | succ k ih => rw [pow_succ, Module.End.mul_eq_comp, cMat_comp, ih, pow_succ]

/-- If `x^k ≤ K q^k` for every `k`, with `x, q ≥ 0`, then `x ≤ q`. -/
lemma le_of_pow_le_mul_pow {x q K : ℝ} (_hx : 0 ≤ x) (hq : 0 ≤ q)
    (h : ∀ k : ℕ, x ^ k ≤ K * q ^ k) : x ≤ q := by
  by_contra hlt
  push Not at hlt
  rcases hq.eq_or_lt with rfl | hq0
  · have h1 := h 1
    simp only [pow_one, mul_zero] at h1
    linarith
  · have h1 : 1 < x / q := (one_lt_div hq0).2 hlt
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt K h1
    have hk := h n
    rw [div_pow, lt_div_iff₀ (pow_pos hq0 n)] at hn
    linarith

open scoped Matrix.Norms.Operator in
/-- A constant `K` with `‖cMat T‖ ≤ K ‖T‖` (linfty operator norm on matrices). -/
lemma exists_cMat_norm_le :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ T : E →L[ℝ] E, ‖cMat (T : E →ₗ[ℝ] E)‖ ≤ K * ‖T‖ := by
  set b := Module.finBasis ℝ E
  set eF := b.equivFunL
  refine ⟨∑ j, ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ))‖ * ‖b j‖, by positivity, fun T => ?_⟩
  have hn : ‖cMat (T : E →ₗ[ℝ] E)‖ = ‖LinearMap.toMatrix b b (T : E →ₗ[ℝ] E)‖ := by
    simp [cMat, b, Matrix.linfty_opNorm_def, Complex.nnnorm_real]
  rw [hn]
  have hentry : ∀ i j, ‖LinearMap.toMatrix b b (T : E →ₗ[ℝ] E) i j‖₊ ≤
      ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ))‖₊ * (‖T‖₊ * ‖b j‖₊) := by
    intro i j
    have he : LinearMap.toMatrix b b (T : E →ₗ[ℝ] E) i j =
        (eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ)) (T (b j)) i := by
      rw [LinearMap.toMatrix_apply]; rfl
    rw [he]
    calc ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ)) (T (b j)) i‖₊
        ≤ ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ)) (T (b j))‖₊ := nnnorm_le_pi_nnnorm _ i
      _ ≤ ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ))‖₊ * ‖T (b j)‖₊ := ContinuousLinearMap.le_opNNNorm _ _
      _ ≤ ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ))‖₊ * (‖T‖₊ * ‖b j‖₊) := by
          gcongr; exact ContinuousLinearMap.le_opNNNorm _ _
  have hnn : ‖LinearMap.toMatrix b b (T : E →ₗ[ℝ] E)‖₊ ≤
      ∑ j, ‖(eF : E →L[ℝ] (Fin (finrank ℝ E) → ℝ))‖₊ * (‖T‖₊ * ‖b j‖₊) := by
    rw [Matrix.linfty_opNNNorm_def]
    exact Finset.sup_le fun i _ => Finset.sum_le_sum fun j _ => hentry i j
  have hr := NNReal.coe_le_coe.2 hnn
  rw [coe_nnnorm, NNReal.coe_sum] at hr
  refine hr.trans (le_of_eq ?_)
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [NNReal.coe_mul, coe_nnnorm]
  ring

open scoped Matrix.Norms.Operator in
/-- **Multipliers from a rate bound.** If `‖T^k‖ ≤ C q^k` for every `k`, every complex eigenvalue
of `T` has modulus at most `q`. -/
theorem multRadius_le_of_pow_le {T : E →L[ℝ] E} {q C : ℝ} (hq : 0 ≤ q)
    (h : ∀ k : ℕ, ‖T ^ k‖ ≤ C * q ^ k) : multRadius (T : E →ₗ[ℝ] E) ≤ ENNReal.ofReal q := by
  obtain ⟨K, hK, hKT⟩ := exists_cMat_norm_le (E := E)
  unfold multRadius
  rw [spectralRadius_eq_of_unital]
  refine iSup₂_le fun μ hμ => ?_
  have hpow : ∀ k : ℕ, ‖μ‖ ^ k ≤ (K * C * ‖(1 : Matrix (Fin (finrank ℝ E))
      (Fin (finrank ℝ E)) ℂ)‖) * q ^ k := by
    intro k
    have hmem : μ ^ k ∈ spectrum ℂ (cMat ((T ^ k : E →L[ℝ] E) : E →ₗ[ℝ] E)) := by
      rw [ContinuousLinearMap.toLinearMap_pow, cMat_pow]
      exact spectrum.pow_mem_pow _ k hμ
    have hb := spectrum.subset_closedBall_norm_mul (𝕜 := ℂ) _ hmem
    rw [Metric.mem_closedBall, dist_zero_right, norm_pow] at hb
    calc ‖μ‖ ^ k ≤ ‖cMat ((T ^ k : E →L[ℝ] E) : E →ₗ[ℝ] E)‖ * ‖(1 : Matrix _ _ ℂ)‖ := hb
      _ ≤ (K * ‖T ^ k‖) * ‖(1 : Matrix (Fin (finrank ℝ E)) (Fin (finrank ℝ E)) ℂ)‖ := by
          gcongr; exact hKT _
      _ ≤ (K * (C * q ^ k)) * ‖(1 : Matrix (Fin (finrank ℝ E)) (Fin (finrank ℝ E)) ℂ)‖ := by
          gcongr; exact h k
      _ = (K * C * ‖(1 : Matrix (Fin (finrank ℝ E)) (Fin (finrank ℝ E)) ℂ)‖) * q ^ k := by ring
  have hle : ‖μ‖ ≤ q := le_of_pow_le_mul_pow (norm_nonneg _) hq hpow
  rw [← ENNReal.ofReal_coe_nnreal, coe_nnnorm]
  exact ENNReal.ofReal_le_ofReal hle

/-- For `μ ≠ 0`, `μ` is an eigenvalue of `A` iff `det (1 - μ⁻¹ A) = 0`. -/
lemma mem_spectrum_iff_det {n : Type*} [Fintype n] [DecidableEq n] (A : Matrix n n ℂ) {μ : ℂ}
    (hμ : μ ≠ 0) : μ ∈ spectrum ℂ A ↔ (1 - μ⁻¹ • A).det = 0 := by
  rw [spectrum.mem_iff, Matrix.isUnit_iff_isUnit_det, isUnit_iff_ne_zero, not_not,
    Algebra.algebraMap_eq_smul_one]
  have he : μ • (1 : Matrix n n ℂ) - A = μ • (1 - μ⁻¹ • A) := by
    rw [smul_sub, smul_smul, mul_inv_cancel₀ hμ, one_smul]
  rw [he, Matrix.det_smul, mul_eq_zero]
  simp [hμ]

/-- `P Q` and `Q P` have the same nonzero eigenvalues. -/
lemma mem_spectrum_mul_comm {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    [DecidableEq n] (P : Matrix m n ℂ) (Q : Matrix n m ℂ) {μ : ℂ} (hμ : μ ≠ 0) :
    μ ∈ spectrum ℂ (P * Q) ↔ μ ∈ spectrum ℂ (Q * P) := by
  rw [mem_spectrum_iff_det _ hμ, mem_spectrum_iff_det _ hμ, ← Matrix.smul_mul,
    Matrix.det_one_sub_mul_comm, Matrix.mul_smul]

lemma spectralRadius_mul_comm_le {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    [DecidableEq n] (P : Matrix m n ℂ) (Q : Matrix n m ℂ) :
    spectralRadius ℂ (P * Q) ≤ spectralRadius ℂ (Q * P) := by
  rw [spectralRadius_eq_of_unital, spectralRadius_eq_of_unital]
  refine iSup₂_le fun μ hμ => ?_
  by_cases h0 : μ = 0
  · subst h0; simp
  · exact le_iSup₂_of_le (f := fun k (_ : k ∈ spectrum ℂ (Q * P)) => (‖k‖₊ : ℝ≥0∞)) μ
      ((mem_spectrum_mul_comm P Q h0).1 hμ) le_rfl

lemma spectralRadius_mul_comm {m n : Type*} [Fintype m] [DecidableEq m] [Fintype n]
    [DecidableEq n] (P : Matrix m n ℂ) (Q : Matrix n m ℂ) :
    spectralRadius ℂ (P * Q) = spectralRadius ℂ (Q * P) :=
  le_antisymm (spectralRadius_mul_comm_le P Q) (spectralRadius_mul_comm_le Q P)

/-- `f ∘ g` and `g ∘ f` have the same largest multiplier modulus. -/
theorem multRadius_comp_comm (f : E' →ₗ[ℝ] E) (g : E →ₗ[ℝ] E') :
    multRadius (f ∘ₗ g) = multRadius (g ∘ₗ f) := by
  unfold multRadius
  rw [cMat_comp, cMat_comp, spectralRadius_mul_comm]

end Multipliers

/-! ## Multipliers of a cycle -/

section Cycles
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The largest modulus of a multiplier of the cycle through `s`: the largest modulus of a
complex eigenvalue of the derivative of `Φ^[p]` at `s`. -/
def cycleRadius (p : ℕ) (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (s : LogState J) : ℝ≥0∞ :=
  multRadius (fderiv ℝ ((stateMap M r c)^[p]) s : LogState J →ₗ[ℝ] LogState J)

/-- **Every multiplier of an attracting cycle with rate `q` has modulus at most `q`.** -/
theorem IsAttractingCycle.cycleRadius_le {p : ℕ} {q : ℝ} {M : I → J → ℝ} {r : I → ℝ}
    {c v : J → ℝ} {s : LogState J} (h : IsAttractingCycle p q M r c v s) (hq : 0 ≤ q) :
    cycleRadius p M r c s ≤ ENNReal.ofReal q := by
  obtain ⟨D, hD, C, hC⟩ := h.rate
  unfold cycleRadius
  rw [hD.fderiv]
  exact multRadius_le_of_pow_le hq hC

/-- An attracting counterexample has a cycle, approached by the run, whose multipliers all have
modulus at most the rate `q < 1`. -/
theorem IsAttractingCounterexample.exists_cycleRadius_le {p : ℕ} {q : ℝ} {M : I → J → ℝ}
    {r : I → ℝ} {c v : J → ℝ} (h : IsAttractingCounterexample p q M r c v) :
    ∃ s : LogState J, IsAttractingCycle p q M r c v s ∧
      cycleRadius p M r c s ≤ ENNReal.ofReal q := by
  obtain ⟨-, -, -, -, -, -, -, hq0, -, s, hcyc⟩ := h
  exact ⟨s, hcyc, hcyc.cycleRadius_le hq0.le⟩

/-- The pairs of mean-zero vectors: the state space `W` of the paper. -/
def meanZeroStates : Submodule ℝ (LogState J) where
  carrier := {s | ∑ j, s.1 j = 0 ∧ ∑ j, s.2 j = 0}
  zero_mem' := by simp
  add_mem' := by
    intro a b ha hb
    simp only [Set.mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Pi.add_apply,
      Finset.sum_add_distrib] at *
    exact ⟨by rw [ha.1, hb.1, add_zero], by rw [ha.2, hb.2, add_zero]⟩
  smul_mem' := by
    intro t a ha
    simp only [Set.mem_ofPred_eq, Prod.smul_fst, Prod.smul_snd, Pi.smul_apply, smul_eq_mul,
      ← Finset.mul_sum] at *
    exact ⟨by rw [ha.1, mul_zero], by rw [ha.2, mul_zero]⟩

/-- For `p ≥ 1`, the derivative of `Φ^[p]` maps every state into `W`. -/
lemma fderiv_iterate_mem {p : ℕ} (hp : 1 ≤ p) {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (s x : LogState J) :
    fderiv ℝ ((stateMap M r c)^[p]) s x ∈ (meanZeroStates : Submodule ℝ (LogState J)) := by
  let Pm : LogState J →L[ℝ] LogState J := (meanZeroL (J := J)).prodMap (meanZeroL (J := J))
  have hG : Differentiable ℝ ((stateMap M r c)^[p]) :=
    differentiable_iterate
      (dataMap_differentiable (θ := (M, r, c, fun _ => (1 : ℝ))) ⟨hM, hr, hc, fun _ => one_pos⟩) p
  obtain ⟨m, rfl⟩ : ∃ m, p = m + 1 := ⟨p - 1, by omega⟩
  have hPm : ∀ y, Pm y = (meanZero y.1, meanZero y.2) := fun y => rfl
  have hfun : (Pm ∘ (stateMap M r c)^[m + 1]) = (stateMap M r c)^[m + 1] := by
    funext y
    rw [Function.comp_apply, Function.iterate_succ_apply', hPm]
    simp only [stateMap, meanZero_meanZero]
  have hD := (hG s).hasFDerivAt
  have h1 : HasFDerivAt (Pm ∘ (stateMap M r c)^[m + 1])
      (Pm.comp (fderiv ℝ ((stateMap M r c)^[m + 1]) s)) s := Pm.hasFDerivAt.comp s hD
  rw [hfun] at h1
  rw [h1.fderiv, ContinuousLinearMap.comp_apply, hPm]
  exact ⟨meanZero_sum _, meanZero_sum _⟩

/-- **The multipliers on `W`.** For `p ≥ 1`, the largest modulus of a multiplier of the
derivative of `Φ^[p]` on `(J → ℝ)²` equals that of its restriction to `W`. -/
theorem cycleRadius_eq_restrict {p : ℕ} (hp : 1 ≤ p) {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (s : LogState J) :
    cycleRadius p M r c s =
      multRadius ((fderiv ℝ ((stateMap M r c)^[p]) s : LogState J →ₗ[ℝ] LogState J).restrict
        (p := meanZeroStates) (q := meanZeroStates)
        (fun x _ => fderiv_iterate_mem hp hM hr hc s x)) := by
  set D : LogState J →ₗ[ℝ] LogState J := ↑(fderiv ℝ ((stateMap M r c)^[p]) s)
  have hmem : ∀ x, D x ∈ (meanZeroStates : Submodule ℝ (LogState J)) :=
    fun x => fderiv_iterate_mem hp hM hr hc s x
  let D₀ : LogState J →ₗ[ℝ] meanZeroStates := D.codRestrict meanZeroStates hmem
  have h1 : D = (meanZeroStates : Submodule ℝ (LogState J)).subtype ∘ₗ D₀ := by
    ext x <;> rfl
  have h2 : D.restrict (p := meanZeroStates) (q := meanZeroStates) (fun x _ => hmem x) =
      D₀ ∘ₗ (meanZeroStates : Submodule ℝ (LogState J)).subtype := by
    ext x <;> rfl
  unfold cycleRadius
  rw [h2]
  change multRadius D = _
  rw [h1]
  exact multRadius_comp_comm _ _

end Cycles

/-! ## Lemma 4.7: splits keep the largest multiplier modulus -/

/-- In the setting of `semiconj_rate`, the derivatives of `G^[p]` at `s` and of `G'^[p]` at
`E s` are `F ∘ E` and `E ∘ F` for one linear map `F`. -/
theorem semiconj_fderiv {X X' : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup X'] [NormedSpace ℝ X'] {G : X → X} {G' : X' → X'} {E : X →L[ℝ] X'}
    {H : X' → X} {p : ℕ} (hp : 2 ≤ p) (hcomm : ∀ x, G' (E x) = E (G x))
    (hfac : ∀ y, G' (G' y) = E (H y)) (hHE : ∀ x, H (E x) = G (G x))
    (hG : Differentiable ℝ G) (hH : Differentiable ℝ H) (s : X) :
    ∃ F : X' →L[ℝ] X, fderiv ℝ (G^[p]) s = F.comp E ∧ fderiv ℝ (G'^[p]) (E s) = E.comp F := by
  obtain ⟨m, rfl⟩ : ∃ m, p = m + 2 := ⟨p - 2, by omega⟩
  have hsemi : ∀ n x, G'^[n] (E x) = E (G^[n] x) := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [Function.iterate_succ_apply, hcomm, ih, Function.iterate_succ_apply]
  have hfun' : G'^[m + 2] = E ∘ G^[m] ∘ H := by
    funext y
    rw [Function.iterate_add_apply, show G'^[2] y = G' (G' y) from rfl, hfac, hsemi]
    rfl
  have hfun : G^[m + 2] = G^[m] ∘ H ∘ E := by
    funext x
    rw [Function.iterate_add_apply, show G^[2] x = G (G x) from rfl, ← hHE]
    rfl
  have hGm := differentiable_iterate hG m
  set Y := fderiv ℝ (G^[m]) (H (E s))
  set Xd := fderiv ℝ H (E s)
  have hY : HasFDerivAt (G^[m]) Y (H (E s)) := (hGm _).hasFDerivAt
  have hX : HasFDerivAt H Xd (E s) := (hH _).hasFDerivAt
  refine ⟨Y.comp Xd, ?_, ?_⟩
  · have h1 : HasFDerivAt (G^[m] ∘ H ∘ E) (Y.comp (Xd.comp E)) s :=
      hY.comp s (hX.comp s E.hasFDerivAt)
    rw [← hfun] at h1
    rw [h1.fderiv]
    rfl
  · have h1 : HasFDerivAt (E ∘ G^[m] ∘ H) (E.comp (Y.comp Xd)) (E s) :=
      E.hasFDerivAt.comp (E s) (hY.comp (E s) hX)
    rw [← hfun'] at h1
    exact h1.fderiv

section RowSplitRadius
open BDRS.GroupedRows BDRS.PositiveRowSplit
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

/-- **Lemma 4.7, row case.** The cycle of the row-split data is the same cycle, it is
attracting, and its multipliers are the same. -/
theorem row_split_cycle_radius {p : ℕ} {q : ℝ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ} (hN : ∀ l j, 0 < N l j) (hR : ∀ l, 0 < R l)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) {s : LogState J}
    (hcyc : IsAttractingCycle p q N R c v s) :
    IsAttractingCycle p q (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v s ∧
      cycleRadius p (groupedMatrix N g (fun _ => 1)) (splitMass g R) c s =
        cycleRadius p N R c s := by
  refine ⟨row_split_cycle hg hN hR hc hv hcyc, ?_⟩
  unfold cycleRadius
  rw [row_split_stateMap hg hN (R := R) (c := c)]

end RowSplitRadius

section ColumnSplitRadius
open BDRS.PositiveColumnSplit
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J] [Nonempty L] [DecidableEq J]
variable {g : L → J} {β : L → ℝ}

/-- **Lemma 4.7, column case.** The image `E s` of the cycle point is an attracting cycle of the
column-split data, and the largest modulus of its multipliers equals that of the original
cycle. -/
theorem column_split_cycle_radius {p : ℕ} {q : ℝ} (hg : Function.Surjective g)
    (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) (hp : 2 ≤ p) (hq0 : 0 < q) {s : LogState J}
    (hcyc : IsAttractingCycle p q M r c v s) :
    IsAttractingCycle p q (matrixLift g β M) r (marginalLift g β c) (vectorLift g v)
        (liftState g s) ∧
      cycleRadius p (matrixLift g β M) r (marginalLift g β c) (liftState g s) =
        cycleRadius p M r c s := by
  refine ⟨column_split_cycle hg hβ hsum hM hr hc hv hp hq0 hcyc, ?_⟩
  let σ := Function.surjInv hg
  have hσ : ∀ j, g (σ j) = j := Function.surjInv_eq hg
  have hG : Differentiable ℝ (stateMap M r c) :=
    dataMap_differentiable (θ := (M, r, c, v)) ⟨hM, hr, hc, hv⟩
  obtain ⟨F, hD, hD'⟩ := semiconj_fderiv hp (column_split_comm hβ hsum hM hr hc)
    (column_split_fac hβ hσ) (column_split_HE hβ hsum hM hr hc hσ) hG
    (liftH_differentiable hβ hM hr hc σ) s
  unfold cycleRadius
  rw [hD, hD']
  exact multRadius_comp_comm (liftState g : LogState J →ₗ[ℝ] LogState L)
    (F : LogState L →ₗ[ℝ] LogState J)

end ColumnSplitRadius

/-! ## Lemma 4.6: the largest cross-ratio -/

section LargestCrossRatio
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The largest cross-ratio `max K i j K l h / (K i h K l j)` over all rows `i, l` and columns
`j, h`. -/
def largestCrossRatio (K : I → J → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty
    (fun x : I × I × J × J => crossRatio K x.1 x.2.1 x.2.2.1 x.2.2.2)

lemma crossRatio_le_largest (K : I → J → ℝ) (i l : I) (j h : J) :
    crossRatio K i l j h ≤ largestCrossRatio K :=
  Finset.le_sup' (f := fun x : I × I × J × J => crossRatio K x.1 x.2.1 x.2.2.1 x.2.2.2)
    (Finset.mem_univ (i, l, j, h))

lemma exists_crossRatio_eq_largest (K : I → J → ℝ) :
    ∃ i l j h, crossRatio K i l j h = largestCrossRatio K := by
  obtain ⟨x, -, hx⟩ := Finset.exists_mem_eq_sup' (Finset.univ_nonempty (α := I × I × J × J))
    (fun x : I × I × J × J => crossRatio K x.1 x.2.1 x.2.2.1 x.2.2.2)
  exact ⟨x.1, x.2.1, x.2.2.1, x.2.2.2, hx.symm⟩

lemma largestCrossRatio_eq {K : I → J → ℝ} {R : ℝ} (hle : ∀ i l j h, crossRatio K i l j h ≤ R)
    (hat : ∃ i l j h, crossRatio K i l j h = R) : largestCrossRatio K = R := by
  refine le_antisymm (Finset.sup'_le _ _ fun x _ => hle _ _ _ _) ?_
  obtain ⟨i, l, j, h, he⟩ := hat
  rw [← he]
  exact crossRatio_le_largest K i l j h

lemma largestCrossRatio_lt_of {K : I → J → ℝ} (hK : ∀ i j, 0 < K i j) {R : ℝ}
    (h : CrossRatioLT K R) : largestCrossRatio K < R := by
  obtain ⟨i, l, j, k, he⟩ := exists_crossRatio_eq_largest K
  rw [← he, crossRatio, div_lt_iff₀ (mul_pos (hK i k) (hK l j))]
  exact h i l j k

lemma lt_largestCrossRatio_of {K : I → J → ℝ} (hK : ∀ i j, 0 < K i j) {R : ℝ}
    (h : HasCrossRatioAbove K R) : R < largestCrossRatio K := by
  obtain ⟨i, l, j, k, hk⟩ := h
  refine lt_of_lt_of_le ?_ (crossRatio_le_largest K i l j k)
  rw [crossRatio, lt_div_iff₀ (mul_pos (hK i k) (hK l j))]
  exact hk

/-- **Lemma 4.6, row case.** -/
theorem row_split_largestCrossRatio {L : Type*} [Fintype L] [Nonempty L] {g : I → L}
    (hg : Function.Surjective g) (N : L → J → ℝ) :
    largestCrossRatio (BDRS.GroupedRows.groupedMatrix N g (fun _ => 1)) = largestCrossRatio N := by
  apply largestCrossRatio_eq
  · intro i l j h
    rw [row_split_crossRatio]
    exact crossRatio_le_largest _ _ _ _ _
  · obtain ⟨a, b, j, h, he⟩ := exists_crossRatio_eq_largest N
    obtain ⟨i, l, hil⟩ := row_split_crossRatio_surj hg N a b j h
    exact ⟨i, l, j, h, hil.trans he⟩

/-- **Lemma 4.6, column case.** -/
theorem column_split_largestCrossRatio {L : Type*} [Fintype L] [Nonempty L] {g : L → J}
    (hg : Function.Surjective g) {β : L → ℝ} (hβ : ∀ a, 0 < β a) (X : I → J → ℝ) :
    largestCrossRatio (BDRS.PositiveColumnSplit.matrixLift g β X) = largestCrossRatio X := by
  apply largestCrossRatio_eq
  · intro i l a b
    rw [column_split_crossRatio hβ]
    exact crossRatio_le_largest _ _ _ _ _
  · obtain ⟨i, l, j, h, he⟩ := exists_crossRatio_eq_largest X
    obtain ⟨a, b, hab⟩ := column_split_crossRatio_surj hg hβ X i l j h
    exact ⟨i, l, a, b, hab.trans he⟩

end LargestCrossRatio

/-! ## Positive measure in `𝒟_{m,n}` -/

section Measure

/-- Fill in the entry `k₀` so that the entries sum to one. -/
def fillIn {K : Type*} [Fintype K] [DecidableEq K] (k₀ : K) (y : {k // k ≠ k₀} → ℝ) : K → ℝ :=
  fun k => if h : k = k₀ then 1 - ∑ k', y k' else y ⟨k, h⟩

variable {K : Type*} [Fintype K] [DecidableEq K]

lemma fillIn_sum (k₀ : K) (y : {k // k ≠ k₀} → ℝ) : ∑ k, fillIn k₀ y k = 1 := by
  rw [Fintype.sum_eq_add_sum_subtype_ne _ k₀]
  have h1 : fillIn k₀ y k₀ = 1 - ∑ k', y k' := dif_pos rfl
  have h2 : ∀ k : {k // k ≠ k₀}, fillIn k₀ y k = y k := fun k => dif_neg k.2
  rw [h1, Finset.sum_congr rfl fun k _ => h2 k]
  ring

lemma fillIn_restrict (k₀ : K) (x : K → ℝ) (hx : ∑ k, x k = 1) :
    fillIn k₀ (fun k => x k) = x := by
  funext k
  by_cases h : k = k₀
  · subst h
    rw [Fintype.sum_eq_add_sum_subtype_ne _ k] at hx
    show (if h : k = k then 1 - ∑ k' : {k' // k' ≠ k}, x k' else x k) = x k
    rw [dif_pos rfl]
    linarith
  · exact dif_neg h

lemma continuous_fillIn (k₀ : K) : Continuous (fillIn k₀) := by
  refine continuous_pi fun k => ?_
  by_cases h : k = k₀
  · subst h
    have he : (fun y : {k' // k' ≠ k} → ℝ => fillIn k y k) = fun y => 1 - ∑ k', y k' :=
      funext fun y => dif_pos rfl
    rw [he]
    exact continuous_const.sub (continuous_finset_sum _ fun i _ => continuous_apply i)
  · have he : (fun y : {k' // k' ≠ k₀} → ℝ => fillIn k₀ y k) = fun y => y ⟨k, h⟩ :=
      funext fun y => dif_neg h
    rw [he]
    exact continuous_apply _

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
  [DecidableEq I] [DecidableEq J]

/-- Coordinates on `𝒟_{m,n}`: the matrix, `r` without its entry `i₀`, `c` without its entry
`j₀`, and the start. -/
abbrev Coords (I J : Type*) (i₀ : I) (j₀ : J) :=
  (I → J → ℝ) × ({i // i ≠ i₀} → ℝ) × ({j // j ≠ j₀} → ℝ) × (J → ℝ)

/-- The parametrization of the affine space `{Σ r = Σ c = 1}` containing `𝒟_{m,n}`. -/
def probChart (i₀ : I) (j₀ : J) (x : Coords I J i₀ j₀) : Data I J :=
  (x.1, fillIn i₀ x.2.1, fillIn j₀ x.2.2.1, x.2.2.2)

/-- Lebesgue measure on the coordinates charges every nonempty open set. (Instance search does
not find this for the nested product, so the product instance is applied by hand.) -/
lemma coords_isOpenPosMeasure (i₀ : I) (j₀ : J) :
    (MeasureTheory.volume : MeasureTheory.Measure (Coords I J i₀ j₀)).IsOpenPosMeasure := by
  have h1 : (MeasureTheory.volume : MeasureTheory.Measure (I → J → ℝ)).IsOpenPosMeasure :=
    inferInstance
  have h2 : (MeasureTheory.volume : MeasureTheory.Measure
      (({i // i ≠ i₀} → ℝ) × ({j // j ≠ j₀} → ℝ) × (J → ℝ))).IsOpenPosMeasure := inferInstance
  rw [MeasureTheory.Measure.volume_eq_prod]
  exact MeasureTheory.Measure.prod.instIsOpenPosMeasure

lemma continuous_probChart (i₀ : I) (j₀ : J) : Continuous (probChart i₀ j₀) := by
  unfold probChart
  exact continuous_fst.prodMk
    (((continuous_fillIn i₀).comp (continuous_fst.comp continuous_snd)).prodMk
      (((continuous_fillIn j₀).comp (continuous_fst.comp (continuous_snd.comp continuous_snd))).prodMk
        (continuous_snd.comp (continuous_snd.comp continuous_snd))))

/-- **Positive measure.** A nonempty relatively open subset `U ∩ 𝒟_{m,n}` of the data set has
positive Lebesgue measure in the coordinates of `probChart`, for every choice of the forgotten
entries `i₀`, `j₀`. -/
theorem probChart_measure_pos {U : Set (Data I J)} (hU : IsOpen U)
    (hne : (U ∩ probData).Nonempty) (i₀ : I) (j₀ : J) :
    0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (U ∩ probData)) := by
  obtain ⟨θ, hθU, hθ⟩ := hne
  have heq : probChart i₀ j₀ ⁻¹' (U ∩ probData) = probChart i₀ j₀ ⁻¹' (U ∩ posData) := by
    ext x
    simp only [mem_preimage, mem_inter_iff, probData, mem_setOf_eq]
    constructor
    · rintro ⟨h1, h2, -⟩
      exact ⟨h1, h2⟩
    · rintro ⟨h1, h2⟩
      exact ⟨h1, h2, fillIn_sum _ _, fillIn_sum _ _⟩
  rw [heq]
  have := coords_isOpenPosMeasure i₀ j₀
  apply IsOpen.measure_pos
  · exact (hU.inter isOpen_posData).preimage (continuous_probChart i₀ j₀)
  · refine ⟨(θ.1, fun k => θ.2.1 k, fun k => θ.2.2.1 k, θ.2.2.2), ?_⟩
    have hc : probChart i₀ j₀ (θ.1, fun k => θ.2.1 k, fun k => θ.2.2.1 k, θ.2.2.2) = θ := by
      unfold probChart
      simp only
      rw [fillIn_restrict _ _ hθ.2.1, fillIn_restrict _ _ hθ.2.2]
    rw [mem_preimage, hc]
    exact ⟨hθU, hθ.1⟩

/-- **Corollary 4.8** with positive measure: an attracting counterexample persists on an open
set of data, whose intersection with `𝒟_{m,n}` has positive Lebesgue measure, with continuously
varying limit phases that are not all equal; the BDRS matrices do not converge there. -/
theorem attracting_persistence_measure {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∩ probData ∧
      (∀ (i₀ : I) (j₀ : J), 0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (U ∩ probData))) ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, (∀ i a b, 0 < Y i θ a b) ∧ (∃ a b, Y a θ ≠ Y b θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  obtain ⟨U, hU, hθ, Y, hY, hall⟩ := attracting_persistence_prob h
  exact ⟨U, hU, hθ, fun i₀ j₀ => probChart_measure_pos hU ⟨θ₀, hθ⟩ i₀ j₀, Y, hY, hall⟩

/-- **Corollary 4.8** with positive measure and pairwise distinct limit phases. -/
theorem attracting_persistence_distinct_measure {p : ℕ} {q : ℝ} {θ₀ : Data I J}
    (h : IsDistinctAttractingCounterexample p q θ₀.1 θ₀.2.1 θ₀.2.2.1 θ₀.2.2.2) :
    ∃ U : Set (Data I J), IsOpen U ∧ θ₀ ∈ U ∩ probData ∧
      (∀ (i₀ : I) (j₀ : J), 0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (U ∩ probData))) ∧
      ∃ Y : Fin p → Data I J → I → J → ℝ, (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, (∀ i a b, 0 < Y i θ a b) ∧ Function.Injective (fun i => Y i θ) ∧
          (∀ i : Fin p, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[p * j + i] (θ.1, θ.2.2.2)).1)
            atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : I → J → ℝ,
            Tendsto (fun n => ((bdrsStep θ.2.1 θ.2.2.1)^[n] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  obtain ⟨U, hU, hθ, Y, hY, hall⟩ := attracting_persistence_distinct_prob h
  exact ⟨U, hU, hθ, fun i₀ j₀ => probChart_measure_pos hU ⟨θ₀, hθ⟩ i₀ j₀, Y, hY, hall⟩

end Measure

#print axioms multRadius_le_of_pow_le
#print axioms multRadius_comp_comm
#print axioms IsAttractingCycle.cycleRadius_le
#print axioms cycleRadius_eq_restrict
#print axioms row_split_cycle_radius
#print axioms column_split_cycle_radius
#print axioms row_split_largestCrossRatio
#print axioms column_split_largestCrossRatio
#print axioms probChart_measure_pos
#print axioms attracting_persistence_measure
#print axioms attracting_persistence_distinct_measure

end
end BDRS.Attracting
