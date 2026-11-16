import ProjectiveReduction
import Mathlib.Analysis.SpecialFunctions.Sqrt

namespace BDRS.NoPeriodTwo
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma antimonotone_identity {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hDz : ∀ i, rowDen K z i ≠ 0) (hDw : ∀ i, rowDen K w i ≠ 0) :
    (∑ j, (z j-w j)*(colDen K r z j-colDen K r w j)) =
      -∑ i, r i*(rowDen K z i-rowDen K w i)^2/(rowDen K z i*rowDen K w i) := by
  unfold colDen
  simp_rw [←Finset.sum_sub_distrib,Finset.mul_sum]
  rw [Finset.sum_comm,←Finset.sum_neg_distrib]
  apply Finset.sum_congr rfl
  intro i _
  calc
    (∑ j, (z j-w j)*(K i j*(r i/rowDen K z i)-K i j*(r i/rowDen K w i))) =
        (r i/rowDen K z i-r i/rowDen K w i)*(rowDen K z i-rowDen K w i) := by
      unfold rowDen
      rw [←Finset.sum_sub_distrib,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = _ := by field_simp [hDz i,hDw i]; ring

lemma colDen_antimonotone {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) :
    (∑ j, (z j-w j)*(colDen K r z j-colDen K r w j)) ≤ 0 := by
  rw [antimonotone_identity (fun i => ne_of_gt (rowDen_pos hK hz i))
    (fun i => ne_of_gt (rowDen_pos hK hw i))]
  apply neg_nonpos.2
  exact Finset.sum_nonneg (fun i _ => div_nonneg
    (mul_nonneg (hr i).le (sq_nonneg _)) (mul_pos (rowDen_pos hK hz i) (rowDen_pos hK hw i)).le)

lemma colDen_of_sinkhorn {K : I → J → ℝ} {r : I → ℝ} {c z b : J → ℝ} {L : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hb : ∀ j, 0 < b j) (hL : 0 < L)
    (hS : ∀ j, sinkhorn K r c z j = L*b j) (j : J) :
    colDen K r z j = c j/(L*b j) := by
  have hd := ne_of_gt (colDen_pos hK hr hz j)
  have h := hS j
  unfold sinkhorn at h
  apply (eq_div_iff (ne_of_gt (mul_pos hL (hb j)))).2
  have hh := (div_eq_iff hd).1 h
  nlinarith

lemma balanced_two_cycle_constant {K : I → J → ℝ} {r : I → ℝ} {c a b : J → ℝ} {L : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hL : 0 < L)
    (hSa : ∀ j, sinkhorn K r c (fun j => (a j)^2/b j) j = L*b j)
    (hSb : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = L*a j) : a = b := by
  have hz : ∀ j, 0 < (a j)^2/b j := fun j => div_pos (sq_pos_of_pos (ha j)) (hb j)
  have hw : ∀ j, 0 < (b j)^2/a j := fun j => div_pos (sq_pos_of_pos (hb j)) (ha j)
  have hanti := colDen_antimonotone hK hr hz hw
  have hD1 := colDen_of_sinkhorn hK hr hz hb hL hSa
  have hD2 := colDen_of_sinkhorn hK hr hw ha hL hSb
  simp only [hD1,hD2] at hanti
  have hterm : ∀ j, ((a j)^2/b j-(b j)^2/a j)*(c j/(L*b j)-c j/(L*a j)) =
      c j*(a j-b j)^2*((a j)^2+a j*b j+(b j)^2)/(L*(a j)^2*(b j)^2) := by
    intro j
    field_simp [ne_of_gt (ha j),ne_of_gt (hb j),ne_of_gt hL]
    <;> ring
  simp only [hterm] at hanti
  by_contra hneq
  have hex : ∃ j, a j ≠ b j := Function.ne_iff.1 hneq
  have hsumpos : 0 < ∑ j, c j*(a j-b j)^2*((a j)^2+a j*b j+(b j)^2)/
      (L*(a j)^2*(b j)^2) := by
    apply Finset.sum_pos'
    · intro j _
      have hja := ha j
      have hjb := hb j
      have hjc := hc j
      positivity
    · obtain ⟨j,hj⟩ := hex
      refine ⟨j,Finset.mem_univ _,?_⟩
      have hsq := sq_pos_of_ne_zero (sub_ne_zero.2 hj)
      have hja := ha j
      have hjb := hb j
      have hjc := hc j
      positivity
  linarith

theorem no_projective_two_cycle {K : I → J → ℝ} {r : I → ℝ} {c a b : J → ℝ} {lam η : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) (hlam : 0 < lam) (hη : 0 < η)
    (hSa : ∀ j, sinkhorn K r c (fun j => (a j)^2/b j) j = lam*b j)
    (hSb : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = η*a j) :
    ∃ t : ℝ, 0 < t ∧ ∀ j, a j = t*b j := by
  let α := Real.sqrt (Real.sqrt (η/lam))
  have hratio : 0 < η/lam := div_pos hη hlam
  have hroot : 0 < Real.sqrt (η/lam) := Real.sqrt_pos.2 hratio
  have hα : 0 < α := Real.sqrt_pos.2 hroot
  have hα2 : α^2 = Real.sqrt (η/lam) := Real.sq_sqrt hroot.le
  have hα4 : α^4*lam = η := by
    have ht : α^4 = η/lam := by
      calc
        α^4 = (α^2)^2 := by ring
        _ = (Real.sqrt (η/lam))^2 := by rw [hα2]
        _ = η/lam := Real.sq_sqrt hratio.le
    rw [ht]
    field_simp [ne_of_gt hlam]
  let A : J → ℝ := fun j => α*a j
  let L := α^2*lam
  have hA : ∀ j, 0 < A j := fun j => mul_pos hα (ha j)
  have hL : 0 < L := mul_pos (sq_pos_of_pos hα) hlam
  have hz : ∀ j, 0 < (a j)^2/b j := fun j => div_pos (sq_pos_of_pos (ha j)) (hb j)
  have hw : ∀ j, 0 < (b j)^2/a j := fun j => div_pos (sq_pos_of_pos (hb j)) (ha j)
  have hS1 : ∀ j, sinkhorn K r c (fun j => (A j)^2/b j) j = L*b j := by
    intro j
    have he : (fun j => (A j)^2/b j) = (fun j => α^2*((a j)^2/b j)) := by
      funext j
      dsimp [A]
      ring
    rw [he,sinkhorn_homogeneous (ne_of_gt (sq_pos_of_pos hα))
      (fun i => ne_of_gt (rowDen_pos hK hz i)) (fun j => ne_of_gt (colDen_pos hK hr hz j)),hSa]
    dsimp [L]
    ring
  have hS2 : ∀ j, sinkhorn K r c (fun j => (b j)^2/A j) j = L*A j := by
    intro j
    have he : (fun j => (b j)^2/A j) = (fun j => (1/α)*((b j)^2/a j)) := by
      funext j
      dsimp [A]
      field_simp [ne_of_gt hα,ne_of_gt (ha j)]
    rw [he,sinkhorn_homogeneous (ne_of_gt (one_div_pos.2 hα))
      (fun i => ne_of_gt (rowDen_pos hK hw i)) (fun j => ne_of_gt (colDen_pos hK hr hw j)),hSb]
    dsimp [L,A]
    have hh := congrArg (fun v : ℝ => v*a j) hα4
    field_simp [ne_of_gt hα]
    nlinarith [hh]
  have heq := balanced_two_cycle_constant hK hr hc hA hb hL hS1 hS2
  refine ⟨1/α,one_div_pos.2 hα,?_⟩
  intro j
  have hj : α*a j = b j := congrFun heq j
  field_simp [ne_of_gt hα]
  nlinarith [hj]

#print axioms no_projective_two_cycle
end
end BDRS.NoPeriodTwo
