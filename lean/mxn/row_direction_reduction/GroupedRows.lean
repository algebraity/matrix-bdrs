import TwoRowNoPeriodFive

namespace BDRS.GroupedRows
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {I L J : Type*} [Fintype I] [Fintype L] [Fintype J]
  [Nonempty I] [Nonempty L] [Nonempty J] [DecidableEq L]

def groupedMatrix (N : L → J → ℝ) (g : I → L) (a : I → ℝ) (i : I) (j : J) : ℝ := a i*N (g i) j
def groupMass (g : I → L) (r : I → ℝ) (l : L) : ℝ := ∑ i, if g i=l then r i else 0
def lift (g : I → L) (r : I → ℝ) (Y : L → J → ℝ) (i : I) (j : J) : ℝ :=
  (r i/groupMass g r (g i))*Y (g i) j
def push (g : I → L) (X : I → J → ℝ) (l : L) (j : J) : ℝ := ∑ i, if g i=l then X i j else 0

lemma groupMass_pos {g : I → L} {r : I → ℝ} (hg : Function.Surjective g) (hr : ∀ i, 0<r i) (l : L) :
    0<groupMass g r l := by
  apply Finset.sum_pos'
  · intro i _
    split_ifs
    · exact (hr i).le
    · norm_num
  · obtain ⟨i,hi⟩ := hg l
    exact ⟨i,Finset.mem_univ _,by rw [if_pos hi]; exact hr i⟩

lemma groupedMatrix_pos {N : L → J → ℝ} {g : I → L} {a : I → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) : ∀ i j, 0<groupedMatrix N g a i j :=
  fun i j => mul_pos (ha i) (hN (g i) j)

lemma groupMass_sum (g : I → L) (r : I → ℝ) : (∑ l, groupMass g r l)=∑ i, r i := by
  unfold groupMass
  rw [Finset.sum_comm]
  simp

lemma sum_group_fibers (g : I → L) (r : I → ℝ) (f : L → ℝ) :
    (∑ l, f l*groupMass g r l)=∑ i, f (g i)*r i := by
  unfold groupMass
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  have he : ∀ l, f l*(if g i=l then r i else 0) = if l=g i then f (g i)*r i else 0 := by
    intro l
    by_cases h : l=g i
    · subst l
      simp
    · simp [h,Ne.symm h]
  simp_rw [he]
  simp

lemma rowDen_grouped (N : L → J → ℝ) (g : I → L) (a : I → ℝ) (z : J → ℝ) (i : I) :
    rowDen (groupedMatrix N g a) z i=a i*rowDen N z (g i) := by
  unfold rowDen groupedMatrix
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

/-- Proportional positive rows coalesce exactly in the actual finite-matrix gradient. -/
theorem colDen_grouped {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {z : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hz : ∀ j, 0<z j) (j : J) :
    colDen (groupedMatrix N g a) r z j=colDen N (groupMass g r) z j := by
  calc
    colDen (groupedMatrix N g a) r z j=(∑ i, (N (g i) j/rowDen N z (g i))*r i) := by
      unfold colDen
      apply Finset.sum_congr rfl
      intro i _
      rw [rowDen_grouped]
      unfold groupedMatrix
      field_simp [ne_of_gt (ha i),ne_of_gt (rowDen_pos hN hz (g i))]
      <;> ring
    _ = ∑ l, (N l j/rowDen N z l)*groupMass g r l :=
      (sum_group_fibers g r (fun l => N l j/rowDen N z l)).symm
    _ = colDen N (groupMass g r) z j := by
      unfold colDen
      apply Finset.sum_congr rfl
      intro l _
      ring

theorem sinkhorn_grouped {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c z : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hz : ∀ j, 0<z j) :
    sinkhorn (groupedMatrix N g a) r c z=sinkhorn N (groupMass g r) c z := by
  funext j
  unfold sinkhorn
  rw [colDen_grouped hN ha hz]

theorem output_grouped {N : L → J → ℝ} {g : I → L} {a r : I → ℝ} {c z : J → ℝ}
    (hN : ∀ l j, 0<N l j) (ha : ∀ i, 0<a i) (hg : Function.Surjective g)
    (hr : ∀ i, 0<r i) (hz : ∀ j, 0<z j) :
    scaledOutput (groupedMatrix N g a) r c z=lift g r (scaledOutput N (groupMass g r) c z) := by
  funext i j
  unfold scaledOutput lift
  rw [sinkhorn_grouped hN ha hz,rowDen_grouped]
  unfold groupedMatrix
  field_simp [ne_of_gt (ha i),ne_of_gt (rowDen_pos hN hz (g i)),ne_of_gt (groupMass_pos hg hr (g i))]
  <;> ring

theorem push_lift {g : I → L} {r : I → ℝ} (hg : Function.Surjective g) (hr : ∀ i, 0<r i)
    (Y : L → J → ℝ) : push g (lift g r Y)=Y := by
  funext l j
  have hR := ne_of_gt (groupMass_pos hg hr l)
  calc
    push g (lift g r Y) l j=(∑ i, (if g i=l then r i else 0)/groupMass g r l)*Y l j := by
      unfold push lift
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _
      by_cases h : g i=l
      · simp [h]
      · simp [h]
    _ = Y l j := by
      rw [←Finset.sum_div]
      change (groupMass g r l/groupMass g r l)*Y l j=Y l j
      rw [div_self hR,one_mul]

#print axioms sinkhorn_grouped
#print axioms output_grouped
#print axioms push_lift
end
end BDRS.GroupedRows
