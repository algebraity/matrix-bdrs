import AttractingPersistence
import CounterexampleLifts

/-!
# Row and column splits preserve cross-ratio bounds and attracting cycles

* Lemma 4.5 (cross-ratios): splitting rows or columns into positive proportional copies keeps
  every cross-ratio bound, and every cross-ratio of the original matrix is a cross-ratio of the
  split (`*_crossRatio_*`).
* Lemma 4.6 (attraction): row splits and column splits preserve `IsAttractingCounterexample`
  with the same period and the same contraction rate (`row_split_attracting`,
  `column_split_attracting`). For a row split the state map is unchanged. For a column split
  `S(z)` is constant on each fiber of the column map, so the new state map sends every state
  into the image of the old state space after two steps; the abstract lemma `semiconj_rate`
  turns this into the same exponential bound `‖D'^k‖ ≤ C' q^k`.
-/

namespace BDRS.Attracting
open BDRS.Cycle BDRS.ProjectiveReduction Filter Set
open scoped BigOperators Topology
noncomputable section

/-! ## Cross-ratios -/

section CrossRatio
variable {I J : Type*}

/-- Every cross-ratio `K i j K l h / (K i h K l j)` is at most `R`. -/
def CrossRatioLE (K : I → J → ℝ) (R : ℝ) : Prop := ∀ i l j h, K i j * K l h ≤ R * (K i h * K l j)

/-- Every cross-ratio is less than `R`. -/
def CrossRatioLT (K : I → J → ℝ) (R : ℝ) : Prop := ∀ i l j h, K i j * K l h < R * (K i h * K l j)

/-- Some cross-ratio exceeds `R`. -/
def HasCrossRatioAbove (K : I → J → ℝ) (R : ℝ) : Prop :=
  ∃ i l j h, R * (K i h * K l j) < K i j * K l h

/-- The cross-ratio of rows `i, l` and columns `j, h`. -/
def crossRatio (K : I → J → ℝ) (i l : I) (j h : J) : ℝ := K i j * K l h / (K i h * K l j)

variable {L : Type*}

section Rows
open BDRS.GroupedRows

lemma row_split_crossRatio (N : L → J → ℝ) (g : I → L) (i l : I) (j h : J) :
    crossRatio (groupedMatrix N g (fun _ => 1)) i l j h = crossRatio N (g i) (g l) j h := by
  simp [crossRatio, groupedMatrix]

lemma row_split_crossRatioLE {N : L → J → ℝ} {R : ℝ} (hN : CrossRatioLE N R) (g : I → L) :
    CrossRatioLE (groupedMatrix N g (fun _ => 1)) R := fun i l j h => by
  simpa [groupedMatrix] using hN (g i) (g l) j h

lemma row_split_crossRatioLT {N : L → J → ℝ} {R : ℝ} (hN : CrossRatioLT N R) (g : I → L) :
    CrossRatioLT (groupedMatrix N g (fun _ => 1)) R := fun i l j h => by
  simpa [groupedMatrix] using hN (g i) (g l) j h

/-- Every cross-ratio of `N` is a cross-ratio of the row split. -/
lemma row_split_crossRatio_surj {g : I → L} (hg : Function.Surjective g) (N : L → J → ℝ)
    (a b : L) (j h : J) : ∃ i l, crossRatio (groupedMatrix N g (fun _ => 1)) i l j h =
      crossRatio N a b j h := by
  obtain ⟨i, rfl⟩ := hg a
  obtain ⟨l, rfl⟩ := hg b
  exact ⟨i, l, row_split_crossRatio N g i l j h⟩

lemma row_split_above {g : I → L} (hg : Function.Surjective g) {N : L → J → ℝ} {R : ℝ}
    (hN : HasCrossRatioAbove N R) : HasCrossRatioAbove (groupedMatrix N g (fun _ => 1)) R := by
  obtain ⟨a, b, j, h, hab⟩ := hN
  obtain ⟨i, rfl⟩ := hg a
  obtain ⟨l, rfl⟩ := hg b
  exact ⟨i, l, j, h, by simpa [groupedMatrix] using hab⟩

end Rows

section Columns
open BDRS.PositiveColumnSplit

lemma column_split_crossRatio {g : L → J} {β : L → ℝ} (hβ : ∀ a, 0 < β a) (X : I → J → ℝ)
    (i l : I) (a b : L) :
    crossRatio (matrixLift g β X) i l a b = crossRatio X i l (g a) (g b) := by
  have ha := (hβ a).ne'
  have hb := (hβ b).ne'
  unfold crossRatio matrixLift
  rw [show β a * X i (g a) * (β b * X l (g b)) = (β a * β b) * (X i (g a) * X l (g b)) by ring,
    show β b * X i (g b) * (β a * X l (g a)) = (β a * β b) * (X i (g b) * X l (g a)) by ring,
    mul_div_mul_left _ _ (mul_ne_zero ha hb)]

lemma column_split_crossRatioLE {g : L → J} {β : L → ℝ} (hβ : ∀ a, 0 < β a) {X : I → J → ℝ}
    {R : ℝ} (hX : CrossRatioLE X R) : CrossRatioLE (matrixLift g β X) R := fun i l a b => by
  have h := mul_le_mul_of_nonneg_left (hX i l (g a) (g b)) (mul_pos (hβ a) (hβ b)).le
  unfold matrixLift
  nlinarith

lemma column_split_crossRatioLT {g : L → J} {β : L → ℝ} (hβ : ∀ a, 0 < β a) {X : I → J → ℝ}
    {R : ℝ} (hX : CrossRatioLT X R) : CrossRatioLT (matrixLift g β X) R := fun i l a b => by
  have h := mul_lt_mul_of_pos_left (hX i l (g a) (g b)) (mul_pos (hβ a) (hβ b))
  unfold matrixLift
  nlinarith

/-- Every cross-ratio of `X` is a cross-ratio of the column split. -/
lemma column_split_crossRatio_surj {g : L → J} (hg : Function.Surjective g) {β : L → ℝ}
    (hβ : ∀ a, 0 < β a) (X : I → J → ℝ) (i l : I) (j h : J) :
    ∃ a b, crossRatio (matrixLift g β X) i l a b = crossRatio X i l j h := by
  obtain ⟨a, rfl⟩ := hg j
  obtain ⟨b, rfl⟩ := hg h
  exact ⟨a, b, column_split_crossRatio hβ X i l a b⟩

lemma column_split_above {g : L → J} (hg : Function.Surjective g) {β : L → ℝ}
    (hβ : ∀ a, 0 < β a) {X : I → J → ℝ} {R : ℝ} (hX : HasCrossRatioAbove X R) :
    HasCrossRatioAbove (matrixLift g β X) R := by
  obtain ⟨i, l, j, h, hij⟩ := hX
  obtain ⟨a, rfl⟩ := hg j
  obtain ⟨b, rfl⟩ := hg h
  refine ⟨i, l, a, b, ?_⟩
  have h2 := mul_lt_mul_of_pos_left hij (mul_pos (hβ a) (hβ b))
  unfold matrixLift
  nlinarith

end Columns
end CrossRatio

/-! ## The abstract rate lemma -/

lemma differentiable_iterate {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {G : X → X}
    (hG : Differentiable ℝ G) : ∀ n : ℕ, Differentiable ℝ (G^[n])
  | 0 => differentiable_id
  | n + 1 => by rw [Function.iterate_succ]; exact (differentiable_iterate hG n).comp hG

/-- If `G' ∘ E = E ∘ G`, `G' ∘ G' = E ∘ H` and `H ∘ E = G ∘ G`, then an exponential bound
`‖D^k‖ ≤ C q^k` for the derivative `D` of `G^[p]` at a point `s` (with `p ≥ 2`) gives the
same kind of bound for the derivative of `G'^[p]` at `E s`. -/
theorem semiconj_rate {X X' : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup X'] [NormedSpace ℝ X'] {G : X → X} {G' : X' → X'} {E : X →L[ℝ] X'}
    {H : X' → X} {p : ℕ} (hp : 2 ≤ p) (hcomm : ∀ x, G' (E x) = E (G x))
    (hfac : ∀ y, G' (G' y) = E (H y)) (hHE : ∀ x, H (E x) = G (G x))
    (hG : Differentiable ℝ G) (hH : Differentiable ℝ H) {s : X} {D : X →L[ℝ] X}
    (hD : HasFDerivAt (G^[p]) D s) {q C : ℝ} (hq : 0 < q) (hC : ∀ k : ℕ, ‖D ^ k‖ ≤ C * q ^ k) :
    ∃ D' : X' →L[ℝ] X', HasFDerivAt (G'^[p]) D' (E s) ∧ ∃ C' : ℝ, ∀ k : ℕ, ‖D' ^ k‖ ≤ C' * q ^ k := by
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
  have hDeq : D = Y.comp (Xd.comp E) := by
    have h1 : HasFDerivAt (G^[m] ∘ H ∘ E) (Y.comp (Xd.comp E)) s :=
      hY.comp s (hX.comp s E.hasFDerivAt)
    rw [← hfun] at h1
    exact hD.unique h1
  refine ⟨E.comp (Y.comp Xd), ?_, ?_⟩
  · rw [hfun']
    exact E.hasFDerivAt.comp (E s) (hY.comp (E s) hX)
  · have hpow : ∀ k : ℕ, (E.comp (Y.comp Xd)) ^ (k + 1) = E.comp ((D ^ k).comp (Y.comp Xd)) := by
      intro k
      induction k with
      | zero => ext x; simp
      | succ k ih =>
        rw [pow_succ, ih, pow_succ D k]
        ext x
        simp only [ContinuousLinearMap.mul_apply, ContinuousLinearMap.comp_apply, hDeq]
    have hC0 : 0 ≤ C := by
      have h0 := hC 0
      simp only [pow_zero, mul_one] at h0
      exact (norm_nonneg _).trans h0
    refine ⟨max 1 (‖E‖ * C * ‖Y.comp Xd‖ / q), fun k => ?_⟩
    cases k with
    | zero =>
      simp only [pow_zero, mul_one]
      exact (ContinuousLinearMap.norm_id_le).trans (le_max_left _ _)
    | succ k =>
      rw [hpow k]
      calc ‖E.comp ((D ^ k).comp (Y.comp Xd))‖
          ≤ ‖E‖ * (‖D ^ k‖ * ‖Y.comp Xd‖) :=
            (ContinuousLinearMap.opNorm_comp_le _ _).trans
              (mul_le_mul_of_nonneg_left (ContinuousLinearMap.opNorm_comp_le _ _) (norm_nonneg _))
        _ ≤ ‖E‖ * (C * q ^ k * ‖Y.comp Xd‖) := by gcongr; exact hC k
        _ = (‖E‖ * C * ‖Y.comp Xd‖ / q) * q ^ (k + 1) := by field_simp; ring
        _ ≤ max 1 (‖E‖ * C * ‖Y.comp Xd‖ / q) * q ^ (k + 1) :=
            mul_le_mul_of_nonneg_right (le_max_right _ _) (by positivity)

/-! ## Row splits (Lemma 4.6, first case) -/

section RowSplit
open BDRS.GroupedRows BDRS.PositiveRowSplit
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

lemma row_split_stateMap {g : I → L} (hg : Function.Surjective g) {N : L → J → ℝ} {R : L → ℝ}
    {c : J → ℝ} (hN : ∀ l j, 0 < N l j) :
    stateMap (groupedMatrix N g (fun _ => 1)) (splitMass g R) c = stateMap N R c := by
  have hl : logSinkhorn (groupedMatrix N g (fun _ => 1)) (splitMass g R) c = logSinkhorn N R c := by
    funext y j
    unfold logSinkhorn
    rw [sinkhorn_grouped hN (fun _ => one_pos) (fun h => Real.exp_pos (y h)), groupMass_splitMass hg]
  funext s
  simp only [stateMap, hl]

lemma row_split_phase {g : I → L} (hg : Function.Surjective g) {N : L → J → ℝ} {R : L → ℝ}
    {c : J → ℝ} (hN : ∀ l j, 0 < N l j) (hR : ∀ l, 0 < R l) (s : LogState J) :
    phase (groupedMatrix N g (fun _ => 1)) (splitMass g R) c s =
      lift g (splitMass g R) (phase N R c s) := by
  unfold phase
  rw [output_grouped hN (fun _ => one_pos) hg (splitMass_pos hg hR) (fun j => Real.exp_pos _),
    groupMass_splitMass hg]

/-- Equal phases of the row-split data come from equal phases of the original data. -/
lemma row_split_phase_eq {g : I → L} (hg : Function.Surjective g) {N : L → J → ℝ} {R : L → ℝ}
    {c : J → ℝ} (hN : ∀ l j, 0 < N l j) (hR : ∀ l, 0 < R l) {x y : LogState J}
    (h : phase (groupedMatrix N g (fun _ => 1)) (splitMass g R) c x =
      phase (groupedMatrix N g (fun _ => 1)) (splitMass g R) c y) :
    phase N R c x = phase N R c y := by
  rw [row_split_phase hg hN hR, row_split_phase hg hN hR] at h
  have := congrArg (push g) h
  simpa only [push_lift hg (splitMass_pos hg hR)] using this

/-- **Lemma 4.6, row case, at the cycle.** The same cycle point is an attracting cycle of the
row-split data. -/
theorem row_split_cycle {p : ℕ} {q : ℝ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ} (hN : ∀ l j, 0 < N l j) (hR : ∀ l, 0 < R l)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) {s : LogState J}
    (hcyc : IsAttractingCycle p q N R c v s) :
    IsAttractingCycle p q (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v s := by
  have hM' : ∀ i j, 0 < groupedMatrix N g (fun _ => 1) i j :=
    groupedMatrix_pos hN (fun _ => one_pos)
  have hr' := splitMass_pos hg hR
  have hmap := row_split_stateMap hg hN (R := R) (c := c)
  have hrun : ∀ n, runState (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v n =
      runState N R c v n := by
    intro n
    have h1 := runState_iterate hM' hr' hc hv 0 n
    have h2 := runState_iterate hN hR hc hv 0 n
    rw [zero_add] at h1 h2
    rw [h1, h2, runState_zero hM' hr' hc hv, runState_zero hN hR hc hv, hmap]
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hmap]; exact hcyc.periodic
  · rw [hmap]; exact hcyc.rate
  · simp only [hrun]; exact hcyc.run_tendsto
  · obtain ⟨a, b, hab⟩ := hcyc.phases_ne
    refine ⟨a, b, fun he => hab ?_⟩
    rw [hmap] at he
    exact row_split_phase_eq hg hN hR he

lemma row_split_phasesInjective {p : ℕ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c : J → ℝ} (hN : ∀ l j, 0 < N l j) (hR : ∀ l, 0 < R l)
    {s : LogState J} (h : PhasesInjective p N R c s) :
    PhasesInjective p (groupedMatrix N g (fun _ => 1)) (splitMass g R) c s := by
  intro a b hab
  simp only [row_split_stateMap hg hN (R := R) (c := c)] at hab
  exact h (row_split_phase_eq hg hN hR hab)

/-- **Lemma 4.6, row case.** Splitting rows into positive proportional copies preserves an
attracting counterexample, with the same period, the same cycle point and the same rate. -/
theorem row_split_attracting {p : ℕ} {q : ℝ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ} (h : IsAttractingCounterexample p q N R c v) :
    IsAttractingCounterexample p q (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v := by
  obtain ⟨hN, hR, hc, hv, hRs, hcs, hp, hq0, hq1, s, hcyc⟩ := h
  exact ⟨groupedMatrix_pos hN (fun _ => one_pos), splitMass_pos hg hR, hc, hv,
    (splitMass_sum hg R).trans hRs, hcs, hp, hq0, hq1, s, row_split_cycle hg hN hR hc hv hcyc⟩

/-- Row splits preserve an attracting counterexample with pairwise distinct phases. -/
theorem row_split_distinct_attracting {p : ℕ} {q : ℝ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ}
    (h : IsDistinctAttractingCounterexample p q N R c v) :
    IsDistinctAttractingCounterexample p q (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v := by
  obtain ⟨hN, hR, hc, hv, hRs, hcs, hp, hq0, hq1, s, hcyc, hinj⟩ := h
  exact ⟨groupedMatrix_pos hN (fun _ => one_pos), splitMass_pos hg hR, hc, hv,
    (splitMass_sum hg R).trans hRs, hcs, hp, hq0, hq1, s, row_split_cycle hg hN hR hc hv hcyc,
    row_split_phasesInjective hg hN hR hinj⟩

end RowSplit

/-! ## Column splits (Lemma 4.6, second case) -/

section ColumnSplit
open BDRS.PositiveColumnSplit
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J] [Nonempty L] [DecidableEq J]
variable {g : L → J} {β : L → ℝ}

lemma sinkhorn_lift (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    (M : I → J → ℝ) (r : I → ℝ) (c z : J → ℝ) (a : L) :
    sinkhorn (matrixLift g β M) r (marginalLift g β c) (vectorLift g z) a = sinkhorn M r c z (g a) := by
  unfold sinkhorn colDen marginalLift
  simp only [rowDen_lift hsum]
  have he : ∑ i, matrixLift g β M i a * (r i / rowDen M z i) =
      β a * ∑ i, M i (g a) * (r i / rowDen M z i) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; unfold matrixLift; ring
  rw [he, mul_div_mul_left _ _ (hβ a).ne']

/-- The lifted Sinkhorn output is constant on each fiber of `g`. -/
lemma sinkhorn_fiber (hβ : ∀ a, 0 < β a) (M : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (z' : L → ℝ)
    {a b : L} (hab : g a = g b) :
    sinkhorn (matrixLift g β M) r (marginalLift g β c) z' a =
      sinkhorn (matrixLift g β M) r (marginalLift g β c) z' b := by
  have key : ∀ a, sinkhorn (matrixLift g β M) r (marginalLift g β c) z' a =
      c (g a) / ∑ i, M i (g a) * (r i / rowDen (matrixLift g β M) z' i) := by
    intro a
    unfold sinkhorn colDen marginalLift
    have he : ∑ i, matrixLift g β M i a * (r i / rowDen (matrixLift g β M) z' i) =
        β a * ∑ i, M i (g a) * (r i / rowDen (matrixLift g β M) z' i) := by
      rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; unfold matrixLift; ring
    rw [he, mul_div_mul_left _ _ (hβ a).ne']
  rw [key a, key b, hab]

lemma output_lift (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    (M : I → J → ℝ) (r : I → ℝ) (c z : J → ℝ) :
    scaledOutput (matrixLift g β M) r (marginalLift g β c) (vectorLift g z) =
      matrixLift g β (scaledOutput M r c z) := by
  funext i a
  unfold scaledOutput
  rw [sinkhorn_lift hβ hsum, rowDen_lift hsum]
  unfold matrixLift
  ring

lemma ex_add {K : Type*} [Fintype K] [Nonempty K] (x : K → ℝ) : ∃ t : ℝ, meanZero x = fun a => x a + t :=
  ⟨_, meanZero_eq_add x⟩

/-- `P₀ ∘ ι` on one vector. -/
def liftMean (g : L → J) : (J → ℝ) →L[ℝ] (L → ℝ) :=
  meanZeroL.comp (ContinuousLinearMap.pi fun a => ContinuousLinearMap.proj (g a))

/-- The map `E = (P₀ ι) × (P₀ ι)` from old states to new states. -/
def liftState (g : L → J) : LogState J →L[ℝ] LogState L := (liftMean g).prodMap (liftMean g)

lemma liftState_apply (s : LogState J) :
    liftState g s = (meanZero (fun a => s.1 (g a)), meanZero (fun a => s.2 (g a))) := rfl

lemma meanZero_lift_meanZero (x : J → ℝ) :
    meanZero (fun a => meanZero x (g a)) = meanZero (fun a => x (g a)) := by
  obtain ⟨t, ht⟩ := ex_add x
  rw [ht]
  exact meanZero_add_const (fun a => x (g a)) t

section Data
variable {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}

lemma logSinkhorn_lift_shift (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (y : J → ℝ) (t : ℝ) :
    logSinkhorn (matrixLift g β M) r (marginalLift g β c) (fun a => y (g a) + t) =
      fun a => logSinkhorn M r c y (g a) + t := by
  rw [logSinkhorn_add_const (matrixLift_pos hβ hM) hr (marginalLift_pos hβ hc)]
  funext a
  congr 1
  unfold logSinkhorn
  exact congrArg Real.log (sinkhorn_lift hβ hsum M r c (fun j => Real.exp (y j)) a)

lemma logSinkhorn_fiber (hβ : ∀ a, 0 < β a) (y : L → ℝ) {a b : L} (hab : g a = g b) :
    logSinkhorn (matrixLift g β M) r (marginalLift g β c) y a =
      logSinkhorn (matrixLift g β M) r (marginalLift g β c) y b := by
  unfold logSinkhorn
  rw [sinkhorn_fiber hβ M r c _ hab]

/-- `Φ' ∘ E = E ∘ Φ`. -/
lemma column_split_comm (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (s : LogState J) :
    stateMap (matrixLift g β M) r (marginalLift g β c) (liftState g s) =
      liftState g (stateMap M r c s) := by
  obtain ⟨t1, h1⟩ := ex_add (fun a => s.1 (g a))
  obtain ⟨t2, h2⟩ := ex_add (fun a => s.2 (g a))
  rw [liftState_apply, liftState_apply]
  unfold stateMap
  simp only
  refine Prod.ext ?_ ?_
  · simp only [meanZero_meanZero, meanZero_lift_meanZero]
  · simp only [meanZero_lift_meanZero]
    rw [h1, h2]
    have harg : (fun a => 2 * (s.2 (g a) + t2) - (s.1 (g a) + t1)) =
        fun a => (2 * s.2 (g a) - s.1 (g a)) + (2 * t2 - t1) := by
      funext a; ring
    rw [harg, logSinkhorn_lift_shift hβ hsum hM hr hc (fun j => 2 * s.2 j - s.1 j) (2 * t2 - t1),
      meanZero_add_const]

variable (g) in
/-- The second-step factorization map `H`. -/
def liftH (σ : J → L) (M : I → J → ℝ) (β : L → ℝ) (r : I → ℝ) (c : J → ℝ) (s : LogState L) :
    LogState J :=
  let N' := logSinkhorn (matrixLift g β M) r (marginalLift g β c)
  let y1 : L → ℝ := fun a => 2 * s.2 a - s.1 a
  let y2 : L → ℝ := fun a => 2 * meanZero (N' y1) a - meanZero s.2 a
  (meanZero (fun j => N' y1 (σ j)), meanZero (fun j => N' y2 (σ j)))

lemma column_split_fac (hβ : ∀ a, 0 < β a) {σ : J → L} (hσ : ∀ j, g (σ j) = j)
    (s : LogState L) :
    stateMap (matrixLift g β M) r (marginalLift g β c)
        (stateMap (matrixLift g β M) r (marginalLift g β c) s) =
      liftState g (liftH g σ M β r c s) := by
  rw [liftState_apply]
  unfold liftH stateMap
  simp only [meanZero_lift_meanZero, meanZero_meanZero]
  have hf : ∀ y : L → ℝ, (fun a => logSinkhorn (matrixLift g β M) r (marginalLift g β c) y (σ (g a))) =
      logSinkhorn (matrixLift g β M) r (marginalLift g β c) y := by
    intro y; funext a; exact logSinkhorn_fiber hβ y (hσ (g a))
  rw [hf, hf]

lemma column_split_HE (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    {σ : J → L} (hσ : ∀ j, g (σ j) = j) (s : LogState J) :
    liftH g σ M β r c (liftState g s) = stateMap M r c (stateMap M r c s) := by
  set Ny := logSinkhorn M r c (fun j => 2 * s.2 j - s.1 j) with hNy
  obtain ⟨t1, h1⟩ := ex_add (fun a => s.1 (g a))
  obtain ⟨t2, h2⟩ := ex_add (fun a => s.2 (g a))
  obtain ⟨t3, h3⟩ := ex_add (fun a => Ny (g a))
  obtain ⟨t4, h4⟩ := ex_add Ny
  obtain ⟨t5, h5⟩ := ex_add s.2
  have hy1 : (fun a => 2 * (liftState g s).2 a - (liftState g s).1 a) =
      fun a => (2 * s.2 (g a) - s.1 (g a)) + (2 * t2 - t1) := by
    rw [liftState_apply]; simp only; rw [h1, h2]; funext a; ring
  have hN1 : logSinkhorn (matrixLift g β M) r (marginalLift g β c)
      (fun a => 2 * (liftState g s).2 a - (liftState g s).1 a) = fun a => Ny (g a) + (2 * t2 - t1) := by
    rw [hy1, logSinkhorn_lift_shift hβ hsum hM hr hc (fun j => 2 * s.2 j - s.1 j) (2 * t2 - t1)]
  have hmz1 : meanZero (logSinkhorn (matrixLift g β M) r (marginalLift g β c)
      (fun a => 2 * (liftState g s).2 a - (liftState g s).1 a)) = fun a => Ny (g a) + t3 := by
    rw [hN1, meanZero_add_const, h3]
  have hmz2 : meanZero (liftState g s).2 = fun a => s.2 (g a) + t2 := by
    rw [liftState_apply]; simp only; rw [meanZero_meanZero, h2]
  have hy2 : (fun a => 2 * meanZero (logSinkhorn (matrixLift g β M) r (marginalLift g β c)
      (fun a => 2 * (liftState g s).2 a - (liftState g s).1 a)) a - meanZero (liftState g s).2 a) =
      fun a => (2 * meanZero Ny (g a) - meanZero s.2 (g a)) +
        (2 * t3 - t2 - 2 * t4 + t5) := by
    rw [hmz1, hmz2, h4, h5]; funext a; ring
  unfold liftH stateMap
  simp only
  refine Prod.ext ?_ ?_
  · simp only
    rw [hN1, meanZero_meanZero]
    have he : (fun j => Ny (g (σ j)) + (2 * t2 - t1)) = fun j => Ny j + (2 * t2 - t1) := by
      funext j; rw [hσ]
    rw [he, meanZero_add_const]
  · simp only
    rw [hy2, logSinkhorn_lift_shift hβ hsum hM hr hc (fun j => 2 * meanZero Ny j - meanZero s.2 j)
      (2 * t3 - t2 - 2 * t4 + t5)]
    have he : (fun j => logSinkhorn M r c (fun j => 2 * meanZero Ny j - meanZero s.2 j) (g (σ j)) +
        (2 * t3 - t2 - 2 * t4 + t5)) = fun j => logSinkhorn M r c
          (fun j => 2 * meanZero Ny j - meanZero s.2 j) j + (2 * t3 - t2 - 2 * t4 + t5) := by
      funext j; rw [hσ]
    rw [he, meanZero_add_const]

lemma liftH_differentiable (hβ : ∀ a, 0 < β a) (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (σ : J → L) : Differentiable ℝ (liftH g σ M β r c) := by
  have hN := logSinkhorn_differentiable (matrixLift_pos (g := g) hβ hM) hr (marginalLift_pos (g := g) hβ hc)
  set N' := logSinkhorn (matrixLift g β M) r (marginalLift g β c)
  let P : (L → ℝ) →L[ℝ] (J → ℝ) := ContinuousLinearMap.pi fun j => ContinuousLinearMap.proj (σ j)
  have hy1 : Differentiable ℝ (fun s : LogState L => fun a => 2 * s.2 a - s.1 a) := by fun_prop
  have h1 : Differentiable ℝ (fun s : LogState L => N' (fun a => 2 * s.2 a - s.1 a)) := hN.comp hy1
  have hm1 : Differentiable ℝ (fun s : LogState L => meanZero (N' (fun a => 2 * s.2 a - s.1 a))) :=
    (meanZeroL (J := L)).differentiable.comp h1
  have hm2 : Differentiable ℝ (fun s : LogState L => meanZero s.2) :=
    (meanZeroL (J := L)).differentiable.comp differentiable_snd
  have hy2 : Differentiable ℝ (fun s : LogState L =>
      fun a => 2 * meanZero (N' (fun a => 2 * s.2 a - s.1 a)) a - meanZero s.2 a) := by
    have := (hm1.const_smul (2 : ℝ)).sub hm2
    convert this using 1
  have h2 := hN.comp hy2
  exact (((meanZeroL (J := J)).differentiable.comp (P.differentiable.comp h1))).prodMk
    ((meanZeroL (J := J)).differentiable.comp (P.differentiable.comp h2))

end Data

lemma column_split_phase (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i)
    (s : LogState J) :
    phase (matrixLift g β M) r (marginalLift g β c) (liftState g s) =
      matrixLift g β (phase M r c s) := by
  obtain ⟨t1, h1⟩ := ex_add (fun a => s.1 (g a))
  obtain ⟨t2, h2⟩ := ex_add (fun a => s.2 (g a))
  unfold phase
  rw [liftState_apply]
  simp only
  rw [h1, h2]
  have harg : (fun a => Real.exp (2 * (s.2 (g a) + t2) - (s.1 (g a) + t1))) =
      fun a => Real.exp ((fun a => 2 * s.2 (g a) - s.1 (g a)) a + (2 * t2 - t1)) := by
    funext a; congr 1; ring
  rw [harg, phase_add_const (matrixLift_pos hβ hM) hr]
  exact output_lift hβ hsum M r c (fun j => Real.exp (2 * s.2 j - s.1 j))

/-- **Lemma 4.6, column case, at the cycle.** The image `E s` of the cycle point is an
attracting cycle of the column-split data, with the same period and rate. -/
theorem column_split_cycle {p : ℕ} {q : ℝ} (hg : Function.Surjective g)
    (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) (hp : 2 ≤ p) (hq0 : 0 < q) {s : LogState J}
    (hcyc : IsAttractingCycle p q M r c v s) :
    IsAttractingCycle p q (matrixLift g β M) r (marginalLift g β c) (vectorLift g v)
      (liftState g s) := by
  have hM' := matrixLift_pos (g := g) hβ hM
  have hc' := marginalLift_pos (g := g) hβ hc
  have hv' : ∀ a, 0 < vectorLift g v a := fun a => hv (g a)
  let σ := Function.surjInv hg
  have hσ : ∀ j, g (σ j) = j := Function.surjInv_eq hg
  have hcomm := column_split_comm hβ hsum hM hr hc
  have hsemi : ∀ n x, (stateMap (matrixLift g β M) r (marginalLift g β c))^[n] (liftState g x) =
      liftState g ((stateMap M r c)^[n] x) := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [Function.iterate_succ_apply, hcomm, ih, Function.iterate_succ_apply]
  have hrun : ∀ n, runState (matrixLift g β M) r (marginalLift g β c) (vectorLift g v) n =
      liftState g (runState M r c v n) := by
    intro n
    have h1 := runState_iterate hM' hr hc' hv' 0 n
    have h2 := runState_iterate hM hr hc hv 0 n
    rw [zero_add] at h1 h2
    rw [h1, h2, runState_zero hM' hr hc' hv', runState_zero hM hr hc hv, ← hsemi]
    congr 1
    rw [liftState_apply]
    simp only [meanZero_lift_meanZero, meanZero_zero]
    rfl
  refine ⟨?_, ?_, ?_, ?_⟩
  · rw [hsemi, hcyc.periodic]
  · obtain ⟨D, hD, C, hC⟩ := hcyc.rate
    have hG : Differentiable ℝ (stateMap M r c) :=
      dataMap_differentiable (θ := (M, r, c, v)) ⟨hM, hr, hc, hv⟩
    exact semiconj_rate hp hcomm (column_split_fac hβ hσ) (column_split_HE hβ hsum hM hr hc hσ)
      hG (liftH_differentiable hβ hM hr hc σ) hD hq0 hC
  · obtain ⟨k₀, hk₀⟩ := hcyc.run_tendsto
    refine ⟨k₀, ?_⟩
    simp only [hrun]
    exact ((liftState g).continuous.tendsto s).comp hk₀
  · obtain ⟨a, b, hab⟩ := hcyc.phases_ne
    refine ⟨a, b, fun he => hab ?_⟩
    simp only [hsemi, column_split_phase hβ hsum hM hr] at he
    exact matrixLift_injective hsum he

lemma column_split_phasesInjective {p : ℕ} (hβ : ∀ a, 0 < β a)
    (hsum : ∀ j, fiberMass g β j = 1) {M : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) {s : LogState J}
    (h : PhasesInjective p M r c s) :
    PhasesInjective p (matrixLift g β M) r (marginalLift g β c) (liftState g s) := by
  have hcomm := column_split_comm hβ hsum hM hr hc
  have hsemi : ∀ n x, (stateMap (matrixLift g β M) r (marginalLift g β c))^[n] (liftState g x) =
      liftState g ((stateMap M r c)^[n] x) := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih => intro x; rw [Function.iterate_succ_apply, hcomm, ih, Function.iterate_succ_apply]
  intro a b hab
  simp only [hsemi, column_split_phase hβ hsum hM hr] at hab
  exact h (matrixLift_injective hsum hab)

/-- **Lemma 4.6, column case.** Splitting columns into positive proportional copies preserves an
attracting counterexample with the same period and the same rate; the new cycle point is the
image `E s` of the old one. -/
theorem column_split_attracting {p : ℕ} {q : ℝ} (hg : Function.Surjective g)
    (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (h : IsAttractingCounterexample p q M r c v) :
    IsAttractingCounterexample p q (matrixLift g β M) r (marginalLift g β c) (vectorLift g v) := by
  obtain ⟨hM, hr, hc, hv, hrs, hcs, hp, hq0, hq1, s, hcyc⟩ := h
  exact ⟨matrixLift_pos hβ hM, hr, marginalLift_pos hβ hc, fun a => hv (g a), hrs,
    (marginal_sum hsum c).trans hcs, hp, hq0, hq1, liftState g s,
    column_split_cycle hg hβ hsum hM hr hc hv hp hq0 hcyc⟩

/-- Column splits preserve an attracting counterexample with pairwise distinct phases. -/
theorem column_split_distinct_attracting {p : ℕ} {q : ℝ} (hg : Function.Surjective g)
    (hβ : ∀ a, 0 < β a) (hsum : ∀ j, fiberMass g β j = 1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (h : IsDistinctAttractingCounterexample p q M r c v) :
    IsDistinctAttractingCounterexample p q (matrixLift g β M) r (marginalLift g β c)
      (vectorLift g v) := by
  obtain ⟨hM, hr, hc, hv, hrs, hcs, hp, hq0, hq1, s, hcyc, hinj⟩ := h
  exact ⟨matrixLift_pos hβ hM, hr, marginalLift_pos hβ hc, fun a => hv (g a), hrs,
    (marginal_sum hsum c).trans hcs, hp, hq0, hq1, liftState g s,
    column_split_cycle hg hβ hsum hM hr hc hv hp hq0 hcyc,
    column_split_phasesInjective hβ hsum hM hr hc hinj⟩

end ColumnSplit

/-! ## Every larger shape -/

section Shapes
open BDRS.PositiveColumnSplit BDRS.GroupedRows BDRS.PositiveRowSplit

/-- An attracting counterexample of shape `m × n` with cross-ratios below `R` and some
cross-ratio above `R'` gives one of every shape `m' × n'` with `m ≤ m'`, `n ≤ n'`, with the same
period, rate and cross-ratio bounds. -/
theorem attracting_counterexample_lift {p : ℕ} {q R R' : ℝ} {m n m' n' : ℕ} [NeZero m] [NeZero n]
    (hm : m ≤ m') (hn : n ≤ n') {M : Fin m → Fin n → ℝ} {r : Fin m → ℝ} {c v : Fin n → ℝ}
    (h : IsAttractingCounterexample p q M r c v) (hup : CrossRatioLT M R)
    (hlow : HasCrossRatioAbove M R') :
    ∃ M' : Fin m' → Fin n' → ℝ, ∃ r' : Fin m' → ℝ, ∃ c' v' : Fin n' → ℝ,
      IsAttractingCounterexample p q M' r' c' v' ∧ CrossRatioLT M' R ∧ HasCrossRatioAbove M' R' := by
  have : NeZero m' := ⟨by have := NeZero.pos m; omega⟩
  have : NeZero n' := ⟨by have := NeZero.pos n; omega⟩
  let f : Fin m' → Fin m := projection (NeZero.pos m)
  have hf : Function.Surjective f := projection_surjective (NeZero.pos m) hm
  let g : Fin n' → Fin n := projection (NeZero.pos n)
  have hg : Function.Surjective g := projection_surjective (NeZero.pos n) hn
  refine ⟨matrixLift g (copyWeight g) (groupedMatrix M f (fun _ => 1)), splitMass f r,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_attracting hg (copyWeight_pos hg) (copyWeight_fiber hg)
      (row_split_attracting hf h),
    column_split_crossRatioLT (copyWeight_pos hg) (row_split_crossRatioLT hup f),
    column_split_above hg (copyWeight_pos hg) (row_split_above hf hlow)⟩

/-- The same lift for attracting counterexamples with pairwise distinct phases. -/
theorem distinct_attracting_counterexample_lift {p : ℕ} {q R R' : ℝ} {m n m' n' : ℕ}
    [NeZero m] [NeZero n] (hm : m ≤ m') (hn : n ≤ n') {M : Fin m → Fin n → ℝ} {r : Fin m → ℝ}
    {c v : Fin n → ℝ} (h : IsDistinctAttractingCounterexample p q M r c v)
    (hup : CrossRatioLT M R) (hlow : HasCrossRatioAbove M R') :
    ∃ M' : Fin m' → Fin n' → ℝ, ∃ r' : Fin m' → ℝ, ∃ c' v' : Fin n' → ℝ,
      IsDistinctAttractingCounterexample p q M' r' c' v' ∧ CrossRatioLT M' R ∧
        HasCrossRatioAbove M' R' := by
  have : NeZero m' := ⟨by have := NeZero.pos m; omega⟩
  have : NeZero n' := ⟨by have := NeZero.pos n; omega⟩
  let f : Fin m' → Fin m := projection (NeZero.pos m)
  have hf : Function.Surjective f := projection_surjective (NeZero.pos m) hm
  let g : Fin n' → Fin n := projection (NeZero.pos n)
  have hg : Function.Surjective g := projection_surjective (NeZero.pos n) hn
  refine ⟨matrixLift g (copyWeight g) (groupedMatrix M f (fun _ => 1)), splitMass f r,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_distinct_attracting hg (copyWeight_pos hg) (copyWeight_fiber hg)
      (row_split_distinct_attracting hf h),
    column_split_crossRatioLT (copyWeight_pos hg) (row_split_crossRatioLT hup f),
    column_split_above hg (copyWeight_pos hg) (row_split_above hf hlow)⟩

/-- An attracting counterexample of shape `m × n` gives one of every shape `m' × n'` with
`m ≤ m'`, `n ≤ n'`, with the same period and rate (no cross-ratio bookkeeping). -/
theorem attracting_counterexample_lift' {p : ℕ} {q : ℝ} {m n m' n' : ℕ} [NeZero m] [NeZero n]
    (hm : m ≤ m') (hn : n ≤ n') {M : Fin m → Fin n → ℝ} {r : Fin m → ℝ} {c v : Fin n → ℝ}
    (h : IsAttractingCounterexample p q M r c v) :
    ∃ M' : Fin m' → Fin n' → ℝ, ∃ r' : Fin m' → ℝ, ∃ c' v' : Fin n' → ℝ,
      IsAttractingCounterexample p q M' r' c' v' := by
  have : NeZero m' := ⟨by have := NeZero.pos m; omega⟩
  have : NeZero n' := ⟨by have := NeZero.pos n; omega⟩
  let f : Fin m' → Fin m := projection (NeZero.pos m)
  have hf : Function.Surjective f := projection_surjective (NeZero.pos m) hm
  let g : Fin n' → Fin n := projection (NeZero.pos n)
  have hg : Function.Surjective g := projection_surjective (NeZero.pos n) hn
  exact ⟨matrixLift g (copyWeight g) (groupedMatrix M f (fun _ => 1)), splitMass f r,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_attracting hg (copyWeight_pos hg) (copyWeight_fiber hg)
      (row_split_attracting hf h)⟩

end Shapes

#print axioms row_split_crossRatioLE
#print axioms column_split_crossRatioLE
#print axioms row_split_crossRatio_surj
#print axioms column_split_crossRatio_surj
#print axioms semiconj_rate
#print axioms row_split_attracting
#print axioms column_split_attracting
#print axioms attracting_counterexample_lift
#print axioms distinct_attracting_counterexample_lift
#print axioms attracting_counterexample_lift'

end
end BDRS.Attracting
