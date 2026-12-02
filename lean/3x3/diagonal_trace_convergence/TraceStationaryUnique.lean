import TraceSmoothBounds

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000

/-- Strict physical curvature gives uniqueness on the mean-zero plane.
No fixed point, curvature criterion, diagonal or convergence premise is used. -/
theorem actual_gradient_zero_unique {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) {x y : Vec} (hx : MeanZero x) (hy : MeanZero y)
    (hGx : physicalGradient K x=0) (hGy : physicalGradient K y=0) : x=y := by
  by_contra hne
  let v := y-x
  have hv : MeanZero v := by
    change (∑ j,(y j-x j))=0
    rw [Finset.sum_sub_distrib,hy,hx]
    ring
  have hvne : v≠0 := sub_ne_zero.2 (Ne.symm hne)
  have hstrict : StrictMono (fun t : ℝ => inner ℝ (physicalGradient K (x+t • v)) v) := by
    apply strictMono_of_deriv_pos
    intro t
    rw [(actual_gradient_line_inner_deriv hK x v t).deriv]
    have heq : inner ℝ (physicalHessian K (x+t • v) v) v=
        inner ℝ v (physicalHessian K (x+t • v) v) := real_inner_comm _ _
    rw [heq,hessian_quadratic]
    exact actual_probability_curvature_pos hK (profile_pos _) hv hvne
  have hxy : x+v=y := by dsimp [v]; abel
  have hh := hstrict (by norm_num : (0:ℝ)<1)
  have hbad : (0:ℝ)<0 := by
    simpa only [zero_smul,add_zero,one_smul,hxy,hGx,hGy,inner_zero_left] using hh
  exact (lt_irrefl (0:ℝ)) hbad

#print axioms actual_gradient_zero_unique
end
end BDRS.DiagonalTrace
