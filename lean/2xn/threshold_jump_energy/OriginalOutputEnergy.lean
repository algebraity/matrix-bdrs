import PhysicalOutputEnergy
import Mathlib.Topology.Algebra.InfiniteSum.Real

namespace BDRS.TwoRow.OutputEnergy
open BDRS.TwoRow BDRS.TwoRow.OneSided BDRS.TwoRow.OutputGap BDRS.Cycle Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Vanishing actual OUTPUT defects force convergence of the SAME original input/start.
Their vanishing is a hypothesis, not a universal convergence assertion. -/
theorem original_converges_of_vanishing_output_defect {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hdelta : Tendsto (originalDefect K r c v) atTop (𝓝 0)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  have hk : ∀ j,0<K 0 j/K 1 j := fun j => div_pos (hK 0 j) (hK 1 j)
  have hrho : 0<r 0/r 1 := div_pos (hr 0) (hr 1)
  obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc hrho
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  have ht := scalar_converges_of_vanishing_output_defect hk hc hrho hs hfix hx hxr hdelta
  exact original_converges_of_actual_scalar_limit j0 hK hr hc hmass hv hs ht

/-- A square-summable actual output-defect budget is sufficient, with no inverse diagonal. -/
theorem original_converges_of_square_summable_output_defect {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hdelta : Summable (fun n => (originalDefect K r c v n)^2)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  have hsquared : Tendsto (fun n => (originalDefect K r c v n)^2) atTop (𝓝 0) :=
    hdelta.tendsto_atTop_zero
  have habs := Real.continuous_sqrt.continuousAt.tendsto.comp hsquared
  have hd : Tendsto (originalDefect K r c v) atTop (𝓝 0) := by
    apply tendsto_iff_norm_sub_tendsto_zero.2
    simpa only [Function.comp_def,Real.sqrt_sq_eq_abs,Real.sqrt_zero,sub_zero,Real.norm_eq_abs] using habs
  exact original_converges_of_vanishing_output_defect j0 hK hr hc hmass hv hd

/-- Vanishing log velocities of the actual original scalar history suffice for convergence.
This does not prove those velocities vanish for every positive original start. -/
theorem original_converges_of_vanishing_log_velocity {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hmass : ∑ i,r i=∑ j,c j) (hv : ∀ j,0<v j)
    (hvel : Tendsto (fun n => Real.log (originalScalar K r c v (n+1))-
      Real.log (originalScalar K r c v n)) atTop (𝓝 0)) :
    ∃ a : Fin 2 → ℝ, ∃ b : J → ℝ,
      (∀ i,0<a i) ∧ (∀ j,0<b j) ∧
      Tendsto (fun n => ((bdrsStep r c)^[n] (K,v)).1)
        atTop (𝓝 (fun i j => a i*K i j*b j)) ∧
      (∀ i,∑ j,a i*K i j*b j=r i) ∧ (∀ j,∑ i,a i*K i j*b j=c j) := by
  have hd := original_output_defect_tendsto_zero_of_log_velocity hK hr hc hv hvel
  exact original_converges_of_vanishing_output_defect j0 hK hr hc hmass hv hd

#print axioms original_converges_of_vanishing_output_defect
#print axioms original_converges_of_square_summable_output_defect
#print axioms original_converges_of_vanishing_log_velocity
end
end BDRS.TwoRow.OutputEnergy
