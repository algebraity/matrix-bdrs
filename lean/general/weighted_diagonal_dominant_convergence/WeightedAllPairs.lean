import WeightedConvergence
import AnchoredLogDynamics

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma anchoredLog_one (j0 : I) : anchoredLog j0 (fun _ : I=>1)=0 := by
  apply Subtype.ext
  funext i
  simp [anchoredLog]

theorem weighted_all_pairs_attracted {c : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C) (j0 : I)
    (p : anchorSpace j0×anchorSpace j0) :
    Tendsto (fun n=>(logPairMap (kernel c b) (fun i=>C*c i) (fun i=>C*c i) j0)^[n] p)
      atTop (𝓝 (0,0)) := by
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  obtain ⟨Q,hQ,hrec,hinit⟩:=every_pair_has_positive_history j0 (kernel_pos hc hb) ht ht p
  have hp:=weighted_history_profile_converges hc hcs hb hC hQ hrec j0
  have hl:=anchoredLog_tendsto_of_profile_limit j0 hQ (fun _=>by norm_num) rfl hp
  have hpair:=(hl.comp (tendsto_add_atTop_nat 1)).prodMk_nhds hl
  have he (n : ℕ) :
      (logPairMap (kernel c b) (fun i=>C*c i) (fun i=>C*c i) j0)^[n] p=
        (anchoredLog j0 (Q (n+1)),anchoredLog j0 (Q n)) :=by
    have h:=logPairMap_iterate_history j0 (kernel_pos hc hb) ht ht hQ hrec n
    rw [hinit] at h
    exact h
  have hlim:=hpair.congr' (Eventually.of_forall fun n=>(he n).symm)
  simpa only [anchoredLog_one] using hlim

#print axioms weighted_all_pairs_attracted
end
end BDRS.WeightedDiagonalDominant
