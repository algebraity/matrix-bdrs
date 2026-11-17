import PhysicalSmoothFamily
import Mathlib.Analysis.Calculus.ContDiff.Comp

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

abbrev PairState (J : Type*) [Fintype J] (j0 : J) := anchorSpace j0 × anchorSpace j0

def extrapolateCLM (j0 : J) : PairState J j0 →L[ℝ] (J → ℝ) :=
  (anchorSpace j0).subtypeL.comp
    ((2:ℝ) • ContinuousLinearMap.fst ℝ (anchorSpace j0) (anchorSpace j0)-
      ContinuousLinearMap.snd ℝ (anchorSpace j0) (anchorSpace j0))

def pairFamily (j0 : J) (p : Parameter I J × PairState J j0) : PairState J j0 :=
  (anchorCLM j0 (logFamily (p.1,extrapolateCLM j0 p.2)),p.2.1)

theorem pairFamily_eq_actual (j0 : J) (p : Parameter I J × PairState J j0) :
    pairFamily j0 p=logPairMap p.1.1 p.1.2.1 p.1.2.2 j0 p.2 := rfl

/-- The physical pair dynamics are jointly C1 in matrix, both targets and state,
in ONE fixed anchored normed space, without any rank/invertibility hypothesis. -/
theorem pairFamily_contDiffAt (j0 : J) (p : Parameter I J × PairState J j0)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i)
    (hc : ∀ j,0<p.1.2.2 j) : ContDiffAt ℝ 1 (pairFamily j0) p := by
  have hinput : ContDiffAt ℝ 1
      (fun q : Parameter I J × PairState J j0 => (q.1,extrapolateCLM j0 q.2)) p := by
    exact contDiffAt_fst.prodMk ((extrapolateCLM j0).contDiff.contDiffAt.comp p contDiffAt_snd)
  have hlog := (anchored_logFamily_contDiffAt j0 (p.1,extrapolateCLM j0 p.2) hK hr hc).comp p hinput
  have hprev : ContDiffAt ℝ 1
      (fun q : Parameter I J × PairState J j0 => q.2.1) p := by fun_prop
  exact hlog.prodMk hprev

/-- Continuity of the ACTUAL state derivative under joint parameter/state changes.
This is the derivative needed for a common local contraction ball. -/
theorem pair_state_derivative_continuousAt (j0 : J) (p : Parameter I J × PairState J j0)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i)
    (hc : ∀ j,0<p.1.2.2 j) :
    ContinuousAt (fun q : Parameter I J × PairState J j0 =>
      fderiv ℝ (logPairMap q.1.1 q.1.2.1 q.1.2.2 j0) q.2) p := by
  have hinput : ContDiffAt ℝ 1
      (fun q : (Parameter I J × PairState J j0) × PairState J j0 => (q.1.1,q.2)) (p,p.2) := by
    fun_prop
  have hh := (pairFamily_contDiffAt j0 p hK hr hc).comp (p,p.2) hinput
  change ContDiffAt ℝ 1
    (Function.uncurry (fun q : Parameter I J × PairState J j0 =>
      logPairMap q.1.1 q.1.2.1 q.1.2.2 j0)) (p,p.2) at hh
  have hg : ContDiffAt ℝ 0 (fun q : Parameter I J × PairState J j0 => q.2) p := by fun_prop
  have hder := hh.fderiv hg (by norm_num : (0:WithTop ℕ∞)+1≤1)
  exact hder.continuousAt

#print axioms pairFamily_contDiffAt
#print axioms pair_state_derivative_continuousAt
end
end BDRS.RankTwoNeighborhood
