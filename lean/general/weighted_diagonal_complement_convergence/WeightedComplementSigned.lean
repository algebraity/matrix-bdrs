import WeightedComplementOriginal

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma signed_kernel_pos {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hb : ∀ i,0<c i+b) (i j : I) : 0<kernel c b i j := by
  unfold kernel
  split_ifs with h
  · subst j; exact hb i
  · simpa using hc j

lemma signed_total_pos {c : I → ℝ} {b : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) : 0<1+b := by
  let i : I:=Classical.choice inferInstance
  linarith [hb i,weight_le_one hc hcs i]

theorem signed_weighted_all_pairs {c : I → ℝ} {b C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hC : 0<C) (j0 : I)
    (p : anchorSpace j0×anchorSpace j0) :
    Tendsto (fun n=>(logPairMap (kernel c b) (fun i=>C*c i) (fun i=>C*c i) j0)^[n] p)
      atTop (𝓝 0) := by
  by_cases hb0 : 0≤b
  · exact weighted_all_pairs_attracted hc hcs hb0 hC j0 p
  · have ha : ∀ i,-b<c i:=fun i=>by linarith [hb i]
    have h:=weighted_complement_all_pairs_attracted hc hcs (by linarith : 0≤-b) ha hC j0 p
    simpa only [minusKernel,neg_neg] using h

theorem signed_history_profile_converges {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (j0 : I) : Tendsto (fun n=>BDRS.ProjectiveReduction.normalize j0 (Q n)) atTop (𝓝 (fun _=>1)) := by
  by_cases hb0 : 0≤b
  · exact weighted_history_profile_converges hc hcs hb0 hC hQ hrec j0
  · have ha : ∀ i,-b<c i:=fun i=>by linarith [hb i]
    apply complement_history_profile_converges hc hcs (by linarith : 0≤-b) ha hC hQ ?_ j0
    intro n i
    simpa only [minusKernel,neg_neg] using hrec n i

lemma signed_fixed_column {c : I → ℝ} {b C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hC : 0<C) :
    sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1)=(fun _=>1) := by
  by_cases hb0 : 0≤b
  · exact weighted_fixed_column hc hcs hb0 hC
  · have ha : ∀ i,-b<c i:=fun i=>by linarith [hb i]
    simpa only [minusKernel,neg_neg] using complement_fixed_column hc hcs ha hC

theorem signed_weighted_original_limit {c v : I → ℝ} {b C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (kernel c b,v)).1)
      atTop (𝓝 (limitMatrix c b C)) ∧
    (∀ i,∑ j,limitMatrix c b C i j=C*c i) ∧
    (∀ j,∑ i,limitMatrix c b C i j=C*c j) := by
  by_cases hb0 : 0≤b
  · exact weighted_original_limit hc hcs hb0 hC hv
  · have ha : ∀ i,-b<c i:=fun i=>by linarith [hb i]
    have hh:=complement_original_limit hc hcs (by linarith : 0≤-b) ha hC hv
    have he : complementLimit c (-b) C=limitMatrix c b C := by
      funext i j
      simp only [complementLimit,minusKernel,neg_neg,sub_neg_eq_add,limitMatrix]
    rw [he] at hh
    simpa only [minusKernel,neg_neg] using hh

theorem signed_weighted_original_converges {c v : I → ℝ} {b C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hb : ∀ i,0<c i+b) (hC : 0<C) (hv : ∀ i,0<v i) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (kernel c b,v)).1)
        atTop (𝓝 (fun i j=>left i*kernel c b i j*right j)) ∧
      (∀ i,∑ j,left i*kernel c b i j*right j=C*c i) ∧
      (∀ j,∑ i,left i*kernel c b i j*right j=C*c j) := by
  by_cases hb0 : 0≤b
  · exact weighted_original_converges hc hcs hb0 hC hv
  · have ha : ∀ i,-b<c i:=fun i=>by linarith [hb i]
    simpa only [minusKernel,neg_neg] using
      complement_original_converges hc hcs (by linarith : 0≤-b) ha hC hv

#print axioms signed_weighted_all_pairs
#print axioms signed_weighted_original_limit
#print axioms signed_weighted_original_converges
end
end BDRS.WeightedDiagonalComplement
