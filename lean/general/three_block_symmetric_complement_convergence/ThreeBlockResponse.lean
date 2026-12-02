import ThreeBlockParameters
import BlockColumnAlgebra

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

def push (z : J → ℝ) : Index → ℝ := columnPush D.tau D.e z
def lift (U : Index → ℝ) : J → ℝ := columnLift D.tau D.e D.c U

lemma push_pos {z : J → ℝ} (hz : ∀ j,0<z j) : ∀ u,0<D.push z u :=
  columnPush_pos D.tau_surj D.e_pos hz

lemma lift_pos {U : Index → ℝ} (hU : ∀ u,0<U u) : ∀ j,0<D.lift U j :=
  columnLift_pos D.tau_surj D.e_pos D.c_pos hU

lemma column_mass_eq : columnMass D.tau D.c=targets D.C := D.grouped_columns_eq

lemma weight_eq_profile (j : J) : columnWeight D.tau D.e D.c j=D.profile j := by
  change D.c j/(D.e j*BDRS.PositiveColumnSplit.fiberMass D.tau D.c (D.tau j))=
    3*D.c j/(D.C*D.e j)
  rw [D.col_mass]
  field_simp [ne_of_gt D.C_pos,ne_of_gt (D.e_pos j)]
  <;> ring

lemma lift_apply (U : Index → ℝ) (j : J) : D.lift U j=D.profile j*U (D.tau j) := by
  exact congrArg (fun w : ℝ => w*U (D.tau j)) (D.weight_eq_profile j)

lemma push_lift (U : Index → ℝ) : D.push (D.lift U)=U :=
  columnPush_lift D.tau_surj D.e_pos D.c_pos U

lemma sinkhorn_lift {z : J → ℝ} (hz : ∀ j,0<z j) :
    sinkhorn D.matrix D.r D.c z=
      D.lift (sinkhorn (kernel D.a) (targets D.C) (targets D.C) (D.push z)) := by
  rw [D.matrix_row_grouped,
    BDRS.GroupedRows.sinkhorn_grouped D.columnBase_pos D.d_pos hz,D.grouped_rows_eq]
  have h := column_sinkhorn_lift (B:=kernel D.a) (g:=D.tau) (e:=D.e)
    (r:=targets D.C) (c:=D.c) (z:=z) (kernel_pos D.a_lt_one) D.tau_surj
    D.e_pos (targets_pos D.C_pos) D.c_pos hz
  rw [D.column_mass_eq] at h
  exact h

lemma push_sinkhorn {z : J → ℝ} (hz : ∀ j,0<z j) :
    D.push (sinkhorn D.matrix D.r D.c z)=
      sinkhorn (kernel D.a) (targets D.C) (targets D.C) (D.push z) := by
  rw [D.sinkhorn_lift hz,D.push_lift]

lemma produced_image {z : J → ℝ} (hz : ∀ j,0<z j) :
    sinkhorn D.matrix D.r D.c z=D.lift (D.push (sinkhorn D.matrix D.r D.c z)) := by
  rw [D.push_sinkhorn hz]
  exact D.sinkhorn_lift hz

lemma lift_extrap {U : ℕ → Index → ℝ} (hU : ∀ n u,0<U n u) (n : ℕ) :
    extrap (fun n => D.lift (U n)) n=D.lift (extrap U n) :=
  column_lift_extrap D.tau_surj D.e_pos D.c_pos hU n

lemma rowDen_formula (z : J → ℝ) (i : I) :
    rowDen D.matrix z i=D.d i*rowDen (kernel D.a) (D.push z) (D.pi i) := by
  rw [D.matrix_row_grouped,BDRS.GroupedRows.rowDen_grouped]
  change D.d i*rowDen (columnMatrix (kernel D.a) D.tau D.e) z (D.pi i)=_
  rw [column_rowDen]
  rfl

lemma lift_ones : D.lift ones=D.profile := by
  funext j
  rw [D.lift_apply]
  simp [ones]

lemma push_profile : D.push D.profile=ones := by
  rw [←D.lift_ones,D.push_lift]

lemma fixed_profile : ∀ j,sinkhorn D.matrix D.r D.c D.profile j=D.profile j := by
  have hbase : sinkhorn (kernel D.a) (targets D.C) (targets D.C) ones=ones :=
    funext (BDRS.ComplementNeighborhood.complement_uniform_fixed_column D.a_lt_one D.C_pos)
  have hh := D.sinkhorn_lift D.profile_pos
  rw [D.push_profile,hbase,D.lift_ones] at hh
  exact congrFun hh

lemma profile_rowDen (i : I) : rowDen D.matrix D.profile i=D.d i*(3-D.a) := by
  rw [D.rowDen_formula,D.push_profile,rowDen_ones]

lemma output_profile : scaledOutput D.matrix D.r D.c D.profile=D.limitMatrix := by
  funext i j
  unfold scaledOutput
  rw [D.fixed_profile,D.profile_rowDen]
  unfold matrix profile limitMatrix
  field_simp [ne_of_gt D.C_pos,ne_of_gt (D.e_pos j),
    ne_of_gt (D.d_pos i),ne_of_gt D.sum_pos]
  <;> ring

lemma normalized_profile_pos (j0 : J) : ∀ j,0<normalize j0 D.profile j :=
  fun j => div_pos (D.profile_pos j) (D.profile_pos j0)

lemma normalized_profile_one (j0 : J) : normalize j0 D.profile j0=1 :=
  div_self (ne_of_gt (D.profile_pos j0))

lemma normalized_profile_scale (j0 : J) :
    normalize j0 D.profile=fun j => (D.profile j0)⁻¹*D.profile j := by
  funext j
  simp only [BDRS.ProjectiveReduction.normalize,div_eq_mul_inv]
  ring

lemma normalized_profile_fixed (j0 : J) :
    ∀ j,sinkhorn D.matrix D.r D.c (normalize j0 D.profile) j=normalize j0 D.profile j := by
  rw [D.normalized_profile_scale]
  intro j
  rw [sinkhorn_homogeneous (inv_ne_zero (ne_of_gt (D.profile_pos j0)))
    (fun i => ne_of_gt (rowDen_pos D.matrix_pos D.profile_pos i))
    (fun j => ne_of_gt (colDen_pos D.matrix_pos D.r_pos D.profile_pos j)),D.fixed_profile]

lemma output_normalized_profile (j0 : J) :
    scaledOutput D.matrix D.r D.c (normalize j0 D.profile)=D.limitMatrix := by
  rw [D.normalized_profile_scale,output_homogeneous (inv_ne_zero (ne_of_gt (D.profile_pos j0)))
    (fun i => ne_of_gt (rowDen_pos D.matrix_pos D.profile_pos i))
    (fun j => ne_of_gt (colDen_pos D.matrix_pos D.r_pos D.profile_pos j))]
  exact D.output_profile

#print axioms sinkhorn_lift
#print axioms produced_image
#print axioms fixed_profile
#print axioms output_normalized_profile
end Data
end
end BDRS.ThreeBlockComplement
