import ThreeBlockHistory

namespace BDRS.ThreeBlockComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.SymmetricComplement
open BDRS.RankTwoNeighborhood Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 400000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

namespace Data
variable (D : Data I J)

/-- Every actual real pair is covered, even when neither starting column
has the eventual within-block shape. The group seeds are actual Q2,Q3. -/
theorem all_pairs_attracted (j0 : J) (x : PairState J j0) :
    Tendsto (fun n => (logPairMap D.matrix D.r D.c j0)^[n] x) atTop
      (𝓝 (anchoredLog j0 (normalize j0 D.profile),anchoredLog j0 (normalize j0 D.profile))) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := every_pair_has_positive_history j0 D.matrix_pos D.r_pos D.c_pos x
  have hlim := D.history_normalized_tendsto hQ hrec j0
  have hlogs := anchoredLog_tendsto_of_profile_limit j0 hQ
    (D.normalized_profile_pos j0) (D.normalized_profile_one j0) hlim
  have hp := (hlogs.comp (tendsto_add_atTop_nat 1)).prodMk_nhds hlogs
  have hiter (n : ℕ) : (logPairMap D.matrix D.r D.c j0)^[n] x=
      (anchoredLog j0 (Q (n+1)),anchoredLog j0 (Q n)) := by
    rw [←hseed]
    exact logPairMap_iterate_history j0 D.matrix_pos D.r_pos D.c_pos hQ hrec n
  exact hp.congr' (Eventually.of_forall (fun n => (hiter n).symm))

/-- Complete explicit SAME-original limit for every original auxiliary,
at the original total and BOTH individual prescribed marginals. -/
theorem original_converges {v : J → ℝ} (hv : ∀ j,0<v j) :
    Tendsto (fun n => ((bdrsStep D.r D.c)^[n] (D.matrix,v)).1) atTop
      (𝓝 D.limitMatrix) ∧
      (∀ i,∑ j,D.limitMatrix i j=D.r i) ∧
      (∀ j,∑ i,D.limitMatrix i j=D.c j) := by
  classical
  let j0 : J := Classical.arbitrary J
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence D.matrix_pos D.r_pos D.c_pos hv
  have hlim := D.history_normalized_tendsto hQ hrec j0
  obtain ⟨_,ht,hrow,hcol⟩ := R1_original j0 D.matrix_pos D.r_pos D.c_pos D.equal_total
    hQ (D.normalized_profile_pos j0) hlim hrec
  rw [D.output_normalized_profile j0] at ht hrow hcol
  rw [hseed] at ht
  exact ⟨ht,hrow,hcol⟩

theorem positive_scaling_limit {v : J → ℝ} (hv : ∀ j,0<v j) :
    (∀ i,0<D.leftFactor i) ∧ (∀ j,0<D.profile j) ∧
      Tendsto (fun n => ((bdrsStep D.r D.c)^[n] (D.matrix,v)).1) atTop
        (𝓝 (fun i j => D.leftFactor i*D.matrix i j*D.profile j)) ∧
      (∀ i,∑ j,D.leftFactor i*D.matrix i j*D.profile j=D.r i) ∧
      (∀ j,∑ i,D.leftFactor i*D.matrix i j*D.profile j=D.c j) := by
  have h := D.original_converges hv
  rw [D.limit_factorization] at h
  exact ⟨D.leftFactor_pos,D.profile_pos,h.1,h.2.1,h.2.2⟩

/-- Structural equality only: H itself is the original matrix, with no
changed current column or supplied scalar/dynamical hypothesis. -/
theorem factored_original_converges {H : I → J → ℝ} (hH : H=D.matrix)
    {v : J → ℝ} (hv : ∀ j,0<v j) :
    Tendsto (fun n => ((bdrsStep D.r D.c)^[n] (H,v)).1) atTop
      (𝓝 D.limitMatrix) ∧
      (∀ i,∑ j,D.limitMatrix i j=D.r i) ∧
      (∀ j,∑ i,D.limitMatrix i j=D.c j) := by
  rw [hH]
  exact D.original_converges hv

#print axioms all_pairs_attracted
#print axioms original_converges
#print axioms positive_scaling_limit
#print axioms factored_original_converges
end Data
end
end BDRS.ThreeBlockComplement
