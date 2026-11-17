import ChordScalarConvergence

namespace BDRS.GlobalArc
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.Cycle Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Every strictly positive two-row original input and positive auxiliary start converges,
for arbitrary positive equal-total marginals. Both ORIGINAL prescribed margins and SAME input
are retained; no scalar, velocity, forcing, energy-budget, symmetry or contrast premise remains. -/
theorem original_two_row_converges
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j) :
    ∃ a : Fin 2 → ℝ,∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n=>((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j=>a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) :=by
  classical
  obtain ⟨_,hx,_,_,_,hrec⟩:=original_scalar_spec hK hr hc hv
  have hk : ∀ j,0<K 0 j/K 1 j :=fun j=>div_pos (hK 0 j) (hK 1 j)
  obtain ⟨s,hs,hlim⟩:=scalar_history_converges hk hc (div_pos (hr 0) (hr 1)) hx hrec
  exact original_converges_of_actual_scalar_limit (Classical.arbitrary J) hK hr hc hmass hv hs hlim

#print axioms original_two_row_converges
end
end BDRS.GlobalArc
