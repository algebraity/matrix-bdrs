import ColumnEquations

namespace BDRS.TwoRow.PeriodSixSeparator
open BDRS.TwoRow
open scoped BigOperators
noncomputable section

def x : Fin 6 → ℝ := ![1,2,8,32,16,4]
def y : Fin 6 → ℝ := ![0,0,1,0,0,-1]
def coeff : Fin 13 → ℝ :=
  ![0,53,5982,268049,6159324,79060340,585179136,2529930880,
    6307147776,8783429632,6272581632,1778384896,0]

lemma exact_polynomial_identity (k : ℝ) :
    orbitSeparator x (fun t => t-1) (fun t => t+1) 1 0 y k = ∑ d, coeff d*k^(d.val) := by
  have he2 : (Finset.univ : Finset (Fin 6)).erase 2={0,1,3,4,5} := by decide
  have he5 : (Finset.univ : Finset (Fin 6)).erase 5={0,1,2,3,4} := by decide
  norm_num [orbitSeparator,orbitDenominator,x,y,coeff,Fin.sum_univ_succ,he2,he5]
  ring

/-- These exact fixed scalar period-six data cannot be realized by any positive finite column mixture. -/
theorem no_positive_columns {J : Type*} [Fintype J] [Nonempty J] :
    ¬ ∃ k c : J → ℝ, (∀ j, 0<k j) ∧ (∀ j, 0<c j) ∧
      (∀ t : Fin 6, scalarMap k c 1 (x t) (x (t-1))=x (t+1)) := by
  apply no_positive_column_mixture_of_coefficients (y0:=0) (y:=y) (a:=coeff)
  · intro t
    fin_cases t <;> norm_num [x]
  · norm_num
  · intro d
    fin_cases d <;> norm_num [coeff]
  · exact ⟨1,by norm_num [coeff]⟩
  · exact exact_polynomial_identity

#print axioms exact_polynomial_identity
#print axioms no_positive_columns
end
end BDRS.TwoRow.PeriodSixSeparator
