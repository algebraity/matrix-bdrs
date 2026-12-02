import PairedScaling
import SectorOriginal

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.SymmetricComplement Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 650000

theorem paired_history_profile_limit {a e C : ℝ} {Q : ℕ → Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C) (hgain : (pairKappa a)^2≤tubeR)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn (pairedKernel a e) (uniformTargets C) (uniformTargets C)
      (extrap Q n) j=Q (n+2) j) :
    Tendsto (fun n=>normalize (2 : Col) (Q n)) atTop (𝓝 (normalizedPairedProfile a e)) := by
  obtain ⟨u,hu,hu0,hlim,hfix⟩:=sector_history_has_profile_limit (pairedKernel_pos ha he)
    (uniformTargets_pos hC) (uniformTargets_pos hC) rfl (paired_global_sector ha he hC hgain) hQ hrec
  have heq : u=normalizedPairedProfile a e:=normalized_fixed_column_unique (2 : Col)
    (pairedKernel_pos ha he) (uniformTargets_pos hC) hu (normalizedPairedProfile_pos ha he)
    hu0 (normalizedPairedProfile_one ha he) hfix (normalizedPairedProfile_fixed ha he hC)
  rwa [heq] at hlim

/-- ALL original starts of the broader positive paired family. Every sector,
axis, fixed point, local and global entry premise has been derived. -/
theorem paired_original_limit {a e C : ℝ} {v : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (|a-1|/(a+1))^2≤(11/16 : ℝ)) (hv : ∀ j,0<v j) :
    Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
      (pairedKernel a e,v)).1) atTop (𝓝 (pairedLimit a e C)) ∧
      (∀ i,∑ j,pairedLimit a e C i j=C/3) ∧
      (∀ j,∑ i,pairedLimit a e C i j=C/3) := by
  have hg : (pairKappa a)^2≤tubeR:=by simpa only [pairKappa,tubeR] using hgain
  obtain ⟨Q,hQ,hrec,hseed⟩:=original_has_recurrence (pairedKernel_pos ha he)
    (uniformTargets_pos hC) (uniformTargets_pos hC) hv
  have hlim:=paired_history_profile_limit ha he hC hg hQ hrec
  obtain ⟨_,ht,hrow,hcol⟩:=R1_original (2 : Col) (pairedKernel_pos ha he)
    (uniformTargets_pos hC) (uniformTargets_pos hC) rfl hQ
    (normalizedPairedProfile_pos ha he) hlim hrec
  rw [paired_output_normalized_profile ha he hC,hseed] at ht
  rw [paired_output_normalized_profile ha he hC] at hrow hcol
  exact ⟨ht,hrow,hcol⟩

theorem paired_original_positive_scaling_limit {a e C : ℝ} {v : Col → ℝ}
    (ha : 0<a) (he : 0<e) (hC : 0<C)
    (hgain : (|a-1|/(a+1))^2≤(11/16 : ℝ)) (hv : ∀ j,0<v j) :
    ∃ left right : Col → ℝ,(∀ i,0<left i) ∧ (∀ j,0<right j) ∧
      Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
        (pairedKernel a e,v)).1) atTop
        (𝓝 (fun i j=>left i*pairedKernel a e i j*right j)) ∧
      (∀ i,∑ j,left i*pairedKernel a e i j*right j=C/3) ∧
      (∀ j,∑ i,left i*pairedKernel a e i j*right j=C/3) := by
  obtain ⟨ht,hr,hc⟩:=paired_original_limit ha he hC hgain hv
  exact ⟨(fun i=>(C/(3*pairedScale a e))*pairedProfile a e i),pairedProfile a e,
    (fun i=>mul_pos (div_pos hC (mul_pos (by norm_num) (pairedScale_pos ha he)))
      (pairedProfile_pos ha he i)),pairedProfile_pos ha he,ht,hr,hc⟩

lemma paired_gain_of_interval {a : ℝ} (hlo : (1/5 : ℝ)≤a) (hhi : a≤5) :
    (|a-1|/(a+1))^2≤(11/16 : ℝ) := by
  have ha : 0<a:=lt_of_lt_of_le (by norm_num : (0 : ℝ)<1/5) hlo
  have hden : 0<a+1:=by linarith
  have habs : |a-1|≤(2/3 : ℝ)*(a+1):=abs_le.2 ⟨by linarith,by linarith⟩
  have hk0 : 0≤|a-1|/(a+1):=div_nonneg (abs_nonneg _) hden.le
  have hk : |a-1|/(a+1)≤(2/3 : ℝ):=(div_le_iff₀ hden).2 habs
  nlinarith [mul_nonneg hk0 (sub_nonneg.2 hk)]

theorem paired_interval_original_converges {a e C : ℝ} {v : Col → ℝ}
    (hlo : (1/5 : ℝ)≤a) (hhi : a≤5) (he : 0<e) (hC : 0<C) (hv : ∀ j,0<v j) :
    Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
      (pairedKernel a e,v)).1) atTop (𝓝 (pairedLimit a e C)) ∧
      (∀ i,∑ j,pairedLimit a e C i j=C/3) ∧
      (∀ j,∑ i,pairedLimit a e C i j=C/3) :=
  paired_original_limit (lt_of_lt_of_le (by norm_num : (0 : ℝ)<1/5) hlo)
    he hC (paired_gain_of_interval hlo hhi) hv

theorem paired_enhancement_original_converges {b d C : ℝ} {v : Col → ℝ}
    (hb : 0<b) (hd : 0<d) (hC : 0<C)
    (hgain : (b/(b+2))^2≤(11/16 : ℝ)) (hv : ∀ j,0<v j) :
    Tendsto (fun n=>((bdrsStep (uniformTargets C) (uniformTargets C))^[n]
      (pairedKernel (1+b) (1+d),v)).1) atTop (𝓝 (pairedLimit (1+b) (1+d) C)) ∧
      (∀ i,∑ j,pairedLimit (1+b) (1+d) C i j=C/3) ∧
      (∀ j,∑ i,pairedLimit (1+b) (1+d) C i j=C/3) := by
  have ha : 0<1+b:=by linarith
  have he : 0<1+d:=by linarith
  have hsub : (1+b)-1=b:=by ring
  have hadd : (1+b)+1=b+2:=by ring
  have hg : (|(1+b)-1|/((1+b)+1))^2≤(11/16 : ℝ) := by
    simpa only [hsub,hadd,abs_of_pos hb] using hgain
  exact paired_original_limit ha he hC hg hv

#print axioms paired_history_profile_limit
#print axioms paired_original_limit
#print axioms paired_original_positive_scaling_limit
#print axioms paired_interval_original_converges
#print axioms paired_enhancement_original_converges
end
end BDRS.PairedColumnSynchronization
