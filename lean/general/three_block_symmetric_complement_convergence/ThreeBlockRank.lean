import ThreeBlockParameters
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace BDRS.ThreeBlockComplement
open BDRS.SymmetricComplement Matrix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

def rowIndicator : Matrix I Index ℝ := fun i u => if D.pi i=u then D.d i else 0
def columnFactor : Matrix Index J ℝ := fun u j => kernel D.a u (D.tau j)*D.e j

lemma matrix_factorization : (Matrix.of D.matrix)=D.rowIndicator*D.columnFactor := by
  classical
  ext i j
  symm
  change (∑ u,(if D.pi i=u then D.d i else 0)*(kernel D.a u (D.tau j)*D.e j))=
    D.d i*kernel D.a (D.pi i) (D.tau j)*D.e j
  rw [Finset.sum_eq_single (D.pi i)]
  · simp only [ite_true]
    ring
  · intro u _ hu
    simp only [if_neg (Ne.symm hu),zero_mul]
  · intro h
    exact (h (Finset.mem_univ _)).elim

theorem rank_le_three : Matrix.rank (Matrix.of D.matrix)≤3 := by
  rw [D.matrix_factorization]
  have h := Matrix.rank_mul_le_left D.rowIndicator D.columnFactor
  have hb : Matrix.rank D.rowIndicator≤3 := by
    simpa using Matrix.rank_le_card_width D.rowIndicator
  exact h.trans hb

/-- Surjective actual blocks exhibit a positive selected minor. The rank
is DERIVED, and is not a hypothesis of the convergence theorem. -/
theorem rank_eq_three (ha : 0<D.a) : Matrix.rank (Matrix.of D.matrix)=3 := by
  classical
  let i : Index → I := fun u => Classical.choose (D.pi_surj u)
  let j : Index → J := fun v => Classical.choose (D.tau_surj v)
  have hi (u : Index) : D.pi (i u)=u := Classical.choose_spec (D.pi_surj u)
  have hj (v : Index) : D.tau (j v)=v := Classical.choose_spec (D.tau_surj v)
  have hminor : Matrix.submatrix (Matrix.of D.matrix) i j=
      Matrix.of (fun u v => D.d (i u)*kernel D.a u v*D.e (j v)) := by
    ext u v
    change D.d (i u)*kernel D.a (D.pi (i u)) (D.tau (j v))*D.e (j v)=_
    rw [hi,hj]
    rfl
  have hdet : (Matrix.submatrix (Matrix.of D.matrix) i j).det=
      (∏ u,D.d (i u))*((3-D.a)*D.a^2)*(∏ v,D.e (j v)) := by
    rw [hminor,Matrix.det_fin_three]
    norm_num [Fin.prod_univ_succ,kernel]
    ring
  have hp : 0<(Matrix.submatrix (Matrix.of D.matrix) i j).det := by
    rw [hdet]
    exact mul_pos (mul_pos (Finset.prod_pos (fun u _ => D.d_pos (i u)))
      (mul_pos D.sum_pos (sq_pos_of_pos ha))) (Finset.prod_pos (fun v _ => D.e_pos (j v)))
  have hlow : 3≤Matrix.rank (Matrix.of D.matrix) := by
    have hh := Matrix.rank_submatrix_le (Matrix.of D.matrix) i j
    rw [Matrix.rank_of_det_ne_zero (ne_of_gt hp)] at hh
    simpa using hh
  exact le_antisymm D.rank_le_three hlow

#print axioms rank_le_three
#print axioms rank_eq_three
end Data
end
end BDRS.ThreeBlockComplement
