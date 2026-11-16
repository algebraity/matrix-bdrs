import OutputScalarGap
import OriginalOneSided

namespace BDRS.TwoRow.OutputGap
open BDRS.TwoRow BDRS.TwoRow.OneSided Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- The OUTPUT defect along the deterministic SAME original scalar history. -/
def originalDefect (K : Fin 2 → J → ℝ) (r : Fin 2 → ℝ) (c v : J → ℝ) (n : ℕ) : ℝ :=
  Real.log (originalScalar K r c v (n+2))-
    2*Real.log (scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1)
      (originalScalar K r c v (n+1)) (originalScalar K r c v (n+1)))+
    Real.log (scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1)
      (originalScalar K r c v n) (originalScalar K r c v n))

theorem original_output_log_error_log_cosh {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) (n : ℕ) :
    |originalDefect K r c v n|≤
      2*Real.log (Real.cosh ((Real.log (originalScalar K r c v (n+1))-
        Real.log (originalScalar K r c v n))/2)) := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  unfold originalDefect
  rw [hxr n]
  exact scalarMap_output_log_error_log_cosh
    (fun j => div_pos (hK 0 j) (hK 1 j)) hc (div_pos (hr 0) (hr 1)) (hx _) (hx _)

theorem original_output_log_error_quadratic {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j) (n : ℕ) :
    |originalDefect K r c v n|≤
      (Real.log (originalScalar K r c v (n+1))-Real.log (originalScalar K r c v n))^2/4 := by
  obtain ⟨hQ,hx,hrec,hseed,himage,hxr⟩ := original_scalar_spec hK hr hc hv
  unfold originalDefect
  rw [hxr n]
  exact scalarMap_output_log_error_quadratic
    (fun j => div_pos (hK 0 j) (hK 1 j)) hc (div_pos (hr 0) (hr 1)) (hx _) (hx _)

/-- Vanishing actual scalar log velocities make the SAME physical output defects vanish.
This theorem does not assert that either sequence vanishes unconditionally. -/
theorem original_output_defect_tendsto_zero_of_log_velocity {K : Fin 2 → J → ℝ}
    {r : Fin 2 → ℝ} {c v : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (hv : ∀ j,0<v j)
    (hvel : Tendsto (fun n => Real.log (originalScalar K r c v (n+1))-
      Real.log (originalScalar K r c v n)) atTop (𝓝 0)) :
    Tendsto (originalDefect K r c v) atTop (𝓝 0) := by
  have hquad : Tendsto (fun n => (Real.log (originalScalar K r c v (n+1))-
      Real.log (originalScalar K r c v n))^2/4) atTop (𝓝 0) := by
    simpa only [zero_pow (by norm_num : 2≠0),zero_div] using (hvel.pow 2).div_const 4
  have habs : Tendsto (fun n => |originalDefect K r c v n|) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hquad
      (fun n => abs_nonneg _) (original_output_log_error_quadratic hK hr hc hv)
  apply tendsto_iff_norm_sub_tendsto_zero.2
  simpa only [sub_zero,Real.norm_eq_abs] using habs

#print axioms original_output_log_error_log_cosh
#print axioms original_output_log_error_quadratic
#print axioms original_output_defect_tendsto_zero_of_log_velocity
end
end BDRS.TwoRow.OutputGap
