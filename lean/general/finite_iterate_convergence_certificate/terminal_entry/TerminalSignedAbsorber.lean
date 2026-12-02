import TerminalSignedConjugacy

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.RankTwoNeighborhood Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

def sourceBox (delta : ℝ) : Set SignedState :=
  {p | p 0∈Icc ((1:ℝ)/10) 10 ∧ p 1∈Icc (-delta) delta ∧
    p 2∈Icc ((1:ℝ)/10) 10 ∧ p 3∈Icc (-delta) delta}

lemma sourceBox_domain {delta : ℝ} (hdelta : delta≤(1:ℝ)/2)
    {p : SignedState} (hp : p∈sourceBox delta) : signedDomain p := by
  refine ⟨by linarith [hp.1.1],?_,by linarith [hp.2.2.1.1],?_⟩
  · dsimp [middle]
    nlinarith [hp.1.1,hp.2.1.1]
  · dsimp [middle]
    nlinarith [hp.2.2.1.1,hp.2.2.2.1]

lemma column_cross_bounds {d : Col → ℝ} {delta : ℝ}
    (hd : ∀ i,0≤d i ∧ d i≤delta) (hdelta : delta≤(1:ℝ)/2) (i : Col) :
    ((1:ℝ)/10)*kernel d i 2≤kernel d i 0 ∧ kernel d i 0≤10*kernel d i 2 := by
  fin_cases i <;> norm_num [kernel,base]
  · constructor <;> linarith [(hd 0).1,(hd 0).2]
  · constructor <;> linarith [(hd 2).1,(hd 2).2]

lemma eta_abs_bound {d : Col → ℝ} {delta : ℝ}
    (hdelta : 0≤delta) (hd : ∀ i,0≤d i ∧ d i≤delta) (i : Col) : |eta d i|≤delta := by
  have hhalf (j : Col) : |(-d j)/2|≤delta := by
    rw [abs_of_nonpos (by linarith [(hd j).1])]
    linarith [(hd j).2]
  fin_cases i
  · exact hhalf 0
  · change |d 1|≤delta
    rw [abs_of_nonneg (hd 1).1]
    exact (hd 1).2
  · exact hhalf 2

lemma signed_top_range {d : Col → ℝ} {delta : ℝ}
    (hdelta0 : 0≤delta) (hdelta : delta≤(1:ℝ)/2)
    (hd : ∀ i,0≤d i ∧ d i≤delta) {p : SignedState} (hp : signedDomain p) :
    (signedStep d p) 0∈Icc ((1:ℝ)/10) 10 ∧ (signedStep d p) 1∈Icc (-delta) delta := by
  have hd0 : ∀ i,0≤d i := fun i => (hd i).1
  have hD : 0<signedDen d p 2 := signedDen_pos hd0 hp 2
  have hw : ∀ i,0<rowWeight d p i := rowWeight_pos hd0 hp
  have hlo : ((1:ℝ)/10)*signedDen d p 2≤signedDen d p 0 := by
    unfold signedDen
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hh := mul_le_mul_of_nonneg_right (column_cross_bounds hd hdelta i).1 (hw i).le
    nlinarith
  have hhi : signedDen d p 0≤10*signedDen d p 2 := by
    unfold signedDen
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    have hh := mul_le_mul_of_nonneg_right (column_cross_bounds hd hdelta i).2 (hw i).le
    nlinarith
  have hW : (∑ i,rowWeight d p i)≤signedDen d p 2 := by
    unfold signedDen
    apply Finset.sum_le_sum
    intro i _
    have hh := mul_le_mul_of_nonneg_right (kernel_ge_one hd0 i 2) (hw i).le
    nlinarith
  have hN : |smallNumerator d p|≤delta*signedDen d p 2 := by
    calc
      |smallNumerator d p| ≤ ∑ i,|eta d i*rowWeight d p i| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i,delta*rowWeight d p i := by
        apply Finset.sum_le_sum
        intro i _
        rw [abs_mul,abs_of_nonneg (hw i).le]
        exact mul_le_mul_of_nonneg_right (eta_abs_bound hdelta0 hd i) (hw i).le
      _ = delta*(∑ i,rowWeight d p i) := (Finset.mul_sum _ _ _).symm
      _ ≤ delta*signedDen d p 2 := mul_le_mul_of_nonneg_left hW hdelta0
  have hE : |smallNumerator d p/signedDen d p 2|≤delta := by
    rw [abs_div,abs_of_nonneg hD.le]
    exact (div_le_iff₀ hD).2 hN
  exact ⟨⟨(le_div_iff₀ hD).2 hlo,(div_le_iff₀ hD).2 hhi⟩,abs_le.1 hE⟩

lemma signed_source_invariance {d : Col → ℝ} {delta : ℝ}
    (hdelta0 : 0≤delta) (hdelta : delta≤(1:ℝ)/2)
    (hd : ∀ i,0≤d i ∧ d i≤delta) : MapsTo (signedStep d) (sourceBox delta) (sourceBox delta) := by
  intro p hp
  have ht := signed_top_range hdelta0 hdelta hd (sourceBox_domain hdelta hp)
  exact ⟨ht.1,ht.2,hp.1,hp.2.1⟩

/-- The true FULL four-coordinate signed box absorbs every physical pair
in TWO steps. No residual direction or source boundary is omitted. -/
theorem actual_two_step_absorption {d : Col → ℝ} {delta : ℝ}
    (hdelta0 : 0≤delta) (hdelta : delta≤(1:ℝ)/2)
    (hd : ∀ i,0≤d i ∧ d i≤delta) {p : SignedState} (hp : signedDomain p) :
    (signedStep d)^[2] p∈sourceBox delta := by
  have ht1 := signed_top_range hdelta0 hdelta hd hp
  have ht2 := signed_top_range hdelta0 hdelta hd (signedStep_domain (fun i => (hd i).1) hp)
  exact ⟨ht2.1,ht2.2,ht1.1,ht1.2⟩

#print axioms signed_top_range
#print axioms actual_two_step_absorption
end
end BDRS.CalibrationTerminal
