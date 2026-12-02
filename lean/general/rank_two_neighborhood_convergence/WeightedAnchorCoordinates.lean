import BalancedMeanZero
import AnchoredLogDynamics

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 250000
variable {J : Type*} [Fintype J] [Nonempty J]

def weightedMeanLinear (c : J → ℝ) : (J → ℝ) →ₗ[ℝ] ℝ where
  toFun x := (∑ j,c j*x j)/(∑ j,c j)
  map_add' x y := by
    change (∑ j,c j*(x j+y j))/(∑ j,c j)=
      (∑ j,c j*x j)/(∑ j,c j)+(∑ j,c j*y j)/(∑ j,c j)
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib,add_div]
  map_smul' a x := by
    change (∑ j,c j*(a*x j))/(∑ j,c j)=a*((∑ j,c j*x j)/(∑ j,c j))
    have heq : (∑ j,c j*(a*x j))=a*(∑ j,c j*x j) := by
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [heq]
    ring

def weightedAnchorLinear (j0 : J) (c : J → ℝ) (hc : ∀ j,0<c j) :
    anchorSpace j0 →ₗ[ℝ] columnMeanZero c where
  toFun x := ⟨(WithLp.linearEquiv 2 ℝ (J → ℝ)).symm
    (fun j => Real.sqrt (c j)*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ))),by
      change (∑ j,Real.sqrt (c j)*(Real.sqrt (c j)*
        ((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ))))=0
      have heq : ∀ j,Real.sqrt (c j)*(Real.sqrt (c j)*
          ((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ)))=
          c j*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ)) := by
        intro j
        rw [←mul_assoc,←pow_two,Real.sq_sqrt (hc j).le]
      simp_rw [heq,mul_sub]
      rw [Finset.sum_sub_distrib,←Finset.sum_mul]
      change (∑ j,c j*(x:J → ℝ) j)-(∑ j,c j)*
        ((∑ j,c j*(x:J → ℝ) j)/(∑ j,c j))=0
      field_simp [ne_of_gt (Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty)]
      <;> ring⟩
  map_add' x y := by
    apply Subtype.ext
    ext j
    change Real.sqrt (c j)*((x:J → ℝ) j+(y:J → ℝ) j-
      weightedMeanLinear c ((x:J → ℝ)+(y:J → ℝ)))=
      Real.sqrt (c j)*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ))+
      Real.sqrt (c j)*((y:J → ℝ) j-weightedMeanLinear c (y:J → ℝ))
    rw [(weightedMeanLinear c).map_add]
    ring
  map_smul' a x := by
    apply Subtype.ext
    ext j
    change Real.sqrt (c j)*(a*(x:J → ℝ) j-
      weightedMeanLinear c (a • (x:J → ℝ)))=
      a*(Real.sqrt (c j)*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ)))
    rw [(weightedMeanLinear c).map_smul]
    change Real.sqrt (c j)*(a*(x:J → ℝ) j-a*weightedMeanLinear c (x:J → ℝ))=_
    ring

theorem weightedAnchor_injective (j0 : J) (c : J → ℝ) (hc : ∀ j,0<c j) :
    Function.Injective (weightedAnchorLinear j0 c hc) := by
  intro x y hxy
  have hpoint : ∀ j,(x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ)=
      (y:J → ℝ) j-weightedMeanLinear c (y:J → ℝ) := by
    intro j
    have hh := congrArg (fun z : columnMeanZero c => (z:EuclideanSpace ℝ J) j) hxy
    change Real.sqrt (c j)*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ))=
      Real.sqrt (c j)*((y:J → ℝ) j-weightedMeanLinear c (y:J → ℝ)) at hh
    exact mul_left_cancel₀ (ne_of_gt (Real.sqrt_pos.2 (hc j))) hh
  have hx0 : (x:J → ℝ) j0=0 := x.property
  have hy0 : (y:J → ℝ) j0=0 := y.property
  have hm : weightedMeanLinear c (x:J → ℝ)=weightedMeanLinear c (y:J → ℝ) := by
    have hh := hpoint j0
    rw [hx0,hy0] at hh
    linarith
  apply Subtype.ext
  funext j
  have hh := hpoint j
  rw [hm] at hh
  linarith

theorem weightedAnchor_surjective (j0 : J) (c : J → ℝ) (hc : ∀ j,0<c j) :
    Function.Surjective (weightedAnchorLinear j0 c hc) := by
  intro v
  have hs : ∀ j,Real.sqrt (c j)≠0 := fun j => ne_of_gt (Real.sqrt_pos.2 (hc j))
  have hC : (∑ j,c j)≠0 := ne_of_gt (Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty)
  let x : anchorSpace j0 := ⟨fun j => (v:EuclideanSpace ℝ J) j/Real.sqrt (c j)-
      (v:EuclideanSpace ℝ J) j0/Real.sqrt (c j0),by change _-_=0; ring⟩
  have hmeanv : (∑ j,c j*((v:EuclideanSpace ℝ J) j/Real.sqrt (c j)))=0 := by
    have hv : (∑ j,Real.sqrt (c j)*(v:EuclideanSpace ℝ J) j)=0 := v.property
    convert hv using 1
    apply Finset.sum_congr rfl
    intro j _
    field_simp [hs j]
    <;> ring_nf
    <;> simp only [Real.sq_sqrt (hc j).le]
    <;> ring
  have hmeanx : weightedMeanLinear c (x:J → ℝ)=
      -(v:EuclideanSpace ℝ J) j0/Real.sqrt (c j0) := by
    change (∑ j,c j*((v:EuclideanSpace ℝ J) j/Real.sqrt (c j)-
      (v:EuclideanSpace ℝ J) j0/Real.sqrt (c j0)))/(∑ j,c j)=_
    simp_rw [mul_sub]
    rw [Finset.sum_sub_distrib,hmeanv,←Finset.sum_mul]
    field_simp [hC,hs j0]
    <;> ring
  refine ⟨x,?_⟩
  apply Subtype.ext
  ext j
  change Real.sqrt (c j)*((x:J → ℝ) j-weightedMeanLinear c (x:J → ℝ))=
    (v:EuclideanSpace ℝ J) j
  rw [hmeanx]
  dsimp [x]
  field_simp [hs j,hs j0]
  <;> ring

def weightedAnchorEquiv (j0 : J) (c : J → ℝ) (hc : ∀ j,0<c j) :
    anchorSpace j0 ≃L[ℝ] columnMeanZero c :=
  (LinearEquiv.ofBijective (weightedAnchorLinear j0 c hc)
    ⟨weightedAnchor_injective j0 c hc,weightedAnchor_surjective j0 c hc⟩).toContinuousLinearEquiv

#print axioms weightedAnchor_injective
#print axioms weightedAnchor_surjective
end
end BDRS.RankTwoNeighborhood
