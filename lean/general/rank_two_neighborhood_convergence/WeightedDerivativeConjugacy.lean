import WeightedAnchorCoordinates
import AnchoredPairDerivative
import BalancedSpectralCoordinates

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators Matrix
noncomputable section
set_option maxHeartbeats 250000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma balancedJacobian_stationary {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) (h : J) :
    ∑ j,c j*balancedJacobian P r c j h=c h := by
  calc
    (∑ j,c j*balancedJacobian P r c j h)=∑ j,c h*balancedJacobian P r c h j :=
      Finset.sum_congr rfl (fun j _ => balancedJacobian_reversible hr hc j h)
    _ =c h := by rw [←Finset.mul_sum,balancedJacobian_row_sum hr hc hrow hcol,mul_one]

theorem balanced_weighted_mean_preserved {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) (x : J → ℝ) :
    weightedMeanLinear c ((balancedJacobian P r c : Matrix J J ℝ) *ᵥ x)=weightedMeanLinear c x := by
  have hs : (∑ j,c j*(∑ h,balancedJacobian P r c j h*x h))=∑ h,c h*x h := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro h _
    calc
      (∑ j,c j*(balancedJacobian P r c j h*x h))=
          (∑ j,c j*balancedJacobian P r c j h)*x h := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro j _
        ring
      _ =c h*x h := by rw [balancedJacobian_stationary hr hc hrow hcol]
  change (∑ j,c j*(∑ h,balancedJacobian P r c j h*x h))/(∑ j,c j)=
    (∑ j,c j*x j)/(∑ j,c j)
  rw [hs]

lemma weightedMean_anchor (j0 : J) (c : J → ℝ) (hc : ∀ j,0<c j) (x : J → ℝ) :
    weightedMeanLinear c (fun j => x j-x j0)=weightedMeanLinear c x-x j0 := by
  change (∑ j,c j*(x j-x j0))/(∑ j,c j)=(∑ j,c j*x j)/(∑ j,c j)-x j0
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib,←Finset.sum_mul]
  field_simp [ne_of_gt (Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty)]
  <;> ring

theorem weightedAnchor_intertwines [DecidableEq J]
    {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} (j0 : J)
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) (x : anchorSpace j0) :
    weightedAnchorEquiv j0 c hc (anchoredMatrixCLM j0 (balancedJacobian P r c) x)=
      balancedMeanOperator P r c hr hc hrow hcol (weightedAnchorEquiv j0 c hc x) := by
  let A : Matrix J J ℝ := balancedJacobian P r c
  let m : ℝ := weightedMeanLinear c (x:J → ℝ)
  have hm : weightedMeanLinear c (anchoredMatrixCLM j0 A x:J → ℝ)=m-(A *ᵥ (x:J → ℝ)) j0 := by
    change weightedMeanLinear c (fun j => (A *ᵥ (x:J → ℝ)) j-(A *ᵥ (x:J → ℝ)) j0)=_
    rw [weightedMean_anchor j0 c hc,balanced_weighted_mean_preserved hr hc hrow hcol]
  have hg (j : J) :
      (∑ h,balancedGram P r c j h*(Real.sqrt (c h)*((x:J → ℝ) h-m)))=
        Real.sqrt (c j)*((A *ᵥ (x:J → ℝ)) j-m) := by
    calc
      (∑ h,balancedGram P r c j h*(Real.sqrt (c h)*((x:J → ℝ) h-m)))=
          Real.sqrt (c j)*(∑ h,balancedJacobian P r c j h*((x:J → ℝ) h-m)) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro h _
        rw [balancedGram_similarity hr hc]
        field_simp [ne_of_gt (Real.sqrt_pos.2 (hc h))]
        <;> ring
      _ =Real.sqrt (c j)*((A *ᵥ (x:J → ℝ)) j-m) := by
        simp_rw [mul_sub]
        rw [Finset.sum_sub_distrib,←Finset.sum_mul,balancedJacobian_row_sum hr hc hrow hcol,one_mul]
        change Real.sqrt (c j)*((∑ h,balancedJacobian P r c j h*(x:J → ℝ) h)-m)=
          Real.sqrt (c j)*(∑ h,balancedJacobian P r c j h*(x:J → ℝ) h)-Real.sqrt (c j)*m
        ring
  apply Subtype.ext
  ext j
  change Real.sqrt (c j)*((anchoredMatrixCLM j0 A x:J → ℝ) j-
      weightedMeanLinear c (anchoredMatrixCLM j0 A x:J → ℝ))=
    ∑ h,balancedGram P r c j h*(Real.sqrt (c h)*((x:J → ℝ) h-m))
  rw [hm,hg]
  change Real.sqrt (c j)*(((A *ᵥ (x:J → ℝ)) j-(A *ᵥ (x:J → ℝ)) j0)-
    (m-(A *ᵥ (x:J → ℝ)) j0))=Real.sqrt (c j)*((A *ᵥ (x:J → ℝ)) j-m)
  ring

theorem balanced_anchored_pair_has_contraction_frame [DecidableEq J]
    {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} (j0 : J)
    (hP : ∀ i j,0<P i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    let N := Module.finrank ℝ (columnMeanZero c)
    ∃ C : PairState J j0 ≃L[ℝ] EuclideanSpace ℝ (Fin N ⊕ Fin N),
      ∃ q : ℝ,0≤q ∧ q<1 ∧
        ∀ p,‖C (inertialLinearization (anchoredMatrixCLM j0 (balancedJacobian P r c)) p)‖≤q*‖C p‖ := by
  dsimp only
  let W := weightedAnchorEquiv j0 c hc
  let E : PairState J j0 ≃L[ℝ] (columnMeanZero c × columnMeanZero c) := W.prodCongr W
  let T := balancedMeanOperator P r c hr hc hrow hcol
  obtain ⟨C0,q,hq0,hq1,hC0⟩ := balanced_mean_pair_has_contraction_frame hP hr hc hrow hcol
  have hE : ∀ p,E (inertialLinearization (anchoredMatrixCLM j0 (balancedJacobian P r c)) p)=
      ((2:ℝ) • T (E p).1-T (E p).2,(E p).1) := by
    intro p
    apply Prod.ext
    · change W ((2:ℝ) • anchoredMatrixCLM j0 (balancedJacobian P r c) p.1-
        anchoredMatrixCLM j0 (balancedJacobian P r c) p.2)=
        (2:ℝ) • T (W p.1)-T (W p.2)
      rw [map_sub,map_smul,weightedAnchor_intertwines j0 hr hc hrow hcol,
        weightedAnchor_intertwines j0 hr hc hrow hcol]
    · rfl
  refine ⟨E.trans C0,q,hq0,hq1,?_⟩
  intro p
  change ‖C0 (E (inertialLinearization (anchoredMatrixCLM j0 (balancedJacobian P r c)) p))‖≤q*‖C0 (E p)‖
  rw [hE]
  exact hC0 (E p)

#print axioms weightedAnchor_intertwines
#print axioms balanced_anchored_pair_has_contraction_frame
end
end BDRS.RankTwoNeighborhood
