import ArcRowResponse
import ArcMatch
import RowRatio

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def physicalRatios (j : J) : ℝ := R.low+R.width*P.beta j
def physicalChart (_P : Model J) (R : RowParameters) (X : ℝ) : ℝ := R.width*X/(1+R.low*X)
def physicalW (X : ℝ) : ℝ := Real.log (1+P.physicalChart R X)
def physicalInverse (_P : Model J) (R : RowParameters) (t : ℝ) : ℝ := t/(R.width-R.low*t)

lemma physicalRatios_pos (j : J) : 0<P.physicalRatios R j :=
  add_pos_of_pos_of_nonneg R.low_pos (mul_nonneg R.width_pos.le (P.beta_nonneg j))

lemma physicalChart_pos {X : ℝ} (hX : 0<X) : 0<P.physicalChart R X :=
  div_pos (mul_pos R.width_pos hX) (by nlinarith [mul_pos R.low_pos hX])

lemma physicalChart_domain {X : ℝ} (hX : 0<X) : -1<P.physicalChart R X :=
  lt_trans (by norm_num) (P.physicalChart_pos R hX)

lemma physical_column_chart {X : ℝ} (hX : 0<X) (j : J) :
    P.L (P.physicalChart R X) j=(1+P.physicalRatios R j*X)/(1+R.low*X) := by
  unfold L physicalChart physicalRatios
  have hn : 1+R.low*X≠0 :=ne_of_gt (by nlinarith [mul_pos R.low_pos hX])
  have hn' : 1+X*R.low≠0 :=by simpa [mul_comm] using hn
  field_simp [hn,hn']
  <;>ring

lemma physicalW_chart {X : ℝ} (hX : 0<X) :
    Real.exp (P.physicalW R X)-1=P.physicalChart R X := by
  unfold physicalW
  rw [Real.exp_log (show 0<1+P.physicalChart R X by linarith [P.physicalChart_pos R hX])]
  ring

lemma physicalInverse_chart {X : ℝ} (hX : 0<X) :
    P.physicalInverse R (P.physicalChart R X)=X := by
  have hl : 0<1+R.low*X := by nlinarith [mul_pos R.low_pos hX]
  have hn' : 1+X*R.low≠0 :=by simpa [mul_comm] using ne_of_gt hl
  have he : R.width-R.low*P.physicalChart R X=R.width/(1+R.low*X) := by
    unfold physicalChart
    field_simp [ne_of_gt hl,hn']
    <;>ring
  unfold physicalInverse
  rw [he]
  unfold physicalChart
  field_simp [ne_of_gt hl,hn',ne_of_gt R.width_pos]
  <;>ring

lemma physicalInverse_denominator {X : ℝ} (hX : 0<X) :
    R.width-R.low*P.physicalChart R X=R.width/(1+R.low*X) := by
  unfold physicalChart
  field_simp [ne_of_gt (show 0<1+R.low*X by nlinarith [mul_pos R.low_pos hX])]
  <;>ring

lemma physical_extrap_weight {X Y : ℝ} (hX : 0<X) (hY : 0<Y) (j : J) :
    P.extrapWeight (P.physicalChart R X) (P.physicalChart R Y) j=
      ((1+R.low*X)^2/(1+R.low*Y))*
        (P.c j*(1+P.physicalRatios R j*Y)/(1+P.physicalRatios R j*X)^2) := by
  unfold extrapWeight
  rw [P.physical_column_chart R hX,P.physical_column_chart R hY]
  have hlx : 0<1+R.low*X := by nlinarith [mul_pos R.low_pos hX]
  have hly : 0<1+R.low*Y := by nlinarith [mul_pos R.low_pos hY]
  have hkx : 0<1+P.physicalRatios R j*X := by nlinarith [mul_pos (P.physicalRatios_pos R j) hX]
  field_simp [ne_of_gt hlx,ne_of_gt hly,ne_of_gt hkx]
  <;>ring

lemma physical_N {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    P.N (P.physicalChart R X) (P.physicalChart R Y)=
      ((1+R.low*X)^2/(1+R.low*Y))*BDRS.TwoRow.numerator (P.physicalRatios R) P.c X Y := by
  unfold N BDRS.TwoRow.numerator
  rw [Finset.mul_sum]
  exact Finset.sum_congr rfl (fun j _=>P.physical_extrap_weight R hX hY j)

lemma physical_kernel_denominator {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    R.low*P.N (P.physicalChart R X) (P.physicalChart R Y)+
      R.width*P.rawNumerator (P.physicalChart R X) (P.physicalChart R Y)=
        ((1+R.low*X)^2/(1+R.low*Y))*
          BDRS.TwoRow.denominator (P.physicalRatios R) P.c X Y := by
  unfold N rawNumerator BDRS.TwoRow.denominator
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  rw [P.physical_extrap_weight R hX hY]
  dsimp [physicalRatios]
  ring

lemma physical_scalar_mean {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y=
      R.rho/(R.low+R.width*P.rawMean (P.physicalChart R X) (P.physicalChart R Y)) := by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  let n:=P.N (P.physicalChart R X) (P.physicalChart R Y)
  let b:=P.rawNumerator (P.physicalChart R X) (P.physicalChart R Y)
  let v:=(1+R.low*X)^2/(1+R.low*Y)
  have hn : 0<n :=P.N_pos (P.physicalChart_domain R hX) (P.physicalChart_domain R hY)
  have hv : 0<v :=div_pos (sq_pos_of_pos (by nlinarith [mul_pos R.low_pos hX]))
    (by nlinarith [mul_pos R.low_pos hY])
  have hd:=BDRS.TwoRow.denominator_pos (P.physicalRatios_pos R) P.c_pos hX hY
  have hnp:=P.physical_N R hX hY
  have hdp:=P.physical_kernel_denominator R hX hY
  change n=v*BDRS.TwoRow.numerator (P.physicalRatios R) P.c X Y at hnp
  change R.low*n+R.width*b=v*BDRS.TwoRow.denominator (P.physicalRatios R) P.c X Y at hdp
  have hrow : R.low+R.width*(b/n)>0 :=
    add_pos_of_pos_of_nonneg R.low_pos (mul_nonneg R.width_pos.le
      (P.rawMean_bounds (P.physicalChart_domain R hX) (P.physicalChart_domain R hY)).1.le)
  have hnum : BDRS.TwoRow.numerator (P.physicalRatios R) P.c X Y=n/v := by
    apply (eq_div_iff (ne_of_gt hv)).2
    nlinarith
  have hden : BDRS.TwoRow.denominator (P.physicalRatios R) P.c X Y=
      (R.low*n+R.width*b)/v := by
    apply (eq_div_iff (ne_of_gt hv)).2
    nlinarith
  have hcombo : 0<R.low*n+R.width*b := by
    have hh:=mul_pos hn hrow
    have he : n*(R.low+R.width*(b/n))=R.low*n+R.width*b := by
      field_simp [ne_of_gt hn]
      <;>ring
    rw [he] at hh
    exact hh
  unfold BDRS.TwoRow.scalarMap
  change R.rho*BDRS.TwoRow.numerator (P.physicalRatios R) P.c X Y/
      BDRS.TwoRow.denominator (P.physicalRatios R) P.c X Y=R.rho/(R.low+R.width*(b/n))
  rw [hnum,hden]
  field_simp [ne_of_gt hn,ne_of_gt hv,ne_of_gt hcombo,ne_of_gt hrow]
  <;>ring

lemma physicalChart_row_mean {m : ℝ} (hm : 0≤m) :
    P.physicalChart R (R.rho/(R.low+R.width*m))=R.phi m := by
  have hd : 0<R.low+R.width*m :=
    add_pos_of_pos_of_nonneg R.low_pos (mul_nonneg R.width_pos.le hm)
  have hu:=R.U_pos hm
  unfold physicalChart RowParameters.phi RowParameters.U RowParameters.a
  field_simp [ne_of_gt hd,ne_of_gt hu]
  <;>ring

/-- Literal positive scalar update conjugacy for the same kernel and marginals. -/
theorem physicalW_scalarMap {X Y : ℝ} (hX : 0<X) (hY : 0<Y) :
    P.physicalW R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X Y)=
      R.response (P.rawMean (P.physicalChart R X) (P.physicalChart R Y)) := by
  rw [P.physical_scalar_mean R hX hY]
  unfold physicalW RowParameters.response
  rw [P.physicalChart_row_mean R
    (P.rawMean_bounds (P.physicalChart_domain R hX) (P.physicalChart_domain R hY)).1.le]

lemma physicalW_endpoint_ratio {X : ℝ} (hX : 0<X) :
    P.physicalW R X=Real.log ((1+(R.low+R.width)*X)/(1+R.low*X)) := by
  unfold physicalW
  congr 1
  unfold physicalChart
  have hn : 1+R.low*X≠0 :=ne_of_gt (by nlinarith [mul_pos R.low_pos hX])
  have hn' : 1+X*R.low≠0 :=by simpa [mul_comm] using hn
  field_simp [hn,hn']
  <;>ring

lemma physical_diagonal_unit {X : ℝ} (hX : 0<X) :
    BDRS.TwoRow.numerator (P.physicalRatios R) P.c X X+
      X*BDRS.TwoRow.denominator (P.physicalRatios R) P.c X X=1 := by
  rw [←P.mass]
  unfold BDRS.TwoRow.numerator BDRS.TwoRow.denominator
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  have hd : 1+P.physicalRatios R j*X≠0 :=
    ne_of_gt (by nlinarith [mul_pos (P.physicalRatios_pos R j) hX])
  field_simp [hd]
  <;>ring

lemma physical_balance_sum {X : ℝ} (hX : 0<X) :
    (∑ j,P.c j*(P.physicalRatios R j*X)/(1+P.physicalRatios R j*X))=
      X*BDRS.TwoRow.denominator (P.physicalRatios R) P.c X X := by
  unfold BDRS.TwoRow.denominator
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have hd : 1+P.physicalRatios R j*X≠0 :=
    ne_of_gt (by nlinarith [mul_pos (P.physicalRatios_pos R j) hX])
  field_simp [hd]
  <;>ring

lemma physical_balanced_fixed {X : ℝ} (hX : 0<X)
    (hb : (∑ j,P.c j*(P.physicalRatios R j*X)/(1+P.physicalRatios R j*X))=
      R.rho/(1+R.rho)) :
    BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho X X=X := by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  have hu:=P.physical_diagonal_unit R hX
  rw [P.physical_balance_sum R hX] at hb
  have hscaled:=(eq_div_iff (ne_of_gt (show 0<1+R.rho by linarith [R.rho_pos]))).1 hb
  have hunit:=congrArg (fun z : ℝ=>R.rho*z) hu
  unfold BDRS.TwoRow.scalarMap
  apply (div_eq_iff (ne_of_gt (BDRS.TwoRow.denominator_pos
    (P.physicalRatios_pos R) P.c_pos hX hX))).2
  nlinarith

#print axioms physical_column_chart
#print axioms physicalInverse_chart
#print axioms physical_scalar_mean
#print axioms physicalW_scalarMap
#print axioms physical_balanced_fixed
end Model
end
end BDRS.GlobalArc
