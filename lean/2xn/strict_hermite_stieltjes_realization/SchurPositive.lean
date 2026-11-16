import HermitePencilData

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [DecidableEq I]

lemma augment_isHermitian (h : ℝ) (r : I → ℝ) {G : Matrix I I ℝ}
    (hG : G.IsHermitian) : (augment h r G).IsHermitian := by
  apply Matrix.ext
  intro i j
  cases i <;> cases j <;>
    simp only [Matrix.conjTranspose_apply, augment, star_trivial]
  simpa only [star_trivial] using hG.apply _ _

lemma augment_quadratic (h : ℝ) (r : I → ℝ) (G : Matrix I I ℝ)
    (z : Option I → ℝ) :
    z ⬝ᵥ (augment h r G *ᵥ z) =
      h * z none ^ 2 + 2 * z none * (r ⬝ᵥ (fun i => z (some i))) +
        (fun i => z (some i)) ⬝ᵥ (G *ᵥ (fun i => z (some i))) := by
  simp only [dotProduct, Matrix.mulVec, Fintype.sum_option, augment, mul_add,
    Finset.sum_add_distrib]
  have hs : (∑ i, z (some i) * (r i * z none)) =
      z none * ∑ i, r i * z (some i) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i hi
    ring
  rw [hs]
  ring

/-- The Schur completion uses a unit positive remainder, not an assumed extra LMI. -/
theorem schur_augment_posDef {G : Matrix I I ℝ} (hG : G.PosDef) (r : I → ℝ) :
    (augment (r ⬝ᵥ (G⁻¹ *ᵥ r)+1) r G).PosDef := by
  let w := G⁻¹ *ᵥ r
  letI := Classical.choice hG.isUnit.nonempty_invertible
  have hw : G *ᵥ w = r := by
    dsimp [w]
    rw [Matrix.mulVec_mulVec, Matrix.mul_nonsing_inv G
      ((Matrix.isUnit_iff_isUnit_det G).mp hG.isUnit), Matrix.one_mulVec]
  apply Matrix.PosDef.of_dotProduct_mulVec_pos (augment_isHermitian _ _ hG.isHermitian)
  intro z hz
  let u : I → ℝ := fun i => z (some i)
  let y : I → ℝ := u + z none • w
  have hsym : w ⬝ᵥ (G *ᵥ u) = u ⬝ᵥ (G *ᵥ w) := by
    simpa only [star_trivial] using hG.isHermitian.star_dotProduct_mulVec_comm w u
  have hquad : z ⬝ᵥ (augment (r ⬝ᵥ (G⁻¹ *ᵥ r)+1) r G *ᵥ z) =
      z none ^ 2 + y ⬝ᵥ (G *ᵥ y) := by
    rw [augment_quadratic]
    dsimp [y]
    simp only [Matrix.mulVec_add, Matrix.mulVec_smul, add_dotProduct,
      dotProduct_add, smul_dotProduct, dotProduct_smul]
    rw [hsym, hw]
    change (r ⬝ᵥ w+1)*z none^2+2*z none*(r ⬝ᵥ u)+u ⬝ᵥ (G *ᵥ u) = _
    rw [dotProduct_comm u r, dotProduct_comm w r]
    ring
  simp only [star_trivial]
  rw [hquad]
  have hyNN : 0 ≤ y ⬝ᵥ (G *ᵥ y) := by
    simpa only [star_trivial] using hG.posSemidef.dotProduct_mulVec_nonneg y
  by_cases ht : z none = 0
  · have hy : y ≠ 0 := by
      intro he
      apply hz
      funext j
      cases j with
      | none => exact ht
      | some i =>
          have hh := congrFun he i
          simpa [y, u, ht] using hh
    have hpos : 0 < y ⬝ᵥ (G *ᵥ y) := by
      simpa only [star_trivial] using hG.dotProduct_mulVec_pos hy
    nlinarith [sq_nonneg (z none)]
  · exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero ht) hyNN

theorem hermiteA_posDef {R : ℝ} {x q d : I → ℝ}
    (hG : Matrix.PosDef (loewner1 x q d)) :
    (hermiteA
      ((fun i => R-x i*q i) ⬝ᵥ ((loewner1 x q d)⁻¹ *ᵥ (fun i => R-x i*q i))+1)
      R x q d).PosDef :=
  schur_augment_posDef hG _

#print axioms schur_augment_posDef
#print axioms hermiteA_posDef
end
end BDRS.StrictHermite
