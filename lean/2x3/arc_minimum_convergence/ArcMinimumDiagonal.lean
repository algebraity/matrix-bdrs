import HilbertDiagonal
import ThreeSpeed
import ArcReflection
import FactorizedConvergence

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def arcDiagonal (q : ℝ) : ℝ := P.hilbertArc (P.diagonalW R (P.arcIso.symm q))
def arcSlope (q : ℝ) : ℝ :=
  P.speed (P.diagonalW R (P.arcIso.symm q))*P.diagonalSlope R (P.arcIso.symm q)/
    P.speed (P.arcIso.symm q)
def pairOutputW (w v : ℝ) : ℝ :=
  R.response (P.rawMean (Real.exp w-1) (Real.exp v-1))

lemma arcDiagonal_derivative (q : ℝ) :
    HasDerivAt (P.arcDiagonal R) (P.arcSlope R q) q := by
  have hh:=(P.hilbertArc_derivative (P.diagonalW R (P.arcIso.symm q))).comp q
    ((P.diagonalW_derivative R (P.arcIso.symm q)).comp q (P.arcIso_inverse_derivative q))
  convert hh using 1
  · rfl
  · dsimp [arcSlope]
    ring

lemma arcSlope_pos (q : ℝ) : 0<P.arcSlope R q :=
  div_pos (mul_pos (P.speed_pos _) (P.diagonalSlope_pos R _)) (P.speed_pos _)

lemma arcSlope_continuous : Continuous (P.arcSlope R) := by
  have hs:=(P.diagonalW_continuous R).comp P.arcIso.symm.continuous
  exact ((P.speed_continuous.comp hs).mul
    ((P.diagonalSlope_continuous R).comp P.arcIso.symm.continuous)).div
      (P.speed_continuous.comp P.arcIso.symm.continuous)
        (fun q=>ne_of_gt (P.speed_pos (P.arcIso.symm q)))

/-- Factorization of the actual finite weighted output, not a separate map axiom. -/
lemma pairOutput_factorization (q r : ℝ) :
    P.hilbertArc (P.pairOutputW R (P.arcIso.symm q) (P.arcIso.symm r))=
      P.arcDiagonal R (P.reflection q r) := by
  let x:=P.arcPoint q
  let y:=P.arcPoint r
  let z:=P.matched x y
  have hz : -1<z :=P.matched_domain x y
  have hi : P.arcIso.symm (P.reflection q r)=Real.log (1+z) := by
    change P.arcIso.symm (P.arcIso (Real.log (1+z)))=Real.log (1+z)
    exact P.arcIso.symm_apply_apply _
  have he : Real.exp (Real.log (1+z))-1=z := by
    rw [Real.exp_log (by linarith : 0<1+z)]
    ring
  have hm : P.meanW (Real.log (1+z))=P.rawMean x y := by
    unfold meanW
    rw [he]
    exact P.matched_match (P.arcPoint_domain q) (P.arcPoint_domain r)
  unfold arcDiagonal
  rw [hi]
  unfold diagonalW
  rw [hm]
  rfl

end Model
end
end BDRS.GlobalArc

namespace BDRS.ArcMinimum
open Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace ThreeSupport
variable {P : GlobalArc.Model J} (T : ThreeSupport P) (R : GlobalArc.RowParameters)

lemma arcSlope_bound (hanchor : P.diagonalW R T.anchorW=T.anchorW) (q : ℝ) :
    P.arcSlope R q≤R.rate := by
  let w:=P.arcIso.symm q
  have hspeed:=T.actual_speed_transport (P.diagonalW_derivative R)
    (fun w=>(P.diagonalSlope_pos R w).le)
    (fun w=>(P.diagonalSlope_bound R w).trans R.rate_bounds.2.le) hanchor w
  have hbound:=P.diagonalSlope_bound R w
  have hpos:=P.diagonalSlope_pos R w
  apply (div_le_iff₀ (P.speed_pos w)).2
  have h1:=mul_le_mul_of_nonneg_right hspeed hpos.le
  have h2:=mul_le_mul_of_nonneg_left hbound (P.speed_pos w).le
  nlinarith

lemma arcDiagonal_fixed (hanchor : P.diagonalW R T.anchorW=T.anchorW) :
    P.arcDiagonal R (P.hilbertArc T.anchorW)=P.hilbertArc T.anchorW := by
  unfold GlobalArc.Model.arcDiagonal
  change P.hilbertArc (P.diagonalW R (P.arcIso.symm (P.arcIso T.anchorW)))=
    P.hilbertArc T.anchorW
  rw [P.arcIso.symm_apply_apply,hanchor]

/-- Complete convergence of every history of the actual finite weighted pair map. -/
theorem actual_pair_history_converges (hanchor : P.diagonalW R T.anchorW=T.anchorW)
    {q : ℕ → ℝ}
    (hrec : ∀ n,q (n+2)=P.hilbertArc
      (P.pairOutputW R (P.arcIso.symm (q (n+1))) (P.arcIso.symm (q n)))) :
    Tendsto q atTop (𝓝 (P.hilbertArc T.anchorW)) := by
  apply factorized_history_converges R.rate_bounds.1 R.rate_bounds.2
    (P.arcSlope_continuous R) (fun q=>(P.arcSlope_pos R q).le)
    (T.arcSlope_bound R hanchor) (P.arcDiagonal_derivative R)
    (T.arcDiagonal_fixed R hanchor) P.reflection_damped
  intro n
  rw [hrec n,P.pairOutput_factorization]

#print axioms arcSlope_bound
#print axioms actual_pair_history_converges
end ThreeSupport
end
end BDRS.ArcMinimum
