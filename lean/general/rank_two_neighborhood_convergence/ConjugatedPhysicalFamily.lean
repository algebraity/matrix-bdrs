import PhysicalPairSmooth
import CoordinateConjugacy

namespace BDRS.RankTwoNeighborhood
open scoped Topology
noncomputable section
set_option maxHeartbeats 150000
variable {I J Y : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]
  [NormedAddCommGroup Y] [NormedSpace ℝ Y]

def conjugatedPhysicalFamily (j0 : J) (C : PairState J j0 ≃L[ℝ] Y)
    (p : Parameter I J × Y) : Y := C (pairFamily j0 (p.1,C.symm p.2))

theorem conjugatedPhysicalFamily_eq_actual (j0 : J) (C : PairState J j0 ≃L[ℝ] Y)
    (p : Parameter I J × Y) :
    conjugatedPhysicalFamily j0 C p=
      coordinateConjugate C (logPairMap p.1.1 p.1.2.1 p.1.2.2 j0) p.2 := rfl

theorem conjugatedPhysicalFamily_contDiffAt (j0 : J) (C : PairState J j0 ≃L[ℝ] Y)
    (p : Parameter I J × Y)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i) (hc : ∀ j,0<p.1.2.2 j) :
    ContDiffAt ℝ 1 (conjugatedPhysicalFamily j0 C) p := by
  have hinput : ContDiffAt ℝ 1 (fun q : Parameter I J × Y => (q.1,C.symm q.2)) p := by
    exact contDiffAt_fst.prodMk (C.symm.contDiff.contDiffAt.comp p contDiffAt_snd)
  have hh := (pairFamily_contDiffAt j0 (p.1,C.symm p.2) hK hr hc).comp p hinput
  exact C.contDiff.contDiffAt.comp p hh

theorem conjugated_state_derivative_continuousAt (j0 : J) (C : PairState J j0 ≃L[ℝ] Y)
    (p : Parameter I J × Y)
    (hK : ∀ i j,0<p.1.1 i j) (hr : ∀ i,0<p.1.2.1 i) (hc : ∀ j,0<p.1.2.2 j) :
    ContinuousAt (fun q : Parameter I J × Y =>
      fderiv ℝ (coordinateConjugate C (logPairMap q.1.1 q.1.2.1 q.1.2.2 j0)) q.2) p := by
  have hinput : ContDiffAt ℝ 1
      (fun q : (Parameter I J × Y) × Y => (q.1.1,q.2)) (p,p.2) := by fun_prop
  have hh := (conjugatedPhysicalFamily_contDiffAt j0 C p hK hr hc).comp (p,p.2) hinput
  change ContDiffAt ℝ 1
    (Function.uncurry (fun q : Parameter I J × Y =>
      coordinateConjugate C (logPairMap q.1.1 q.1.2.1 q.1.2.2 j0))) (p,p.2) at hh
  have hg : ContDiffAt ℝ 0 (fun q : Parameter I J × Y => q.2) p := by fun_prop
  exact (hh.fderiv hg (by norm_num : (0:WithTop ℕ∞)+1≤1)).continuousAt

#print axioms conjugatedPhysicalFamily_contDiffAt
#print axioms conjugated_state_derivative_continuousAt
end
end BDRS.RankTwoNeighborhood
