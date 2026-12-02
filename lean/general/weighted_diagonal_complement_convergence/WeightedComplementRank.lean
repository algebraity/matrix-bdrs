import WeightedComplementGauge
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace BDRS.WeightedDiagonalComplement
open Matrix BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma signed_weighted_kernel_det_ne_zero {c : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hb0 : b≠0) : (Matrix.of (kernel c b)).det≠0 :=by
  let P : Matrix I I ℝ:=fun _ j=>c j
  let H : Matrix I I ℝ:=Matrix.of (kernel c b)
  let J : Matrix I I ℝ:=(1/b) • (1 : Matrix I I ℝ)-(1/(b*(1+b))) • P
  have hS : 0<1+b:=signed_total_pos hc hcs hb
  have hP : P*P=P :=by
    ext i j
    change (∑ k,c k*c j)=c j
    rw [←Finset.sum_mul,hcs,one_mul]
  have hH : H=b • (1 : Matrix I I ℝ)+P :=by
    ext i j
    change c j+(if i=j then b else 0)=b*(if i=j then 1 else 0)+c j
    split_ifs <;> ring
  have hbb : b*(1/b)=1:=by field_simp [hb0]
  have hcoeff : -(b*(1/(b*(1+b))))+1/b-1/(b*(1+b))=0 :=by
    field_simp [hb0,ne_of_gt hS]
    <;> ring
  have hprod : H*J=1 :=by
    rw [hH]
    dsimp [J]
    simp only [Matrix.add_mul,Matrix.mul_sub,Matrix.smul_mul,Matrix.mul_smul,
      Matrix.one_mul,Matrix.mul_one,smul_smul,hP]
    calc
      _ = (b*(1/b)) • (1 : Matrix I I ℝ)+(-(b*(1/(b*(1+b))))+1/b-1/(b*(1+b))) • P :=by module
      _ = 1 :=by rw [hbb,hcoeff,one_smul,zero_smul,add_zero]
  intro hz
  have hd:=congrArg Matrix.det hprod
  rw [Matrix.det_mul,hz,zero_mul,Matrix.det_one] at hd
  norm_num at hd

theorem signed_weighted_kernel_rank {c : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hb0 : b≠0) : (Matrix.of (kernel c b)).rank=Fintype.card I :=
  Matrix.rank_of_det_ne_zero (signed_weighted_kernel_det_ne_zero hc hcs hb hb0)

theorem signed_weighted_gauged_rank {c d e : I → ℝ} {b : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hb0 : b≠0) (hd : ∀ i,0<d i) (he : ∀ i,0<e i) :
    (Matrix.of (gaugedKernel c b d e)).rank=Fintype.card I :=by
  have hfactor : Matrix.of (gaugedKernel c b d e)=
      Matrix.diagonal d*Matrix.of (kernel c b)*Matrix.diagonal e :=by
    ext i j
    simp [Matrix.diagonal_mul,Matrix.mul_diagonal,gaugedKernel]
  apply Matrix.rank_of_det_ne_zero
  rw [hfactor,Matrix.det_mul,Matrix.det_mul,Matrix.det_diagonal,Matrix.det_diagonal]
  exact mul_ne_zero (mul_ne_zero (ne_of_gt (Finset.prod_pos fun i _=>hd i))
    (signed_weighted_kernel_det_ne_zero hc hcs hb hb0)) (ne_of_gt (Finset.prod_pos fun i _=>he i))

#print axioms signed_weighted_kernel_rank
#print axioms signed_weighted_gauged_rank
end
end BDRS.WeightedDiagonalComplement
