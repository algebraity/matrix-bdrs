import ColumnDominantRate

namespace BDRS.HybridOverlap.ColumnDominant
open BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section

/-- An unbounded real-parameter family converges for every positive probability row marginal
and every positive original auxiliary start, including the threshold boundary. -/
theorem every_row_marginal_every_original_start_converges
    {L T : ℝ} {r v : Fin 3 → ℝ} (hL : 4 ≤ L) (hT : threshold L ≤ T)
    (hr : ∀ i, 0 < r i) (hrsum : ∑ i, r i = 1) (hv : ∀ j, 0 < v j) :
    ∃ a : Fin 3 → ℝ, ∃ b : Fin 3 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep r (c T))^[n] (K L,v)).1)
        atTop (𝓝 (fun i j => a i*K L i j*b j)) ∧
      (∀ i, ∑ j, a i*K L i j*b j = r i) ∧
      (∀ j, ∑ i, a i*K L i j*b j = c T j) := by
  have ht : 0 < T := (threshold_pos hL).trans_le hT
  have hmass : (∑ i, r i) = ∑ j, c T j := by rw [hrsum,c_sum ht]
  exact hybrid_overlap_bdrs_converges (g := L) 0 (K_pos hL) hr (c_pos ht) hmass hv
    (spread_pos hL) (row_cross hL) (lower_pos hL) (upper_pos hL)
    (K_lower hL) (K_upper hL) (by linarith) (global_cross hL) (hybrid_rate_lt hL hT r)

#print axioms every_row_marginal_every_original_start_converges
end
end BDRS.HybridOverlap.ColumnDominant
