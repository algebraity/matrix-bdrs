import PositiveRowSplit
import Base24Phases

namespace BDRS.RowLift24
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.GroupedRows BDRS.PositiveRowSplit Filter
open scoped BigOperators Topology
noncomputable section
abbrev Cols := Fin 6

/-- Retain the first24 rows and send every additional copy to the original first row. -/
def rowMap (m : ℕ) (i : Fin m) : Fin 24 := if h : i.val<24 then ⟨i.val,h⟩ else 0
def input (m : ℕ) (i : Fin m) (j : Cols) : ℝ := Witness24.M (rowMap m i) j
def rowMass (m : ℕ) (i : Fin m) : ℝ := splitMass (rowMap m) Witness24.r i
def tail (m : ℕ) (n : ℕ) : Fin m → Cols → ℝ :=
  ((bdrsStep (rowMass m) Witness24.c)^[n+1] (input m,Witness24.initialV)).1

lemma rowMap_surjective {m : ℕ} (hm : 24≤m) : Function.Surjective (rowMap m) := by
  intro l
  refine ⟨⟨l.val,lt_of_lt_of_le l.isLt hm⟩,?_⟩
  simp [rowMap,l.isLt]

lemma input_grouped (m : ℕ) : input m=groupedMatrix Witness24.M (rowMap m) (fun _ => 1) := by
  funext i j
  simp [input,groupedMatrix]

lemma grouped_rowMass {m : ℕ} (hm : 24≤m) : groupMass (rowMap m) (rowMass m)=Witness24.r := by
  letI : NeZero m := ⟨by omega⟩
  exact groupMass_splitMass (rowMap_surjective hm) _

theorem tail_lift {m : ℕ} (hm : 24≤m) (n : ℕ) :
    tail m n=lift (rowMap m) (rowMass m) (Witness24.A n) := by
  letI : NeZero m := ⟨by omega⟩
  have hM : ∀ i j, 0<Witness24.M i j := Witness24.positive_matrix_counterexample.1
  have hrow : ∀ i, 0<rowMass m i := splitMass_pos (rowMap_surjective hm) Witness24.r_pos
  have hv : ∀ j, 0<Witness24.initialV j := fun j => div_pos (Witness24.Q_pos 1 j) (Witness24.Q_pos 0 j)
  have h := original_matrix_lift hM (fun _ => by norm_num : ∀ _ : Fin m, (0:ℝ)<1)
    (rowMap_surjective hm) hrow Witness24.c_pos hv n
  rw [grouped_rowMass hm,←input_grouped,Witness24.actual_orbit] at h
  exact h

theorem tail_push {m : ℕ} (hm : 24≤m) (n : ℕ) : push (rowMap m) (tail m n)=Witness24.A n := by
  letI : NeZero m := ⟨by omega⟩
  rw [tail_lift hm]
  exact push_lift (r:=rowMass m) (rowMap_surjective hm)
    (splitMass_pos (rowMap_surjective hm) Witness24.r_pos) _

theorem tail_period_six {m : ℕ} (hm : 24≤m) (n : ℕ) : tail m (n+6)=tail m n := by
  rw [tail_lift hm,tail_lift hm,Witness24.A_period]

theorem six_tail_phases_injective {m : ℕ} (hm : 24≤m) : Function.Injective (fun n : Fin 6 => tail m n.val) := by
  intro n k h
  have hh := congrArg (push (rowMap m)) h
  simp only [tail_push hm] at hh
  exact Witness24.six_phases_injective hh

/-- The complete actual-input and probability-marginal certificate, including six distinct phases. -/
def CertifiedLift (m : ℕ) : Prop :=
    (∀ i j, 0 < input m i j) ∧ (∀ i, 0<rowMass m i) ∧ (∀ j, 0<Witness24.c j) ∧
    (∀ j, 0<Witness24.initialV j) ∧ (∑ i, rowMass m i=1) ∧ (∑ j, Witness24.c j=1) ∧
    (∀ n, tail m (n+6)=tail m n) ∧ Function.Injective (fun n : Fin 6 => tail m n.val) ∧
    ¬ ∃ X : Fin m → Cols → ℝ,
      Tendsto (fun n => ((bdrsStep (rowMass m) Witness24.c)^[n] (input m,Witness24.initialV)).1) atTop (𝓝 X)

/-- Every row count at least24 has an explicit valid positive probability-marginal six-cycle failure. -/
theorem positive_probability_counterexample {m : ℕ} (hm : 24≤m) : CertifiedLift m := by
  letI : NeZero m := ⟨by omega⟩
  have hM : ∀ i j, 0<Witness24.M i j := Witness24.positive_matrix_counterexample.1
  have hv : ∀ j, 0<Witness24.initialV j := fun j => div_pos (Witness24.Q_pos 1 j) (Witness24.Q_pos 0 j)
  have hr : ∀ i, 0<rowMass m i := splitMass_pos (rowMap_surjective hm) Witness24.r_pos
  have hmass : (∑ i, rowMass m i)=1 := by
    rw [show (∑ i, rowMass m i)=∑ i, Witness24.r i from splitMass_sum (rowMap_surjective hm) _]
    exact Witness24.row_mass
  refine ⟨fun i j => hM (rowMap m i) j,hr,Witness24.c_pos,hv,hmass,Witness24.column_mass,
    tail_period_six hm,six_tail_phases_injective hm,?_⟩
  have hbad := split_original_not_convergent hM (rowMap_surjective hm) Witness24.r_pos
    Witness24.c_pos hv Witness24.original_matrix_not_convergent
  change ¬ ∃ X : Fin m → Cols → ℝ,
    Tendsto (fun n => ((bdrsStep (splitMass (rowMap m) Witness24.r) Witness24.c)^[n]
      (input m,Witness24.initialV)).1) atTop (𝓝 X)
  simpa only [←input_grouped] using hbad

theorem counterexample30 : CertifiedLift 30 := positive_probability_counterexample (by norm_num)
theorem counterexample42 : CertifiedLift 42 := positive_probability_counterexample (by norm_num)
theorem counterexample44 : CertifiedLift 44 := positive_probability_counterexample (by norm_num)
theorem counterexample48 : CertifiedLift 48 := positive_probability_counterexample (by norm_num)

#print axioms positive_probability_counterexample
#print axioms counterexample30
#print axioms counterexample42
#print axioms counterexample44
#print axioms counterexample48
end
end BDRS.RowLift24
