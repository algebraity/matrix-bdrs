import TraceHistoryConvergence
import ProducedOriginalPayment

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior BDRS.ProjectiveReduction Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 450000

lemma normalize_eq_exp_centeredLog {q : Index → ℝ} (hq : ∀ j,0<q j) (j : Index) :
    normalize 0 q j=Real.exp (centeredLog q j-centeredLog q 0) := by
  rw [centeredLog_difference,Real.exp_sub,Real.exp_log (hq j),Real.exp_log (hq 0)]
  rfl

/-- The finite ENTRY CRITERION is tested on the actual row-normalized kernel.
Every physical local, work, entry, compactness and convergence premise is
derived. The conclusion retains the SAME original matrix, auxiliary start,
arbitrary positive common total, positive factors, and BOTH original margins. -/
theorem actual_uniform_original_converges_of_entry_criterion
    {H : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hH : ∀ i j,0<H i j) (hC : 0<C) (hv : ∀ j,0<v j)
    (hcrit : EntryCriterion (rowNormalized H)) :
    ∃ a b : Index → ℝ,(∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep (targets C) (targets C))^[n] (H,v)).1) atTop
        (𝓝 (fun i j => a i*H i j*b j)) ∧
      (∀ i,∑ j,a i*H i j*b j=C/3) ∧ (∀ j,∑ i,a i*H i j*b j=C/3) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hH (targets_pos hC) (targets_pos hC) hv
  have hraw := raw_recurrence_of_uniform hC hrec
  have hnormrec (k : ℕ) (j : Index) : ordinary (rowNormalized H) (extrap Q k) j=Q (k+2) j := by
    rw [ordinary_rowNormalized (z:=extrap Q k) hH (bare_pos (hQ (k+1)) (hQ k))]
    exact hraw k j
  obtain ⟨xstar,hmean,hstationary,hlogs⟩ := actual_history_converges (rowNormalized_pos hH)
    (rowNormalized_diag hH) hcrit hQ hnormrec
  let u : Index → ℝ := fun j => Real.exp (xstar j-xstar 0)
  have hu : ∀ j,0<u j := fun j => Real.exp_pos _
  have hlim : Tendsto (fun n => normalize 0 (Q n)) atTop (𝓝 u) := by
    apply tendsto_pi_nhds.2
    intro j
    have hj := ((coordinateCLM j).continuous.tendsto xstar).comp hlogs
    have h0 := ((coordinateCLM 0).continuous.tendsto xstar).comp hlogs
    have ht := Real.continuous_exp.continuousAt.tendsto.comp (hj.sub h0)
    change Tendsto (fun n => Real.exp (centeredLog (Q n) j-centeredLog (Q n) 0))
      atTop (𝓝 (u j)) at ht
    exact ht.congr' (Eventually.of_forall (fun n => (normalize_eq_exp_centeredLog (hQ n) j).symm))
  obtain ⟨hfix,ht,hrow,hcol⟩ := R1_original 0 hH (targets_pos hC) (targets_pos hC) rfl hQ hu hlim hrec
  let a : Index → ℝ := fun i => (C/3)/rowDen H u i
  have hout : scaledOutput H (targets C) (targets C) u=fun i j => a i*H i j*u j := by
    funext i j
    unfold scaledOutput
    rw [hfix]
    dsimp [a,targets]
    ring
  rw [hout] at ht hrow hcol
  rw [hseed] at ht
  exact ⟨a,u,(fun i => div_pos (targets_pos hC i) (rowDen_pos hH hu i)),hu,ht,hrow,hcol⟩

#print axioms normalize_eq_exp_centeredLog
#print axioms actual_uniform_original_converges_of_entry_criterion
end
end BDRS.DiagonalTrace
