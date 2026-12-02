import ContinuationFiveFourIntegerChecks

namespace BDRS.ContinuationFiveFour
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000

lemma K_pos (i : Rows) (j : Cols) : 0 < K i j :=
  div_pos (by exact_mod_cast kernelNum_pos i j) (by exact_mod_cast kernelDen_pos i)
lemma r_pos (i : Rows) : 0 < r i :=
  div_pos (by exact_mod_cast massNum_pos i) (by exact_mod_cast massDen_pos)
lemma c_pos (j : Cols) : 0 < c j :=
  div_pos (by exact_mod_cast columnNum_pos j) (by exact_mod_cast columnDen_pos)
lemma center_pos (t : Times) (j : Cols) : 0 < center t j :=
  div_pos (by exact_mod_cast centerNum_pos t j) (by exact_mod_cast centerDen_pos t j)
lemma centerInput_pos (t : Times) (j : Cols) : 0 < centerInput t j :=
  div_pos (by exact_mod_cast inputNum_pos t j) (by exact_mod_cast inputDen_pos t)
lemma P_pos (t : Times) (i : Rows) (j : Cols) : 0 < P t i j :=
  div_pos (by exact_mod_cast probNum_pos t i j) (by exact_mod_cast probDen_pos t i)
lemma prefactor_pos (t : Times) (j : Fin 3) : 0 < prefactor t j :=
  div_pos (by exact_mod_cast prefactorNum_pos t j) (by exact_mod_cast prefactorDen_pos t j)

lemma r_sum : (∑ i, r i) = 1 := by
  have hs : (∑ i, (massNum i : ℝ)) = (massDen : ℝ) := by exact_mod_cast mass_sum
  simp only [r]
  rw [← Finset.sum_div, hs, div_self (ne_of_gt (show (0:ℝ) < massDen by exact_mod_cast massDen_pos))]

lemma c_sum : (∑ j, c j) = 1 := by
  have hs : (∑ j, (columnNum j : ℝ)) = (columnDen : ℝ) := by exact_mod_cast column_sum
  simp only [c]
  rw [← Finset.sum_div, hs, div_self (ne_of_gt (show (0:ℝ) < columnDen by exact_mod_cast columnDen_pos))]

lemma P_sum (t : Times) (i : Rows) : (∑ j, P t i j) = 1 := by
  have hs : (∑ j, (probNum t i j : ℝ)) = (probDen t i : ℝ) := by exact_mod_cast prob_sum t i
  simp only [P]
  rw [← Finset.sum_div, hs,
    div_self (ne_of_gt (show (0:ℝ) < probDen t i by exact_mod_cast probDen_pos t i))]

lemma Hmass_pos (t : Times) (j : Cols) : 0 < Hmass t j :=
  Finset.sum_pos (fun i _ => mul_pos (r_pos i) (P_pos t i j)) Finset.univ_nonempty

lemma W_pos (t : Times) (j : Cols) (i : Rows) : 0 < W t j i :=
  div_pos (mul_pos (r_pos i) (P_pos t i j)) (Hmass_pos t j)

lemma W_sum (t : Times) (j : Cols) : (∑ i, W t j i) = 1 := by
  unfold W
  rw [← Finset.sum_div]
  exact div_self (ne_of_gt (Hmass_pos t j))

lemma A_pos (t : Times) (j : Fin 3) : 0 < A t j :=
  mul_pos (prefactor_pos t j) (div_pos (Hmass_pos t 3) (Hmass_pos t _))

lemma center_last (t : Times) : center t 3 = 1 := by
  unfold center
  rw [center_anchor, div_self (ne_of_gt (show (0:ℝ) < centerDen t 3 by exact_mod_cast centerDen_pos t 3))]

lemma center_input_relation (t : Times) (j : Cols) :
    centerInput t j = (center t j)^2/center (t-1) j := by
  have hh : (inputNum t j : ℝ)*(centerDen t j : ℝ)^2*(centerNum (t-1) j : ℝ) =
      (inputDen t : ℝ)*(centerNum t j : ℝ)^2*(centerDen (t-1) j : ℝ) := by
    exact_mod_cast input_cross t j
  unfold centerInput center
  field_simp [ne_of_gt (show (0:ℝ) < inputDen t by exact_mod_cast inputDen_pos t),
    ne_of_gt (show (0:ℝ) < centerDen t j by exact_mod_cast centerDen_pos t j),
    ne_of_gt (show (0:ℝ) < centerDen (t-1) j by exact_mod_cast centerDen_pos (t-1) j),
    ne_of_gt (show (0:ℝ) < centerNum (t-1) j by exact_mod_cast centerNum_pos (t-1) j)]
  nlinarith [hh]

lemma kernel_center_product (t : Times) (i : Rows) (j : Cols) :
    K i j*centerInput t j = (probNum t i j : ℝ)/((kernelDen i : ℝ)*inputDen t) := by
  unfold K centerInput
  rw [div_mul_div_comm]
  congr 1
  exact_mod_cast (prob_product t i j).symm

lemma rowDen_center (t : Times) (i : Rows) :
    rowDen K (centerInput t) i = (probDen t i : ℝ)/((kernelDen i : ℝ)*inputDen t) := by
  unfold rowDen
  simp_rw [kernel_center_product]
  rw [← Finset.sum_div]
  congr 1
  exact_mod_cast prob_sum t i

lemma P_actual (t : Times) (i : Rows) (j : Cols) :
    P t i j = K i j*centerInput t j/rowDen K (centerInput t) i := by
  rw [kernel_center_product, rowDen_center]
  unfold P
  field_simp [ne_of_gt (show (0:ℝ) < kernelDen i by exact_mod_cast kernelDen_pos i),
    ne_of_gt (show (0:ℝ) < inputDen t by exact_mod_cast inputDen_pos t),
    ne_of_gt (show (0:ℝ) < probDen t i by exact_mod_cast probDen_pos t i)]

lemma colDen_center (t : Times) (j : Cols) :
    colDen K r (centerInput t) j = Hmass t j/centerInput t j := by
  unfold colDen Hmass
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  rw [P_actual]
  field_simp [ne_of_gt (centerInput_pos t j),
    ne_of_gt (rowDen_pos K_pos (centerInput_pos t) i)]
  <;> ring

lemma prefactor_actual (t : Times) (j : Fin 3) :
    prefactor t j = (c ⟨j.val, by omega⟩/c 3)*centerInput t ⟨j.val, by omega⟩/
      (centerInput t 3*center (t+1) ⟨j.val, by omega⟩) := by
  have hh : (prefactorNum t j : ℝ)*(columnNum 3 : ℝ)*(inputNum t 3 : ℝ)*
      (centerNum (t+1) ⟨j.val, by omega⟩ : ℝ) =
      (prefactorDen t j : ℝ)*(columnNum ⟨j.val, by omega⟩ : ℝ)*(inputNum t ⟨j.val, by omega⟩ : ℝ)*
      (centerDen (t+1) ⟨j.val, by omega⟩ : ℝ) := by
    exact_mod_cast prefactor_cross t j
  unfold prefactor centerInput center c
  field_simp [ne_of_gt (show (0:ℝ) < prefactorDen t j by exact_mod_cast prefactorDen_pos t j),
    ne_of_gt (show (0:ℝ) < columnDen by exact_mod_cast columnDen_pos),
    ne_of_gt (show (0:ℝ) < columnNum 3 by exact_mod_cast columnNum_pos 3),
    ne_of_gt (show (0:ℝ) < inputDen t by exact_mod_cast inputDen_pos t),
    ne_of_gt (show (0:ℝ) < inputNum t 3 by exact_mod_cast inputNum_pos t 3),
    ne_of_gt (show (0:ℝ) < centerDen (t+1) ⟨j.val, by omega⟩ by exact_mod_cast centerDen_pos (t+1) ⟨j.val, by omega⟩),
    ne_of_gt (show (0:ℝ) < centerNum (t+1) ⟨j.val, by omega⟩ by exact_mod_cast centerNum_pos (t+1) ⟨j.val, by omega⟩)]
  nlinarith [hh]

#print axioms P_actual
#print axioms center_input_relation
#print axioms prefactor_actual
end
end BDRS.ContinuationFiveFour
