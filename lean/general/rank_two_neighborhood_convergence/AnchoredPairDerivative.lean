import PhysicalLogDerivative
import PhysicalPairSmooth
import BalancedDerivative

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.PosteriorOverlap
open scoped Topology BigOperators Matrix
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def pairDerivative (K : I → J → ℝ) (r : I → ℝ) (j0 : J) (p : PairState J j0) :
    PairState J j0 →L[ℝ] PairState J j0 :=
  ((anchorCLM j0).comp ((logDerivative K r (extrapolateCLM j0 p)).comp (extrapolateCLM j0))).prod
    (ContinuousLinearMap.fst ℝ (anchorSpace j0) (anchorSpace j0))

theorem logPairMap_hasFDerivAt {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (p : PairState J j0) :
    HasFDerivAt (logPairMap K r c j0) (pairDerivative K r j0 p) p := by
  have hinput := (extrapolateCLM j0).hasFDerivAt (x:=p)
  have hlog := (logVector_hasFDerivAt hK hr hc (extrapolateCLM j0 p)).comp p hinput
  have htop := (anchorCLM j0).hasFDerivAt.comp p hlog
  have hprev := (ContinuousLinearMap.fst ℝ (anchorSpace j0) (anchorSpace j0)).hasFDerivAt (x:=p)
  exact htop.prodMk hprev

theorem fderiv_logPairMap_eq {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (p : PairState J j0) :
    fderiv ℝ (logPairMap K r c j0) p=pairDerivative K r j0 p :=
  (logPairMap_hasFDerivAt j0 hK hr hc p).fderiv

def anchoredMatrixCLM (j0 : J) (A : Matrix J J ℝ) : anchorSpace j0 →L[ℝ] anchorSpace j0 :=
  (anchorCLM j0).comp (A.mulVecLin.toContinuousLinearMap.comp (anchorSpace j0).subtypeL)

def inertialLinearization {j0 : J} (A : anchorSpace j0 →L[ℝ] anchorSpace j0) :
    PairState J j0 →L[ℝ] PairState J j0 :=
  ((2:ℝ) • A.comp (ContinuousLinearMap.fst ℝ _ _)-
    A.comp (ContinuousLinearMap.snd ℝ _ _)).prod (ContinuousLinearMap.fst ℝ _ _)

/-- The actual pair derivative at a positive balanced point has CURRENT-first
block form (2A,-A;I,0), with A the actual reversible Gram channel. -/
theorem pairDerivative_at_balanced_scaling {K P : I → J → ℝ} {r a : I → ℝ} {c b : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (ha : ∀ i,0<a i) (hb : ∀ j,0<b j) (hb0 : b j0=1)
    (hrep : ∀ i j,P i j=a i*K i j*b j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    pairDerivative K r j0 (anchoredLog j0 b,anchoredLog j0 b)=
      inertialLinearization (anchoredMatrixCLM j0 (balancedJacobian P r c)) := by
  have hexp : extrapolateCLM j0 (anchoredLog j0 b,anchoredLog j0 b)=
      (fun j => Real.log (b j)) := by
    funext j
    change 2*Real.log (b j/b j0)-Real.log (b j/b j0)=Real.log (b j)
    rw [hb0,div_one]
    ring
  unfold pairDerivative
  rw [hexp]
  unfold logDerivative
  rw [logJacobian_at_balanced_scaling hK hr hc ha hb hrep hrow hcol]
  have hlinear (p : PairState J j0) (k : J) :
      (∑ h,balancedJacobian P r c k h*(2*(p.1:J → ℝ) h-(p.2:J → ℝ) h))=
        2*(∑ h,balancedJacobian P r c k h*(p.1:J → ℝ) h)-
          (∑ h,balancedJacobian P r c k h*(p.2:J → ℝ) h) := by
    rw [Finset.mul_sum,←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro h _
    ring
  apply ContinuousLinearMap.ext
  intro p
  apply Prod.ext
  · apply Subtype.ext
    funext j
    change ((balancedJacobian P r c : Matrix J J ℝ) *ᵥ
      (fun h => 2*(p.1:J → ℝ) h-(p.2:J → ℝ) h)) j-
      ((balancedJacobian P r c : Matrix J J ℝ) *ᵥ
        (fun h => 2*(p.1:J → ℝ) h-(p.2:J → ℝ) h)) j0=
      2*((anchoredMatrixCLM j0 (balancedJacobian P r c) p.1:J → ℝ) j)-
        ((anchoredMatrixCLM j0 (balancedJacobian P r c) p.2:J → ℝ) j)
    simp only [Matrix.mulVec,dotProduct]
    change (∑ h,balancedJacobian P r c j h*(2*(p.1:J → ℝ) h-(p.2:J → ℝ) h))-
      (∑ h,balancedJacobian P r c j0 h*(2*(p.1:J → ℝ) h-(p.2:J → ℝ) h))=
      2*((∑ h,balancedJacobian P r c j h*(p.1:J → ℝ) h)-
        (∑ h,balancedJacobian P r c j0 h*(p.1:J → ℝ) h))-
      ((∑ h,balancedJacobian P r c j h*(p.2:J → ℝ) h)-
        (∑ h,balancedJacobian P r c j0 h*(p.2:J → ℝ) h))
    rw [hlinear p j,hlinear p j0]
    ring
  · rfl

#print axioms logPairMap_hasFDerivAt
#print axioms pairDerivative_at_balanced_scaling
end
end BDRS.RankTwoNeighborhood
