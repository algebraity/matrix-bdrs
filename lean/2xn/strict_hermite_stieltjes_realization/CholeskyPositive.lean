import FiniteHermiteWitness
import Mathlib.LinearAlgebra.Matrix.Block

namespace BDRS.StrictHermite
open Matrix
open scoped ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {N : Type*} [Fintype N] [DecidableEq N] [LinearOrder N]

/-- Lower triangular positive-diagonal factors supply the strict matrix hypotheses. -/
theorem cholesky_posDef {M L : Matrix N N ℝ} (htri : L.IsLowerTriangular)
    (hdiag : ∀ i, 0<L i i) (hfactor : M=L*Lᵀ) : M.PosDef := by
  have hd : L.det≠0 := htri.det_ne_zero_iff.mpr (fun i => ne_of_gt (hdiag i))
  have hu : IsUnit L := (Matrix.isUnit_iff_isUnit_det L).mpr (isUnit_iff_ne_zero.mpr hd)
  have hh := hu.posDef_star_right_conjugate_iff.mpr (Matrix.PosDef.one (n:=N) (R:=ℝ))
  simpa only [mul_one,Matrix.star_eq_conjTranspose,
    Matrix.conjTranspose_eq_transpose_of_trivial,← hfactor] using hh

#print axioms cholesky_posDef
end
end BDRS.StrictHermite
