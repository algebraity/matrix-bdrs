import BalancedSymmetric
import PositiveStochasticSpectrum

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 250000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def columnMeanLinear (c : J → ℝ) : EuclideanSpace ℝ J →ₗ[ℝ] ℝ where
  toFun x := ∑ j,Real.sqrt (c j)*x j
  map_add' x y := by
    change (∑ j,Real.sqrt (c j)*(x j+y j))=_
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib]
  map_smul' a x := by
    change (∑ j,Real.sqrt (c j)*(a*x j))=a*(∑ j,Real.sqrt (c j)*x j)
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring

def columnMeanZero (c : J → ℝ) : Submodule ℝ (EuclideanSpace ℝ J) := (columnMeanLinear c).ker

theorem balancedGram_mean_preserved [DecidableEq J]
    {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j)
    (x : EuclideanSpace ℝ J) :
    columnMeanLinear c ((balancedGram P r c).toEuclideanLin x)=columnMeanLinear c x := by
  have hsym : ∀ j h,balancedGram P r c j h=balancedGram P r c h j := by
    intro j h
    simpa only [star_trivial] using (balancedGram_posSemidef P r c).isHermitian.apply h j
  change (∑ j,Real.sqrt (c j)*(∑ h,balancedGram P r c j h*x h))=
    ∑ j,Real.sqrt (c j)*x j
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro h _
  calc
    (∑ j,Real.sqrt (c j)*(balancedGram P r c j h*x h))=
        (∑ j,balancedGram P r c h j*Real.sqrt (c j))*x h := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro j _
      rw [hsym j h]
      ring
    _ =Real.sqrt (c h)*x h := by rw [balancedGram_root_fixed hr hc hrow hcol]

def balancedMeanOperator [DecidableEq J]
    (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    columnMeanZero c →ₗ[ℝ] columnMeanZero c :=
  ((balancedGram P r c).toEuclideanLin).restrict (by
    intro x hx
    change columnMeanLinear c ((balancedGram P r c).toEuclideanLin x)=0
    rw [balancedGram_mean_preserved hr hc hrow hcol]
    exact hx)

theorem balancedMeanOperator_positive [DecidableEq J]
    (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ)
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    (balancedMeanOperator P r c hr hc hrow hcol).IsPositive := by
  have hg := balancedGram_operator_positive P r c
  constructor
  · intro x y
    exact hg.isSymmetric (x:EuclideanSpace ℝ J) (y:EuclideanSpace ℝ J)
  · intro x
    exact hg.2 (x:EuclideanSpace ℝ J)

/-- Strict positivity forces EVERY projective eigenvalue below one; the
nonnegative lower bound is separately supplied by the actual Gram structure. -/
theorem balancedMean_eigenvalue_lt_one [DecidableEq J]
    {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hP : ∀ i j,0<P i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j)
    {x : columnMeanZero c} {l : ℝ} (hx : x≠0)
    (heig : balancedMeanOperator P r c hr hc hrow hcol x=l • x) : l<1 := by
  let v : J → ℝ := fun j => (x:EuclideanSpace ℝ J) j/Real.sqrt (c j)
  have hs : ∀ j,Real.sqrt (c j)≠0 := fun j => ne_of_gt (Real.sqrt_pos.2 (hc j))
  have hv : v≠0 := by
    intro hh
    apply hx
    apply Subtype.ext
    ext j
    have hj := congrFun hh j
    change (x:EuclideanSpace ℝ J) j/Real.sqrt (c j)=0 at hj
    exact (div_eq_zero_iff.1 hj).resolve_right (hs j)
  have hmean : ∑ j,c j*v j=0 := by
    have hxmean : ∑ j,Real.sqrt (c j)*(x:EuclideanSpace ℝ J) j=0 := x.property
    convert hxmean using 1
    apply Finset.sum_congr rfl
    intro j _
    dsimp [v]
    field_simp [hs j]
    <;> ring_nf
    <;> simp only [Real.sq_sqrt (hc j).le]
    <;> ring
  have hev : ∀ j,∑ h,balancedJacobian P r c j h*v h=l*v j := by
    intro j
    have hj := congrArg (fun z : columnMeanZero c => (z:EuclideanSpace ℝ J) j) heig
    change (∑ h,balancedGram P r c j h*(x:EuclideanSpace ℝ J) h)=
      l*(x:EuclideanSpace ℝ J) j at hj
    have heq : (∑ h,balancedGram P r c j h*(x:EuclideanSpace ℝ J) h)=
        Real.sqrt (c j)*(∑ h,balancedJacobian P r c j h*v h) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro h _
      rw [balancedGram_similarity hr hc]
      dsimp [v]
      ring
    rw [heq] at hj
    dsimp [v]
    rw [←mul_div_assoc]
    apply (eq_div_iff (hs j)).2
    nlinarith
  exact positive_stochastic_nonconstant_eigenvalue_lt_one
    (balancedJacobian_positive hP hr hc) (balancedJacobian_row_sum hr hc hrow hcol)
    (nonconstant_of_positive_weighted_mean_zero hc hmean hv) hev

#print axioms balancedMeanOperator_positive
#print axioms balancedMean_eigenvalue_lt_one
end
end BDRS.RankTwoNeighborhood
