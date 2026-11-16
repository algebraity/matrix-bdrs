import TwoColumn
import ProjectiveReduction

namespace BDRS.RowTransposeComparison
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def transDen (K : I → J → ℝ) (a : I → ℝ) (j : J) : ℝ := ∑ i, K i j*a i

def columnCoefficients (K : I → J → ℝ) (c : J → ℝ) (a : I → ℝ) (j : J) : ℝ :=
  c j/transDen K a j

def rowMap (K : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (a b : I → ℝ) (i : I) : ℝ :=
  r i/rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i

lemma transDen_pos {K : I → J → ℝ} {a : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (ha : ∀ i, 0 < a i) (j : J) : 0 < transDen K a j :=
  Finset.sum_pos (fun i _ => mul_pos (hK i j) (ha i)) Finset.univ_nonempty

lemma columnCoefficients_pos {K : I → J → ℝ} {c : J → ℝ} {a : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j) (ha : ∀ i, 0 < a i) (j : J) :
    0 < columnCoefficients K c a j := div_pos (hc j) (transDen_pos hK ha j)

lemma gap_identity {K : I → J → ℝ} {a b : I → ℝ}
    (hb : ∀ i, 0 < b i) (j : J) :
    transDen K b j*transDen K (fun i => (a i)^2/b i) j-(transDen K a j)^2 =
      BDRS.TwoColumn.mass (fun i => K i j*b i)*
        (∑ i, (K i j*b i)*(a i/b i)^2)-(∑ i, (K i j*b i)*(a i/b i))^2 := by
  have h1 : (∑ i, (K i j*b i)*(a i/b i)) = transDen K a j := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [ne_of_gt (hb i)]
  have h2 : (∑ i, (K i j*b i)*(a i/b i)^2) = transDen K (fun i => (a i)^2/b i) j := by
    apply Finset.sum_congr rfl
    intro i _
    field_simp [ne_of_gt (hb i)]
  rw [h1,h2]
  rfl

lemma gap_nonneg {K : I → J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hb : ∀ i, 0 < b i) (j : J) :
    (transDen K a j)^2 ≤ transDen K b j*transDen K (fun i => (a i)^2/b i) j := by
  have hh := BDRS.TwoColumn.variance_nonneg (a:=fun i => a i/b i)
    (fun i => mul_pos (hK i j) (hb i))
  rw [←gap_identity hb j] at hh
  linarith

lemma gap_pos {K : I → J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hb : ∀ i, 0 < b i)
    (hne : ∃ i l, a i/b i ≠ a l/b l) (j : J) :
    (transDen K a j)^2 < transDen K b j*transDen K (fun i => (a i)^2/b i) j := by
  have hh := BDRS.TwoColumn.variance_pos (a:=fun i => a i/b i)
    (fun i => mul_pos (hK i j) (hb i)) hne
  rw [←gap_identity hb j] at hh
  linarith

lemma input_identity {K : I → J → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (j : J) :
    (columnCoefficients K c a j)^2/columnCoefficients K c b j =
      c j*transDen K b j/(transDen K a j)^2 := by
  unfold columnCoefficients
  field_simp [ne_of_gt (hc j),ne_of_gt (transDen_pos hK ha j),ne_of_gt (transDen_pos hK hb j)]

lemma input_comparison {K : I → J → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (j : J) :
    c j/transDen K (fun i => (a i)^2/b i) j ≤
      (columnCoefficients K c a j)^2/columnCoefficients K c b j := by
  have hw : 0 < transDen K (fun i => (a i)^2/b i) j :=
    transDen_pos hK (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) j
  rw [input_identity hK hc ha hb]
  apply (div_le_div_iff₀ hw (sq_pos_of_pos (transDen_pos hK ha j))).2
  have hh := mul_le_mul_of_nonneg_left (gap_nonneg (a:=a) hK hb j) (hc j).le
  nlinarith

lemma input_comparison_strict {K : I → J → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hne : ∃ i l, a i/b i ≠ a l/b l) (j : J) :
    c j/transDen K (fun i => (a i)^2/b i) j <
      (columnCoefficients K c a j)^2/columnCoefficients K c b j := by
  have hw : 0 < transDen K (fun i => (a i)^2/b i) j :=
    transDen_pos hK (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) j
  rw [input_identity hK hc ha hb]
  apply (div_lt_div_iff₀ hw (sq_pos_of_pos (transDen_pos hK ha j))).2
  have hh := mul_lt_mul_of_pos_left (gap_pos hK hb hne j) (hc j)
  nlinarith

/-- A genuine componentwise comparison; it does NOT compare normalized directions. -/
theorem rowMap_le_transposed {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (i : I) :
    rowMap K r c a b i ≤ sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i := by
  have hinput : ∀ j, 0 < (columnCoefficients K c a j)^2/columnCoefficients K c b j :=
    fun j => div_pos (sq_pos_of_pos (columnCoefficients_pos hK hc ha j)) (columnCoefficients_pos hK hc hb j)
  have hden : colDen (fun j i => K i j) c (fun i => (a i)^2/b i) i ≤
      rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i := by
    exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (input_comparison hK hc ha hb j) (hK i j).le)
  unfold rowMap sinkhorn
  apply (div_le_div_iff₀ (rowDen_pos hK hinput i)
    (colDen_pos (fun j i => hK i j) hc (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) i)).2
  exact mul_le_mul_of_nonneg_left hden (hr i).le

theorem rowMap_lt_transposed {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i)
    (hne : ∃ i l, a i/b i ≠ a l/b l) (i : I) :
    rowMap K r c a b i < sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i := by
  have hinput : ∀ j, 0 < (columnCoefficients K c a j)^2/columnCoefficients K c b j :=
    fun j => div_pos (sq_pos_of_pos (columnCoefficients_pos hK hc ha j)) (columnCoefficients_pos hK hc hb j)
  have hdelta : 0 < ∑ j, K i j*((columnCoefficients K c a j)^2/columnCoefficients K c b j-
      c j/transDen K (fun i => (a i)^2/b i) j) := Finset.sum_pos
    (fun j _ => mul_pos (hK i j) (sub_pos.2 (input_comparison_strict hK hc ha hb hne j))) Finset.univ_nonempty
  have hden : colDen (fun j i => K i j) c (fun i => (a i)^2/b i) i <
      rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i := by
    simp only [mul_sub,Finset.sum_sub_distrib] at hdelta
    exact sub_pos.1 hdelta
  unfold rowMap sinkhorn
  apply (div_lt_div_iff₀ (rowDen_pos hK hinput i)
    (colDen_pos (fun j i => hK i j) hc (fun i => div_pos (sq_pos_of_pos (ha i)) (hb i)) i)).2
  exact mul_lt_mul_of_pos_left hden (hr i)

/-- The row map above is the actual relative row factor in a valid original update. -/
theorem original_relative_row_factor {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {a b : I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (i : I) :
    rowUpdate (fun i j => a i*K i j*columnCoefficients K c a j) r
      (fun j => columnCoefficients K c a j/columnCoefficients K c b j) i*a i = rowMap K r c a b i := by
  have hinput : ∀ j, 0 < (columnCoefficients K c a j)^2/columnCoefficients K c b j :=
    fun j => div_pos (sq_pos_of_pos (columnCoefficients_pos hK hc ha j)) (columnCoefficients_pos hK hc hb j)
  have hden : rowDen (fun i j => a i*K i j*columnCoefficients K c a j)
      (fun j => columnCoefficients K c a j/columnCoefficients K c b j) i =
      a i*rowDen K (fun j => (columnCoefficients K c a j)^2/columnCoefficients K c b j) i := by
    unfold rowDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold rowUpdate rowMap
  rw [hden]
  field_simp [ne_of_gt (ha i),ne_of_gt (rowDen_pos hK hinput i)]

/-- Positive proportional representatives give equality, including the degenerate cases. -/
theorem rowMap_eq_transposed_of_proportional {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {a b : I → ℝ} {s : ℝ}
    (hK : ∀ i j, 0 < K i j) (hc : ∀ j, 0 < c j)
    (ha : ∀ i, 0 < a i) (hb : ∀ i, 0 < b i) (hs : 0 < s)
    (hprop : ∀ i, a i=s*b i) (i : I) :
    rowMap K r c a b i = sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) i := by
  have hU : ∀ j, transDen K a j=s*transDen K b j := by
    intro j
    unfold transDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro l _
    rw [hprop]
    ring
  have hW : ∀ j, transDen K (fun l => (a l)^2/b l) j=s^2*transDen K b j := by
    intro j
    unfold transDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro l _
    change K l j*((a l)^2/b l) = s^2*(K l j*b l)
    rw [hprop]
    field_simp [ne_of_gt (hb l)]
  have hi : ∀ j, (columnCoefficients K c a j)^2/columnCoefficients K c b j =
      c j/transDen K (fun l => (a l)^2/b l) j := by
    intro j
    rw [input_identity hK hc ha hb,hU,hW]
    field_simp [ne_of_gt hs,ne_of_gt (transDen_pos hK hb j)]
  unfold rowMap sinkhorn colDen rowDen
  apply congrArg (fun z : ℝ => r i/z)
  apply Finset.sum_congr rfl
  intro j _
  change K i j*((columnCoefficients K c a j)^2/columnCoefficients K c b j) =
    K i j*(c j/transDen K (fun l => (a l)^2/b l) j)
  rw [hi]

namespace Fixture

def K : Fin 2 → Fin 3 → ℝ := ![![1,2,4],![1,1,1]]
def r : Fin 2 → ℝ := fun _ => 1/2
def c : Fin 3 → ℝ := fun _ => 1/3
def a : Fin 2 → ℝ := ![1/2,1]
def b : Fin 2 → ℝ := ![3/2,2]
def M : Fin 2 → Fin 3 → ℝ := fun i j => a i*K i j*columnCoefficients K c a j
def v : Fin 3 → ℝ := fun j => columnCoefficients K c a j/columnCoefficients K c b j

lemma input_positive : ∀ i j, 0 < M i j := by
  intro i j
  fin_cases i <;> fin_cases j <;>
    norm_num [M,K,a,c,columnCoefficients,transDen,Fin.sum_univ_two]

lemma auxiliary_positive : ∀ j, 0 < v j := by
  intro j
  fin_cases j <;> norm_num [v,K,a,b,c,columnCoefficients,transDen,Fin.sum_univ_two]

lemma actual_direction :
    (rowUpdate M r v 0*a 0)/(rowUpdate M r v 1*a 1) = (133:ℝ)/274 := by
  norm_num [rowUpdate,rowDen,M,v,K,r,c,a,b,columnCoefficients,transDen,
    Fin.sum_univ_two,Fin.sum_univ_three]

lemma transposed_direction :
    sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) 0 /
      sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) 1 = (83:ℝ)/171 := by
  norm_num [sinkhorn,colDen,rowDen,K,r,c,a,b,Fin.sum_univ_two,Fin.sum_univ_three]

/-- A positive valid original update distinguishes the normalized directions exactly. -/
theorem valid_original_directions_differ : (∀ i j, 0 < M i j) ∧ (∀ j, 0 < v j) ∧
    (rowUpdate M r v 0*a 0)/(rowUpdate M r v 1*a 1) ≠
      sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) 0 /
        sinkhorn (fun j i => K i j) c r (fun i => (a i)^2/b i) 1 := by
  refine ⟨input_positive,auxiliary_positive,?_⟩
  rw [actual_direction,transposed_direction]
  norm_num

end Fixture

#print axioms Fixture.valid_original_directions_differ
#print axioms rowMap_eq_transposed_of_proportional
#print axioms rowMap_le_transposed
#print axioms rowMap_lt_transposed
#print axioms original_relative_row_factor
end
end BDRS.RowTransposeComparison
