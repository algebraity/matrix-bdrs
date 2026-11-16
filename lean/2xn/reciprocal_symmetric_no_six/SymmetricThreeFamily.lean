import SymmetricOrderedSix

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def symmetricRatios (M : ℝ) : Fin 3 → ℝ := ![1/M,1,M]
def symmetricMasses (eta : ℝ) : Fin 3 → ℝ :=
  ![eta/(1+2*eta),1/(1+2*eta),eta/(1+2*eta)]

lemma symmetricRatios_pos {M : ℝ} (hM : 0<M) : ∀ j,0<symmetricRatios M j := by
  intro j
  fin_cases j <;> simp [symmetricRatios,hM,one_div_pos.mpr hM]

lemma symmetricMasses_pos {eta : ℝ} (heta : 0<eta) : ∀ j,0<symmetricMasses eta j := by
  intro j
  have hd : 0<1+2*eta := by positivity
  fin_cases j <;> simp [symmetricMasses,div_pos heta hd,hd]

lemma symmetricMasses_total {eta : ℝ} (heta : 0<eta) : ∑ j,symmetricMasses eta j=1 := by
  simp [symmetricMasses,Fin.sum_univ_succ]
  field_simp [ne_of_gt (by positivity : 0<1+2*eta)]
  <;> ring

lemma symmetricThree_measure (M eta : ℝ) : SymmetricMeasure (symmetricRatios M) (symmetricMasses eta) := by
  intro f
  simp [symmetricRatios,symmetricMasses,Fin.sum_univ_succ]
  ring

/-- The exact physical symmetric 2x3 family is infeasible on its specified strict domain. -/
theorem symmetric_three_family_infeasible {M eta b c d : ℝ}
    (hM : 1<M) (heta : 0<eta) (hb1 : 1<b) (hbc : b<c) (hcd : c<d)
    (h0 : scalarMap (symmetricRatios M) (symmetricMasses eta) 1 (1/d) (1/c)=1/b)
    (h1 : scalarMap (symmetricRatios M) (symmetricMasses eta) 1 (1/b) (1/d)=c)
    (h2 : scalarMap (symmetricRatios M) (symmetricMasses eta) 1 c (1/b)=d) : False :=
  no_strict_antiperiodic_word (symmetricRatios_pos (by linarith))
    (symmetricMasses_pos heta) (symmetricThree_measure M eta) hb1 hbc hcd h0 h1 h2

#print axioms symmetric_three_family_infeasible
end
end BDRS.TwoRow.Reciprocal
