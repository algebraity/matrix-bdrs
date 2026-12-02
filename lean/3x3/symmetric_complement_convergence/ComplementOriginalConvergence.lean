import ComplementAllPairs

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 700000

def limitMatrix (a C : ℝ) (i j : Index) : ℝ :=
  (C/(3*(3-a)))*kernel a i j

/-- Complete all-start SAME-original convergence for EVERY positive member
of J-aI, including rank one a=0, at any original positive common total.
No scalar, local-basin, work, entry or future-tail hypothesis remains. -/
theorem actual_symmetric_complement_original_converges
    {a C : ℝ} {v : Index → ℝ} (ha0 : 0≤a) (ha1 : a<1)
    (hC : 0<C) (hv : ∀ j,0<v j) :
    Tendsto (fun n => ((bdrsStep (targets C) (targets C))^[n] (kernel a,v)).1)
      atTop (𝓝 (limitMatrix a C)) ∧
      (∀ i,∑ j,limitMatrix a C i j=C/3) ∧
      (∀ j,∑ i,limitMatrix a C i j=C/3) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence (kernel_pos ha1)
    (targets_pos hC) (targets_pos hC) hv
  have hraw : ∀ n j,ordinary a (extrap Q n) j=Q (n+2) j := by
    intro n j
    rw [←sinkhorn_uniform_eq ha1 hC (extrap_pos hQ n) j]
    exact hrec n j
  have hpair := complement_all_pairs_attracted ha0 ha1
    (anchoredLog 0 (Q 1),anchoredLog 0 (Q 0))
  have hlogs : Tendsto (fun n => anchoredLog 0 (Q n)) atTop (𝓝 0) := by
    have hh := continuous_snd.continuousAt.tendsto.comp hpair
    simpa [Function.comp_def,logPairMap_iterate_history 0 (kernel_pos ha1)
      ones_pos ones_pos hQ hraw] using hh
  have hlim : Tendsto (fun n => normalize 0 (Q n)) atTop (𝓝 ones) := by
    apply tendsto_pi_nhds.2
    intro j
    have heval : Continuous (fun x : anchorSpace (0:Index) => (x:Index → ℝ) j) :=
      (continuous_apply j).comp continuous_subtype_val
    have hh := Real.continuous_exp.continuousAt.tendsto.comp
      (heval.continuousAt.tendsto.comp hlogs)
    simpa [Function.comp_def,anchoredLog,BDRS.ProjectiveReduction.normalize,
      Real.exp_log (div_pos (hQ _ _) (hQ _ _)),ones] using hh
  obtain ⟨hfix,ht,hrow,hcol⟩ := R1_original 0 (kernel_pos ha1)
    (targets_pos hC) (targets_pos hC) rfl hQ ones_pos hlim hrec
  have hout : scaledOutput (kernel a) (targets C) (targets C) ones=limitMatrix a C := by
    funext i j
    simp only [scaledOutput,hfix,rowDen_ones,targets,ones,limitMatrix,mul_one]
    have hS : 3-a≠0 := by linarith
    field_simp
    <;> ring
  rw [hout,hseed] at ht
  rw [hout] at hrow hcol
  exact ⟨ht,hrow,hcol⟩

theorem actual_symmetric_complement_positive_scaling_limit
    {a C : ℝ} {v : Index → ℝ} (ha0 : 0≤a) (ha1 : a<1)
    (hC : 0<C) (hv : ∀ j,0<v j) :
    ∃ l b : Index → ℝ,(∀ i,0<l i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep (targets C) (targets C))^[n] (kernel a,v)).1)
        atTop (𝓝 (fun i j => l i*kernel a i j*b j)) ∧
      (∀ i,∑ j,l i*kernel a i j*b j=C/3) ∧
      (∀ j,∑ i,l i*kernel a i j*b j=C/3) := by
  obtain ⟨ht,hr,hc⟩ := actual_symmetric_complement_original_converges ha0 ha1 hC hv
  have hmat : limitMatrix a C=(fun i j => (C/(3*(3-a)))*kernel a i j*ones j) := by
    funext i j
    simp [limitMatrix,ones]
  rw [hmat] at ht hr hc
  exact ⟨(fun _ => C/(3*(3-a))),ones,(fun _ => original_limit_positive ha1 hC),
    ones_pos,ht,hr,hc⟩

#print axioms actual_symmetric_complement_original_converges
#print axioms actual_symmetric_complement_positive_scaling_limit
end
end BDRS.SymmetricComplement
