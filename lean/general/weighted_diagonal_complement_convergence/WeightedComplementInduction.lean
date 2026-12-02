import WeightedComplementProducedSynchronization
import WeightedComplementBasin
import WeightedComplementCompact
import WeightedComplementSmallCard
import WeightedComplementMerge
import ComplementClusterEntry

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood BDRS.SymmetricComplement Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
universe u

/-- Every actual positive initial pair in every finite dimension. The proper
merge is used at a synchronized cluster point, not assumed along the orbit. -/
theorem weighted_complement_all_pairs_attracted {I : Type u} [Fintype I] [Nonempty I]
    [DecidableEq I] {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha0 : 0≤a) (ha : ∀ i,a<c i) (hC : 0<C)
    (j0 : I) (p : anchorSpace j0×anchorSpace j0) :
    Tendsto (fun n=>(logPairMap (minusKernel c a) (fun i=>C*c i)
      (fun i=>C*c i) j0)^[n] p) atTop (𝓝 0) := by
  classical
  have H : ∀ n : ℕ,∀ (J : Type u) [Fintype J] [Nonempty J] [DecidableEq J],
      Fintype.card J=n → ∀ (c : J → ℝ) (a C : ℝ),
      (∀ i,0<c i) → (∑ i,c i=1) → 0≤a → (∀ i,a<c i) → 0<C →
      ∀ (j0 : J) (p : anchorSpace j0×anchorSpace j0),
      Tendsto (fun k=>(logPairMap (minusKernel c a) (fun i=>C*c i)
        (fun i=>C*c i) j0)^[k] p) atTop (𝓝 0) := by
    intro n
    induction n using Nat.strong_induction_on with
    | h n ih =>
      intro J _ _ _ hJ c a C hc hcs ha0 ha hC j0 p
      by_cases hsmall : Fintype.card J≤2
      · exact small_card_all_pairs hc hcs ha hC hsmall j0 p
      have hcard : 3≤Fintype.card J:=by omega
      rcases eq_or_lt_of_le ha0 with hzero|hapos
      · subst a
        exact zero_parameter_all_pairs hc hcs hC j0 p
      let F : (anchorSpace j0×anchorSpace j0) → (anchorSpace j0×anchorSpace j0):=
        logPairMap (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) j0
      have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
      obtain ⟨B,hB,habs⟩:=actual_compact_absorption hc hcs ha hapos.le hC j0
      have htail (k : ℕ) : F^[k+2] p∈B := by
        simpa only [F,←Function.iterate_add_apply,Nat.add_comm] using habs (F^[k] p)
      have hmem : Tendsto (fun k=>F^[k+2] p) atTop (Filter.principal B):=
        tendsto_principal.2 (Eventually.of_forall htail)
      obtain ⟨x,_,hxtail⟩:=hB.exists_mapClusterPt hmem
      have hx : MapClusterPt x atTop (fun k=>F^[k] p):=
        MapClusterPt.of_comp (tendsto_add_atTop_nat 2) hxtail
      obtain ⟨Q,hQ,hrec,hseed⟩:=every_pair_has_positive_history j0 (minusKernel_pos hc ha) ht ht p
      have hrec0:=history_unit_relation hc ha hC hQ hrec
      obtain ⟨i,j,hij,hgap⟩:=actual_history_some_pair_synchronizes hapos hc ha hcard hQ hrec0
      have hiter (k : ℕ) : F^[k] p=(anchoredLog j0 (Q (k+1)),anchoredLog j0 (Q k)) := by
        rw [←hseed]
        exact logPairMap_iterate_history j0 (minusKernel_pos hc ha) ht ht hQ hrec k
      let curGap : (anchorSpace j0×anchorSpace j0) → ℝ:=fun z=>(z.1:J → ℝ) i-(z.1:J → ℝ) j
      let prevGap : (anchorSpace j0×anchorSpace j0) → ℝ:=fun z=>(z.2:J → ℝ) i-(z.2:J → ℝ) j
      have hcoord (h : J) : Continuous (fun z : anchorSpace j0=>(z:J → ℝ) h):=
        (continuous_apply h).comp continuous_subtype_val
      have hcurCont : Continuous curGap:=
        ((hcoord i).comp continuous_fst).sub ((hcoord j).comp continuous_fst)
      have hprevCont : Continuous prevGap:=
        ((hcoord i).comp continuous_snd).sub ((hcoord j).comp continuous_snd)
      have hcurEq (k : ℕ) : curGap (F^[k] p)=logGap (Q (k+1)) i j := by
        rw [hiter]
        exact anchoredLog_difference (hQ (k+1)) j0 i j
      have hprevEq (k : ℕ) : prevGap (F^[k] p)=logGap (Q k) i j := by
        rw [hiter]
        exact anchoredLog_difference (hQ k) j0 i j
      have hcurLim : Tendsto (fun k=>curGap (F^[k] p)) atTop (𝓝 0):=
        (hgap.comp (tendsto_add_atTop_nat 1)).congr' (Eventually.of_forall fun k=>(hcurEq k).symm)
      have hprevLim : Tendsto (fun k=>prevGap (F^[k] p)) atTop (𝓝 0):=
        hgap.congr' (Eventually.of_forall fun k=>(hprevEq k).symm)
      have hcurzero : curGap x=0:=
        eq_of_nhds_neBot ((hx.continuousAt_comp hcurCont.continuousAt).clusterPt.mono hcurLim)
      have hprevzero : prevGap x=0:=
        eq_of_nhds_neBot ((hx.continuousAt_comp hprevCont.continuousAt).clusterPt.mono hprevLim)
      have hcur : (x.1:J → ℝ) i=(x.1:J → ℝ) j:=sub_eq_zero.1 hcurzero
      have hprev : (x.2:J → ℝ) i=(x.2:J → ℝ) j:=sub_eq_zero.1 hprevzero
      let L := {k : J // k≠j}
      letI : Nonempty L:=proper_merge_nonempty i j hij
      let g : J → L:=mergeProjection i j hij
      have hg : Function.Surjective g:=mergeProjection_surjective i j hij
      have hlt : Fintype.card L<n:=by rw [←hJ]; exact proper_merge_card_lt j
      obtain ⟨q,hq⟩:=merge_axis_preimage i j hij j0 x hcur hprev
      have hbar:=mergeWeights_pos hg hc
      have habar:=parameter_lt_mergeWeights hg hc ha
      have hbs : (∑ k,mergeWeights g c k)=1:=(sum_mergeWeights g c).trans hcs
      have hl:=ih (Fintype.card L) hlt L rfl (mergeWeights g c) a C hbar hbs hapos.le habar hC (g j0) q
      have hxlim : Tendsto (fun k=>F^[k] x) atTop (𝓝 0) := by
        have hh:=(continuous_mergePairLift g j0).continuousAt.tendsto.comp hl
        rw [mergePairLift_zero] at hh
        apply hh.congr'
        apply Eventually.of_forall
        intro k
        change mergePairLift g j0
          ((logPairMap (minusKernel (mergeWeights g c) a)
            (fun l=>C*mergeWeights g c l) (fun l=>C*mergeWeights g c l) (g j0))^[k] q)=F^[k] x
        rw [merge_logPairMap_iterate hg hc ha hC j0 k q]
        exact congrArg (F^[k]) hq
      obtain ⟨U,hU,hzero,hbasin⟩:=actual_open_local_basin hc ha hapos hcard hC j0
      exact attracted_cluster_implies_attraction (actual_pairMap_continuous hc ha hC j0)
        hU hzero hbasin hx hxlim
  exact H (Fintype.card I) I rfl c a C hc hcs ha0 ha hC j0 p

#print axioms weighted_complement_all_pairs_attracted
end
end BDRS.WeightedDiagonalComplement
