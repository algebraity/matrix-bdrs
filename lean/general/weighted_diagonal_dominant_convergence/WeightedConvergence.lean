import WeightedCompact
import WeightedTrace

namespace BDRS.WeightedDiagonalDominant
open BDRS.Cycle BDRS.ProjectiveReduction Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

theorem history_pair_converges {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i) :
    Tendsto (fun n=>(historyP c b Q n,historyZ c Q n)) atTop
      (𝓝 ((fun _=>1),(fun _=>1))) := by
  have hloss:=(history_loss_tendsto_zero hc hcs hb hC hQ hrec).comp (tendsto_add_atTop_nat 1)
  have htail : Tendsto (fun n=>(historyP c b Q (n+1),historyZ c Q (n+1))) atTop
      (𝓝 ((fun _=>1),(fun _=>1))) := by
    apply (pairBox_compact c b).tendsto_nhds_of_unique_mapClusterPt
      (Eventually.of_forall (history_pair_mem_tail hc hcs hb hC hQ hrec))
    intro x hx hcluster
    have hp : ∀ i,0<x.1 i:=fun i=>(tailLower_pos hc hb).trans_le (hx.1.1.1 i)
    have hz : ∀ i,0<x.2 i:=fun i=>(tailLower_pos hc hb).trans_le (hx.2.1.1 i)
    have hcont:=finiteLoss_continuousAt hc hb hp hz
    have hcL:=hcluster.continuousAt_comp hcont
    have hzero : finiteLoss c b x.1 x.2=0:=eq_of_nhds_neBot (hcL.clusterPt.mono hloss)
    have he:=finiteLoss_eq_zero_imp hc hcs hb hp hz hx.1.2 hx.2.2 hzero
    exact Prod.ext he.1 he.2
  exact (tendsto_add_atTop_iff_nat (f:=fun n=>(historyP c b Q n,historyZ c Q n)) 1).1 htail

theorem weighted_history_profile_converges {c : I → ℝ} {b C : ℝ} {Q : ℕ → I → ℝ}
    (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (hb : 0≤b) (hC : 0<C)
    (hQ : ∀ n i,0<Q n i)
    (hrec : ∀ n i,sinkhorn (kernel c b) (fun i=>C*c i) (fun i=>C*c i) (extrap Q n) i=Q (n+2) i)
    (j0 : I) : Tendsto (fun n=>normalize j0 (Q n)) atTop (𝓝 (fun _=>1)) := by
  have hp : Tendsto (historyP c b Q) atTop (𝓝 (fun _=>1)):=
    (continuous_fst : Continuous (Prod.fst : ((I → ℝ)×(I → ℝ)) → (I → ℝ))).continuousAt.tendsto.comp
      (history_pair_converges hc hcs hb hC hQ hrec)
  have hS : 0<1+b:=by linarith
  have htail : Tendsto (fun n=>normalize j0 (Q (n+2))) atTop (𝓝 (fun _=>1)) :=by
    apply tendsto_pi_nhds.2
    intro i
    have hnum : Tendsto (fun n=>1+b*historyP c b Q n j0) atTop (𝓝 (1+b)) := by
      simpa only [mul_one] using tendsto_const_nhds.add
        (tendsto_const_nhds.mul (tendsto_pi_nhds.1 hp j0))
    have hden : Tendsto (fun n=>1+b*historyP c b Q n i) atTop (𝓝 (1+b)) := by
      simpa only [mul_one] using tendsto_const_nhds.add
        (tendsto_const_nhds.mul (tendsto_pi_nhds.1 hp i))
    have hh:=hnum.div hden (ne_of_gt hS)
    have he (n : ℕ) : (1+b*historyP c b Q n j0)/(1+b*historyP c b Q n i)=normalize j0 (Q (n+2)) i :=by
      unfold BDRS.ProjectiveReduction.normalize
      rw [history_produced hc hb hC hQ hrec n i,history_produced hc hb hC hQ hrec n j0]
      have hmi : 0<1+b*historyP c b Q n i:=by
        nlinarith [mul_nonneg hb (historyP_pos hc hb hQ n i).le]
      have hmj : 0<1+b*historyP c b Q n j0:=by
        nlinarith [mul_nonneg hb (historyP_pos hc hb hQ n j0).le]
      field_simp [ne_of_gt (historyW_pos hc hb hQ n),ne_of_gt hmi,ne_of_gt hmj]
    have ht:=hh.congr' (Eventually.of_forall he)
    simpa only [div_self (ne_of_gt hS)] using ht
  exact (tendsto_add_atTop_iff_nat (f:=fun n=>normalize j0 (Q n)) 2).1 htail

#print axioms history_pair_converges
#print axioms weighted_history_profile_converges
end
end BDRS.WeightedDiagonalDominant
