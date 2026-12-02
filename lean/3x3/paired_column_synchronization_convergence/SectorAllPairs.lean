import SectorAxisMerge
import SectorSynchronization
import SectorLocalBasin
import RankTwoGlobalAttraction
import ParameterBox
import ComplementClusterEntry

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 650000
variable {I : Type*} [Fintype I] [Nonempty I]

/-- The grouped positive two-column theorem supplies a common positive fixed
direction and attraction of every exact axis pair. No fixed point is supplied. -/
theorem axis_common_attractor {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hTie : AxisOutputTie K r c) :
    ∃ u : Col → ℝ,(∀ j,0<u j) ∧ u 2=1 ∧
      (∀ j,sinkhorn K r c u j=u j) ∧
      ∀ p : ThreePair,
        (p.1 : Col → ℝ) 0=(p.1 : Col → ℝ) 1 →
        (p.2 : Col → ℝ) 0=(p.2 : Col → ℝ) 1 →
        Tendsto (fun n=>(logPairMap K r c 2)^[n] p) atTop
          (𝓝 (anchoredLog 2 u,anchoredLog 2 u)) := by
  have hL:=groupKernel_pos hK
  have hd:=groupTargets_pos hc
  have hmassL : ∑ i,r i=∑ j,groupTargets c j:=hmass.trans (sum_groupTargets c).symm
  have hrank : Matrix.rank (groupKernel K)≤2 := by
    simpa only [SmallCol,Fintype.card_fin] using Matrix.rank_le_card_width (groupKernel K)
  obtain ⟨u2,hu2,hu20,hfix2,_,hatt2⟩:=rank_two_all_pairs_attracted
    (1 : SmallCol) hL hrank hr hd hmassL
  let u : Col → ℝ:=profileLift u2
  have hu : ∀ j,0<u j:=profileLift_pos hu2
  have hu0 : u 2=1:=hu20
  have hfix : ∀ j,sinkhorn K r c u j=u j := by
    have hh:=sinkhorn_profileLift hK hr hc hTie hu2
    have heq : sinkhorn (groupKernel K) r (groupTargets c) u2=u2:=funext hfix2
    rw [heq] at hh
    exact congrFun hh
  refine ⟨u,hu,hu0,hfix,?_⟩
  intro p hcur hprev
  obtain ⟨q,hq⟩:=axisPairLift_preimage p hcur hprev
  have ht:=continuous_axisPairLift.continuousAt.tendsto.comp (hatt2 q)
  have hstar : axisPairLift (anchoredLog (1 : SmallCol) u2,anchoredLog (1 : SmallCol) u2)=
      (anchoredLog (2 : Col) u,anchoredLog (2 : Col) u) := by
    simp only [axisPairLift_apply,←anchoredLog_profileLift]
    rfl
  rw [hstar] at ht
  have hiter (n : ℕ) : (logPairMap K r c 2)^[n] p=
      axisPairLift ((logPairMap (groupKernel K) r (groupTargets c) (1 : SmallCol))^[n] q) := by
    rw [←hq]
    exact logPairMap_axisLift_iterate hK hr hc hTie q n
  exact ht.congr' (Eventually.of_forall (fun n=>(hiter n).symm))

/-- A global actual fixed-pair sector derives ALL-pair convergence for a
positive m-by-3 kernel. Compactness, the axis fixed point, its all-pair
attraction, full local basin and actual finite entry are all discharged. -/
theorem sector_all_pairs_attracted {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hs : GlobalPairSector K r c) :
    ∃ u : Col → ℝ,(∀ j,0<u j) ∧ u 2=1 ∧
      (∀ j,sinkhorn K r c u j=u j) ∧
      ∀ p : ThreePair,Tendsto (fun n=>(logPairMap K r c 2)^[n] p) atTop
        (𝓝 (anchoredLog 2 u,anchoredLog 2 u)) := by
  classical
  have hTie:=axis_output_tie_of_sector hK hr hc hs
  obtain ⟨u,hu,hu0,hfix,haxis⟩:=axis_common_attractor hK hr hc hmass hTie
  let F : ThreePair → ThreePair:=logPairMap K r c 2
  have hF : Continuous F:=continuous_iff_continuousAt.2 fun p=>
    (logPairMap_hasFDerivAt (2 : Col) hK hr hc p).continuousAt
  obtain ⟨U,hU,hstar,hbasin⟩:=physical_open_local_basin (2 : Col) hK hr hc hu hu0 hfix
  obtain ⟨b,hbox⟩:=exists_positive_parameter_box (K,r,c) hK hr hc
  let p0 : BoxParameters b I Col:=⟨(K,r,c),hbox⟩
  let B : Set ThreePair:=Metric.closedBall 0 (absorbingRadius b.lowK b.highK b.lowC b.highC)
  have hB : IsCompact B:=(box_common_absorber (I:=I) b (2 : Col)).1
  have habs : ∀ p : ThreePair,F^[2] p∈B:=(box_common_absorber (I:=I) b (2 : Col)).2.2 p0
  refine ⟨u,hu,hu0,hfix,?_⟩
  intro p
  have htail (n : ℕ) : F^[n+2] p∈B := by
    simpa only [←Function.iterate_add_apply,Nat.add_comm] using habs (F^[n] p)
  have hmem : Tendsto (fun n=>F^[n+2] p) atTop (Filter.principal B):=
    tendsto_principal.2 (Eventually.of_forall htail)
  obtain ⟨x,_,hxtail⟩:=hB.exists_mapClusterPt hmem
  have hx : MapClusterPt x atTop (fun n=>F^[n] p):=
    MapClusterPt.of_comp (tendsto_add_atTop_nat 2) hxtail
  have hgaps:=sector_gaps_tendsto_zero hK hr hc hs p
  have heq : stateGaps x=(0,0):=
    eq_of_nhds_neBot ((hx.continuousAt_comp stateGaps_continuous.continuousAt).clusterPt.mono hgaps)
  have hcur : (x.1 : Col → ℝ) 0=(x.1 : Col → ℝ) 1 :=
    sub_eq_zero.1 (congrArg Prod.fst heq)
  have hprev : (x.2 : Col → ℝ) 0=(x.2 : Col → ℝ) 1 :=
    sub_eq_zero.1 (congrArg Prod.snd heq)
  exact attracted_cluster_implies_attraction hF hU hstar hbasin hx (haxis x hcur hprev)

#print axioms axis_common_attractor
#print axioms sector_all_pairs_attracted
end
end BDRS.PairedColumnSynchronization
