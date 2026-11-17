import ArcDifferentiation
import ArcRealLine

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def endpointCell (w : ℝ) (j : J) : ℝ := Real.exp w*P.u (Real.exp w-1) j
def speed (w : ℝ) : ℝ := Real.sqrt (P.varianceW w)
def hilbertArc (w : ℝ) : ℝ := arcPrimitive P.varianceW w

lemma varianceW_actual_cells (w : ℝ) :
    P.varianceW w=(∑ j,P.c j*(P.endpointCell w j)^2)-
      (∑ j,P.c j*P.endpointCell w j)^2 := by
  have hm : (∑ j,P.c j*P.endpointCell w j)=Real.exp w*P.Q (Real.exp w-1) := by
    unfold endpointCell Q
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hs : (∑ j,P.c j*(P.endpointCell w j)^2)=
      (Real.exp w)^2*P.C (Real.exp w-1) := by
    rw [←P.second_moment (Real.exp w-1)]
    unfold endpointCell
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hm,hs]
  dsimp [varianceW,G]
  ring

lemma speed_pos (w : ℝ) : 0<P.speed w := Real.sqrt_pos.2 (P.varianceW_pos w)

lemma speed_lower (w : ℝ) :
    Real.sqrt (P.c P.zeroIndex*P.c P.oneIndex)≤P.speed w :=
  Real.sqrt_le_sqrt (P.varianceW_lower w)

lemma speed_continuous : Continuous P.speed := Real.continuous_sqrt.comp P.varianceW_continuous

lemma hilbertArc_derivative (w : ℝ) : HasDerivAt P.hilbertArc (P.speed w) w :=
  arcPrimitive_derivative P.varianceW_continuous w

lemma hilbertArc_strictMono : StrictMono P.hilbertArc :=
  arcPrimitive_strictMono P.varianceW_continuous P.varianceW_pos

lemma hilbertArc_surjective : Function.Surjective P.hilbertArc := by
  apply arcPrimitive_surjective P.varianceW_continuous
    (Real.sqrt_pos.2 (mul_pos (P.c_pos _) (P.c_pos _)))
  exact P.speed_lower

def arcIso : ℝ ≃o ℝ := realIso P.hilbertArc P.hilbertArc_strictMono P.hilbertArc_surjective

@[simp] lemma arcIso_apply (w : ℝ) : P.arcIso w=P.hilbertArc w := rfl

lemma arcIso_inverse_derivative (q : ℝ) :
    HasDerivAt P.arcIso.symm ((P.speed (P.arcIso.symm q))⁻¹) q := by
  apply realIso_inverse_derivative P.arcIso P.hilbertArc_derivative
  intro w
  exact ne_of_gt (P.speed_pos w)

lemma arcIso_inverse_derivative_continuous :
    Continuous (fun q=>(P.speed (P.arcIso.symm q))⁻¹) := by
  exact (P.speed_continuous.comp P.arcIso.symm.continuous).inv₀
    (fun q=>ne_of_gt (P.speed_pos (P.arcIso.symm q)))

#print axioms varianceW_actual_cells
#print axioms hilbertArc_derivative
#print axioms hilbertArc_surjective
#print axioms arcIso_inverse_derivative
end Model
end
end BDRS.GlobalArc
