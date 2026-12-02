import TerminalPathJacobian

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 300000

lemma sum_castSucc_abs_le (f : Fin 3 → ℝ) :
    (∑ h : Fin 2,|f h.castSucc|)≤∑ h : Fin 3,|f h| := by
  rw [Fin.sum_univ_castSucc (fun h : Fin 3 => |f h|)]
  exact le_add_of_nonneg_right (abs_nonneg _)

lemma anchored_matrix_endpoint_bound {F : ℝ → Col → Col → ℝ} {L : ℝ}
    (hd : ∀ t∈Icc (0:ℝ) 1,∃ D : Col → Col → ℝ,
      (∀ j h,HasDerivAt (fun u => F u j h) (D j h) t) ∧
      ∀ j,∑ h,|D j h|≤L) (j : Fin 2) :
    (∑ h : Fin 2,|(F 1 j.castSucc h.castSucc-F 1 2 h.castSucc)-
      (F 0 j.castSucc h.castSucc-F 0 2 h.castSucc)|)≤2*L := by
  let f : ℝ → Col → ℝ := fun t h => F t j.castSucc h-F t 2 h
  let fd : ℝ → Col → ℝ := fun t h => deriv (fun u => f u h) t
  have hf : ∀ t∈Icc (0:ℝ) 1,∀ h,HasDerivAt (fun u => f u h) (fd t h) t := by
    intro t ht h
    obtain ⟨D,hD,_⟩ := hd t ht
    have hh := (hD j.castSucc h).sub (hD 2 h)
    have heq : fd t h=D j.castSucc h-D 2 h := hh.deriv
    rw [heq]
    exact hh
  have hb : ∀ t∈Icc (0:ℝ) 1,∑ h,|fd t h|≤2*L := by
    intro t ht
    obtain ⟨D,hD,hDb⟩ := hd t ht
    have heq : ∀ h,fd t h=D j.castSucc h-D 2 h := fun h =>
      ((hD j.castSucc h).sub (hD 2 h)).deriv
    simp_rw [heq]
    have hh := probability_difference_l1_le (hDb j.castSucc) (hDb 2)
    convert hh using 1 <;> ring
  have hh := l1_endpoint_bound hf hb
  exact (sum_castSucc_abs_le (fun h => f 1 h-f 0 h)).trans hh

/-- Actual global state sensitivity of the anchored ordinary log derivative. -/
theorem coefficient_state_difference_bound {K : Col → Col → ℝ}
    (hK : ∀ i j,0<K i j) (w : Col → ℝ) (j : Fin 2) :
    (∑ h,|coefficient K w j h-coefficient K (fun _ => 0) j h|)≤8*‖w‖ := by
  have hv : ∀ h,|w h|≤‖w‖ := fun h => by
    simpa only [Real.norm_eq_abs] using norm_le_pi_norm w h
  have hp := anchored_matrix_endpoint_bound (F:=fun t =>
      logJacobian K (fun _ => 1) (fun h => 0+t*w h))
    (fun t _ => logJacobian_input_path_bound hK (fun _ => by norm_num)
      (fun _ => 0) w t hv) j
  have hh : (∑ h,|coefficient K w j h-coefficient K (fun _ => 0) j h|)≤2*(4*‖w‖) := by
    simpa only [coefficient,zero_add,one_mul,zero_mul] using hp
  nlinarith

lemma scaled_kernel_path_positive {d : Col → ℝ} (hd : admissible d)
    {t : ℝ} (ht : 0≤t) : ∀ i j,0<kernel (fun h => t*d h) i j :=
  kernel_pos (fun h => mul_nonneg ht (hd h).1)

lemma scaled_kernel_relative_bound {d : Col → ℝ} (hd : admissible d)
    {t : ℝ} (ht : 0≤t) (i j : Col) :
    |(if i=j then d i else 0)/kernel (fun h => t*d h) i j|≤delta0 := by
  have hK := kernel_ge_one (fun h => mul_nonneg ht (hd h).1) i j
  have hKp := scaled_kernel_path_positive hd ht i j
  split_ifs with hij
  · rw [abs_of_nonneg (div_nonneg (hd i).1 hKp.le)]
    exact (div_le_self (hd i).1 hK).trans (hd i).2
  · simp [delta0_pos.le]

lemma scaled_kernel_path_derivative {d : Col → ℝ} (hd : admissible d)
    {t : ℝ} (ht : 0≤t) (i j : Col) :
    HasDerivAt (fun u => kernel (fun h => u*d h) i j)
      (kernel (fun h => t*d h) i j*
        ((if i=j then d i else 0)/kernel (fun h => t*d h) i j)) t := by
  have hK := ne_of_gt (scaled_kernel_path_positive hd ht i j)
  have hcancel : kernel (fun h => t*d h) i j*
      ((if i=j then d i else 0)/kernel (fun h => t*d h) i j)=
        (if i=j then d i else 0) := by
    field_simp [hK]
  rw [hcancel]
  by_cases hij : i=j
  · simp only [kernel,if_pos hij]
    have hh := ((hasDerivAt_id t).mul_const (d i)).const_add (base i j)
    simpa only [id_eq,one_mul] using hh
  · simp only [kernel,if_neg hij,add_zero,zero_div,mul_zero]
    exact hasDerivAt_const _ _

/-- Actual independent diagonal-parameter sensitivity of the SAME anchored derivative. -/
theorem coefficient_parameter_difference_bound {d : Col → ℝ} (hd : admissible d)
    (j : Fin 2) :
    (∑ h,|coefficient (kernel d) (fun _ => 0) j h-
      coefficient base (fun _ => 0) j h|)≤12*delta0 := by
  have hp := anchored_matrix_endpoint_bound
    (F:=fun t => logJacobian (kernel (fun h => t*d h)) (fun _ => 1) (fun _ => 0))
    (fun t ht => logJacobian_kernel_path_bound
      (scaled_kernel_path_positive hd ht.1) (fun _ => by norm_num) (fun _ => 0)
      (scaled_kernel_path_derivative hd ht.1) (scaled_kernel_relative_bound hd ht.1)) j
  have hzero : kernel (fun _ => 0)=base := by funext i h; simp [kernel]
  have hh : (∑ h,|coefficient (kernel d) (fun _ => 0) j h-
      coefficient base (fun _ => 0) j h|)≤2*(6*delta0) := by
    simpa only [coefficient,one_mul,zero_mul,hzero] using hp
  nlinarith

#print axioms coefficient_state_difference_bound
#print axioms coefficient_parameter_difference_bound
end
end BDRS.CalibrationTerminal
