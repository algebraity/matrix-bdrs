import Witness24Reduced

namespace BDRS.Cycle.Witness24Reduced
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def rowPerm (k : C6) : Rows ≃ Rows where
  toFun := rowShift k
  invFun := rowShift (-k)
  left_inv := by intro i; fin_cases k <;> fin_cases i <;> decide
  right_inv := by intro i; fin_cases k <;> fin_cases i <;> decide

lemma block_rot (k : C6) (i : Rows) : block (rowPerm k i) = block i := by
  fin_cases k <;> fin_cases i <;> decide

lemma r_rot (k : C6) (i : Rows) : r (rowPerm k i) = r i := by
  unfold r
  rw [block_rot]

lemma K_rot (k : C6) (i : Rows) (j : C6) : K i j = K (rowPerm k i) (j-k) := by
  unfold K
  congr 1
  fin_cases k <;> fin_cases i <;> fin_cases j <;> decide

def rot (k : C6) (v : C6 → ℝ) (j : C6) : ℝ := v (j-k)

lemma rowDen_rot (k : C6) (i : Rows) :
    rowDen K (rot k z) i = rowDen K z (rowPerm k i) := by
  unfold rowDen
  apply Fintype.sum_equiv (Equiv.subRight k)
  intro j
  change K i j*z (j-k) = K (rowPerm k i) (j-k)*z (j-k)
  rw [K_rot]

lemma colDen_rot (k j : C6) :
    colDen K r (rot k z) j = colDen K r z (j-k) := by
  unfold colDen
  apply Fintype.sum_equiv (rowPerm k)
  intro i
  change K i j*(r i/rowDen K (rot k z) i) =
    K (rowPerm k i) (j-k)*(r (rowPerm k i)/rowDen K z (rowPerm k i))
  rw [rowDen_rot,r_rot,K_rot]

lemma sinkhorn_rot (k j : C6) : sinkhorn K r c (rot k z) j = alpha*rot k q j := by
  unfold sinkhorn
  rw [colDen_rot]
  exact base_sinkhorn (j-k)

#print axioms sinkhorn_rot
end
end BDRS.Cycle.Witness24Reduced
