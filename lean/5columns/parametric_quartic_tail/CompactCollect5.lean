import CompactPolynomialCases5
import CompactTranslationCases5

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem coefficient_polynomial (t : ℝ) (k : Fin 20) (hk : k≠9) :
    BDRS.CyclicQuartic.coefficients (V t) (Z t) k=unshiftedCoefficients t k := by
  fin_cases k
  · exact collect_0 t
  · exact collect_1 t
  · exact collect_2 t
  · exact collect_3 t
  · exact collect_4 t
  · exact collect_5 t
  · exact collect_6 t
  · exact collect_7 t
  · exact collect_8 t
  · exact False.elim (hk rfl)
  · exact collect_10 t
  · exact collect_11 t
  · exact collect_12 t
  · exact collect_13 t
  · exact collect_14 t
  · exact collect_15 t
  · exact collect_16 t
  · exact collect_17 t
  · exact collect_18 t
  · exact collect_19 t

theorem coefficient_translate (u : ℝ) (k : Fin 20) (hk : k≠9) :
    unshiftedCoefficients (4096+u) k=shiftedCoefficients u k := by
  fin_cases k
  · exact translate_0 u
  · exact translate_1 u
  · exact translate_2 u
  · exact translate_3 u
  · exact translate_4 u
  · exact translate_5 u
  · exact translate_6 u
  · exact translate_7 u
  · exact translate_8 u
  · exact False.elim (hk rfl)
  · exact translate_10 u
  · exact translate_11 u
  · exact translate_12 u
  · exact translate_13 u
  · exact translate_14 u
  · exact translate_15 u
  · exact translate_16 u
  · exact translate_17 u
  · exact translate_18 u
  · exact translate_19 u

#print axioms coefficient_polynomial
#print axioms coefficient_translate
end
end BDRS.ParametricQuarticTail
