import PencilAlgebra
import Mathlib.Analysis.Matrix.Order

namespace BDRS.StrictHermite
open Matrix
open scoped MatrixOrder ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {N : Type*} [Fintype N] [DecidableEq N]

/-- A positive definite mass matrix has an invertible symmetric square root. -/
theorem positive_square_root {B : Matrix N N ℝ} (hB : B.PosDef) :
    ∃ L : Matrix N N ℝ, L.PosDef ∧ L * L = B := by
  have hnn := hB.posSemidef.nonneg
  refine ⟨CFC.sqrt B, ?_, CFC.sqrt_mul_sqrt_self B hnn⟩
  exact (CFC.sqrt_nonneg B).posSemidef.posDef_iff_isUnit.mpr
    ((CFC.isUnit_sqrt_iff B hnn).mpr hB.isUnit)

/-- Congruence by the inverse square root gives an identity mass matrix. -/
theorem whitening_matrices {A B : Matrix N N ℝ} (hA : A.PosDef) (hB : B.PosDef) :
    ∃ S C : Matrix N N ℝ, S.PosDef ∧ C.PosDef ∧
      S * B * S = 1 ∧ C = S * A * S := by
  obtain ⟨L, hL, hLL⟩ := positive_square_root hB
  let S := L⁻¹
  have hS : S.PosDef := hL.inv
  have hiL : L⁻¹ * L = 1 := Matrix.nonsing_inv_mul L
    ((Matrix.isUnit_iff_isUnit_det L).mp hL.isUnit)
  have hLi : L * L⁻¹ = 1 := Matrix.mul_nonsing_inv L
    ((Matrix.isUnit_iff_isUnit_det L).mp hL.isUnit)
  refine ⟨S, S * A * S, hS, ?_, ?_, rfl⟩
  · simpa only [Matrix.star_eq_conjTranspose, hS.isHermitian.eq] using
      (hS.isUnit.posDef_star_right_conjugate_iff.mpr hA)
  · dsimp [S]
    rw [← hLL]
    calc
      L⁻¹ * (L * L) * L⁻¹ = (L⁻¹ * L) * (L * L⁻¹) := by noncomm_ring
      _ = 1 := by rw [hiL, hLi, one_mul]

/-- Congruence is an exact identity for every real pencil parameter. -/
theorem whitened_pencil {A B S C : Matrix N N ℝ}
    (hSB : S * B * S = 1) (hC : C = S * A * S) (x : ℝ) :
    S * pencil A B x * S = C + x • (1 : Matrix N N ℝ) := by
  simp only [pencil, mul_add, add_mul, Matrix.mul_smul, Matrix.smul_mul]
  rw [← hC, hSB]

theorem congruence_inverse {P S : Matrix N N ℝ} (hP : P.PosDef) (hS : S.PosDef) :
    (S * P * S)⁻¹ = S⁻¹ * P⁻¹ * S⁻¹ := by
  letI := Classical.choice hP.isUnit.nonempty_invertible
  letI := Classical.choice hS.isUnit.nonempty_invertible
  simp only [Matrix.mul_inv_rev, mul_assoc]

theorem undo_congruence_inverse {P S : Matrix N N ℝ} (hP : P.PosDef) (hS : S.PosDef) :
    P⁻¹ = S * (S * P * S)⁻¹ * S := by
  have hSi : S * S⁻¹ = 1 := Matrix.mul_nonsing_inv S
    ((Matrix.isUnit_iff_isUnit_det S).mp hS.isUnit)
  have hiS : S⁻¹ * S = 1 := Matrix.nonsing_inv_mul S
    ((Matrix.isUnit_iff_isUnit_det S).mp hS.isUnit)
  rw [congruence_inverse hP hS]
  calc
    P⁻¹ = (S*S⁻¹)*P⁻¹*(S⁻¹*S) := by rw [hSi,hiS,one_mul,mul_one]
    _ = S*(S⁻¹*P⁻¹*S⁻¹)*S := by noncomm_ring

lemma symmetric_dot {S : Matrix N N ℝ} (hS : S.IsHermitian) (u v : N → ℝ) :
    u ⬝ᵥ (S *ᵥ v) = (S *ᵥ u) ⬝ᵥ v := by
  rw [Matrix.dotProduct_mulVec, ← Matrix.mulVec_transpose]
  have hT : Sᵀ = S := by simpa only [Matrix.conjTranspose_eq_transpose_of_trivial] using hS.eq
  rw [hT]

theorem whitened_value {A B S C : Matrix N N ℝ}
    (hA : A.PosDef) (hB : B.PosDef) (hS : S.PosDef)
    (hSB : S*B*S=1) (hC : C=S*A*S) (v : N → ℝ) {x : ℝ} (hx : 0<x) :
    pencilValue A B v x = pencilValue C 1 (S *ᵥ v) x := by
  have hD : S*pencil A B x*S = pencil C 1 x := whitened_pencil hSB hC x
  unfold pencilValue
  rw [undo_congruence_inverse (pencil_posDef hA hB hx) hS, hD]
  simp only [← Matrix.mulVec_mulVec]
  exact symmetric_dot hS.isHermitian _ _

theorem whitened_jet {A B S C : Matrix N N ℝ}
    (hA : A.PosDef) (hB : B.PosDef) (hS : S.PosDef)
    (hSB : S*B*S=1) (hC : C=S*A*S) (v : N → ℝ) {x : ℝ} (hx : 0<x) :
    pencilJet A B v x = pencilJet C 1 (S *ᵥ v) x := by
  have hD : S*pencil A B x*S = pencil C 1 x := whitened_pencil hSB hC x
  unfold pencilJet
  rw [undo_congruence_inverse (pencil_posDef hA hB hx) hS, hD]
  simp only [← Matrix.mulVec_mulVec, Matrix.one_mulVec]
  generalize (pencil C 1 x)⁻¹ *ᵥ (S *ᵥ v) = u
  rw [← symmetric_dot hS.isHermitian u (B *ᵥ (S *ᵥ u))]
  simp only [Matrix.mulVec_mulVec]
  rw [← mul_assoc, hSB, Matrix.one_mulVec]

theorem whitened_mass {B S : Matrix N N ℝ} (hB : B.PosDef) (hS : S.PosDef)
    (hSB : S*B*S=1) (v : N → ℝ) :
    v ⬝ᵥ (B⁻¹ *ᵥ v) = (S *ᵥ v) ⬝ᵥ (S *ᵥ v) := by
  rw [undo_congruence_inverse hB hS, hSB]
  simp only [inv_one, mul_one, ← Matrix.mulVec_mulVec]
  exact symmetric_dot hS.isHermitian _ _

#print axioms positive_square_root
#print axioms whitening_matrices
#print axioms whitened_pencil
#print axioms congruence_inverse
#print axioms whitened_value
#print axioms whitened_jet
#print axioms whitened_mass
end
end BDRS.StrictHermite
