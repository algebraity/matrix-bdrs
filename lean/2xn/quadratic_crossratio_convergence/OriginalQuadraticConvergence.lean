import ScalarQuadraticConvergence
import OriginalOneSided

namespace BDRS.TwoRow.Quadratic
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma ratio_spread_of_cleared_cross {K : Fin 2 → J → ℝ}
    (hK : ∀ i j,0<K i j)
    (hcross : ∀ i j,K 0 i*K 1 j≤(676/25:ℝ)*K 1 i*K 0 j) :
    ∀ i j,K 0 i/K 1 i≤(26/5:ℝ)^2*(K 0 j/K 1 j) := by
  intro i j
  have hid : (26/5:ℝ)^2*(K 0 j/K 1 j)=((26/5:ℝ)^2*K 0 j)/K 1 j := by ring
  rw [hid]
  apply (div_le_div_iff₀ (hK 1 i) (hK 1 j)).2
  convert hcross i j using 1 <;> ring

/-- Every positive start of the SAME original two-row matrix converges under
the stated cleared cross-ratio cap. Positive scaling factors and both
prescribed equal-total marginals are part of the conclusion. -/
theorem original_converges_under_crossratio_cap
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hcross : ∀ i j,K 0 i*K 1 j≤(676/25:ℝ)*K 1 i*K 0 j) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  have hk : ∀ j,0<K 0 j/K 1 j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hspread := ratio_spread_of_cleared_cross hK hcross
  obtain ⟨s,hs,hfix,hlimit⟩ := scalar_converges_under_contrast hk hc
    (div_pos (hr 0) (hr 1)) hspread hx hxr
  exact original_converges_of_actual_scalar_limit (Classical.arbitrary J)
    hK hr hc hmass hv hs hlimit

/-- In particular, the convenient integer cross-ratio cap 27 is sufficient. -/
theorem original_converges_under_crossratio_twenty_seven
    {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hcross : ∀ i j,K 0 i*K 1 j≤27*K 1 i*K 0 j) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  apply original_converges_under_crossratio_cap hK hr hc hmass hv
  intro i j
  have hp := mul_pos (hK 1 i) (hK 0 j)
  nlinarith [hcross i j]

#print axioms ratio_spread_of_cleared_cross
#print axioms original_converges_under_crossratio_cap
#print axioms original_converges_under_crossratio_twenty_seven
end
end BDRS.TwoRow.Quadratic
