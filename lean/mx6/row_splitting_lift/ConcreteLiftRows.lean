import Lift24

namespace BDRS.RowLift24
open BDRS.PositiveRowSplit
noncomputable section

lemma fiber_counts30 (l : Fin 24) : fiberCount (rowMap 30) l=if l=0 then 7 else 1 := by
  fin_cases l <;> decide
lemma fiber_counts42 (l : Fin 24) : fiberCount (rowMap 42) l=if l=0 then 19 else 1 := by
  fin_cases l <;> decide
lemma fiber_counts44 (l : Fin 24) : fiberCount (rowMap 44) l=if l=0 then 21 else 1 := by
  fin_cases l <;> decide
lemma fiber_counts48 (l : Fin 24) : fiberCount (rowMap 48) l=if l=0 then 25 else 1 := by
  fin_cases l <;> decide

#print axioms fiber_counts30
#print axioms fiber_counts42
#print axioms fiber_counts44
#print axioms fiber_counts48
end
end BDRS.RowLift24
