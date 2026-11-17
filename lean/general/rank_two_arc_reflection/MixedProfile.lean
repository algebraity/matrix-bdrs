import MixedRows
import ProjectiveReduction

namespace BDRS.RankTwoArc
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [Nonempty J]
namespace Rows
variable (R : Rows I)

def physicalMatrix (d k : J → ℝ) (i : I) (j : J) : ℝ:=d j*(R.A i+R.B i*k j)
def columnMean (_R : Rows I) (k w : J → ℝ) : ℝ:=(∑ j,k j*w j)/(∑ j,w j)
def columnProfile (_R : Rows I) (d k c : J → ℝ) (x : ℝ) (j : J) : ℝ:=c j/(d j*(1+k j*x))

lemma physicalMatrix_pos {d k : J → ℝ} (hd : ∀ j,0<d j) (hk : ∀ j,0<k j) :
    ∀ i j,0<R.physicalMatrix d k i j :=fun i j=>mul_pos (hd j) (R.den_pos (hk j) i)

lemma columnMean_pos {k w : J → ℝ} (hk : ∀ j,0<k j) (hw : ∀ j,0<w j) :
    0<R.columnMean k w :=div_pos
  (Finset.sum_pos (fun j _=>mul_pos (hk j) (hw j)) Finset.univ_nonempty)
  (Finset.sum_pos (fun j _=>hw j) Finset.univ_nonempty)

lemma columnMean_homogeneous (k w : J → ℝ) {s : ℝ} (hs : s≠0) :
    R.columnMean k (fun j=>s*w j)=R.columnMean k w :=by
  unfold columnMean
  have hn : (∑ j,k j*(s*w j))=s*(∑ j,k j*w j) :=by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [hn,←Finset.mul_sum]
  exact mul_div_mul_left _ _ hs

lemma physical_rowDen {d k z : J → ℝ} (hd : ∀ j,0<d j) (hz : ∀ j,0<z j) (i : I) :
    rowDen (R.physicalMatrix d k) z i=(∑ j,d j*z j)*
      R.den (R.columnMean k (fun j=>d j*z j)) i :=by
  have hW : (∑ j,d j*z j)≠0 :=ne_of_gt
    (Finset.sum_pos (fun j _=>mul_pos (hd j) (hz j)) Finset.univ_nonempty)
  unfold rowDen physicalMatrix den columnMean
  field_simp [hW]
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma physical_colDen {d k z : J → ℝ}
    (hd : ∀ j,0<d j) (hk : ∀ j,0<k j) (hz : ∀ j,0<z j) (j : J) :
    colDen (R.physicalMatrix d k) R.r z j=
      d j*(R.U (R.columnMean k (fun h=>d h*z h))+
        k j*R.V (R.columnMean k (fun h=>d h*z h)))/(∑ h,d h*z h) :=by
  have hW : (∑ h,d h*z h)≠0 :=ne_of_gt
    (Finset.sum_pos (fun h _=>mul_pos (hd h) (hz h)) Finset.univ_nonempty)
  have hm:=R.columnMean_pos hk (fun h=>mul_pos (hd h) (hz h))
  unfold colDen
  simp_rw [R.physical_rowDen hd hz]
  unfold U V
  rw [Finset.mul_sum,←Finset.sum_add_distrib,Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  unfold physicalMatrix
  field_simp [hW,ne_of_gt (R.den_pos hm i)]
  <;>ring

/-- Exact positive profile with its common scale retained, for the original gauged matrix. -/
lemma physical_sinkhorn_profile {d k c z : J → ℝ}
    (hd : ∀ j,0<d j) (hk : ∀ j,0<k j) (hz : ∀ j,0<z j) (j : J) :
    sinkhorn (R.physicalMatrix d k) R.r c z j=
      ((∑ h,d h*z h)/R.U (R.columnMean k (fun h=>d h*z h)))*
        R.columnProfile d k c (R.phi (R.columnMean k (fun h=>d h*z h))) j :=by
  let m:=R.columnMean k (fun h=>d h*z h)
  have hm : 0<m:=R.columnMean_pos hk (fun h=>mul_pos (hd h) (hz h))
  have hW : (∑ h,d h*z h)≠0 :=ne_of_gt
    (Finset.sum_pos (fun h _=>mul_pos (hd h) (hz h)) Finset.univ_nonempty)
  have hu:=R.U_pos hm
  have hv:=R.V_pos hm
  have hden : 0<R.U m+k j*R.V m :=add_pos hu (mul_pos (hk j) hv)
  unfold sinkhorn
  rw [R.physical_colDen hd hk hz]
  unfold columnProfile phi
  change c j/(d j*(R.U m+k j*R.V m)/(∑ h,d h*z h))=
    ((∑ h,d h*z h)/R.U m)*(c j/(d j*(1+k j*(R.V m/R.U m))))
  field_simp [ne_of_gt (hd j),hW,ne_of_gt hu,ne_of_gt hden]
  <;>ring

lemma columnProfile_pos {d k c : J → ℝ}
    (hd : ∀ j,0<d j) (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) {x : ℝ} (hx : 0<x) (j : J) :
    0<R.columnProfile d k c x j :=by
  exact div_pos (hc j) (mul_pos (hd j) (by nlinarith [mul_pos (hk j) hx]))

#print axioms physical_sinkhorn_profile
end Rows
end
end BDRS.RankTwoArc
