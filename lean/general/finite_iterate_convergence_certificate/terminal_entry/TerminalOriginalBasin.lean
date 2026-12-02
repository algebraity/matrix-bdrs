import TerminalSignedAbsorber
import OriginalNeighborhood

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood BDRS.PosteriorOverlap BDRS.MarginalOverlap Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 250000

lemma uniform_sinkhorn (d : Col → ℝ) {C : ℝ} (hC : 0<C) (z : Col → ℝ) :
    sinkhorn (kernel d) (fun _ => C/3) (fun _ => C/3) z=
      sinkhorn (kernel d) (fun _ => 1) (fun _ => 1) z := by
  have hn : C/3≠0 := ne_of_gt (div_pos hC (by norm_num))
  simpa only [mul_one] using sinkhorn_common_target_scale
    (kernel d) (fun _ => 1) (fun _ => 1) z hn

lemma uniform_log_pair_eq {d : Col → ℝ} (hd : admissible d) {C : ℝ} (hC : 0<C) :
    logPairMap (kernel d) (fun _ => C/3) (fun _ => C/3) (2:Col)=dynamics d := by
  funext p
  apply Prod.ext
  · apply Subtype.ext
    funext j
    have hK := kernel_pos (fun i => (hd i).1)
    have hc : ∀ i : Col,0<C/3 := fun _ => div_pos hC (by norm_num)
    have h1 : ∀ i : Col,0<(1:ℝ) := fun _ => by norm_num
    change logMap (kernel d) (fun _ => C/3) (fun _ => C/3) (extrapolateCLM 2 p) j-
      logMap (kernel d) (fun _ => C/3) (fun _ => C/3) (extrapolateCLM 2 p) 2=
      logMap (kernel d) (fun _ => 1) (fun _ => 1) (extrapolateCLM 2 p) j-
      logMap (kernel d) (fun _ => 1) (fun _ => 1) (extrapolateCLM 2 p) 2
    simp only [logMap_eq_log_sinkhorn hK hc hc,logMap_eq_log_sinkhorn hK h1 h1,
      uniform_sinkhorn d hC]
  · rfl

/-- Semantic finite-entry helper. The eventual ENTRY client must discharge
its explicit entry property by a complete finite cover or analytic envelope;
this lemma is not a production-checker/PASS binding. -/
theorem all_attracted_of_signed_entry {d : Col → ℝ} (hd : admissible d)
    (hentry : ∀ p : LogPair,∃ N : ℕ,terminalValues ((signedStep d)^[N] (encode p))) :
    ∃ z : LogPair,IsFixedPt (dynamics d) z ∧
      ∀ p,Tendsto (fun n => (dynamics d)^[n] p) atTop (𝓝 z) := by
  obtain ⟨_,_,z,hz,hfix,hlim,_⟩ := actual_local_basin hd
  refine ⟨z,hfix,?_⟩
  intro p
  obtain ⟨N,hN⟩ := hentry p
  have hmem : (dynamics d)^[N] p∈logBasin := by
    apply (terminal_encode_iff _).1
    rw [←signedStep_iterate_encode (fun i => (hd i).1)]
    exact hN
  have ht := hlim ((dynamics d)^[N] p) hmem
  apply (tendsto_add_atTop_iff_nat (f:=fun n => (dynamics d)^[n] p) N).1
  simpa only [←Function.iterate_add_apply] using ht

/-- Exact SAME-original completion for a proved semantic entry property.
No local stability or target normalization premise remains; the finite-entry
hypothesis is explicit until a cover/envelope supplies it. -/
theorem original_uniform_converges_of_entry {d : Col → ℝ} (hd : admissible d)
    {C : ℝ} (hC : 0<C) {v : Col → ℝ} (hv : ∀ j,0<v j)
    (hentry : ∀ p : LogPair,∃ N : ℕ,terminalValues ((signedStep d)^[N] (encode p))) :
    ∃ a b : Col → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep (fun _ => C/3) (fun _ => C/3))^[n] (kernel d,v)).1)
        atTop (𝓝 (fun i j => a i*kernel d i j*b j)) ∧
      (∀ i,∑ j,a i*kernel d i j*b j=C/3) ∧
      (∀ j,∑ i,a i*kernel d i j*b j=C/3) := by
  obtain ⟨z,_,hlim⟩ := all_attracted_of_signed_entry hd hentry
  apply original_converges_of_all_pairs_attracted (2:Col)
    (kernel_pos (fun i => (hd i).1))
    (fun _ => div_pos hC (by norm_num)) (fun _ => div_pos hC (by norm_num)) rfl hv
  rw [uniform_log_pair_eq hd hC]
  exact hlim

#print axioms uniform_log_pair_eq
#print axioms all_attracted_of_signed_entry
#print axioms original_uniform_converges_of_entry
end
end BDRS.CalibrationTerminal
