import EndpointProbability
import CorrelationMoments

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def endpointNumerator (w0 w : ℝ) : ℝ :=
  Correlation.derivativeNumerator P.c (P.endpointCell w0) (P.endpointCell w)

lemma endpoint_mobius_denominator (w0 w : ℝ) (j : J) :
    Correlation.mobiusDen (Real.exp (w-w0)) (P.endpointCell w j)=
      Real.exp (w-w0)*P.L (Real.exp w0-1) j/P.L (Real.exp w-1) j := by
  unfold Correlation.mobiusDen endpointCell u
  rw [Real.exp_sub]
  field_simp [Real.exp_ne_zero w0,ne_of_gt (P.L_pos (P.exp_domain w) j)]
  <;>dsimp [L]
  <;>ring

lemma endpointCell_mobius (w0 w : ℝ) (j : J) :
    P.endpointCell w0 j=Correlation.mobiusPull (Real.exp (w-w0)) (P.endpointCell w) j := by
  unfold Correlation.mobiusPull
  rw [P.endpoint_mobius_denominator]
  unfold endpointCell u
  rw [Real.exp_sub]
  field_simp [Real.exp_ne_zero w0,Real.exp_ne_zero w,
    ne_of_gt (P.L_pos (P.exp_domain w0) j),ne_of_gt (P.L_pos (P.exp_domain w) j)]
  <;>ring

theorem endpointCov_pos (w0 w : ℝ) : 0<P.endpointCov w0 w := by
  have he : P.endpointCell w0=Correlation.mobiusPull (Real.exp (w-w0)) (P.endpointCell w) :=
    funext (P.endpointCell_mobius w0 w)
  unfold endpointCov
  rw [he]
  exact Correlation.covariance_pull_pos (Real.exp_pos _) P.c_pos P.mass
    (fun j=>(P.endpointCell_bounds w j).1) (fun j=>(P.endpointCell_bounds w j).2)
      ⟨P.zeroIndex,P.oneIndex,by simp⟩

theorem endpointNumerator_sign (w0 w : ℝ) :
    0≤(Real.exp (w-w0)-1)*P.endpointNumerator w0 w := by
  have he : P.endpointCell w0=Correlation.mobiusPull (Real.exp (w-w0)) (P.endpointCell w) :=
    funext (P.endpointCell_mobius w0 w)
  unfold endpointNumerator
  rw [he]
  exact Correlation.derivative_sign_nonneg (Real.exp_pos _) P.c_pos P.mass
    (fun j=>(P.endpointCell_bounds w j).1) (fun j=>(P.endpointCell_bounds w j).2)

theorem endpointNumerator_sign_strict {w0 w : ℝ} (hne : w≠w0)
    (hrich : ∃ i j k,P.beta i≠P.beta j ∧ P.beta i≠P.beta k ∧ P.beta j≠P.beta k) :
    0<(Real.exp (w-w0)-1)*P.endpointNumerator w0 w := by
  have he : P.endpointCell w0=Correlation.mobiusPull (Real.exp (w-w0)) (P.endpointCell w) :=
    funext (P.endpointCell_mobius w0 w)
  have hs1 : Real.exp (w-w0)≠1 :=by
    intro hh
    have hz:=(Real.exp_eq_one_iff (w-w0)).1 hh
    apply hne
    linarith
  have hqrich : ∃ i j k,P.endpointCell w i≠P.endpointCell w j ∧
      P.endpointCell w i≠P.endpointCell w k ∧ P.endpointCell w j≠P.endpointCell w k :=by
    obtain ⟨i,j,k,hij,hik,hjk⟩:=hrich
    exact ⟨i,j,k,fun h=>hij ((P.endpointCell_eq_iff w i j).1 h),
      fun h=>hik ((P.endpointCell_eq_iff w i k).1 h),fun h=>hjk ((P.endpointCell_eq_iff w j k).1 h)⟩
  unfold endpointNumerator
  rw [he]
  exact Correlation.derivative_sign_pos (Real.exp_pos _) hs1 P.c_pos P.mass
    (fun j=>(P.endpointCell_bounds w j).1) (fun j=>(P.endpointCell_bounds w j).2) hqrich

lemma correlationSquared_eq_square (w0 w : ℝ) :
    P.correlationSquared w0 w=(P.correlation w0 w)^2 := by
  unfold correlationSquared correlation speed
  rw [div_pow,mul_pow,Real.sq_sqrt (P.varianceW_pos w0).le,Real.sq_sqrt (P.varianceW_pos w).le]

lemma correlation_pos (w0 w : ℝ) : 0<P.correlation w0 w :=
  div_pos (P.endpointCov_pos w0 w) (mul_pos (P.speed_pos w0) (P.speed_pos w))

lemma correlation_le_one (w0 w : ℝ) : P.correlation w0 w≤1 := by
  have hh:=covariance_cauchy (f:=P.endpointCell w0) (g:=P.endpointCell w)
    (fun j=>(P.c_pos j).le) P.mass
  change (P.endpointCov w0 w)^2≤P.endpointCov w0 w0*P.endpointCov w w at hh
  rw [P.endpointCov_self,P.endpointCov_self] at hh
  have hs:=Real.le_sqrt_of_sq_le hh
  rw [Real.sqrt_mul (P.varianceW_pos w0).le] at hs
  exact (div_le_one (mul_pos (P.speed_pos w0) (P.speed_pos w))).2 hs

lemma correlation_self (w : ℝ) : P.correlation w w=1 := by
  unfold correlation speed
  rw [P.endpointCov_self,Real.mul_self_sqrt (P.varianceW_pos w).le]
  exact div_self (ne_of_gt (P.varianceW_pos w))

theorem endpointCov_probability_bound (w0 w : ℝ) :
    P.endpointCov w0 w≤P.endpointMean w0*(1-P.endpointMean w0) := by
  let p:=P.endpointMean w0
  have hp:0≤p :=(P.endpointMean_bounds w0).1.le
  have hp1:0≤1-p :=(sub_pos.2 (P.endpointMean_bounds w0).2).le
  have hpoint : ∀ j,(P.endpointCell w0 j-p)*P.endpointCell w j≤(1-p)*P.endpointCell w0 j :=by
    intro j
    have hbase:=P.endpointCell_bounds w0 j
    have hother:=P.endpointCell_bounds w j
    by_cases hle : P.endpointCell w0 j≤p
    · have hl:=mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.2 hle) hother.1
      have hr:=mul_nonneg hp1 hbase.1
      linarith
    · have hnonneg : 0≤P.endpointCell w0 j-p :=by linarith
      have hh:=mul_le_mul_of_nonneg_left hother.2 hnonneg
      have he:=mul_nonneg hp (sub_nonneg.2 hbase.2)
      nlinarith
  change covariance P.c (P.endpointCell w0) (P.endpointCell w)≤p*(1-p)
  rw [covariance_center_first (show average P.c (P.endpointCell w0)=p from rfl)]
  calc
    (∑ j,P.c j*(P.endpointCell w0 j-p)*P.endpointCell w j)≤
        ∑ j,P.c j*((1-p)*P.endpointCell w0 j) :=by
      apply Finset.sum_le_sum
      intro j _
      have hh:=mul_le_mul_of_nonneg_left (hpoint j) (P.c_pos j).le
      nlinarith
    _=p*(1-p) :=by
      change _=P.endpointMean w0*(1-P.endpointMean w0)
      unfold endpointMean average
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      dsimp [p,endpointMean,average]
      ring

#print axioms endpointCov_pos
#print axioms endpointNumerator_sign
#print axioms endpointNumerator_sign_strict
#print axioms correlationSquared_eq_square
#print axioms correlation_le_one
#print axioms endpointCov_probability_bound
end Model
end
end BDRS.GlobalArc
