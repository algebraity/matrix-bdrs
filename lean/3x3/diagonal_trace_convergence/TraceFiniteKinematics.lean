import TraceCentered

namespace BDRS.DiagonalTrace
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

lemma finite_velocity_sum (v g : ℕ → Vec) (hvel : ∀ k,v (k+1)=v k-g k) (n : ℕ) :
    v n=v 0-∑ k∈Finset.range n,g k := by
  induction n with
  | zero => simp
  | succ n ih => rw [hvel n,ih,Finset.sum_range_succ]; abel
lemma finite_displacement_sum (x v : ℕ → Vec) (hpos : ∀ k,x (k+1)=x k+v (k+1)) (n : ℕ) :
    x n-x 0=∑ k∈Finset.range n,v (k+1) := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ,←ih,hpos n]; abel

/-- Bounded positions and a finite small-force block control the FIRST outgoing velocity. -/
theorem finite_small_force_velocity {x v g : ℕ → Vec} {N : ℕ} {R d : ℝ}
    (hN : 0<N) (hd : 0≤d) (hleft : ‖x 0‖≤R) (hright : ‖x N‖≤R)
    (hvel : ∀ k,v (k+1)=v k-g k) (hpos : ∀ k,x (k+1)=x k+v (k+1))
    (hsmall : ∀ k<N,‖g k‖≤d) :
    ‖v 1‖≤2*R/(N:ℝ)+((N:ℝ)+1)*d := by
  have hnear (j : ℕ) (hj : j≤N) : ‖v 0-v j‖≤(N:ℝ)*d := by
    rw [finite_velocity_sum v g hvel j,show v 0-(v 0-∑ k∈Finset.range j,g k)=∑ k∈Finset.range j,g k by abel]
    calc
      _ ≤∑ k∈Finset.range j,‖g k‖ := norm_sum_le _ _
      _ ≤∑ _∈Finset.range j,d := Finset.sum_le_sum (fun k hk => hsmall k ((Finset.mem_range.1 hk).trans_le hj))
      _ =(j:ℝ)*d := by simp
      _ ≤(N:ℝ)*d := mul_le_mul_of_nonneg_right (by exact_mod_cast hj) hd
  have hsumconst : (∑ _∈Finset.range N,v 0)=(N:ℝ) • v 0 := by
    simp only [Finset.sum_const,Finset.card_range]
    exact (Nat.cast_smul_eq_nsmul ℝ N (v 0)).symm
  have havg : (N:ℝ) • v 0=(x N-x 0)+∑ k∈Finset.range N,(v 0-v (k+1)) := by
    rw [Finset.sum_sub_distrib,hsumconst,←finite_displacement_sum x v hpos N]
    abel
  have hres : ‖∑ k∈Finset.range N,(v 0-v (k+1))‖≤(N:ℝ)*((N:ℝ)*d) := by
    calc
      _ ≤∑ k∈Finset.range N,‖v 0-v (k+1)‖ := norm_sum_le _ _
      _ ≤∑ _∈Finset.range N,(N:ℝ)*d := Finset.sum_le_sum (fun k hk =>
        hnear (k+1) (Nat.succ_le_iff.2 (Finset.mem_range.1 hk)))
      _ =_ := by simp
  have hdisp : ‖x N-x 0‖≤2*R := by
    have hh := (norm_sub_le (x N) (x 0)).trans (add_le_add hright hleft)
    linarith
  have hnorm : (N:ℝ)*‖v 0‖≤2*R+(N:ℝ)*((N:ℝ)*d) := by
    have hh := (norm_add_le (x N-x 0) (∑ k∈Finset.range N,(v 0-v (k+1)))).trans (add_le_add hdisp hres)
    rw [←havg,norm_smul,Real.norm_eq_abs,abs_of_nonneg (Nat.cast_nonneg N)] at hh
    exact hh
  have hNr : 0<(N:ℝ) := by exact_mod_cast hN
  have hfirst : ‖v 0‖≤2*R/(N:ℝ)+(N:ℝ)*d := by
    apply le_of_mul_le_mul_left (a:=(N:ℝ)) _ hNr
    calc
      (N:ℝ)*‖v 0‖≤2*R+(N:ℝ)*((N:ℝ)*d) := hnorm
      _ =(N:ℝ)*(2*R/(N:ℝ)+(N:ℝ)*d) := by field_simp [ne_of_gt hNr]
  calc
    ‖v 1‖≤‖v 0‖+‖g 0‖ := by rw [hvel 0]; exact norm_sub_le _ _
    _ ≤(2*R/(N:ℝ)+(N:ℝ)*d)+d := add_le_add hfirst (hsmall 0 hN)
    _ =_ := by ring

theorem detection_velocity_bound (K : Index → Index → ℝ) {x v g : ℕ → Vec}
    (hleft : ‖x 0‖≤Real.sqrt 3*positionWidth K)
    (hright : ‖x (detectionN K)‖≤Real.sqrt 3*positionWidth K)
    (hvel : ∀ k,v (k+1)=v k-g k) (hpos : ∀ k,x (k+1)=x k+v (k+1))
    (hsmall : ∀ k<detectionN K,‖g k‖≤detectionD K) : ‖v 1‖≤(5:ℝ)/4096 := by
  have hh := finite_small_force_velocity (detectionN_pos K) (detectionD_pos K).le hleft hright hvel hpos hsmall
  have hN : 0<(detectionN K:ℝ) := by exact_mod_cast detectionN_pos K
  have hfirst : 2*(Real.sqrt 3*positionWidth K)/(detectionN K:ℝ)≤(1:ℝ)/1024 := by
    apply (div_le_iff₀ hN).2
    nlinarith [detectionN_bound K]
  have hd := (le_div_iff₀ (by positivity : 0<4096*((detectionN K:ℝ)+1))).1 (detectionD_le_recip K)
  have hsecond : ((detectionN K:ℝ)+1)*detectionD K≤(1:ℝ)/4096 := by nlinarith
  linarith

#print axioms finite_small_force_velocity
#print axioms detection_velocity_bound
end
end BDRS.DiagonalTrace
