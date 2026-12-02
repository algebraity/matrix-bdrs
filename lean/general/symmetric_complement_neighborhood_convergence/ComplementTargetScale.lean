import ComplementOriginalConvergence

namespace BDRS.ComplementNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open BDRS.MarginalOverlap BDRS.SymmetricComplement Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 250000

/-- Common positive uniform target scaling cancels in the ACTUAL anchored
log response, at every real input and every anchor. -/
lemma uniform_logColumnMap_eq {a C : ℝ} (ha1 : a<1) (hC : 0<C)
    (j0 : Index) (x : anchorSpace j0) :
    logColumnMap (kernel a) (targets C) (targets C) j0 x=
      logColumnMap (kernel a) ones ones j0 x := by
  apply Subtype.ext
  funext j
  have hz : ∀ h : Index,0<Real.exp ((x : Index → ℝ) h) := fun h => Real.exp_pos _
  change normalizedLogMap (kernel a) (targets C) (targets C) j0 x j=
    normalizedLogMap (kernel a) ones ones j0 x j
  simp only [normalizedLogMap,
    logMap_eq_log_sinkhorn (kernel_pos ha1) (targets_pos hC) (targets_pos hC),
    logMap_eq_log_sinkhorn (kernel_pos ha1) ones_pos ones_pos,
    sinkhorn_uniform_eq ha1 hC hz,ordinary]

lemma uniform_logPairMap_eq {a C : ℝ} (ha1 : a<1) (hC : 0<C)
    (j0 : Index) :
    logPairMap (kernel a) (targets C) (targets C) j0=
      logPairMap (kernel a) ones ones j0 := by
  funext p
  unfold logPairMap
  rw [uniform_logColumnMap_eq ha1 hC j0]

lemma complement_uniform_fixed_column {a C : ℝ} (ha1 : a<1) (hC : 0<C) :
    ∀ j,sinkhorn (kernel a) (targets C) (targets C) ones j=ones j := by
  intro j
  rw [sinkhorn_uniform_eq ha1 hC ones_pos j]
  exact ordinary_ones ha1 j

/-- The literal base at ORIGINAL target total C derives its ALL-pair
attraction from the completed theorem via exact function equality. -/
theorem complement_uniform_all_pairs_attracted {a C : ℝ}
    (ha0 : 0≤a) (ha1 : a<1) (hC : 0<C) (p : PairState Index (0 : Index)) :
    Tendsto (fun n : ℕ =>
      (logPairMap (kernel a) (targets C) (targets C) (0 : Index))^[n] p)
      atTop (𝓝 0) := by
  rw [uniform_logPairMap_eq ha1 hC (0 : Index)]
  exact complement_all_pairs_attracted ha0 ha1 p

#print axioms uniform_logColumnMap_eq
#print axioms uniform_logPairMap_eq
#print axioms complement_uniform_fixed_column
#print axioms complement_uniform_all_pairs_attracted
end
end BDRS.ComplementNeighborhood
