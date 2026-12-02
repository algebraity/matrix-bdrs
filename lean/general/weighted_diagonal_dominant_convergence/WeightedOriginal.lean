import WeightedAllPairs

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def limitMatrix (c : I → ℝ) (b C : ℝ) (i j : I) : ℝ :=C*c i*kernel c b i j/(1+b)

lemma weighted_fixed_column {c : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C) :
    sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1)=(fun _=>1) := by
  funext i
  rw [normalized_response hc hb hC (fun _=>by norm_num) (mean_one hcs),responseRatio_one hcs hb]
  norm_num

lemma weighted_scaledOutput {c : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C) :
    scaledOutput (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (fun _=>1)=limitMatrix c b C := by
  funext i j
  unfold scaledOutput limitMatrix
  rw [weighted_fixed_column hc hcs hb hC,kernel_row_sum hcs]
  ring

theorem weighted_original_limit {c v : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C) (hv : ∀ i,0<v i) :
    Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (kernel c b,v)).1)
      atTop (𝓝 (limitMatrix c b C)) ∧
    (∀ i,∑ j,limitMatrix c b C i j=C*c i) ∧
    (∀ j,∑ i,limitMatrix c b C i j=C*c j) := by
  have ht : ∀ i,0<C*c i:=fun i=>mul_pos hC (hc i)
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence (kernel_pos hc hb) ht ht hv
  let j0 : I:=Classical.choice inferInstance
  have hl:=weighted_history_profile_converges hc hcs hb hC hQ hrec j0
  have h:=R1_original j0 (kernel_pos hc hb) ht ht rfl hQ (fun _=>by norm_num) hl hrec
  have hout:=weighted_scaledOutput hc hcs hb hC
  rw [hseed,hout] at h
  exact ⟨h.2.1,h.2.2.1,h.2.2.2⟩

theorem weighted_original_converges {c v : I → ℝ} {b C : ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C) (hv : ∀ i,0<v i) :
    ∃ left right : I → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (fun i=>C*c i) (fun i=>C*c i))^[n] (kernel c b,v)).1)
        atTop (𝓝 (fun i j=>left i*kernel c b i j*right j)) ∧
      (∀ i,∑ j,left i*kernel c b i j*right j=C*c i) ∧
      (∀ j,∑ i,left i*kernel c b i j*right j=C*c j) := by
  have h:=weighted_original_limit hc hcs hb hC hv
  have hS : 0<1+b:=by linarith
  have he : (fun i j=> (C*c i/(1+b))*kernel c b i j*(1:ℝ))=limitMatrix c b C :=by
    funext i j
    unfold limitMatrix
    ring
  refine ⟨fun i=>C*c i/(1+b),fun _=>1,fun i=>div_pos (mul_pos hC (hc i)) hS,
    fun _=>by norm_num,?_,?_,?_⟩
  · simpa only [he] using h.1
  · intro i
    calc
      _ = ∑ j,limitMatrix c b C i j :=Finset.sum_congr rfl fun j _=>congrFun (congrFun he i) j
      _ = _ :=h.2.1 i
  · intro j
    calc
      _ = ∑ i,limitMatrix c b C i j :=Finset.sum_congr rfl fun i _=>congrFun (congrFun he i) j
      _ = _ :=h.2.2 j

#print axioms weighted_original_limit
#print axioms weighted_original_converges
end
end BDRS.WeightedDiagonalDominant
