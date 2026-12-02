import GroupedRows
import PositiveColumnSplit
import ComplementTargetScale

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 300000

structure Data (I J : Type*) [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] where
  a : ℝ
  C : ℝ
  pi : I → Index
  tau : J → Index
  d : I → ℝ
  e : J → ℝ
  r : I → ℝ
  c : J → ℝ
  a_nonneg : 0≤a
  a_lt_one : a<1
  C_pos : 0<C
  pi_surj : Function.Surjective pi
  tau_surj : Function.Surjective tau
  d_pos : ∀ i,0<d i
  e_pos : ∀ j,0<e j
  r_pos : ∀ i,0<r i
  c_pos : ∀ j,0<c j
  row_mass : ∀ u,BDRS.GroupedRows.groupMass pi r u=C/3
  col_mass : ∀ v,BDRS.PositiveColumnSplit.fiberMass tau c v=C/3

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

def matrix (i : I) (j : J) : ℝ := D.d i*kernel D.a (D.pi i) (D.tau j)*D.e j
def columnBase (u : Index) (j : J) : ℝ := D.e j*kernel D.a u (D.tau j)
def profile (j : J) : ℝ := 3*D.c j/(D.C*D.e j)
def leftFactor (i : I) : ℝ := D.r i/(D.d i*(3-D.a))
def limitMatrix (i : I) (j : J) : ℝ :=
  3*D.r i*D.c j*kernel D.a (D.pi i) (D.tau j)/(D.C*(3-D.a))

lemma sum_pos : 0<3-D.a := by linarith [D.a_lt_one]
lemma matrix_pos : ∀ i j,0<D.matrix i j :=
  fun i j => mul_pos (mul_pos (D.d_pos i) (kernel_pos D.a_lt_one _ _)) (D.e_pos j)
lemma columnBase_pos : ∀ u j,0<D.columnBase u j :=
  fun u j => mul_pos (D.e_pos j) (kernel_pos D.a_lt_one _ _)
lemma profile_pos : ∀ j,0<D.profile j :=
  fun j => div_pos (mul_pos (by norm_num) (D.c_pos j)) (mul_pos D.C_pos (D.e_pos j))
lemma leftFactor_pos : ∀ i,0<D.leftFactor i :=
  fun i => div_pos (D.r_pos i) (mul_pos (D.d_pos i) D.sum_pos)

lemma matrix_row_grouped :
    D.matrix=BDRS.GroupedRows.groupedMatrix D.columnBase D.pi D.d := by
  funext i j
  unfold matrix columnBase BDRS.GroupedRows.groupedMatrix
  ring

lemma grouped_rows_eq : BDRS.GroupedRows.groupMass D.pi D.r=targets D.C := by
  funext u
  exact D.row_mass u

lemma grouped_columns_eq : BDRS.PositiveColumnSplit.fiberMass D.tau D.c=targets D.C := by
  funext v
  exact D.col_mass v

lemma row_total : (∑ i,D.r i)=D.C := by
  calc
    _ = ∑ u,BDRS.GroupedRows.groupMass D.pi D.r u :=
      (BDRS.GroupedRows.groupMass_sum D.pi D.r).symm
    _ = ∑ _ : Index,D.C/3 := by simp_rw [D.row_mass]
    _ = D.C := by norm_num [Fin.sum_univ_succ]; ring

lemma column_total : (∑ j,D.c j)=D.C := by
  have hh := BDRS.PositiveColumnSplit.sum_fibers D.tau D.c (fun _ => (1:ℝ))
  have hs : (∑ v,BDRS.PositiveColumnSplit.fiberMass D.tau D.c v)=∑ j,D.c j := by
    simpa using hh
  calc
    _ = ∑ v,BDRS.PositiveColumnSplit.fiberMass D.tau D.c v := hs.symm
    _ = ∑ _ : Index,D.C/3 := by simp_rw [D.col_mass]
    _ = D.C := by norm_num [Fin.sum_univ_succ]; ring

lemma equal_total : (∑ i,D.r i)=∑ j,D.c j := D.row_total.trans D.column_total.symm

lemma limit_factorization :
    D.limitMatrix=fun i j => D.leftFactor i*D.matrix i j*D.profile j := by
  funext i j
  unfold limitMatrix leftFactor matrix profile
  field_simp [ne_of_gt D.C_pos,ne_of_gt (D.e_pos j),
    ne_of_gt (D.d_pos i),ne_of_gt D.sum_pos]
  <;> ring

#print axioms matrix_pos
#print axioms equal_total
#print axioms limit_factorization
end Data
end
end BDRS.ThreeBlockComplement
