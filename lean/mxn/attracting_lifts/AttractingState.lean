import ProjectiveReduction
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The normalized log state of a BDRS run

For positive data `(M, r, c, v)`, the column scaling vectors `q^k` of the BDRS run satisfy
`q^{k+1} = S((q^k)^2 / q^{k-1})`. In logarithmic coordinates normalized to mean zero, the state
`s^k = (x^{k-1}, x^k)` with `x^k = P₀ log q^k` evolves by the state map
`Φ(a, b) = (P₀ b, P₀ N(2b - a))`, where `N(y) = log S(e^y)` and `P₀` subtracts the mean.

* `runState M r c v n` reads the normalized log state off the actual BDRS state
  `(bdrsStep r c)^[n] (M, v) = (X^n, v^{n-1})`.
* `runState_succ`: `runState (n+1) = Φ (runState n)`.
* `matrix_eq_phase`: `X^{n+1} = phase (runState n)`, where `phase` is the matrix produced from a
  state.
* `IsAttractingCounterexample p q M r c v`: an attracting cycle of period `p` with contraction
  rate `q`, approached by the actual run, whose `p` matrix phases are not all equal.
* `IsDistinctAttractingCounterexample p q M r c v`: the same, with `p` pairwise distinct matrix
  phases.
-/

namespace BDRS.Attracting
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Pairs `(previous, current)` of log column vectors. -/
abbrev LogState (J : Type*) := (J → ℝ) × (J → ℝ)

/-- The vector shifted to have mean zero. -/
def meanZero (x : J → ℝ) : J → ℝ := fun j => x j - (∑ h, x h) / Fintype.card J

/-- The log Sinkhorn map `N(y) = log S(e^y)`. -/
def logSinkhorn (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (y : J → ℝ) : J → ℝ :=
  fun j => Real.log (sinkhorn M r c (fun h => Real.exp (y h)) j)

/-- The normalized log state map `Φ(a, b) = (P₀ b, P₀ N(2b - a))`. -/
def stateMap (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (s : LogState J) : LogState J :=
  (meanZero s.2, meanZero (logSinkhorn M r c (fun j => 2 * s.2 j - s.1 j)))

/-- The BDRS matrix `diag(r / (M z)) M diag(S z)` produced from the state `(a, b)`,
with `z = exp(2b - a)`. -/
def phase (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (s : LogState J) : I → J → ℝ :=
  scaledOutput M r c (fun j => Real.exp (2 * s.2 j - s.1 j))

/-- The normalized log state of a BDRS state `(X, w)` with input matrix `M`: if
`X = diag(p) M diag(q)` and `w = q / q_prev`, it is `(P₀ log q_prev, P₀ log q)`. The row average
of `log (X / M)` is used, so no row is singled out. -/
def readState (M : I → J → ℝ) (x : State I J) : LogState J :=
  (meanZero (fun j => (∑ i, Real.log (x.1 i j / M i j)) / Fintype.card I - Real.log (x.2 j)),
   meanZero (fun j => (∑ i, Real.log (x.1 i j / M i j)) / Fintype.card I))

/-- The normalized log state of the actual BDRS run after `n` steps. -/
def runState (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) (n : ℕ) : LogState J :=
  readState M ((bdrsStep r c)^[n] (M, v))

/-! ## Mean-zero normalization -/

lemma card_pos' : (0 : ℝ) < Fintype.card J := by exact_mod_cast Fintype.card_pos

lemma meanZero_add_const (x : J → ℝ) (t : ℝ) :
    meanZero (fun j => x j + t) = meanZero x := by
  funext j
  have hn := (card_pos' (J := J)).ne'
  simp only [meanZero, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  field_simp
  ring

lemma meanZero_sum (x : J → ℝ) : ∑ j, meanZero x j = 0 := by
  have hn := (card_pos' (J := J)).ne'
  simp only [meanZero, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  field_simp
  ring

lemma meanZero_eq_add (x : J → ℝ) : meanZero x = fun j => x j + (-(∑ h, x h) / Fintype.card J) := by
  funext j; simp only [meanZero]; ring

lemma meanZero_meanZero (x : J → ℝ) : meanZero (meanZero x) = meanZero x := by
  conv_lhs => rw [meanZero_eq_add x]
  rw [meanZero_add_const]

lemma meanZero_of_sum {x : J → ℝ} (hx : ∑ j, x j = 0) : meanZero x = x := by
  funext j; simp [meanZero, hx]

lemma meanZero_zero : meanZero (fun _ : J => (0 : ℝ)) = fun _ => 0 := meanZero_of_sum (by simp)

lemma meanZero_sub (x y : J → ℝ) :
    meanZero (fun j => x j - y j) = fun j => meanZero x j - meanZero y j := by
  funext j
  simp only [meanZero, Finset.sum_sub_distrib]
  ring

lemma meanZero_smul (a : ℝ) (x : J → ℝ) :
    meanZero (fun j => a * x j) = fun j => a * meanZero x j := by
  funext j
  simp only [meanZero, ← Finset.mul_sum]
  ring

/-- `P₀` as a continuous linear map. -/
def meanZeroL : (J → ℝ) →L[ℝ] (J → ℝ) :=
  LinearMap.toContinuousLinearMap
    { toFun := meanZero
      map_add' := fun x y => by
        funext j; simp only [meanZero, Pi.add_apply, Finset.sum_add_distrib]; ring
      map_smul' := fun a x => by
        funext j; simp only [meanZero, Pi.smul_apply, smul_eq_mul, RingHom.id_apply,
          ← Finset.mul_sum]; ring }

@[simp] lemma meanZeroL_apply (x : J → ℝ) : meanZeroL x = meanZero x := rfl

/-! ## The log Sinkhorn map -/

section Positive
variable {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}

lemma rowDen_exp_pos (hM : ∀ i j, 0 < M i j) (y : J → ℝ) (i : I) :
    0 < rowDen M (fun h => Real.exp (y h)) i :=
  rowDen_pos hM (fun h => Real.exp_pos (y h)) i

lemma sinkhorn_pos' (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    {z : J → ℝ} (hz : ∀ j, 0 < z j) (j : J) : 0 < sinkhorn M r c z j :=
  div_pos (hc j) (colDen_pos hM hr hz j)

lemma logSinkhorn_add_const (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (y : J → ℝ) (t : ℝ) :
    logSinkhorn M r c (fun j => y j + t) = fun j => logSinkhorn M r c y j + t := by
  funext j
  have hz : ∀ h, 0 < Real.exp (y h) := fun h => Real.exp_pos _
  have he : (fun h => Real.exp (y h + t)) = fun h => Real.exp t * Real.exp (y h) := by
    funext h; rw [Real.exp_add, mul_comm]
  unfold logSinkhorn
  rw [he, sinkhorn_homogeneous (Real.exp_pos t).ne' (fun i => (rowDen_pos hM hz i).ne')
    (fun j => (colDen_pos hM hr hz j).ne'), Real.log_mul (Real.exp_pos t).ne'
    (sinkhorn_pos' hM hr hc hz j).ne', Real.log_exp]
  ring

lemma logSinkhorn_log (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    {z : J → ℝ} (hz : ∀ j, 0 < z j) :
    logSinkhorn M r c (fun j => Real.log (z j)) = fun j => Real.log (sinkhorn M r c z j) := by
  funext j
  unfold logSinkhorn
  congr 2
  funext h
  exact Real.exp_log (hz h)

/-- `Φ` depends only on the normalized parts of the two vectors. -/
lemma stateMap_meanZero (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (s : LogState J) :
    stateMap M r c (meanZero s.1, meanZero s.2) = stateMap M r c s := by
  unfold stateMap
  simp only
  rw [meanZero_meanZero]
  congr 1
  have he : (fun j => 2 * meanZero s.2 j - meanZero s.1 j) =
      fun j => (2 * s.2 j - s.1 j) +
        (2 * (-(∑ h, s.2 h) / Fintype.card J) - (-(∑ h, s.1 h) / Fintype.card J)) := by
    funext j; rw [meanZero_eq_add s.1, meanZero_eq_add s.2]; ring
  rw [he, logSinkhorn_add_const hM hr hc, meanZero_add_const]

lemma phase_add_const (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) {y : J → ℝ} (t : ℝ) :
    scaledOutput M r c (fun j => Real.exp (y j + t)) =
      scaledOutput M r c (fun j => Real.exp (y j)) := by
  have hz : ∀ h, 0 < Real.exp (y h) := fun h => Real.exp_pos _
  have he : (fun h => Real.exp (y h + t)) = fun h => Real.exp t * Real.exp (y h) := by
    funext h; rw [Real.exp_add, mul_comm]
  rw [he, output_homogeneous (Real.exp_pos t).ne' (fun i => (rowDen_pos hM hz i).ne')
    (fun j => (colDen_pos hM hr hz j).ne')]

/-! ## The actual run -/

/-- The cumulative column scalings of the run, as in `original_has_recurrence`. -/
def runQ (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) : ℕ → J → ℝ :=
  recurrence M r c (fun j => 1 / v j) (fun _ => 1)

variable {v : J → ℝ}

lemma runQ_pos (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) : ∀ n j, 0 < runQ M r c v n j :=
  recurrence_positive hM hr hc (fun j => div_pos one_pos (hv j)) (fun _ => one_pos)

lemma seed_runQ (hv : ∀ j, 0 < v j) : seed M (runQ M r c v) = (M, v) := by
  apply Prod.ext
  · funext i j; simp [seed, runQ]
  · funext j; simp [seed, runQ, (hv j).ne']

lemma runQ_rel (n : ℕ) (j : J) :
    sinkhorn M r c (extrap (runQ M r c v) n) j = runQ M r c v (n + 2) j :=
  recurrence_relation M r c _ _ n j

/-- The run state in terms of the cumulative scalings. -/
lemma runState_eq (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) (n : ℕ) :
    runState M r c v n = (meanZero (fun j => Real.log (runQ M r c v n j)),
      meanZero (fun j => Real.log (runQ M r c v (n + 1) j))) := by
  set Q := runQ M r c v
  have hQ := runQ_pos hM hr hc hv
  cases n with
  | zero =>
    have h0 : ∀ i j, Real.log (M i j / M i j) = 0 := fun i j => by
      rw [div_self (hM i j).ne', Real.log_one]
    simp only [runState, Function.iterate_zero, id, readState, h0, Finset.sum_const_zero,
      zero_div, zero_sub]
    have hq0 : (fun j => Real.log (Q 0 j)) = fun j => -Real.log (v j) := by
      funext j; simp [Q, runQ, Real.log_inv]
    have hq1 : (fun j => Real.log (Q (0 + 1) j)) = fun _ => 0 := by
      funext j; simp [Q, runQ]
    rw [hq0, hq1]
  | succ n =>
    have horbit := R3_orbit hM hr hQ (runQ_rel (M := M) (r := r) (c := c) (v := v)) n
    rw [seed_runQ hv] at horbit
    unfold runState
    rw [horbit]
    set z := extrap Q n
    have hz : ∀ j, 0 < z j := fun j => div_pos (sq_pos_of_pos (hQ (n + 1) j)) (hQ n j)
    -- `log (X/M) = log r_i - log (M z)_i + log Q (n+2) j`
    have hlog : ∀ i j, Real.log (scaledOutput M r c z i j / M i j) =
        (Real.log (r i) - Real.log (rowDen M z i)) + Real.log (Q (n + 2) j) := by
      intro i j
      have hD := rowDen_pos hM hz i
      have he : scaledOutput M r c z i j / M i j = r i / rowDen M z i * Q (n + 2) j := by
        unfold scaledOutput; rw [runQ_rel]; field_simp [(hM i j).ne', hD.ne'] <;> rfl
      rw [he, Real.log_mul (div_pos (hr i) hD).ne' (hQ (n + 2) j).ne',
        Real.log_div (hr i).ne' hD.ne']
    set A := (∑ i, (Real.log (r i) - Real.log (rowDen M z i))) / Fintype.card I
    have havg : ∀ j, (∑ i, Real.log (scaledOutput M r c z i j / M i j)) / Fintype.card I =
        Real.log (Q (n + 2) j) + A := by
      intro j
      have hn := (card_pos' (J := I)).ne'
      simp only [hlog, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, A]
      field_simp
      ring
    simp only [readState, havg]
    refine Prod.ext ?_ ?_
    · simp only
      have he : (fun j => Real.log (Q (n + 2) j) + A - Real.log (Q (n + 2) j / Q (n + 1) j)) =
          fun j => Real.log (Q (n + 1) j) + A := by
        funext j
        rw [Real.log_div (hQ (n + 2) j).ne' (hQ (n + 1) j).ne']; ring
      rw [he, meanZero_add_const]
    · simp only
      rw [meanZero_add_const]

/-- The run state evolves by the state map. -/
theorem runState_succ (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) (n : ℕ) :
    runState M r c v (n + 1) = stateMap M r c (runState M r c v n) := by
  set Q := runQ M r c v
  have hQ := runQ_pos hM hr hc hv
  rw [runState_eq hM hr hc hv, runState_eq hM hr hc hv]
  have hs := stateMap_meanZero hM hr hc
    ((fun j => Real.log (Q n j)), (fun j => Real.log (Q (n + 1) j)))
  simp only at hs
  rw [hs]
  unfold stateMap
  simp only
  congr 1
  have he : (fun j => 2 * Real.log (Q (n + 1) j) - Real.log (Q n j)) =
      fun j => Real.log (extrap Q n j) := by
    funext j
    simp only [extrap]
    rw [Real.log_div (pow_pos (hQ (n + 1) j) 2).ne' (hQ n j).ne', Real.log_pow]
    push_cast; ring
  have hz : ∀ j, 0 < extrap Q n j := fun j => div_pos (sq_pos_of_pos (hQ (n + 1) j)) (hQ n j)
  rw [he, logSinkhorn_log hM hr hc hz]
  congr 1
  funext j
  rw [runQ_rel]

theorem runState_iterate (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) (n k : ℕ) :
    runState M r c v (n + k) = (stateMap M r c)^[k] (runState M r c v n) := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [← add_assoc, runState_succ hM hr hc hv, ih, Function.iterate_succ_apply']

theorem runState_zero (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) :
    runState M r c v 0 = (meanZero (fun j => -Real.log (v j)), fun _ => 0) := by
  rw [runState_eq hM hr hc hv]
  have hq0 : (fun j => Real.log (runQ M r c v 0 j)) = fun j => -Real.log (v j) := by
    funext j; simp [runQ, Real.log_inv]
  have hq1 : (fun j => Real.log (runQ M r c v (0 + 1) j)) = fun _ => 0 := by
    funext j; simp [runQ]
  rw [hq0, hq1, meanZero_zero]

/-- The BDRS matrix after `n + 1` steps is the phase of the run state after `n` steps. -/
theorem matrix_eq_phase (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hv : ∀ j, 0 < v j) (n : ℕ) :
    ((bdrsStep r c)^[n + 1] (M, v)).1 = phase M r c (runState M r c v n) := by
  have hQ := runQ_pos hM hr hc hv
  have horbit := R3_orbit hM hr hQ (runQ_rel (M := M) (r := r) (c := c) (v := v)) n
  rw [seed_runQ hv] at horbit
  rw [horbit, runState_eq hM hr hc hv]
  unfold phase
  simp only
  have he : ∀ j, 2 * meanZero (fun j => Real.log (runQ M r c v (n + 1) j)) j -
      meanZero (fun j => Real.log (runQ M r c v n j)) j =
      Real.log (extrap (runQ M r c v) n j) +
        (2 * (-(∑ h, Real.log (runQ M r c v (n + 1) h)) / Fintype.card J) -
          (-(∑ h, Real.log (runQ M r c v n h)) / Fintype.card J)) := by
    intro j
    rw [meanZero_eq_add (fun j => Real.log (runQ M r c v n j)),
      meanZero_eq_add (fun j => Real.log (runQ M r c v (n + 1) j))]
    simp only [extrap]
    rw [Real.log_div (pow_pos (hQ (n + 1) j) 2).ne' (hQ n j).ne', Real.log_pow]
    push_cast; ring
  simp only [he]
  rw [phase_add_const (y := fun j => Real.log (extrap (runQ M r c v) n j)) hM hr]
  congr 1
  funext j
  exact (Real.exp_log (div_pos (sq_pos_of_pos (hQ (n + 1) j)) (hQ n j))).symm

end Positive

/-! ## Attracting counterexamples -/

/-- The `p` matrix phases at `Φ^[i] s`, `i < p`, are pairwise distinct. -/
def PhasesInjective (p : ℕ) (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (s : LogState J) : Prop :=
  Function.Injective (fun i : Fin p => phase M r c ((stateMap M r c)^[i] s))

/-- An attracting cycle of period `p` and contraction rate `q` for the data `(M, r, c, v)`, at
the state `s`:
* `s` is fixed by `Φ^[p]`;
* the derivative `D` of `Φ^[p]` at `s` satisfies `‖D^k‖ ≤ C q^k` for all `k` (so its spectral
  radius is at most `q`);
* the actual run approaches the cycle: `runState (k₀ + p j) → s` as `j → ∞`;
* the `p` matrix phases at `Φ^[i] s`, `i < p`, are not all equal. -/
structure IsAttractingCycle (p : ℕ) (q : ℝ) (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ)
    (s : LogState J) : Prop where
  periodic : (stateMap M r c)^[p] s = s
  rate : ∃ D : LogState J →L[ℝ] LogState J, HasFDerivAt ((stateMap M r c)^[p]) D s ∧
    ∃ C : ℝ, ∀ k : ℕ, ‖D ^ k‖ ≤ C * q ^ k
  run_tendsto : ∃ k₀ : ℕ, Tendsto (fun j : ℕ => runState M r c v (k₀ + p * j)) atTop (𝓝 s)
  phases_ne : ∃ a b : Fin p,
    phase M r c ((stateMap M r c)^[a] s) ≠ phase M r c ((stateMap M r c)^[b] s)

/-- Pairwise distinct phases are not all equal once `p ≥ 2`. -/
lemma PhasesInjective.exists_ne {p : ℕ} {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {s : LogState J} (h : PhasesInjective p M r c s) (hp : 2 ≤ p) :
    ∃ a b : Fin p,
      phase M r c ((stateMap M r c)^[a] s) ≠ phase M r c ((stateMap M r c)^[b] s) :=
  ⟨⟨0, by omega⟩, ⟨1, by omega⟩, fun he => by simpa using h he⟩

/-- Positive data with probability marginals and an attracting cycle of period `p ≥ 2` and
contraction rate `q ∈ (0, 1)`. -/
def IsAttractingCounterexample (p : ℕ) (q : ℝ) (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) :
    Prop :=
  (∀ i j, 0 < M i j) ∧ (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧ (∀ j, 0 < v j) ∧
  (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧ 2 ≤ p ∧ 0 < q ∧ q < 1 ∧
  ∃ s : LogState J, IsAttractingCycle p q M r c v s

/-- An attracting counterexample whose `p` phases are pairwise distinct. -/
def IsDistinctAttractingCounterexample (p : ℕ) (q : ℝ) (M : I → J → ℝ) (r : I → ℝ)
    (c v : J → ℝ) : Prop :=
  (∀ i j, 0 < M i j) ∧ (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧ (∀ j, 0 < v j) ∧
  (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧ 2 ≤ p ∧ 0 < q ∧ q < 1 ∧
  ∃ s : LogState J, IsAttractingCycle p q M r c v s ∧ PhasesInjective p M r c s

lemma IsDistinctAttractingCounterexample.toAttracting {p : ℕ} {q : ℝ} {M : I → J → ℝ}
    {r : I → ℝ} {c v : J → ℝ} (h : IsDistinctAttractingCounterexample p q M r c v) :
    IsAttractingCounterexample p q M r c v := by
  obtain ⟨hM, hr, hc, hv, hrs, hcs, hp, hq0, hq1, s, hcyc, -⟩ := h
  exact ⟨hM, hr, hc, hv, hrs, hcs, hp, hq0, hq1, s, hcyc⟩

#print axioms runState_succ
#print axioms matrix_eq_phase
#print axioms IsDistinctAttractingCounterexample.toAttracting

end
end BDRS.Attracting
