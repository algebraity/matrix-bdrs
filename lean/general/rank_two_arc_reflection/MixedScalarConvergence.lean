import MixedPhysicalMap
import MixedChordCompact

namespace BDRS.RankTwoArc
open BDRS.GlobalArc Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 100000
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J] [Nonempty I]
namespace Rows
variable (R : Rows I) (P : GlobalArc.Model J)

def rawInterval : Set ℝ:=Icc (R.phi (R.low+R.width)) (R.phi R.low)
def rawSquare : Set (ℝ × ℝ):=R.rawInterval ×ˢ R.rawInterval
def rawArcOutput (p : ℝ × ℝ) : ℝ:=R.physicalArc P (R.scalarMap P p.1 p.2)
def compactArcImage : Set ℝ:=R.rawArcOutput P '' R.rawSquare

lemma rawInterval_pos {x : ℝ} (hx : x∈R.rawInterval) : 0<x :=
  lt_of_lt_of_le (R.phi_pos (add_pos R.low_pos R.width_pos)) hx.1

lemma rawArcOutput_continuousOn : ContinuousOn (R.rawArcOutput P) R.rawSquare :=by
  intro p hp
  have hx:=R.rawInterval_pos hp.1
  have hy:=R.rawInterval_pos hp.2
  exact ContinuousAt.comp_continuousWithinAt
    (f:=fun z : ℝ × ℝ=>R.scalarMap P z.1 z.2) (g:=R.physicalArc P)
    (P.physicalArc_continuousAt R.chartOnlyParameters (R.scalarMap_pos P hx hy))
    (R.scalarMap_continuousAt P hx hy).continuousWithinAt

lemma compactArcImage_compact : IsCompact (R.compactArcImage P) :=
  (isCompact_Icc.prod isCompact_Icc).image_of_continuousOn (R.rawArcOutput_continuousOn P)

lemma compactArcImage_subset : R.compactArcImage P⊆R.toResponse.implicitInterval P :=by
  rintro q ⟨p,hp,rfl⟩
  exact R.scalarMap_output_mem P (R.rawInterval_pos hp.1) (R.rawInterval_pos hp.2)

theorem physical_arc_history_converges {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=R.scalarMap P (X (n+1)) (X n)) :
    Tendsto (fun n=>R.physicalArc P (X n)) atTop (𝓝 (R.toResponse.implicitStar P)) :=by
  have hbounds : ∀ n,X (n+2)∈R.rawInterval :=by
    intro n
    rw [hrec n]
    have hh:=R.scalarMap_strict_bounds P (hX (n+1)) (hX n)
    exact ⟨hh.1.le,hh.2.le⟩
  let q : ℕ → ℝ:=fun n=>R.physicalArc P (X (n+4))
  have hq : ∀ n,q n∈R.compactArcImage P :=by
    intro n
    refine ⟨(X (n+3),X (n+2)),?_,?_⟩
    · exact ⟨by simpa only [Nat.add_assoc,Nat.reduceAdd] using hbounds (n+1),hbounds n⟩
    · change R.physicalArc P (R.scalarMap P (X (n+3)) (X (n+2)))=R.physicalArc P (X (n+4))
      rw [show X (n+4)=R.scalarMap P (X (n+3)) (X (n+2)) by
        simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec (n+2)]
  have hqr : ∀ n,q (n+2)=R.toResponse.implicitPair P (q (n+1)) (q n) :=by
    intro n
    dsimp [q]
    rw [show X (n+2+4)=R.scalarMap P (X (n+1+4)) (X (n+4)) by
      simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec (n+4)]
    exact R.scalarMap_arc P (hX (n+1+4)) (hX (n+4))
  have ht:=R.toResponse.arc_history_converges_of_compact P (R.compactArcImage_compact P)
    (R.compactArcImage_subset P) hq hqr
  exact (tendsto_add_atTop_iff_nat (f:=fun n=>R.physicalArc P (X n)) 4).1 ht

/-- Full mixed-row actual scalar convergence, with no external scalar or energy-budget premise. -/
theorem scalar_history_converges {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=R.scalarMap P (X (n+1)) (X n)) :
    Tendsto X atTop (𝓝 (R.fixedScalar P)) :=by
  have harc:=R.physical_arc_history_converges P hX hrec
  have hpoint:=P.arcPoint_continuous.continuousAt.tendsto.comp harc
  have hlimit : Tendsto (fun n=>P.physicalChart R.chartOnlyParameters (X n)) atTop
      (𝓝 (P.physicalChart R.chartOnlyParameters (R.fixedScalar P))) :=by
    rw [←R.fixedScalar_arc P] at hpoint
    simpa only [Function.comp_def,physicalArc,P.physicalArc_arcPoint R.chartOnlyParameters (hX _),
      P.physicalArc_arcPoint R.chartOnlyParameters (R.fixedScalar_pos P)] using hpoint
  have hden : R.width-R.low*P.physicalChart R.chartOnlyParameters (R.fixedScalar P)≠0 :=by
    change R.chartOnlyParameters.width-R.chartOnlyParameters.low*
      P.physicalChart R.chartOnlyParameters (R.fixedScalar P)≠0
    rw [P.physicalInverse_denominator R.chartOnlyParameters (R.fixedScalar_pos P)]
    exact ne_of_gt (div_pos R.width_pos (by nlinarith [mul_pos R.chartOnlyParameters.low_pos (R.fixedScalar_pos P)]))
  have hc : ContinuousAt (P.physicalInverse R.chartOnlyParameters)
      (P.physicalChart R.chartOnlyParameters (R.fixedScalar P)) :=
    continuousAt_id.div (continuousAt_const.sub (continuousAt_const.mul continuousAt_id)) hden
  have hh:=hc.tendsto.comp hlimit
  simpa only [Function.comp_def,P.physicalInverse_chart R.chartOnlyParameters (hX _),
    P.physicalInverse_chart R.chartOnlyParameters (R.fixedScalar_pos P)] using hh

#print axioms compactArcImage_subset
#print axioms scalar_history_converges
end Rows
end
end BDRS.RankTwoArc
