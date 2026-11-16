import PencilWhitening

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {N : Type*} [Fintype N] [DecidableEq N]

lemma unitary_dot (U : Matrix.unitaryGroup N ℝ) (z b : N → ℝ) :
    z ⬝ᵥ ((U : Matrix N N ℝ) *ᵥ b) =
      (star (U : Matrix N N ℝ) *ᵥ z) ⬝ᵥ b := by
  rw [Matrix.dotProduct_mulVec]
  congr 1
  simp only [Matrix.star_eq_conjTranspose,
    Matrix.conjTranspose_eq_transpose_of_trivial, Matrix.mulVec_transpose]

lemma unitary_norm (U : Matrix.unitaryGroup N ℝ) (b : N → ℝ) :
    ((U : Matrix N N ℝ) *ᵥ b) ⬝ᵥ ((U : Matrix N N ℝ) *ᵥ b) = b ⬝ᵥ b := by
  rw [unitary_dot, Matrix.mulVec_mulVec, Unitary.coe_star_mul_self, Matrix.one_mulVec]

/-- The ordinary positive spectral resolvent gives both value and jet with one mass vector. -/
theorem spectral_moments {C : Matrix N N ℝ} (hC : C.PosDef) (z : N → ℝ) :
    ∃ s c : N → ℝ,
      (∀ i, 0<s i) ∧ (∀ i, 0≤c i) ∧
      (∑ i, c i)=z ⬝ᵥ z ∧
      ∀ x : ℝ, 0<x →
        pencilValue C 1 z x = ∑ i, c i/(x+s i) ∧
        pencilJet C 1 z x = ∑ i, c i/(x+s i)^2 := by
  let U := hC.isHermitian.eigenvectorUnitary
  let s := hC.isHermitian.eigenvalues
  let a : N → ℝ := star (U : Matrix N N ℝ) *ᵥ z
  have hUstar : (U : Matrix N N ℝ)*star (U : Matrix N N ℝ)=1 :=
    Unitary.coe_mul_star_self U
  have hstarU : star (U : Matrix N N ℝ)*(U : Matrix N N ℝ)=1 :=
    Unitary.coe_star_mul_self U
  have hspec : C = (U : Matrix N N ℝ)*Matrix.diagonal s*
      star (U : Matrix N N ℝ) := by
    simpa [U,s,Unitary.conjStarAlgAut_apply] using hC.isHermitian.spectral_theorem
  have hUa : (U : Matrix N N ℝ)*ᵥ a=z := by
    dsimp [a]
    rw [Matrix.mulVec_mulVec,hUstar,Matrix.one_mulVec]
  refine ⟨s,fun i => a i^2,fun i => hC.eigenvalues_pos i,fun i => sq_nonneg _,?_,?_⟩
  · rw [← hUa,unitary_norm]
    simp only [dotProduct,pow_two]
  · intro x hx
    let b : N → ℝ := fun i => a i/(x+s i)
    have hs : ∀ i, x+s i ≠ 0 := fun i => ne_of_gt (add_pos hx (hC.eigenvalues_pos i))
    have hDb : (Matrix.diagonal s+x • (1 : Matrix N N ℝ))*ᵥ b=a := by
      ext i
      simp only [Matrix.add_mulVec, Matrix.mulVec_diagonal, Matrix.smul_mulVec,
        Matrix.one_mulVec, Pi.add_apply, Pi.smul_apply, smul_eq_mul,b]
      field_simp [hs i] <;> ring
    have hP : pencil C 1 x *ᵥ ((U : Matrix N N ℝ)*ᵥ b)=z := by
      rw [pencil, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
      rw [hspec]
      simp only [← Matrix.mulVec_mulVec]
      rw [Matrix.mulVec_mulVec b, hstarU, Matrix.one_mulVec]
      rw [← Matrix.mulVec_smul, ← Matrix.mulVec_add]
      have hDb' : Matrix.diagonal s*ᵥ b+x • b=a := by
        simpa only [Matrix.add_mulVec,Matrix.smul_mulVec,Matrix.one_mulVec] using hDb
      rw [hDb',hUa]
    have h1 : (1 : Matrix N N ℝ).PosDef := Matrix.PosDef.one
    letI := Classical.choice (pencil_posDef hC h1 hx).isUnit.nonempty_invertible
    have hres : (pencil C 1 x)⁻¹*ᵥ z=(U : Matrix N N ℝ)*ᵥ b :=
      Matrix.inv_mulVec_eq_vec hP.symm
    constructor
    · unfold pencilValue
      rw [hres,unitary_dot]
      change a ⬝ᵥ b=∑ i, a i^2/(x+s i)
      apply Finset.sum_congr rfl
      intro i hi
      dsimp [b]
      field_simp [hs i] <;> ring
    · unfold pencilJet
      rw [hres]
      dsimp only
      rw [Matrix.one_mulVec,unitary_norm]
      change b ⬝ᵥ b=∑ i, a i^2/(x+s i)^2
      apply Finset.sum_congr rfl
      intro i hi
      dsimp [b]
      field_simp [hs i] <;> ring

#print axioms spectral_moments
end
end BDRS.StrictHermite
