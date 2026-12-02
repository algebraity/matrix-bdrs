import WeightedComplementSynchronization
import AnchoredLogDynamics

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma anchoredLog_difference {q : I → ℝ} (hq : ∀ i,0<q i) (j0 i j : I) :
    (anchoredLog j0 q:I → ℝ) i-(anchoredLog j0 q:I → ℝ) j=logGap q i j := by
  change Real.log (q i/q j0)-Real.log (q j/q j0)=Real.log (q i/q j)
  rw [Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j0)),
    Real.log_div (ne_of_gt (hq j)) (ne_of_gt (hq j0)),
    Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j))]
  ring

lemma history_unit_relation {c : I → ℝ} {a C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hC : 0<C) (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i) :
    ∀ n i,ordinary c a (extrap Q n) i=Q (n+2) i := by
  intro n i
  rw [←common_target_response hc ha hC (extrap_pos hQ n)]
  exact hrec n i

/-- A derived actual local basin in EVERY nontrivial dimension. No physical
Fin3 stability theorem or supplied local-attraction field is used. -/
theorem actual_open_local_basin {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hcard : 3≤Fintype.card I) (hC : 0<C) (j0 : I) :
    ∃ U : Set (anchorSpace j0×anchorSpace j0),IsOpen U ∧ 0∈U ∧
      ∀ p∈U,Tendsto (fun n=>(logPairMap (minusKernel c a) (fun i=>C*c i)
        (fun i=>C*c i) j0)^[n] p) atTop (𝓝 0) := by
  let U : Set (anchorSpace j0×anchorSpace j0):=Metric.ball 0 (lowGap/2)
  refine ⟨U,Metric.isOpen_ball,?_,?_⟩
  · simpa [U] using (half_pos lowGap_pos)
  · intro p hp
    have hpN : ‖p‖<lowGap/2:=by simpa [U,dist_eq_norm] using hp
    have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
    obtain ⟨Q,hQ,hrec,hseed⟩:=every_pair_has_positive_history j0 (minusKernel_pos hc ha) ht ht p
    have hrec0:=history_unit_relation hc ha hC hQ hrec
    have hinitial (i : I) : |logGap (Q 0) i j0|≤lowGap ∧ |logGap (Q 1) i j0|≤lowGap := by
      have hh0:=congrArg (fun z : anchorSpace j0×anchorSpace j0=>(z.2:I → ℝ) i) hseed
      have hh1:=congrArg (fun z : anchorSpace j0×anchorSpace j0=>(z.1:I → ℝ) i) hseed
      have hi0:=norm_le_pi_norm (p.2:I → ℝ) i
      have hi1:=norm_le_pi_norm (p.1:I → ℝ) i
      change |(p.2:I → ℝ) i|≤‖p.2‖ at hi0
      change |(p.1:I → ℝ) i|≤‖p.1‖ at hi1
      have hp0:=norm_snd_le p
      have hp1:=norm_fst_le p
      change logGap (Q 0) i j0=(p.2:I → ℝ) i at hh0
      change logGap (Q 1) i j0=(p.1:I → ℝ) i at hh1
      rw [hh0,hh1]
      constructor <;> linarith [lowGap_pos]
    have hlog : Tendsto (fun n=>anchoredLog j0 (Q n)) atTop (𝓝 (0:anchorSpace j0)) := by
      apply tendsto_subtype_rng.2
      apply tendsto_pi_nhds.2
      intro i
      have hh:=actual_history_gap_converges ha0 hc ha hcard hQ hrec0 i j0
        (hinitial i).1 (hinitial i).2
      exact hh
    have hpairs:=(hlog.comp (tendsto_add_atTop_nat 1)).prodMk_nhds hlog
    have he (n : ℕ) : (logPairMap (minusKernel c a) (fun i=>C*c i)
        (fun i=>C*c i) j0)^[n] p=(anchoredLog j0 (Q (n+1)),anchoredLog j0 (Q n)) := by
      rw [←hseed]
      exact logPairMap_iterate_history j0 (minusKernel_pos hc ha) ht ht hQ hrec n
    exact hpairs.congr' (Eventually.of_forall fun n=>(he n).symm)

#print axioms actual_open_local_basin
end
end BDRS.WeightedDiagonalComplement
