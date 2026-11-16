import MatrixBridge

namespace BDRS.GroupedColumns
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.TwoColumn
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def groupedMatrix (B : I → Fin 2 → ℝ) (g : J → Fin 2) (a : J → ℝ) (i : I) (j : J) : ℝ := a j*B i (g j)
def groupMass (g : J → Fin 2) (c : J → ℝ) (t : Fin 2) : ℝ := ∑ j, if g j=t then c j else 0
def push (g : J → Fin 2) (a q : J → ℝ) (t : Fin 2) : ℝ := ∑ j, if g j=t then a j*q j else 0
def weight (g : J → Fin 2) (a c : J → ℝ) (j : J) : ℝ := c j/(a j*groupMass g c (g j))
def lift (g : J → Fin 2) (a c : J → ℝ) (Q : Fin 2 → ℝ) (j : J) : ℝ := weight g a c j*Q (g j)

lemma groupedMatrix_pos {B : I → Fin 2 → ℝ} {g : J → Fin 2} {a : J → ℝ}
    (hB : ∀ i t, 0 < B i t) (ha : ∀ j, 0 < a j) (i : I) (j : J) : 0 < groupedMatrix B g a i j := mul_pos (ha j) (hB i (g j))
lemma groupMass_pos {g : J → Fin 2} {c : J → ℝ} (hg : Function.Surjective g) (hc : ∀ j, 0 < c j) (t : Fin 2) :
    0 < groupMass g c t := by
  apply Finset.sum_pos'
  · intro j _
    have hj := hc j
    split_ifs <;> positivity
  · obtain ⟨j,hj⟩ := hg t
    exact ⟨j,Finset.mem_univ _,by rw [if_pos hj]; exact hc j⟩
lemma push_pos {g : J → Fin 2} {a q : J → ℝ} (hg : Function.Surjective g)
    (ha : ∀ j, 0 < a j) (hq : ∀ j, 0 < q j) (t : Fin 2) : 0 < push g a q t := by
  apply Finset.sum_pos'
  · intro j _
    have hja := ha j
    have hjq := hq j
    split_ifs <;> positivity
  · obtain ⟨j,hj⟩ := hg t
    exact ⟨j,Finset.mem_univ _,by rw [if_pos hj]; exact mul_pos (ha j) (hq j)⟩
lemma weight_pos {g : J → Fin 2} {a c : J → ℝ} (hg : Function.Surjective g)
    (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 < c j) (j : J) : 0 < weight g a c j :=
  div_pos (hc j) (mul_pos (ha j) (groupMass_pos hg hc (g j)))
lemma lift_pos {g : J → Fin 2} {a c : J → ℝ} {Q : Fin 2 → ℝ} (hg : Function.Surjective g)
    (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 < c j) (hQ : ∀ t, 0 < Q t) (j : J) : 0 < lift g a c Q j :=
  mul_pos (weight_pos hg ha hc j) (hQ (g j))

lemma push_lift {g : J → Fin 2} {a c : J → ℝ} (hg : Function.Surjective g)
    (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 < c j) (Q : Fin 2 → ℝ) : push g a (lift g a c Q) = Q := by
  funext t
  have hC := ne_of_gt (groupMass_pos hg hc t)
  calc
    push g a (lift g a c Q) t = ∑ j, ((if g j=t then c j else 0)/groupMass g c t)*Q t := by
      unfold push lift weight
      apply Finset.sum_congr rfl
      intro j _
      by_cases hj : g j=t
      · simp only [if_pos hj]
        rw [hj]
        field_simp [ne_of_gt (ha j),hC]
      · simp only [if_neg hj,zero_div,zero_mul]
    _ = Q t := by
      rw [←Finset.sum_mul,←Finset.sum_div]
      change (groupMass g c t/groupMass g c t)*Q t = Q t
      rw [div_self hC,one_mul]

lemma rowDen_grouped (B : I → Fin 2 → ℝ) (g : J → Fin 2) (a z : J → ℝ) (i : I) :
    rowDen (groupedMatrix B g a) z i = rowDen B (push g a z) i := by
  unfold rowDen push groupedMatrix
  simp [Fin.sum_univ_succ]
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  by_cases hj : g j=0
  · simp [hj]
    ring
  · have hj1 : g j=1 := by omega
    simp [hj1]
    ring

lemma colDen_grouped_eq (B : I → Fin 2 → ℝ) (g : J → Fin 2) (a z : J → ℝ) (r : I → ℝ) (j : J) :
    colDen (groupedMatrix B g a) r z j = a j*colDen B r (push g a z) (g j) := by
  unfold colDen
  simp only [rowDen_grouped]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  unfold groupedMatrix
  ring

lemma sinkhorn_grouped_lift {B : I → Fin 2 → ℝ} {g : J → Fin 2} {a c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i t, 0 < B i t) (hg : Function.Surjective g) (ha : ∀ j, 0 < a j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    sinkhorn (groupedMatrix B g a) r c z = lift g a c (sinkhorn B r (groupMass g c) (push g a z)) := by
  funext j
  have hD := ne_of_gt (colDen_pos hB hr (push_pos hg ha hz) (g j))
  have hC := ne_of_gt (groupMass_pos hg hc (g j))
  unfold sinkhorn lift weight
  rw [colDen_grouped_eq]
  field_simp [ne_of_gt (ha j),hC,hD]

lemma push_sinkhorn_grouped {B : I → Fin 2 → ℝ} {g : J → Fin 2} {a c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i t, 0 < B i t) (hg : Function.Surjective g) (ha : ∀ j, 0 < a j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    push g a (sinkhorn (groupedMatrix B g a) r c z) = sinkhorn B r (groupMass g c) (push g a z) := by
  rw [sinkhorn_grouped_lift hB hg ha hr hc hz,push_lift hg ha hc]

lemma sinkhorn_image_lift {B : I → Fin 2 → ℝ} {g : J → Fin 2} {a c z : J → ℝ} {r : I → ℝ}
    (hB : ∀ i t, 0 < B i t) (hg : Function.Surjective g) (ha : ∀ j, 0 < a j)
    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hz : ∀ j, 0 < z j) :
    sinkhorn (groupedMatrix B g a) r c z = lift g a c (push g a (sinkhorn (groupedMatrix B g a) r c z)) := by
  rw [push_sinkhorn_grouped hB hg ha hr hc hz]
  exact sinkhorn_grouped_lift hB hg ha hr hc hz

lemma lift_extrap {g : J → Fin 2} {a c : J → ℝ} {Q : ℕ → Fin 2 → ℝ}
    (hg : Function.Surjective g) (ha : ∀ j, 0 < a j) (hc : ∀ j, 0 < c j)
    (hQ : ∀ n t, 0 < Q n t) (n : ℕ) :
    extrap (fun n => lift g a c (Q n)) n = lift g a c (extrap Q n) := by
  funext j
  unfold extrap lift
  field_simp [ne_of_gt (weight_pos hg ha hc j),ne_of_gt (hQ n (g j))]
  <;> ring

#print axioms sinkhorn_grouped_lift
#print axioms lift_extrap
end
end BDRS.GroupedColumns
