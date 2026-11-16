import GradientOrder

namespace BDRS.Asymmetric
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.GradientOrder
open scoped BigOperators
noncomputable section
abbrev C3 := Fin 3
abbrev C4 := Fin 4

def q : C4 → C3 → ℝ := ![![1,1,1],![1/64,1/32,1],![16,1/64,1],![64,1/2,1]]
def c : C3 → ℝ := ![2/8195,1/8195,8192/8195]
def z (k : C4) (j : C3) : ℝ := (q k j)^2/q (k-1) j
def Z0 : C3 → ℝ := ![1,128,64]
def Z1 : C3 → ℝ := ![1,4,4096]

lemma q_pos (k : C4) (j : C3) : 0 < q k j := by fin_cases k <;> fin_cases j <;> norm_num [q]
lemma c_pos (j : C3) : 0 < c j := by fin_cases j <;> norm_num [c]
lemma z_pos (k : C4) (j : C3) : 0 < z k j := div_pos (sq_pos_of_pos (q_pos k j)) (q_pos (k-1) j)
lemma Z0_pos (j : C3) : 0 < Z0 j := by fin_cases j <;> norm_num [Z0]
lemma Z1_pos (j : C3) : 0 < Z1 j := by fin_cases j <;> norm_num [Z1]
lemma Z0_scale : Z0 = (fun j => 64*z 0 j) := by funext j; fin_cases j <;> norm_num [Z0,z,q]
lemma Z1_scale : Z1 = (fun j => 4096*z 1 j) := by funext j; fin_cases j <;> norm_num [Z1,z,q]
lemma lower_comparison (j : C3) : (1/32)*Z0 j ≤ Z1 j := by fin_cases j <;> norm_num [Z0,Z1]
lemma upper_comparison (j : C3) : Z1 j ≤ 64*Z0 j := by fin_cases j <;> norm_num [Z0,Z1]

/-- A two-phase order contradiction excludes these data for every positive row count. -/
theorem no_asymmetric_four_cycle {I : Type*} [Fintype I] [Nonempty I]
    {K : I → C3 → ℝ} {r : I → ℝ} {lam : C4 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn K r c (z k) j = lam k*q (k+1) j) := by
  intro hS
  have hS0 : ∀ j, sinkhorn K r c Z0 j = (64*lam 0)*q 1 j := by
    intro j
    rw [Z0_scale,sinkhorn_homogeneous (by norm_num : (64:ℝ) ≠ 0)
      (fun i => ne_of_gt (rowDen_pos hK (z_pos 0) i)) (fun j => ne_of_gt (colDen_pos hK hr (z_pos 0) j)),hS]
    norm_num
    ring
  have hS1 : ∀ j, sinkhorn K r c Z1 j = (4096*lam 1)*q 2 j := by
    intro j
    rw [Z1_scale,sinkhorn_homogeneous (by norm_num : (4096:ℝ) ≠ 0)
      (fun i => ne_of_gt (rowDen_pos hK (z_pos 1) i)) (fun j => ne_of_gt (colDen_pos hK hr (z_pos 1) j)),hS]
    norm_num
    ring
  have hD0 := normalized_gradient_target hK hr c_pos Z0_pos (q_pos 1)
    (mul_pos (by norm_num) (hlam 0)) hS0 0
  have hD1 := normalized_gradient_target hK hr c_pos Z1_pos (q_pos 2)
    (mul_pos (by norm_num) (hlam 1)) hS1 0
  norm_num [c,Z0,Z1,q,Fin.sum_univ_succ] at hD0 hD1
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have he0 := (div_eq_iff (ne_of_gt hR)).1 hD0
  have he1 := (div_eq_iff (ne_of_gt hR)).1 hD1
  have hbounds := (gradient_scaled_bounds hK hr Z0_pos Z1_pos
    (by norm_num : (0:ℝ)<1/32) (by norm_num : (0:ℝ)<64) lower_comparison upper_comparison 0).1
  have hh := (div_le_iff₀ (by norm_num : (0:ℝ)<64)).1 hbounds
  dsimp [Z0,Z1] at hh
  rw [he0,he1] at hh
  nlinarith

#print axioms no_asymmetric_four_cycle
end
end BDRS.Asymmetric
