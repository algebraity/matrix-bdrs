import PhysicalSmoothFamily

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def logJacobian (K : I → J → ℝ) (r : I → ℝ) (x : J → ℝ) : Matrix J J ℝ :=
  jacobianRows (rowProb K (fun j => Real.exp (x j)))
    (posterior r (rowProb K (fun j => Real.exp (x j))))

def logDerivative (K : I → J → ℝ) (r : I → ℝ) (x : J → ℝ) : (J → ℝ) →L[ℝ] (J → ℝ) :=
  (logJacobian K r x).mulVecLin.toContinuousLinearMap

lemma log_fderiv_row_apply {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (x v : J → ℝ) (j : J) :
    fderiv ℝ (fun y => logMap K r c y j) x v=∑ h,logJacobian K r x j h*v h := by
  have hcd : ContDiff ℝ 1 (fun y : J → ℝ => logMap K r c y j) :=
    (contDiff_pi.1 (logVector_contDiff hK hr hc)) j
  have hd : HasFDerivAt (fun y : J → ℝ => logMap K r c y j)
      (fderiv ℝ (fun y => logMap K r c y j) x) x :=
    (hcd.differentiable (by norm_num) x).hasFDerivAt
  have hline : HasDerivAt (fun t : ℝ => x+t • v) v 0 := by
    convert! ((hasDerivAt_id (0:ℝ)).smul_const v).const_add x using 1 <;> simp
  have hh := hd.comp_hasDerivAt_of_eq (0:ℝ) hline (by simp)
  have hdir : HasDerivAt (fun t : ℝ => logMap K r c (fun h => x h+t*v h) j)
      (fderiv ℝ (fun y => logMap K r c y j) x v) 0 := by
    convert! hh using 1
  have hold := logMap_path_derivative (c:=c) x v 0 hK hr j
  have he : expPath x v 0=(fun h => Real.exp (x h)) := by
    funext h
    simp [expPath]
  rw [he] at hold
  exact hdir.unique hold

/-- The old exact path derivatives identify the full physical Frechet derivative,
after actual C1 regularity has been derived. No directional-only differentiability
premise is used to infer a Frechet derivative. -/
theorem logVector_hasFDerivAt {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (x : J → ℝ) :
    HasFDerivAt (fun y => logMap K r c y) (logDerivative K r x) x := by
  apply hasFDerivAt_pi''
  intro j
  have hcd : ContDiff ℝ 1 (fun y : J → ℝ => logMap K r c y j) :=
    (contDiff_pi.1 (logVector_contDiff hK hr hc)) j
  have heq : (ContinuousLinearMap.proj j).comp (logDerivative K r x)=
      fderiv ℝ (fun y => logMap K r c y j) x := by
    ext v
    change (∑ h,logJacobian K r x j h*v h)=_
    exact (log_fderiv_row_apply hK hr hc x v j).symm
  rw [heq]
  exact (hcd.differentiable (by norm_num) x).hasFDerivAt

theorem logJacobian_positive {K : I → J → ℝ} {r : I → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (x : J → ℝ) (j h : J) :
    0<logJacobian K r x j h := by
  unfold logJacobian jacobianRows
  apply Finset.sum_pos _ Finset.univ_nonempty
  intro i _
  rw [posterior_rowProb hK hr (fun _ => Real.exp_pos _)]
  exact mul_pos
    (div_pos (mul_pos (hr i) (hK i j))
      (mul_pos (rowDen_pos hK (fun _ => Real.exp_pos _) i)
        (colDen_pos hK hr (fun _ => Real.exp_pos _) j)))
    (rowProb_pos hK (fun _ => Real.exp_pos _) i h)

theorem logJacobian_row_sum {K : I → J → ℝ} {r : I → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (x : J → ℝ) (j : J) :
    ∑ h,logJacobian K r x j h=1 :=
  jacobian_row_sum (rowProb_sum hK (fun _ => Real.exp_pos _))
    (posterior_sum hr (rowProb_pos hK (fun _ => Real.exp_pos _))) j

#print axioms logVector_hasFDerivAt
#print axioms logJacobian_positive
#print axioms logJacobian_row_sum
end
end BDRS.RankTwoNeighborhood
