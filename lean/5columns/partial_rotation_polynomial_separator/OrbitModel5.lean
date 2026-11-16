import PartialRotation5
import GradientOrder

namespace BDRS.PartialRotation5
open BDRS.Cycle BDRS.GradientOrder BDRS.NoPeriodTwo BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
variable {I : Type*} [Fintype I] [Nonempty I]

lemma rowDen_reindex (K : I → C → ℝ) (i : I) (t : T) :
    L (K i) t=rowDen K (phaseZ t) i := by
  unfold L rowDen phaseZ
  calc
    (∑ j, Z j*K i (idx t j))=∑ j, K i (idx t j)*Z (back t (idx t j)) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [back_idx]
      ring
    _ = ∑ j, K i j*Z (back t j) := Equiv.sum_comp (rowPerm t) (fun j => K i j*Z (back t j))

/-- Four phase equations give a positive mixture of actual row-orbit responses.
No covariance or prescribed total row mass is assumed. -/
theorem phase_equations_imply_mixture {K : I → C → ℝ} {r : I → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (phaseZ t) j=lam t*phaseQ t j) :
    ∀ j, ∑ i, (r i/(∑ h, r h))*response (K i) j=p j := by
  have hR : 0 < ∑ i, r i := Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty
  have hgradient : ∀ t j, colDen K r (phaseZ t) (idx t j)/(∑ i, r i)=p j/Z j := by
    intro t j
    have hh := normalized_gradient_target hK hr c_pos
      (fun j => Z_pos (back t j)) (fun j => q_pos (back t j)) (hlam t) (hS t) (idx t j)
    change colDen K r (phaseZ t) (idx t j)/(∑ i, r i)=
      (c (idx t j)/phaseQ t (idx t j))/(∑ h, c h*phaseZ t h/phaseQ t h) at hh
    exact hh.trans (phase_target_identity t j)
  have hresponse (j : C) :
      (∑ i, (r i/(∑ h, r h))*response (K i) j)=
        Z j/4*∑ t, colDen K r (phaseZ t) (idx t j)/(∑ i, r i) := by
    unfold response colDen
    simp_rw [Finset.mul_sum,Finset.sum_div]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro t _
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [←rowDen_reindex K i t]
    ring
  intro j
  rw [hresponse]
  simp_rw [hgradient]
  norm_num [Fin.sum_univ_succ]
  field_simp [ne_of_gt (Z_pos j)]
  <;> ring

lemma scaled_phase_equation {K : I → C → ℝ} {r : I → ℝ} {lam : ℝ} (t : T)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hS : ∀ j, sinkhorn K r c (phaseInput t) j=lam*phaseQ t j) :
    ∀ j, sinkhorn K r c (phaseZ t) j=(1024*lam)*phaseQ t j := by
  have hfun : phaseZ t=(fun j => 1024*phaseInput t j) := by
    funext j
    exact Z_scale (back t j)
  intro j
  rw [hfun,sinkhorn_homogeneous (z:=phaseInput t) (by norm_num : (1024:ℝ) ≠ 0)
    (fun i => ne_of_gt (rowDen_pos hK (fun j => z_pos (back t j)) i))
    (fun j => ne_of_gt (colDen_pos hK hr (fun j => z_pos (back t j)) j))]
  rw [hS j]
  ring

#print axioms phase_equations_imply_mixture
#print axioms scaled_phase_equation
end
end BDRS.PartialRotation5
