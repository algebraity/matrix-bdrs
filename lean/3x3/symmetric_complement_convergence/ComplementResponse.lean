import ComplementResponseAlgebra

namespace BDRS.SymmetricComplement
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

lemma sum_three (f : Index → ℝ) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    (∑ h,f h)=f i+f j+f k := by
  fin_cases i <;> fin_cases j <;> fin_cases k <;>
    simp_all [Fin.sum_univ_succ] <;> ring

lemma rowDen_three (a : ℝ) (z : Index → ℝ) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    rowDen (kernel a) z i=(1-a)*z i+z j+z k := by
  rw [rowDen_formula,sum_three z hij hik hjk]
  ring

lemma colDen_three (a : ℝ) (z : Index → ℝ) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    colDen (kernel a) ones z i=(1-a)/rowDen (kernel a) z i+
      1/rowDen (kernel a) z j+1/rowDen (kernel a) z k := by
  rw [colDen_formula,sum_three (fun h => 1/rowDen (kernel a) z h) hij hik hjk]
  ring

lemma ordinary_eq_of_eq {a : ℝ} {z : Index → ℝ} {i j : Index}
    (h : z i=z j) : ordinary a z i=ordinary a z j := by
  have hm : rowDen (kernel a) z i=rowDen (kernel a) z j := by
    rw [rowDen_formula,rowDen_formula,h]
  rw [ordinary_formula,ordinary_formula,hm]

lemma ordinary_lt_of_lt {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) {i j : Index} (hij : z i<z j) :
    ordinary a z i<ordinary a z j := by
  have hmi := rowDen_pos (kernel_pos ha1) hz i
  have hmj := rowDen_pos (kernel_pos ha1) hz j
  have hm : rowDen (kernel a) z j<rowDen (kernel a) z i := by
    rw [rowDen_formula,rowDen_formula]
    nlinarith
  have hw : 1/rowDen (kernel a) z i<1/rowDen (kernel a) z j :=
    one_div_lt_one_div_of_lt hmj hm
  have hc : colDen (kernel a) ones z j<colDen (kernel a) ones z i := by
    rw [colDen_formula,colDen_formula]
    have hh := mul_lt_mul_of_pos_left hw ha0
    simp only [div_eq_mul_inv,one_mul] at hh ⊢
    linarith
  exact one_div_lt_one_div_of_lt (colDen_pos (kernel_pos ha1) ones_pos hz j) hc

lemma ordinary_le_iff {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) (i j : Index) :
    ordinary a z i≤ordinary a z j ↔ z i≤z j := by
  constructor
  · intro h
    by_contra hn
    have hh := ordinary_lt_of_lt ha0 ha1 hz (lt_of_not_ge hn)
    linarith
  · intro h
    rcases lt_or_eq_of_le h with hlt|heq
    · exact (ordinary_lt_of_lt ha0 ha1 hz hlt).le
    · exact (ordinary_eq_of_eq heq).le

lemma ordinary_lt_iff {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) (i j : Index) :
    ordinary a z i<ordinary a z j ↔ z i<z j := by
  constructor
  · intro h
    by_contra hn
    have hh := (ordinary_le_iff ha0 ha1 hz j i).2 (le_of_not_gt hn)
    linarith
  · exact ordinary_lt_of_lt ha0 ha1 hz

lemma ordinary_ratio_three {a : ℝ} {z : Index → ℝ} (ha1 : a<1)
    (hz : ∀ j,0<z j) {i j k : Index}
    (hij : i≠j) (hik : i≠k) (hjk : j≠k) :
    ordinary a z i/ordinary a z j=
      1+a^2*(z i-z j)*rowDen (kernel a) z k/
        ((1-a)*rowDen (kernel a) z j*rowDen (kernel a) z k+
          rowDen (kernel a) z i*rowDen (kernel a) z k+
          rowDen (kernel a) z i*rowDen (kernel a) z j) := by
  have hmi := rowDen_pos (kernel_pos ha1) hz i
  have hmj := rowDen_pos (kernel_pos ha1) hz j
  have hmk := rowDen_pos (kernel_pos ha1) hz k
  have hci := ne_of_gt (colDen_pos (kernel_pos ha1) ones_pos hz i)
  have hcj := ne_of_gt (colDen_pos (kernel_pos ha1) ones_pos hz j)
  have hD : (1-a)*rowDen (kernel a) z j*rowDen (kernel a) z k+
      rowDen (kernel a) z i*rowDen (kernel a) z k+
      rowDen (kernel a) z i*rowDen (kernel a) z j≠0 := by
    apply ne_of_gt
    have hs : 0<1-a := by linarith
    positivity
  have hdiff : rowDen (kernel a) z j=rowDen (kernel a) z i+a*(z i-z j) := by
    rw [rowDen_formula,rowDen_formula]
    ring
  have hciform := colDen_three a z hij hik hjk
  have hcjform := colDen_three a z hij.symm hjk hik
  rw [hciform] at hci
  rw [hcjform] at hcj
  change (1/colDen (kernel a) ones z i)/(1/colDen (kernel a) ones z j)=_
  rw [hciform,hcjform]
  field_simp [ne_of_gt hmi,ne_of_gt hmj,ne_of_gt hmk,hci,hcj,hD]
  rw [hdiff]
  ring

#print axioms ordinary_le_iff
#print axioms ordinary_ratio_three
end
end BDRS.SymmetricComplement
