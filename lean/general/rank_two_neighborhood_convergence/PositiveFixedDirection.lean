import ProjectiveReduction

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma rowDen_strict_of_component_order {K : I → J → ℝ} {b d : J → ℝ}
    (hK : ∀ i j,0<K i j) (hle : ∀ j,b j≤d j) (hlt : ∃ j,b j<d j) (i : I) :
    rowDen K b i<rowDen K d i := by
  apply Finset.sum_lt_sum
  · intro j _
    exact mul_le_mul_of_nonneg_left (hle j) (hK i j).le
  · obtain ⟨j,hj⟩ := hlt
    exact ⟨j,Finset.mem_univ _,mul_lt_mul_of_pos_left hj (hK i j)⟩

lemma colDen_strict_of_component_order {K : I → J → ℝ} {r : I → ℝ} {b d : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hb : ∀ j,0<b j) (hd : ∀ j,0<d j)
    (hle : ∀ j,b j≤d j) (hlt : ∃ j,b j<d j) (j : J) :
    colDen K r d j<colDen K r b j := by
  have hterms : ∀ i,K i j*(r i/rowDen K d i)<K i j*(r i/rowDen K b i) := by
    intro i
    exact mul_lt_mul_of_pos_left
      (div_lt_div_of_pos_left (hr i) (rowDen_pos hK hb i)
        (rowDen_strict_of_component_order hK hle hlt i)) (hK i j)
  exact Finset.sum_lt_sum (fun i _ => (hterms i).le)
    ⟨Classical.arbitrary I,Finset.mem_univ _,hterms _⟩

/-- Strict positivity makes the fixed column direction unique. This maximum-ratio
argument assumes no rank bound, optimization theorem or supplied uniqueness premise. -/
theorem fixed_columns_same_direction {K : I → J → ℝ} {r : I → ℝ} {c b d : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (hb : ∀ j,0<b j) (hd : ∀ j,0<d j)
    (hfb : ∀ j,sinkhorn K r c b j=b j) (hfd : ∀ j,sinkhorn K r c d j=d j) :
    BDRS.ProjectiveReduction.normalize j0 b=BDRS.ProjectiveReduction.normalize j0 d := by
  classical
  obtain ⟨jm,_,hmax⟩ := Finset.exists_max_image Finset.univ (fun j => b j/d j)
    Finset.univ_nonempty
  let M : ℝ := b jm/d jm
  have hM : 0<M := div_pos (hb jm) (hd jm)
  have hle : ∀ j,b j≤M*d j := fun j =>
    (div_le_iff₀ (hd j)).1 (hmax j (Finset.mem_univ j))
  have hmaxeq : b jm=M*d jm := by
    dsimp [M]
    field_simp [ne_of_gt (hd jm)]
  have heq : ∀ j,b j=M*d j := by
    by_contra hnot
    push_neg at hnot
    obtain ⟨j,hj⟩ := hnot
    have hlt : ∃ j,b j<M*d j := ⟨j,lt_of_le_of_ne (hle j) hj⟩
    have hcol := colDen_strict_of_component_order hK hr hb
      (fun j => mul_pos hM (hd j)) hle hlt jm
    rw [colDen_homogeneous (ne_of_gt hM)
      (fun i => ne_of_gt (rowDen_pos hK hd i))] at hcol
    have hcol' : colDen K r d jm<M*colDen K r b jm := by
      simpa only [mul_comm] using (div_lt_iff₀ hM).1 hcol
    have hcb : c jm=b jm*colDen K r b jm :=
      (div_eq_iff (ne_of_gt (colDen_pos hK hr hb jm))).1 (hfb jm)
    have hcd : c jm=d jm*colDen K r d jm :=
      (div_eq_iff (ne_of_gt (colDen_pos hK hr hd jm))).1 (hfd jm)
    have hh := mul_lt_mul_of_pos_left hcol' (hd jm)
    rw [hmaxeq] at hcb
    nlinarith
  funext j
  unfold BDRS.ProjectiveReduction.normalize
  rw [heq j,heq j0]
  field_simp [ne_of_gt hM,ne_of_gt (hd j0)]

theorem normalized_fixed_column_unique {K : I → J → ℝ} {r : I → ℝ} {c b d : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (hb : ∀ j,0<b j) (hd : ∀ j,0<d j) (hb0 : b j0=1) (hd0 : d j0=1)
    (hfb : ∀ j,sinkhorn K r c b j=b j) (hfd : ∀ j,sinkhorn K r c d j=d j) : b=d := by
  have hh := fixed_columns_same_direction j0 hK hr hb hd hfb hfd
  funext j
  have hj := congrFun hh j
  simpa only [BDRS.ProjectiveReduction.normalize,hb0,hd0,div_one] using hj

#print axioms fixed_columns_same_direction
#print axioms normalized_fixed_column_unique
end
end BDRS.RankTwoNeighborhood
