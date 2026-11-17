import AnchoredLogDynamics
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Topology.Algebra.Module.FiniteDimension

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 150000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

abbrev Parameter (I J : Type*) := (I → J → ℝ) × (I → ℝ) × (J → ℝ)
abbrev ParameterState (I J : Type*) := Parameter I J × (J → ℝ)

def rowFamily (p : ParameterState I J) (i : I) : ℝ :=
  rowDen p.1.1 (fun j => Real.exp (p.2 j)) i

def columnFamily (p : ParameterState I J) (j : J) : ℝ :=
  colDen p.1.1 p.1.2.1 (fun h => Real.exp (p.2 h)) j

def logFamily (p : ParameterState I J) (j : J) : ℝ :=
  logMap p.1.1 p.1.2.1 p.1.2.2 p.2 j

theorem rowFamily_contDiff (i : I) : ContDiff ℝ 1 (fun p : ParameterState I J => rowFamily p i) := by
  unfold rowFamily rowDen
  apply ContDiff.sum
  intro j _
  have hK : ContDiff ℝ 1 (fun p : ParameterState I J => p.1.1 i j) := by fun_prop
  have hx : ContDiff ℝ 1 (fun p : ParameterState I J => p.2 j) := by fun_prop
  exact hK.mul hx.exp

theorem columnFamily_contDiffAt (p : ParameterState I J)
    (hK : ∀ i j,0<p.1.1 i j) (j : J) :
    ContDiffAt ℝ 1 (fun q : ParameterState I J => columnFamily q j) p := by
  unfold columnFamily colDen
  apply ContDiffAt.sum
  intro i _
  have hKi : ContDiffAt ℝ 1 (fun q : ParameterState I J => q.1.1 i j) p := by fun_prop
  have hri : ContDiffAt ℝ 1 (fun q : ParameterState I J => q.1.2.1 i) p := by fun_prop
  have hrow := (rowFamily_contDiff (J:=J) i).contDiffAt (x:=p)
  exact hKi.mul (hri.div hrow (ne_of_gt
    (rowDen_pos hK (fun _ => Real.exp_pos _) i)))

/-- Joint actual physical C1 regularity in ALL matrix, target and log-state
coordinates at positive parameters. This includes rank-deficient matrices. -/
theorem logFamily_contDiffAt (p : ParameterState I J)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i)
    (hc : ∀ j,0<p.1.2.2 j) : ContDiffAt ℝ 1 logFamily p := by
  apply contDiffAt_pi.2
  intro j
  have hcc : ContDiffAt ℝ 1 (fun q : ParameterState I J => q.1.2.2 j) p := by fun_prop
  have hcol := columnFamily_contDiffAt p hK j
  exact (hcc.log (ne_of_gt (hc j))).sub
    (hcol.log (ne_of_gt (colDen_pos hK hr (fun _ => Real.exp_pos _) j)))

theorem logVector_contDiff {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) :
    ContDiff ℝ 1 (fun x : J → ℝ => logMap K r c x) := by
  apply contDiff_iff_contDiffAt.2
  intro x
  have hh := logFamily_contDiffAt ((K,r,c),x) hK hr hc
  have hpair : ContDiffAt ℝ 1 (fun y : J → ℝ => ((K,r,c),y)) x := by fun_prop
  exact hh.comp x hpair

def anchorLinear (j0 : J) : (J → ℝ) →ₗ[ℝ] anchorSpace j0 where
  toFun x := ⟨fun j => x j-x j0,by change x j0-x j0=0; ring⟩
  map_add' x y := by
    apply Subtype.ext
    funext j
    change (x j+y j)-(x j0+y j0)=(x j-x j0)+(y j-y j0)
    ring
  map_smul' a x := by
    apply Subtype.ext
    funext j
    change a*x j-a*x j0=a*(x j-x j0)
    ring

def anchorCLM (j0 : J) : (J → ℝ) →L[ℝ] anchorSpace j0 :=
  (anchorLinear j0).toContinuousLinearMap

theorem anchored_logFamily_contDiffAt (j0 : J) (p : ParameterState I J)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i)
    (hc : ∀ j,0<p.1.2.2 j) :
    ContDiffAt ℝ 1 (fun q => anchorCLM j0 (logFamily q)) p :=
  (anchorCLM j0).contDiff.contDiffAt.comp p (logFamily_contDiffAt p hK hr hc)

#print axioms logFamily_contDiffAt
#print axioms logVector_contDiff
#print axioms anchored_logFamily_contDiffAt
end
end BDRS.RankTwoNeighborhood
