import ReducedFourThreeData

namespace BDRS.ReducedFourThree
open scoped BigOperators
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def activeRow (h : Controls) (i : Fin 6) : Controls :=
  slot (phase h + ⟨i.val/2, by omega⟩ - 1) ⟨i.val%2, by omega⟩

theorem activeRows_injective : ∀ h : Controls, Function.Injective (activeRow h) := by
  have hh : ∀ (h : Controls) (i j : Fin 6), activeRow h i = activeRow h j → i = j := by
    decide +kernel
  exact fun h _ _ he => hh h _ _ he

theorem zero_outside_activeRows : ∀ h j : Controls,
    (∀ i : Fin 6, activeRow h i ≠ j) → Jnum j h = 0 := by
  decide +kernel

def defectEntry (o h : Controls) : Prop :=
  Enum o h = (if o=h then (L96 : ℤ)^3 else 0)-∑ i : Fin 6, Cnum o (activeRow h i)*Jnum (activeRow h i) h

def defectRow (b : Fin 11) (i : Fin 4) : Controls := ⟨4*b.val+i.val, by omega⟩

-- Check four rows at a time to keep kernel reduction within the build memory limit.
private theorem defect_rows_0 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (0 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_1 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (1 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_2 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (2 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_3 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (3 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_4 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (4 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_5 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (5 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_6 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (6 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_7 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (7 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_8 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (8 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_9 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (9 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

private theorem defect_rows_10 : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow (10 : Fin 11) i) h := by
  simp only [defectEntry]
  decide +kernel

theorem defect_rows (b : Fin 11) : ∀ i : Fin 4, ∀ h : Controls,
    defectEntry (defectRow b i) h := by
  fin_cases b
  · exact defect_rows_0
  · exact defect_rows_1
  · exact defect_rows_2
  · exact defect_rows_3
  · exact defect_rows_4
  · exact defect_rows_5
  · exact defect_rows_6
  · exact defect_rows_7
  · exact defect_rows_8
  · exact defect_rows_9
  · exact defect_rows_10

end BDRS.ReducedFourThree
