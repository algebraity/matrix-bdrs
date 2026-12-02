import WeightedComplementParameters
import PositiveColumnSplit
import AnchoredLogDynamics
import Mathlib.Data.Fintype.Card

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood BDRS.MarginalOverlap
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 500000

section FiniteFibers
variable {I J : Type*} [Fintype I] [Fintype J]
  [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J]

/-- Sum the prescribed weights along the fibers, retaining the same parameter. -/
def mergeWeights (g : I → J) (c : I → ℝ) : J → ℝ :=
  BDRS.PositiveColumnSplit.fiberMass g c

omit [DecidableEq I] in
lemma sum_mergeWeights (g : I → J) (c : I → ℝ) :
    (∑ j, mergeWeights g c j) = ∑ i, c i := by
  simpa only [one_mul, mergeWeights] using
    BDRS.PositiveColumnSplit.sum_fibers g c (fun _ => 1)

omit [Nonempty I] [Nonempty J] [DecidableEq I] [Fintype J] in
lemma weight_le_mergeWeights (g : I → J) {c : I → ℝ}
    (hc : ∀ i, 0 ≤ c i) (i : I) : c i ≤ mergeWeights g c (g i) := by
  unfold mergeWeights BDRS.PositiveColumnSplit.fiberMass
  have hnonneg : ∀ k ∈ (Finset.univ : Finset I),
      0 ≤ if g k = g i then c k else 0 := by
    intro k _
    split_ifs <;> simp_all
  simpa using Finset.single_le_sum hnonneg (Finset.mem_univ i)

omit [Nonempty I] [Nonempty J] [DecidableEq I] [Fintype J] in
lemma mergeWeights_pos {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} (hc : ∀ i, 0 < c i) (j : J) : 0 < mergeWeights g c j := by
  obtain ⟨i, rfl⟩ := hg j
  exact (hc i).trans_le (weight_le_mergeWeights g (fun k => (hc k).le) i)

omit [Nonempty I] [Nonempty J] [DecidableEq I] [Fintype J] in
lemma parameter_lt_mergeWeights {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    (j : J) : a < mergeWeights g c j := by
  obtain ⟨i, rfl⟩ := hg j
  exact (ha i).trans_le (weight_le_mergeWeights g (fun k => (hc k).le) i)

omit [DecidableEq I] in
lemma mean_merge_lift (g : I → J) (c : I → ℝ) (x : J → ℝ) :
    mean c (fun i => x (g i)) = mean (mergeWeights g c) x := by
  simpa only [mean, mergeWeights, mul_comm] using
    (BDRS.PositiveColumnSplit.sum_fibers g c x).symm

omit [DecidableEq I] in
lemma den_merge_lift (g : I → J) (c : I → ℝ) (a : ℝ) (x : J → ℝ) (i : I) :
    den c a (fun k => x (g k)) i = den (mergeWeights g c) a x (g i) := by
  simp only [den, mean_merge_lift]

omit [DecidableEq I] in
lemma recip_merge_lift (g : I → J) (c : I → ℝ) (a : ℝ) (x : J → ℝ) :
    recip c a (fun i => x (g i)) = recip (mergeWeights g c) a x := by
  simp only [recip, den_merge_lift]
  exact mean_merge_lift g c (fun j => 1 / den (mergeWeights g c) a x j)

/-- Exact response identity for every positive grouped direction. No original
auxiliary is assumed to lie on the equal-coordinate axis. -/
theorem ordinary_merge_lift {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    {x : J → ℝ} (hx : ∀ j, 0 < x j) :
    ordinary c a (fun i => x (g i)) = fun i => ordinary (mergeWeights g c) a x (g i) := by
  funext i
  rw [ordinary_formula hc ha (fun k => hx (g k)),
    ordinary_formula (mergeWeights_pos hg hc) (parameter_lt_mergeWeights hg hc ha) hx,
    recip_merge_lift, den_merge_lift]

/-- The common original mass C is identical on the two models. -/
theorem sinkhorn_merge_lift {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a C : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    (hC : 0 < C) {x : J → ℝ} (hx : ∀ j, 0 < x j) :
    sinkhorn (minusKernel c a) (fun i => C*c i) (fun i => C*c i)
        (fun i => x (g i)) =
      fun i => sinkhorn (minusKernel (mergeWeights g c) a)
        (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j) x (g i) := by
  funext i
  rw [response_formula hc ha hC (fun k => hx (g k)),
    response_formula (mergeWeights_pos hg hc) (parameter_lt_mergeWeights hg hc ha) hC hx,
    recip_merge_lift, den_merge_lift]

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
def mergeLogLift (g : I → J) (j0 : I) (x : anchorSpace (g j0)) : anchorSpace j0 :=
  ⟨fun i => (x : J → ℝ) (g i), x.property⟩

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
def mergePairLift (g : I → J) (j0 : I)
    (p : anchorSpace (g j0) × anchorSpace (g j0)) : anchorSpace j0 × anchorSpace j0 :=
  (mergeLogLift g j0 p.1, mergeLogLift g j0 p.2)

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
lemma mergeLogLift_zero (g : I → J) (j0 : I) : mergeLogLift g j0 0 = 0 := by
  apply Subtype.ext
  rfl

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
lemma mergePairLift_zero (g : I → J) (j0 : I) : mergePairLift g j0 0 = 0 := by
  apply Prod.ext <;> exact mergeLogLift_zero g j0

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
lemma continuous_mergeLogLift (g : I → J) (j0 : I) : Continuous (mergeLogLift g j0) := by
  unfold mergeLogLift
  have h : Continuous (fun x : anchorSpace (g j0) => fun i : I => (x : J → ℝ) (g i)) :=
    continuous_pi fun i => (continuous_apply (g i)).comp
      (continuous_subtype_val : Continuous (fun x : anchorSpace (g j0) => (x : J → ℝ)))
  exact h.subtype_mk _

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
lemma continuous_mergePairLift (g : I → J) (j0 : I) : Continuous (mergePairLift g j0) := by
  exact ((continuous_mergeLogLift g j0).comp continuous_fst).prodMk
    ((continuous_mergeLogLift g j0).comp continuous_snd)

omit [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq I] [DecidableEq J] in
lemma mergeLogLift_inertia (g : I → J) (j0 : I)
    (x y : anchorSpace (g j0)) :
    mergeLogLift g j0 ((2 : ℝ) • x-y) =
      (2 : ℝ) • mergeLogLift g j0 x-mergeLogLift g j0 y := by
  apply Subtype.ext
  rfl

theorem merge_logColumnMap {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a C : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    (hC : 0 < C) (j0 : I) (x : anchorSpace (g j0)) :
    mergeLogLift g j0
      (logColumnMap (minusKernel (mergeWeights g c) a)
        (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j) (g j0) x) =
      logColumnMap (minusKernel c a) (fun i => C*c i) (fun i => C*c i) j0
        (mergeLogLift g j0 x) := by
  have hbar := mergeWeights_pos hg hc
  have habar := parameter_lt_mergeWeights hg hc ha
  have ht : ∀ i, 0 < C*c i := fun i => mul_pos hC (hc i)
  have hbt : ∀ j, 0 < C*mergeWeights g c j := fun j => mul_pos hC (hbar j)
  have hs (i : I) :
      sinkhorn (minusKernel c a) (fun k => C*c k) (fun k => C*c k)
        (fun k => Real.exp ((mergeLogLift g j0 x : I → ℝ) k)) i =
      sinkhorn (minusKernel (mergeWeights g c) a)
        (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j)
        (fun j => Real.exp ((x : J → ℝ) j)) (g i) :=
    congrFun (sinkhorn_merge_lift hg hc ha hC (fun _ => Real.exp_pos _)) i
  apply Subtype.ext
  funext i
  change normalizedLogMap (minusKernel (mergeWeights g c) a)
      (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j) (g j0) x (g i) =
    normalizedLogMap (minusKernel c a) (fun k => C*c k) (fun k => C*c k) j0
      (mergeLogLift g j0 x) i
  simp only [normalizedLogMap,
    logMap_eq_log_sinkhorn (minusKernel_pos hbar habar) hbt hbt,
    logMap_eq_log_sinkhorn (minusKernel_pos hc ha) ht ht]
  rw [hs i, hs j0]

/-- Positive-direction semiconjugacy of the actual inertial maps, at the
arbitrary original anchor and identical common target total. -/
theorem merge_logPairMap_semiconj {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a C : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    (hC : 0 < C) (j0 : I) :
    Function.Semiconj (mergePairLift g j0)
      (logPairMap (minusKernel (mergeWeights g c) a)
        (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j) (g j0))
      (logPairMap (minusKernel c a) (fun i => C*c i) (fun i => C*c i) j0) := by
  intro p
  apply Prod.ext
  · change mergeLogLift g j0
        (logColumnMap (minusKernel (mergeWeights g c) a)
          (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j)
          (g j0) ((2 : ℝ) • p.1-p.2)) =
      logColumnMap (minusKernel c a) (fun i => C*c i) (fun i => C*c i) j0
        ((2 : ℝ) • mergeLogLift g j0 p.1-mergeLogLift g j0 p.2)
    rw [← mergeLogLift_inertia, merge_logColumnMap hg hc ha hC j0]
  · rfl

theorem merge_logPairMap_iterate {g : I → J} (hg : Function.Surjective g)
    {c : I → ℝ} {a C : ℝ} (hc : ∀ i, 0 < c i) (ha : ∀ i, a < c i)
    (hC : 0 < C) (j0 : I) (n : ℕ) (p : anchorSpace (g j0) × anchorSpace (g j0)) :
    mergePairLift g j0
        ((logPairMap (minusKernel (mergeWeights g c) a)
          (fun j => C*mergeWeights g c j) (fun j => C*mergeWeights g c j) (g j0))^[n] p) =
      (logPairMap (minusKernel c a) (fun i => C*c i) (fun i => C*c i) j0)^[n]
        (mergePairLift g j0 p) :=
  (merge_logPairMap_semiconj hg hc ha hC j0).iterate_right n p
end FiniteFibers

section ProperMerge
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

omit [Fintype I] [Nonempty I] in
def mergeProjection (i j : I) (hij : i ≠ j) (k : I) : {k : I // k ≠ j} :=
  if h : k = j then ⟨i, hij⟩ else ⟨k, h⟩

omit [Fintype I] [Nonempty I] in
lemma mergeProjection_retained (i j : I) (hij : i ≠ j) (k : {k : I // k ≠ j}) :
    mergeProjection i j hij k.val = k := by
  simp [mergeProjection, k.property]

omit [Fintype I] [Nonempty I] in
theorem mergeProjection_surjective (i j : I) (hij : i ≠ j) :
    Function.Surjective (mergeProjection i j hij) := by
  intro k
  exact ⟨k.val, mergeProjection_retained i j hij k⟩

omit [Fintype I] [Nonempty I] [DecidableEq I] in
theorem proper_merge_nonempty (i j : I) (hij : i ≠ j) : Nonempty {k : I // k ≠ j} :=
  ⟨⟨i, hij⟩⟩

omit [Nonempty I] in
theorem proper_merge_card_lt (j : I) : Fintype.card {k : I // k ≠ j} < Fintype.card I := by
  apply Fintype.card_lt_of_injective_not_surjective (fun k : {k : I // k ≠ j} => k.val)
    Subtype.val_injective
  intro h
  obtain ⟨k, hk⟩ := h j
  exact k.property hk

omit [Fintype I] [Nonempty I] in
/-- Every synchronized real pair has an exact lower-dimensional preimage.
If the removed coordinate is the anchor, its retained partner is zero
because of the stated axis equality, not an extra initial-state premise. -/
theorem merge_axis_preimage (i j : I) (hij : i ≠ j) (j0 : I)
    (p : anchorSpace j0 × anchorSpace j0)
    (hcur : (p.1 : I → ℝ) i = (p.1 : I → ℝ) j)
    (hprev : (p.2 : I → ℝ) i = (p.2 : I → ℝ) j) :
    ∃ q : anchorSpace (mergeProjection i j hij j0) ×
        anchorSpace (mergeProjection i j hij j0),
      mergePairLift (mergeProjection i j hij) j0 q = p := by
  let g := mergeProjection i j hij
  have hanchor (x : anchorSpace j0) (hx : (x : I → ℝ) i = (x : I → ℝ) j) :
      (x : I → ℝ) (g j0).val = 0 := by
    have hx0 : (x : I → ℝ) j0 = 0 := x.property
    by_cases h : j0 = j
    · subst j0
      simpa [g, mergeProjection] using hx.trans hx0
    · simpa [g, mergeProjection, h] using hx0
  let qcur : anchorSpace (g j0) := ⟨fun k => (p.1 : I → ℝ) k.val, hanchor p.1 hcur⟩
  let qprev : anchorSpace (g j0) := ⟨fun k => (p.2 : I → ℝ) k.val, hanchor p.2 hprev⟩
  refine ⟨(qcur, qprev), ?_⟩
  apply Prod.ext
  · apply Subtype.ext
    funext k
    change (p.1 : I → ℝ) (g k).val = (p.1 : I → ℝ) k
    by_cases h : k = j
    · subst k
      simpa [g, mergeProjection] using hcur
    · simp [g, mergeProjection, h]
  · apply Subtype.ext
    funext k
    change (p.2 : I → ℝ) (g k).val = (p.2 : I → ℝ) k
    by_cases h : k = j
    · subst k
      simpa [g, mergeProjection] using hprev
    · simp [g, mergeProjection, h]
end ProperMerge

#print axioms ordinary_merge_lift
#print axioms sinkhorn_merge_lift
#print axioms merge_logColumnMap
#print axioms merge_logPairMap_semiconj
#print axioms merge_logPairMap_iterate
#print axioms proper_merge_card_lt
#print axioms merge_axis_preimage
end
end BDRS.WeightedDiagonalComplement
