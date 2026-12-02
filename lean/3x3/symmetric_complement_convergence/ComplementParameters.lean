import AnchoredLogDynamics
import Mathlib.Tactic

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 300000

abbrev Index := Fin 3

def kernel (a : ℝ) (i j : Index) : ℝ := if i=j then 1-a else 1
def ones : Index → ℝ := fun _ => 1
def targets (C : ℝ) : Index → ℝ := fun _ => C/3
def ordinary (a : ℝ) (z : Index → ℝ) : Index → ℝ :=
  sinkhorn (kernel a) ones ones z

lemma kernel_pos {a : ℝ} (ha : a<1) : ∀ i j,0<kernel a i j := by
  intro i j
  by_cases h : i=j
  · simp [kernel,h]; linarith
  · simp [kernel,h]

lemma ones_pos (j : Index) : 0<ones j := by norm_num [ones]
lemma targets_pos {C : ℝ} (hC : 0<C) (j : Index) : 0<targets C j := by
  exact div_pos hC (by norm_num)

lemma kernel_symmetric (a : ℝ) (i j : Index) : kernel a i j=kernel a j i := by
  simp [kernel,eq_comm]

lemma rowDen_formula (a : ℝ) (z : Index → ℝ) (i : Index) :
    rowDen (kernel a) z i=(∑ j,z j)-a*z i := by
  fin_cases i <;> simp [rowDen,kernel,Fin.sum_univ_succ] <;> ring

lemma colDen_formula (a : ℝ) (z : Index → ℝ) (j : Index) :
    colDen (kernel a) ones z j=(∑ i,1/rowDen (kernel a) z i)-a/rowDen (kernel a) z j := by
  fin_cases j <;> simp [colDen,kernel,ones,Fin.sum_univ_succ] <;> ring

lemma ordinary_pos {a : ℝ} {z : Index → ℝ} (ha : a<1) (hz : ∀ j,0<z j) :
    ∀ j,0<ordinary a z j := by
  intro j
  exact div_pos (ones_pos j) (colDen_pos (kernel_pos ha) ones_pos hz j)

lemma ordinary_formula (a : ℝ) (z : Index → ℝ) (j : Index) :
    ordinary a z j=1/((∑ i,1/rowDen (kernel a) z i)-a/rowDen (kernel a) z j) := by
  unfold ordinary sinkhorn
  rw [colDen_formula]
  rfl

lemma rowDen_ones (a : ℝ) (i : Index) : rowDen (kernel a) ones i=3-a := by
  rw [rowDen_formula]
  norm_num [ones,Fin.sum_univ_succ]

lemma colDen_ones {a : ℝ} (ha : a<1) (j : Index) :
    colDen (kernel a) ones ones j=1 := by
  rw [colDen_formula]
  simp_rw [rowDen_ones]
  norm_num [Fin.sum_univ_succ]
  have hS : 3-a≠0 := by linarith
  field_simp
  <;> ring

lemma ordinary_ones {a : ℝ} (ha : a<1) (j : Index) : ordinary a ones j=1 := by
  unfold ordinary sinkhorn
  rw [colDen_ones ha]
  norm_num [ones]

lemma colDen_uniform_scale (a t : ℝ) (z : Index → ℝ) (j : Index) :
    colDen (kernel a) (fun _ => t) z j=t*colDen (kernel a) ones z j := by
  unfold colDen ones
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

lemma sinkhorn_uniform_eq {a C : ℝ} {z : Index → ℝ} (ha : a<1)
    (hC : 0<C) (hz : ∀ j,0<z j) (j : Index) :
    sinkhorn (kernel a) (targets C) (targets C) z j=ordinary a z j := by
  have ht : C/3≠0 := ne_of_gt (div_pos hC (by norm_num))
  have hd := ne_of_gt (colDen_pos (kernel_pos ha) ones_pos hz j)
  change (C/3)/colDen (kernel a) (fun _ => C/3) z j=1/colDen (kernel a) ones z j
  rw [colDen_uniform_scale]
  field_simp

lemma original_limit_positive {a C : ℝ} (ha : a<1) (hC : 0<C) :
    0<C/(3*(3-a)) := by
  apply div_pos hC
  nlinarith

#print axioms sinkhorn_uniform_eq
#print axioms ordinary_ones
end
end BDRS.SymmetricComplement
