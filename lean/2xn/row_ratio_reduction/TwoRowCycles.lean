import TwoRowOriginal
import ColumnEquations

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J T : Type*} [Fintype J] [Nonempty J] [Fintype T]

/-- Every positive projective state cycle on a two-row matrix obeys the exact scalar column equations. -/
theorem scalar_cycle_of_projective_cycle {k d c : J → ℝ} {r : Fin 2 → ℝ}
    (e : T ≃ T) {q : T → J → ℝ} {lam : T → ℝ}
    (hk : ∀ j, 0 < k j) (hd : ∀ j, 0 < d j) (hc : ∀ j, 0 < c j)
    (hr : ∀ i, 0 < r i) (hq : ∀ t j, 0 < q t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn (matrix k d) r c (fun j => (q t j)^2/q (e.symm t) j) j = lam t*q (e t) j) :
    ∃ x s : T → ℝ, (∀ t, 0 < x t) ∧ (∀ t, 0 < s t) ∧
      (∀ t j, q t j = s t*profile k d c (x t) j) ∧
      (∀ t, scalarMap k c (r 0/r 1) (x t) (x (e.symm t)) = x (e t)) ∧
      (∀ t, ∑ j, c j*response (r 0/r 1) (x (e.symm t)) (x t) (x (e t)) (k j) = 0) := by
  let z : T → J → ℝ := fun t j => (q t j)^2/q (e.symm t) j
  let x : T → ℝ := fun t => rowRatio (matrix k d) r (z (e.symm t))
  let s : T → ℝ := fun t => (rowDen (matrix k d) (z (e.symm t)) 1/r 1)/lam (e.symm t)
  have hK := matrix_pos hk hd
  have hz : ∀ t j, 0 < z t j := fun t j => div_pos (sq_pos_of_pos (hq t j)) (hq (e.symm t) j)
  have hx : ∀ t, 0 < x t := fun t => rowRatio_pos hK hr (hz (e.symm t))
  have hs : ∀ t, 0 < s t := fun t => div_pos
    (div_pos (rowDen_pos hK (hz (e.symm t)) 1) (hr 1)) (hlam (e.symm t))
  have himage : ∀ t j, q t j = s t*profile k d c (x t) j := by
    intro t j
    have h := hS (e.symm t) j
    simp only [Equiv.apply_symm_apply] at h
    have hprofile := sinkhorn_profile (c:=c) hk hd hr (hz (e.symm t)) j
    change sinkhorn (matrix k d) r c (z (e.symm t)) j = _ at h
    rw [hprofile] at h
    dsimp only [s,x]
    rw [div_mul_eq_mul_div]
    apply (eq_div_iff (ne_of_gt (hlam (e.symm t)))).2
    convert h.symm using 1 <;> ring
  have hrec : ∀ t, scalarMap k c (r 0/r 1) (x t) (x (e.symm t)) = x (e t) := by
    intro t
    have heq : z t = fun j => ((s t)^2/s (e.symm t))*
        ((profile k d c (x t) j)^2/profile k d c (x (e.symm t)) j) := by
      funext j
      dsimp only [z]
      rw [himage,himage]
      field_simp [ne_of_gt (hs (e.symm t)),ne_of_gt (profile_pos hk hd hc (hx (e.symm t)) j)]
      <;> ring
    have hxt : x (e t) = rowRatio (matrix k d) r (z t) := by simp [x]
    rw [hxt,heq,rowRatio_homogeneous hK hr
      (fun j => div_pos (sq_pos_of_pos (profile_pos hk hd hc (hx t) j))
        (profile_pos hk hd hc (hx (e.symm t)) j))
      (ne_of_gt (div_pos (sq_pos_of_pos (hs t)) (hs (e.symm t))))]
    exact (rowRatio_profile_extrap hk hd hc hr (hx t) (hx (e.symm t))).symm
  refine ⟨x,s,hx,hs,himage,hrec,?_⟩
  intro t
  exact (scalarMap_eq_iff_column_equation hk hc (hx t) (hx (e.symm t))).1 (hrec t)

/-- The actual matrix representation shows that the scalar cycle interface covers every positive two-row matrix. -/
theorem scalar_cycle_of_arbitrary_positive_two_row_matrix {K : Fin 2 → J → ℝ} {c : J → ℝ}
    {r : Fin 2 → ℝ} (e : T ≃ T) {q : T → J → ℝ} {lam : T → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (fun j => (q t j)^2/q (e.symm t) j) j = lam t*q (e t) j) :
    ∃ x s : T → ℝ, (∀ t, 0 < x t) ∧ (∀ t, 0 < s t) ∧
      (∀ t j, q t j = s t*profile (fun j => K 0 j/K 1 j) (fun j => K 1 j) c (x t) j) ∧
      (∀ t, scalarMap (fun j => K 0 j/K 1 j) c (r 0/r 1) (x t) (x (e.symm t)) = x (e t)) ∧
      (∀ t, ∑ j, c j*response (r 0/r 1) (x (e.symm t)) (x t) (x (e t)) (K 0 j/K 1 j) = 0) := by
  have hrep := positive_matrix_representation hK
  apply scalar_cycle_of_projective_cycle e
    (fun j => div_pos (hK 0 j) (hK 1 j)) (fun j => hK 1 j) hc hr hq hlam
  simpa only [←hrep] using hS

#print axioms scalar_cycle_of_arbitrary_positive_two_row_matrix
end
end BDRS.TwoRow
