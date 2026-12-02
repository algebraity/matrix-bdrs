import WeightedComplementInduction
import WeightedOriginal

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

theorem complement_history_profile_converges {c : I → ℝ} {a C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (ha0 : 0≤a) (ha : ∀ i,a<c i) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (j0 : I) : Tendsto (fun n=>BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 (fun _=>1)) := by
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  have hh:=weighted_complement_all_pairs_attracted hc hcs ha0 ha hC j0
    (anchoredLog j0 (Q 1),anchoredLog j0 (Q 0))
  have hlog : Tendsto (fun n=>anchoredLog j0 (Q n)) atTop (𝓝 (0:anchorSpace j0)) := by
    have hs:=continuous_snd.continuousAt.tendsto.comp hh
    exact hs.congr' (Eventually.of_forall fun n=>by
      change ((logPairMap (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) j0)^[n]
        (anchoredLog j0 (Q 1),anchoredLog j0 (Q 0))).2=anchoredLog j0 (Q n)
      rw [logPairMap_iterate_history j0 (minusKernel_pos hc ha) ht ht hQ hrec])
  apply tendsto_pi_nhds.2
  intro i
  have hi:=((continuous_apply i).comp continuous_subtype_val).continuousAt.tendsto.comp hlog
  have he:=Real.continuous_exp.continuousAt.tendsto.comp hi
  simpa only [Function.comp_def,anchoredLog,Submodule.coe_zero,Pi.zero_apply,Real.exp_zero,
    Real.exp_log (div_pos (hQ _ i) (hQ _ j0)),BDRS.ProjectiveReduction.normalize] using he

def complementLimit (c : I → ℝ) (a C : ℝ) (i j : I) : ℝ:=C*c i*minusKernel c a i j/(1-a)

lemma complement_fixed_column {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) (hC : 0<C) :
    sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1)=(fun _=>1) := by
  rw [common_target_response hc ha hC (fun _=>by norm_num),ordinary_one hc hcs ha]

lemma complement_scaledOutput {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) (hC : 0<C) :
    scaledOutput (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1)=complementLimit c a C := by
  funext i j
  unfold scaledOutput complementLimit
  rw [complement_fixed_column hc hcs ha hC,minusKernel,kernel_row_sum hcs]
  ring

theorem complement_original_limit {c v : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha0 : 0≤a) (ha : ∀ i,a<c i) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (minusKernel c a,v)).1)
      atTop (𝓝 (complementLimit c a C)) ∧
    (∀ i,∑ j,complementLimit c a C i j=C*c i) ∧
    (∀ j,∑ i,complementLimit c a C i j=C*c j) := by
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence (minusKernel_pos hc ha) ht ht hv
  let j0 : I:=Classical.choice inferInstance
  have hl:=complement_history_profile_converges hc hcs ha0 ha hC hQ hrec j0
  have h:=R1_original j0 (minusKernel_pos hc ha) ht ht rfl hQ (fun _=>by norm_num) hl hrec
  rw [hseed,complement_scaledOutput hc hcs ha hC] at h
  exact ⟨h.2.1,h.2.2.1,h.2.2.2⟩

theorem complement_original_converges {c v : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha0 : 0≤a) (ha : ∀ i,a<c i) (hC : 0<C) (hv : ∀ i,0<v i) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (minusKernel c a,v)).1)
        atTop (𝓝 (fun i j=>left i*minusKernel c a i j*right j)) ∧
      (∀ i,∑ j,left i*minusKernel c a i j*right j=C*c i) ∧
      (∀ j,∑ i,left i*minusKernel c a i j*right j=C*c j) := by
  have h:=complement_original_limit hc hcs ha0 ha hC hv
  have hS : 0<1-a:=by linarith [parameter_lt_one hc hcs ha]
  have he : (fun i j=>(C*c i/(1-a))*minusKernel c a i j*(1:ℝ))=complementLimit c a C := by
    funext i j
    unfold complementLimit
    ring
  refine ⟨fun i=>C*c i/(1-a),fun _=>1,fun i=>div_pos (mul_pos hC (hc i)) hS,
    fun _=>by norm_num,?_,?_,?_⟩
  · simpa only [he] using h.1
  · intro i
    simpa only [←he] using h.2.1 i
  · intro j
    simpa only [←he] using h.2.2 j

#print axioms complement_history_profile_converges
#print axioms complement_original_limit
#print axioms complement_original_converges
end
end BDRS.WeightedDiagonalComplement
