import WeightedComplementResponse
import WeightedAllPairs
import RankTwoGlobalAttraction

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma small_card_all_pairs {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) (hC : 0<C) (hsmall : Fintype.card I≤2)
    (j0 : I) (p : anchorSpace j0×anchorSpace j0) :
    Tendsto (fun n=>(logPairMap (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) j0)^[n] p)
      atTop (𝓝 0) := by
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  have hrank : (Matrix.of (minusKernel c a)).rank≤2 :=
    (Matrix.rank_le_card_width _).trans hsmall
  obtain ⟨u,hu,hu0,hfix,_,hall⟩:=rank_two_all_pairs_attracted j0
    (minusKernel_pos hc ha) hrank ht ht rfl
  have hones : ∀ j,sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1) j=1 := by
    intro j
    rw [common_target_response hc ha hC (fun _=>by norm_num),ordinary_one hc hcs ha]
  have huone : u=(fun _=>1):=normalized_fixed_column_unique j0 (minusKernel_pos hc ha) ht hu
    (fun _=>by norm_num) hu0 rfl hfix hones
  simpa only [huone,anchoredLog_one,Prod.zero_eq_mk] using hall p

lemma zero_parameter_all_pairs {c : I → ℝ} {C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (hC : 0<C) (j0 : I) (p : anchorSpace j0×anchorSpace j0) :
    Tendsto (fun n=>(logPairMap (minusKernel c 0) (fun i=>C*c i) (fun i=>C*c i) j0)^[n] p)
      atTop (𝓝 0) := by
  simpa only [minusKernel,neg_zero,Prod.zero_eq_mk] using weighted_all_pairs_attracted hc hcs (by norm_num : (0:ℝ)≤0) hC j0 p

#print axioms small_card_all_pairs
#print axioms zero_parameter_all_pairs
end
end BDRS.WeightedDiagonalComplement
