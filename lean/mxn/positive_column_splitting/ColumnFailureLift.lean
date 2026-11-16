import PositiveColumnSplit
import PositiveRowSplit

namespace BDRS.PositiveColumnSplit
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J] [Nonempty L] [DecidableEq J]

/-- Every conclusion refers to the original matrix sequence and a valid positive start. -/
def IsOriginalSixCounterexample (M : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) : Prop :=
  (∀ i j, 0<M i j) ∧ (∀ i, 0<r i) ∧ (∀ j, 0<c j) ∧ (∀ j, 0<v j) ∧
  (∑ i, r i=1) ∧ (∑ j, c j=1) ∧
  (∀ n, ((bdrsStep r c)^[n+7] (M,v)).1=((bdrsStep r c)^[n+1] (M,v)).1) ∧
  Function.Injective (fun k : Fin 6 => ((bdrsStep r c)^[k.val+1] (M,v)).1) ∧
  (∀ d, 0<d →
    (∀ n, ((bdrsStep r c)^[n+d+1] (M,v)).1=((bdrsStep r c)^[n+1] (M,v)).1) → 6≤d) ∧
  ¬ ∃ X : I → J → ℝ, Tendsto (fun n => ((bdrsStep r c)^[n] (M,v)).1) atTop (𝓝 X)

/-- Positive copies preserve six distinct phases, least tail period and nonconvergence. -/
theorem column_split_failure {g : L → J} {β : L → ℝ}
    (hβ : ∀ a, 0<β a) (hsum : ∀ j, fiberMass g β j=1)
    {M : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (h : IsOriginalSixCounterexample M r c v) :
    IsOriginalSixCounterexample (matrixLift g β M) r (marginalLift g β c) (vectorLift g v) := by
  rcases h with ⟨hM,hr,hc,hv,hrs,hcs,hperiod,hinj,hleast,hbad⟩
  refine ⟨matrixLift_pos hβ hM, hr, marginalLift_pos hβ hc,
    (fun a => hv (g a)), hrs, (marginal_sum hsum c).trans hcs, ?_, ?_, ?_, ?_⟩
  · intro n
    exact (original_phase_equal_iff hβ hsum r c (M,v) (n+7) (n+1)).mpr (hperiod n)
  · intro a b hab
    exact hinj ((original_phase_equal_iff hβ hsum r c (M,v) (a.val+1) (b.val+1)).mp hab)
  · intro d hd hper
    exact hleast d hd (fun n => (original_phase_equal_iff hβ hsum r c (M,v) (n+d+1) (n+1)).mp (hper n))
  · intro hconverges
    exact hbad ((original_convergence_iff hβ hsum r c (M,v)).mp hconverges)

def copyWeight (g : L → J) (a : L) : ℝ :=
  BDRS.PositiveRowSplit.splitMass g (fun _ : J => 1) a

lemma copyWeight_pos {g : L → J} (hg : Function.Surjective g) : ∀ a, 0<copyWeight g a :=
  BDRS.PositiveRowSplit.splitMass_pos hg (fun _ => by norm_num)

lemma copyWeight_fiber {g : L → J} (hg : Function.Surjective g) (j : J) :
    fiberMass g (copyWeight g) j=1 := by
  exact congrFun (BDRS.PositiveRowSplit.groupMass_splitMass hg (fun _ : J => (1:ℝ))) j

/-- Copy each original column at least once; extra columns copy column zero. -/
def projection {b n : ℕ} (hb : 0<b) (a : Fin n) : Fin b :=
  if ha : a.val<b then ⟨a.val,ha⟩ else ⟨0,hb⟩

lemma projection_surjective {b n : ℕ} (hb : 0<b) (hn : b≤n) :
    Function.Surjective (@projection b n hb) := by
  intro j
  refine ⟨⟨j.val,by omega⟩, ?_⟩
  simp [projection, j.isLt]

#print axioms column_split_failure
#print axioms copyWeight_fiber
end
end BDRS.PositiveColumnSplit
