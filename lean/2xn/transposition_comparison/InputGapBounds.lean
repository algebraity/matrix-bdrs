import RowTransposeComparison
import BoundedMoments

namespace BDRS.RowTransposeComparison
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Positive moment weights at one input column, rather than at an unrelated state. -/
theorem column_input_ratio_bounds {K : I → J → ℝ} {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) (j : J) :
    1 ≤ transDen K b j*transDen K (fun i => (a i)^2/b i) j/(transDen K a j)^2 ∧
      transDen K b j*transDen K (fun i => (a i)^2/b i) j/(transDen K a j)^2 ≤
        BDRS.BoundedMoments.cap m M := by
  let A := transDen K a j
  have hA : 0 < A := transDen_pos hK ha j
  let omega : I → ℝ := fun i => K i j*a i/A
  have hw : ∀ i, 0 < omega i := fun i => div_pos (mul_pos (hK i j) (ha i)) hA
  have hws : ∑ i, omega i = 1 := by
    dsimp [omega]
    rw [←Finset.sum_div]
    exact div_self (ne_of_gt hA)
  have hfirst : (∑ i, omega i*(a i/b i)) =
      transDen K (fun i => (a i)^2/b i) j/A := by
    unfold transDen
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    dsimp [omega]
    field_simp [ne_of_gt hA,ne_of_gt (hb i)]
    <;> ring
  have hsecond : (∑ i, omega i/(a i/b i)) = transDen K b j/A := by
    unfold transDen
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro i _
    dsimp [omega]
    field_simp [ne_of_gt hA,ne_of_gt (ha i),ne_of_gt (hb i)]
    <;> ring
  have hh := BDRS.BoundedMoments.reciprocal_product_bounds hw hws hm hbound
  rw [hfirst,hsecond] at hh
  have hid : transDen K (fun i => (a i)^2/b i) j/A*(transDen K b j/A) =
      transDen K b j*transDen K (fun i => (a i)^2/b i) j/(transDen K a j)^2 := by
    change _ = _/A^2
    field_simp [ne_of_gt hA]
    <;> ring
  rwa [hid] at hh

theorem input_comparison_upper {K : I → J → ℝ} {c : J → ℝ} {a b : I → ℝ} {m M : ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) (j : J) :
    (columnCoefficients K c a j)^2/columnCoefficients K c b j ≤
      BDRS.BoundedMoments.cap m M*(c j/transDen K (fun i => (a i)^2/b i) j) := by
  have hA := transDen_pos hK ha j
  have hW := transDen_pos hK (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) j
  have hprod := (column_input_ratio_bounds hK ha hb hm hbound j).2
  have hraw := (div_le_iff₀ (sq_pos_of_pos hA)).1 hprod
  rw [input_identity hK hc ha hb]
  calc
    c j*transDen K b j/(transDen K a j)^2 ≤
        (BDRS.BoundedMoments.cap m M*c j)/transDen K (fun i => (a i)^2/b i) j := by
      apply (div_le_div_iff₀ (sq_pos_of_pos hA) hW).2
      have hh := mul_le_mul_of_nonneg_left hraw (hc j).le
      nlinarith
    _ = _ := by ring

lemma rowMap_pos {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (i : I) :
    0 < rowMap K r c a b i := by
  apply div_pos (hr i)
  exact rowDen_pos hK (fun j => div_pos
    (sq_pos_of_pos (columnCoefficients_pos hK hc ha j)) (columnCoefficients_pos hK hc hb j)) i

lemma transposed_pos {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (i : I) :
    0 < sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i :=
  div_pos (hr i) (colDen_pos (fun j i => hK i j) hc
    (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) i)

/-- Each actual/dual component lies in one common interval [1/cap,1]. -/
theorem rowMap_ratio_bounds {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    {m M : ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hm : 0 < m) (hbound : ∀ i, m ≤ a i/b i ∧ a i/b i ≤ M) (i : I) :
    1/BDRS.BoundedMoments.cap m M ≤
      rowMap K r c a b i/sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i ∧
      rowMap K r c a b i/sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i ≤ 1 := by
  have hM : 0 < M := (div_pos (ha (Classical.arbitrary I)) (hb _)).trans_le (hbound _).2
  have hcap : 0 < BDRS.BoundedMoments.cap m M :=
    lt_of_lt_of_le zero_lt_one (BDRS.BoundedMoments.cap_ge_one hm hM)
  have hinput : ∀ j, 0 < (columnCoefficients K c a j)^2/columnCoefficients K c b j :=
    fun j => div_pos (sq_pos_of_pos (columnCoefficients_pos hK hc ha j)) (columnCoefficients_pos hK hc hb j)
  have hA := rowDen_pos hK hinput i
  have hD := colDen_pos (fun j i => hK i j) hc
    (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) i
  have hden : rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i ≤
      BDRS.BoundedMoments.cap m M*colDen (fun j i => K i j) c (fun i => (a i)^2/b i) i := by
    unfold rowDen colDen
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j _
    have hh := mul_le_mul_of_nonneg_left (input_comparison_upper hK hc ha hb hm hbound j) (hK i j).le
    simpa only [transDen,rowDen,mul_assoc,mul_left_comm] using hh
  have hid : rowMap K r c a b i/
      sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i =
      colDen (fun j i => K i j) c (fun i => (a i)^2/b i) i/
        rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i := by
    unfold rowMap sinkhorn
    field_simp [ne_of_gt (hr i),ne_of_gt hA,ne_of_gt hD]
  constructor
  · rw [hid]
    apply (div_le_div_iff₀ hcap hA).2
    simpa only [one_mul,mul_comm] using hden
  · exact (div_le_one (transposed_pos hK hr hc ha hb i)).2 (rowMap_le_transposed hK hr hc ha hb i)

#print axioms column_input_ratio_bounds
#print axioms input_comparison_upper
#print axioms rowMap_ratio_bounds
end
end BDRS.RowTransposeComparison
