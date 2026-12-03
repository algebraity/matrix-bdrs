import ColumnFailureLift

namespace BDRS.CounterexampleLifts
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section

section Predicates
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Positive data with probability marginals whose original matrix sequence does not converge. -/
def IsCounterexample (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) : Prop :=
  (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<c j) ∧ (∀ j, 0<v j) ∧
  (∑ i, r i=1) ∧ (∑ j, c j=1) ∧
  ¬ ∃ X : I → J → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 X)

/-- A counterexample whose matrix sequence has least tail period `p` from iteration one,
with `p` distinct phases. -/
def IsPeriodicCounterexample (p : ℕ) (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) : Prop :=
  IsCounterexample M r c v ∧
  (∀ n, ((bdrsStep r c)^[n+p+1] (M,v)).1=((bdrsStep r c)^[n+1] (M,v)).1) ∧
  Function.Injective (fun k : Fin p => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
  (∀ d, 0<d →
    (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1=((bdrsStep r c)^[n+1] (M,v)).1) → p≤d)

end Predicates

section Columns
open BDRS.PositiveColumnSplit
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J] [Nonempty L] [DecidableEq J]

/-- Splitting columns into positive proportional copies preserves nonconvergence. -/
theorem column_split_counterexample {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (h : IsCounterexample M r c v) :
    IsCounterexample (matrixLift g β M) r (marginalLift g β c) (vectorLift g v) := by
  rcases h with ⟨hM,hr,hc,hv,hrs,hcs,hbad⟩
  refine ⟨matrixLift_pos hβ hM, hr, marginalLift_pos hβ hc,
    (fun a => hv (g a)), hrs, (marginal_sum hsum c).trans hcs, ?_⟩
  intro hconverges
  exact hbad ((original_convergence_iff hβ hsum r c (M,v)).mp hconverges)

/-- Splitting columns into positive proportional copies preserves the least tail period,
the distinct phases and nonconvergence, for every period. -/
theorem column_split_periodic_counterexample {p : ℕ} {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (h : IsPeriodicCounterexample p M r c v) :
    IsPeriodicCounterexample p (matrixLift g β M) r (marginalLift g β c) (vectorLift g v) := by
  rcases h with ⟨hbase,hperiod,hinj,hleast⟩
  refine ⟨column_split_counterexample hβ hsum hbase, ?_, ?_, ?_⟩
  · intro n
    exact (original_phase_equal_iff hβ hsum r c (M,v) (n+p+1) (n+1)).mpr (hperiod n)
  · intro a b hab
    exact hinj ((original_phase_equal_iff hβ hsum r c (M,v) (a.val+1) (b.val+1)).mp hab)
  · intro d hd hper
    exact hleast d hd
      (fun n => (original_phase_equal_iff hβ hsum r c (M,v) (n+d+1) (n+1)).mp (hper n))

end Columns

section Rows
open BDRS.GroupedRows BDRS.PositiveRowSplit
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

/-- Splitting rows into positive proportional copies preserves nonconvergence. -/
theorem row_split_counterexample {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ}
    (h : IsCounterexample N R c v) :
    IsCounterexample (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v := by
  rcases h with ⟨hN,hR,hc,hv,hrs,hcs,hbad⟩
  exact ⟨fun i j => by simpa [groupedMatrix] using hN (g i) j, splitMass_pos hg hR, hc, hv,
    (splitMass_sum hg R).trans hrs, hcs, split_original_not_convergent hN hg hR hc hv hbad⟩

/-- Splitting rows into positive proportional copies preserves the least tail period,
the distinct phases and nonconvergence, for every period. -/
theorem row_split_periodic_counterexample {p : ℕ} {g : I → L} (hg : Function.Surjective g)
    {N : L → J → ℝ} {R : L → ℝ} {c v : J → ℝ}
    (h : IsPeriodicCounterexample p N R c v) :
    IsPeriodicCounterexample p (groupedMatrix N g (fun _ => 1)) (splitMass g R) c v := by
  rcases h with ⟨hbase,hperiod,hinj,hleast⟩
  have hN := hbase.1
  have hR := hbase.2.1
  have hc := hbase.2.2.1
  have hv := hbase.2.2.2.1
  have hone : ∀ i : I, (0:ℝ)<(fun _ => (1:ℝ)) i := fun _ => by norm_num
  have htail : ∀ n m : ℕ,
      ((bdrsStep (splitMass g R) c)^[n+1] (groupedMatrix N g (fun _ => 1),v)).1=
        ((bdrsStep (splitMass g R) c)^[m+1] (groupedMatrix N g (fun _ => 1),v)).1 ↔
      ((bdrsStep R c)^[n+1] (N,v)).1=((bdrsStep R c)^[m+1] (N,v)).1 := by
    intro n m
    have hh := GroupedRows.original_tail_equal_iff hN hone hg (splitMass_pos hg hR) hc hv n m
    rwa [groupMass_splitMass hg] at hh
  refine ⟨row_split_counterexample hg hbase, ?_, ?_, ?_⟩
  · intro n
    exact (htail (n+p) n).mpr (hperiod n)
  · intro a b hab
    exact hinj ((htail a.val b.val).mp hab)
  · intro d hd hper
    exact hleast d hd (fun n => (htail (n+d) n).mp (hper n))

end Rows

section Shapes
open BDRS.PositiveColumnSplit BDRS.GroupedRows BDRS.PositiveRowSplit

/-- A counterexample of shape `m×n` gives one of every shape `m'×n'` with `m≤m'` and `n≤n'`. -/
theorem counterexample_lift {m n m' n' : ℕ} [NeZero m] [NeZero n] (hm : m≤m') (hn : n≤n')
    (h : ∃ M : Fin m → Fin n → ℝ, ∃ r : Fin m → ℝ, ∃ c v : Fin n → ℝ,
      IsCounterexample M r c v) :
    ∃ M : Fin m' → Fin n' → ℝ, ∃ r : Fin m' → ℝ, ∃ c v : Fin n' → ℝ,
      IsCounterexample M r c v := by
  have : NeZero m' := ⟨by have := NeZero.pos m; omega⟩
  have : NeZero n' := ⟨by have := NeZero.pos n; omega⟩
  obtain ⟨M,r,c,v,hbase⟩ := h
  let f : Fin m' → Fin m := projection (NeZero.pos m)
  have hf : Function.Surjective f := projection_surjective (NeZero.pos m) hm
  let g : Fin n' → Fin n := projection (NeZero.pos n)
  have hg : Function.Surjective g := projection_surjective (NeZero.pos n) hn
  exact ⟨matrixLift g (copyWeight g) (groupedMatrix M f (fun _ => 1)), splitMass f r,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_counterexample (copyWeight_pos hg) (copyWeight_fiber hg)
      (row_split_counterexample hf hbase)⟩

/-- A periodic counterexample of shape `m×n` gives one with the same least period and
the same number of distinct phases at every shape `m'×n'` with `m≤m'` and `n≤n'`. -/
theorem periodic_counterexample_lift {p m n m' n' : ℕ} [NeZero m] [NeZero n]
    (hm : m≤m') (hn : n≤n')
    (h : ∃ M : Fin m → Fin n → ℝ, ∃ r : Fin m → ℝ, ∃ c v : Fin n → ℝ,
      IsPeriodicCounterexample p M r c v) :
    ∃ M : Fin m' → Fin n' → ℝ, ∃ r : Fin m' → ℝ, ∃ c v : Fin n' → ℝ,
      IsPeriodicCounterexample p M r c v := by
  have : NeZero m' := ⟨by have := NeZero.pos m; omega⟩
  have : NeZero n' := ⟨by have := NeZero.pos n; omega⟩
  obtain ⟨M,r,c,v,hbase⟩ := h
  let f : Fin m' → Fin m := projection (NeZero.pos m)
  have hf : Function.Surjective f := projection_surjective (NeZero.pos m) hm
  let g : Fin n' → Fin n := projection (NeZero.pos n)
  have hg : Function.Surjective g := projection_surjective (NeZero.pos n) hn
  exact ⟨matrixLift g (copyWeight g) (groupedMatrix M f (fun _ => 1)), splitMass f r,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_periodic_counterexample (copyWeight_pos hg) (copyWeight_fiber hg)
      (row_split_periodic_counterexample hf hbase)⟩

end Shapes

#print axioms column_split_periodic_counterexample
#print axioms row_split_periodic_counterexample
#print axioms counterexample_lift
#print axioms periodic_counterexample_lift
end
end BDRS.CounterexampleLifts
