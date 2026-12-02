import PositiveColumnSplit
import ProjectiveReduction

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option linter.unusedSectionVars false
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

def columnMatrix (B : I → L → ℝ) (g : J → L) (e : J → ℝ) (i : I) (j : J) : ℝ :=
  e j * B i (g j)

def columnMass (g : J → L) (c : J → ℝ) (l : L) : ℝ :=
  BDRS.PositiveColumnSplit.fiberMass g c l

def columnPush (g : J → L) (e q : J → ℝ) (l : L) : ℝ :=
  columnMass g (fun j => e j * q j) l

def columnWeight (g : J → L) (e c : J → ℝ) (j : J) : ℝ :=
  c j / (e j * columnMass g c (g j))

def columnLift (g : J → L) (e c : J → ℝ) (U : L → ℝ) (j : J) : ℝ :=
  columnWeight g e c j * U (g j)

lemma columnMatrix_pos {B : I → L → ℝ} {g : J → L} {e : J → ℝ}
    (hB : ∀ i l, 0 < B i l) (he : ∀ j, 0 < e j) (i : I) (j : J) :
    0 < columnMatrix B g e i j := mul_pos (he j) (hB i (g j))

lemma columnMass_pos {g : J → L} {c : J → ℝ}
    (hg : Function.Surjective g) (hc : ∀ j, 0 < c j) (l : L) :
    0 < columnMass g c l := by
  unfold columnMass BDRS.PositiveColumnSplit.fiberMass
  apply Finset.sum_pos'
  · intro j _
    split_ifs
    · exact (hc j).le
    · norm_num
  · obtain ⟨j, hj⟩ := hg l
    exact ⟨j, Finset.mem_univ _, by rw [ite_eq_left hj]; exact hc j⟩

lemma columnPush_pos {g : J → L} {e q : J → ℝ}
    (hg : Function.Surjective g) (he : ∀ j, 0 < e j) (hq : ∀ j, 0 < q j) (l : L) :
    0 < columnPush g e q l :=
  columnMass_pos hg (fun j => mul_pos (he j) (hq j)) l

lemma columnWeight_pos {g : J → L} {e c : J → ℝ}
    (hg : Function.Surjective g) (he : ∀ j, 0 < e j) (hc : ∀ j, 0 < c j) (j : J) :
    0 < columnWeight g e c j :=
  div_pos (hc j) (mul_pos (he j) (columnMass_pos hg hc (g j)))

lemma columnLift_pos {g : J → L} {e c : J → ℝ} {U : L → ℝ}
    (hg : Function.Surjective g) (he : ∀ j, 0 < e j) (hc : ∀ j, 0 < c j)
    (hU : ∀ l, 0 < U l) (j : J) : 0 < columnLift g e c U j :=
  mul_pos (columnWeight_pos hg he hc j) (hU (g j))

lemma columnPush_lift {g : J → L} {e c : J → ℝ}
    (hg : Function.Surjective g) (he : ∀ j, 0 < e j) (hc : ∀ j, 0 < c j)
    (U : L → ℝ) : columnPush g e (columnLift g e c U) = U := by
  funext l
  have hC := ne_of_gt (columnMass_pos hg hc l)
  calc
    columnPush g e (columnLift g e c U) l =
        ∑ j, ((if g j = l then c j else 0) / columnMass g c l) * U l := by
      change (∑ j, if g j = l then e j * columnLift g e c U j else 0) =
        ∑ j, ((if g j = l then c j else 0) / columnMass g c l) * U l
      unfold columnLift columnWeight
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : g j = l
      · simp only [ite_eq_left hj]
        rw [hj]
        field_simp [ne_of_gt (he j), hC]
      · simp only [ite_eq_right hj, zero_div, zero_mul]
    _ = U l := by
      rw [← Finset.sum_mul, ← Finset.sum_div]
      change (columnMass g c l / columnMass g c l) * U l = U l
      rw [div_self hC, one_mul]

lemma column_rowDen (B : I → L → ℝ) (g : J → L) (e z : J → ℝ) (i : I) :
    rowDen (columnMatrix B g e) z i = rowDen B (columnPush g e z) i := by
  calc
    rowDen (columnMatrix B g e) z i = ∑ j, B i (g j) * (e j * z j) := by
      unfold rowDen columnMatrix
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = ∑ l, B i l * BDRS.PositiveColumnSplit.fiberMass g (fun j => e j * z j) l :=
      (BDRS.PositiveColumnSplit.sum_fibers g (fun j => e j * z j) (B i)).symm
    _ = rowDen B (columnPush g e z) i := rfl

lemma column_colDen (B : I → L → ℝ) (g : J → L) (e z : J → ℝ)
    (r : I → ℝ) (j : J) :
    colDen (columnMatrix B g e) r z j = e j * colDen B r (columnPush g e z) (g j) := by
  unfold colDen
  simp only [column_rowDen]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  unfold columnMatrix
  ring

/-- Exact response on EVERY positive input; no produced-image premise is used. -/
lemma column_sinkhorn_lift {B : I → L → ℝ} {g : J → L} {e c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i l, 0 < B i l) (hg : Function.Surjective g) (he : ∀ j, 0 < e j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    sinkhorn (columnMatrix B g e) r c z =
      columnLift g e c (sinkhorn B r (columnMass g c) (columnPush g e z)) := by
  funext j
  have hD := ne_of_gt (colDen_pos hB hr (columnPush_pos hg he hz) (g j))
  have hC := ne_of_gt (columnMass_pos hg hc (g j))
  unfold sinkhorn columnLift columnWeight
  rw [column_colDen]
  field_simp [ne_of_gt (he j), hC, hD]

lemma column_push_sinkhorn {B : I → L → ℝ} {g : J → L} {e c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i l, 0 < B i l) (hg : Function.Surjective g) (he : ∀ j, 0 < e j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    columnPush g e (sinkhorn (columnMatrix B g e) r c z) =
      sinkhorn B r (columnMass g c) (columnPush g e z) := by
  rw [column_sinkhorn_lift hB hg he hr hc hz, columnPush_lift hg he hc]

lemma column_sinkhorn_image {B : I → L → ℝ} {g : J → L} {e c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i l, 0 < B i l) (hg : Function.Surjective g) (he : ∀ j, 0 < e j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    sinkhorn (columnMatrix B g e) r c z =
      columnLift g e c (columnPush g e (sinkhorn (columnMatrix B g e) r c z)) := by
  rw [column_push_sinkhorn hB hg he hr hc hz]
  exact column_sinkhorn_lift hB hg he hr hc hz

/-- Extrapolation commutes with the lift for positive lifted histories ONLY. -/
lemma column_lift_extrap {g : J → L} {e c : J → ℝ} {U : ℕ → L → ℝ}
    (hg : Function.Surjective g) (he : ∀ j, 0 < e j) (hc : ∀ j, 0 < c j)
    (hU : ∀ n l, 0 < U n l) (n : ℕ) :
    extrap (fun n => columnLift g e c (U n)) n = columnLift g e c (extrap U n) := by
  funext j
  unfold extrap columnLift
  field_simp [ne_of_gt (columnWeight_pos hg he hc j), ne_of_gt (hU n (g j))]

#print axioms columnPush_lift
#print axioms column_rowDen
#print axioms column_colDen
#print axioms column_sinkhorn_lift
#print axioms column_push_sinkhorn
#print axioms column_sinkhorn_image
#print axioms column_lift_extrap
end
end BDRS.ThreeBlockComplement
