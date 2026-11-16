import SwapSymmetry
import NoPeriodTwo

namespace BDRS.TranspositionFour
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodThree
open BDRS.OutputLogConvexity BDRS.OutputLogEquality
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J] [DecidableEq J]

lemma fixed_swap_of_pair_eq {p q : J} {a : J → ℝ} (heq : a p = a q) :
    (fun j => a (Equiv.swap p q j)) = a := by
  funext j
  by_cases hjp : j=p
  · subst j
    simpa using heq.symm
  · by_cases hjq : j=q
    · subst j
      simpa using heq
    · simp [Equiv.swap_apply_def,hjp,hjq]

/-- A single column transposition cannot support a nonconstant half-period-symmetric four-cycle.
The first two transitions already determine the other two by the actual matrix symmetry. -/
theorem no_transposition_four_cycle {K : I → J → ℝ} {r : I → ℝ} {c a b : J → ℝ}
    {p q : J} (hpq : p ≠ q) (e : I ≃ I)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hKsym : ∀ i j, K i (Equiv.swap p q j) = K (e i) j)
    (hrsym : ∀ i, r (e i) = r i) (hcsym : ∀ j, c (Equiv.swap p q j) = c j)
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j) {lam eta : ℝ}
    (hlam : 0 < lam) (heta : 0 < eta)
    (hS0 : ∀ j, sinkhorn K r c (fun j => (a j)^2/b (Equiv.swap p q j)) j = lam*b j)
    (hS1 : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = eta*a (Equiv.swap p q j)) :
    (fun j => a (Equiv.swap p q j)) = a ∧
    (fun j => b (Equiv.swap p q j)) = b ∧
    ∃ t : ℝ, 0 < t ∧ ∀ j, a j = t*b j := by
  let P := Equiv.swap p q
  let z0 : J → ℝ := fun j => (a j)^2/b (P j)
  let z1 : J → ℝ := fun j => (b j)^2/a j
  have hz0 : ∀ j, 0 < z0 j := fun j => div_pos (sq_pos_of_pos (ha j)) (hb (P j))
  have hz1 : ∀ j, 0 < z1 j := fun j => div_pos (sq_pos_of_pos (hb j)) (ha j)
  have hS0' : ∀ j, sinkhorn K r c z0 j = lam*b j := hS0
  have hS1' : ∀ j, sinkhorn K r c z1 j = eta*a (P j) := hS1
  let H0 := z0 p*colDen K r z0 p-z0 q*colDen K r z0 q
  let H1 := z1 p*colDen K r z1 p-z1 q*colDen K r z1 q
  let A := Real.log (a p)-Real.log (a q)
  let B := Real.log (b p)-Real.log (b q)
  have hcpq : c p = c q := by simpa using (hcsym p).symm
  have hH0 : H0 = (c p/(lam*b p*b q))*((a p)^2-(a q)^2) := by
    dsimp [H0,z0,P]
    rw [BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz0 hb hlam hS0',
      BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz0 hb hlam hS0']
    simp only [Equiv.swap_apply_left,Equiv.swap_apply_right]
    rw [←hcpq]
    field_simp [ne_of_gt (hb p),ne_of_gt (hb q),ne_of_gt hlam]
    <;> ring
  have hH1 : H1 = (c p/(eta*a p*a q))*((b p)^2-(b q)^2) := by
    dsimp [H1]
    rw [BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz1 (fun j => ha (P j)) heta hS1',
      BDRS.NoPeriodTwo.colDen_of_sinkhorn hK hr hz1 (fun j => ha (P j)) heta hS1']
    dsimp [z1,P]
    simp only [Equiv.swap_apply_left,Equiv.swap_apply_right]
    rw [←hcpq]
    field_simp [ne_of_gt (ha p),ne_of_gt (ha q),ne_of_gt heta]
    <;> ring
  have hpot0 : potential K r (fun j => z0 (P j)) = potential K r z0 := potential_swap e hKsym hrsym z0
  have hpot1 : potential K r (fun j => z1 (P j)) = potential K r z1 := potential_swap e hKsym hrsym z1
  have hlog0 : ∀ j, Real.log (sinkhorn K r c (fun j => z0 (P j)) j)-
      Real.log (sinkhorn K r c z0 j) = Real.log (b (P j))-Real.log (b j) := by
    intro j
    rw [sinkhorn_swap e hKsym hrsym hcsym,hS0',hS0',
      Real.log_mul (ne_of_gt hlam) (ne_of_gt (hb (P j))),
      Real.log_mul (ne_of_gt hlam) (ne_of_gt (hb j))]
    ring
  have hlog1 : ∀ j, Real.log (sinkhorn K r c (fun j => z1 (P j)) j)-
      Real.log (sinkhorn K r c z1 j) = Real.log (a j)-Real.log (a (P j)) := by
    intro j
    rw [sinkhorn_swap e hKsym hrsym hcsym,hS1',hS1']
    simp only [P,Equiv.swap_apply_self]
    rw [Real.log_mul (ne_of_gt heta) (ne_of_gt (ha j)),
      Real.log_mul (ne_of_gt heta) (ne_of_gt (ha (Equiv.swap p q j)))]
    ring
  have hsupport0 : (∑ j, (z0 j*colDen K r z0 j)*
      (Real.log (sinkhorn K r c (fun j => z0 (P j)) j)-Real.log (sinkhorn K r c z0 j))) = -H0*B := by
    simp_rw [hlog0]
    rw [swap_log_support p q hpq]
    dsimp [H0,B]
    ring
  have hsupport1 : (∑ j, (z1 j*colDen K r z1 j)*
      (Real.log (sinkhorn K r c (fun j => z1 (P j)) j)-Real.log (sinkhorn K r c z1 j))) = H1*A := by
    simp_rw [hlog1]
    have hneg : (∑ j, (z1 j*colDen K r z1 j)*(Real.log (a j)-Real.log (a (P j)))) =
        -(∑ j, (z1 j*colDen K r z1 j)*(Real.log (a (P j))-Real.log (a j))) := by
      rw [←Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro j _
      ring
    rw [hneg,swap_log_support p q hpq]
    dsimp [H1,A]
    ring
  have hineq0 : 0 ≤ H0*B := by
    have h := output_log_support hK hr hc hz0 (fun j => hz0 (P j))
    rw [hsupport0,hpot0] at h
    linarith
  have hineq1 : H1*A ≤ 0 := by
    have h := output_log_support hK hr hc hz1 (fun j => hz1 (P j))
    rw [hsupport1,hpot1] at h
    linarith
  have heither : a p = a q ∨ b p = b q := by
    by_contra h
    push Not at h
    have hpos0 : 0 < H0*A := by
      rw [hH0,mul_assoc]
      exact mul_pos (div_pos (hc p) (mul_pos (mul_pos hlam (hb p)) (hb q)))
        (square_log_positive (ha p) (ha q) h.1)
    have hpos1 : 0 < H1*B := by
      rw [hH1,mul_assoc]
      exact mul_pos (div_pos (hc p) (mul_pos (mul_pos heta (ha p)) (ha q)))
        (square_log_positive (hb p) (hb q) h.2)
    have hpos := mul_pos hpos0 hpos1
    have hnonpos := mul_nonpos_of_nonneg_of_nonpos hineq0 hineq1
    have hid : (H0*A)*(H1*B) = (H0*B)*(H1*A) := by ring
    rw [hid] at hpos
    linarith
  have hforceB (hzero : H0 = 0) : b p = b q := by
    have hs : (∑ j, (z0 j*colDen K r z0 j)*
        (Real.log (sinkhorn K r c (fun j => z0 (P j)) j)-Real.log (sinkhorn K r c z0 j))) = 0 := by
      rw [hsupport0,hzero]; ring
    have he := equal_potential_equality_outputs hK hr hc hz0 (fun j => hz0 (P j)) hpot0 hs
    have hp := congrFun he p
    rw [sinkhorn_swap e hKsym hrsym hcsym,hS0',hS0'] at hp
    simp only [Equiv.swap_apply_left] at hp
    exact (mul_left_cancel₀ (ne_of_gt hlam) hp).symm
  have hforceA (hzero : H1 = 0) : a p = a q := by
    have hs : (∑ j, (z1 j*colDen K r z1 j)*
        (Real.log (sinkhorn K r c (fun j => z1 (P j)) j)-Real.log (sinkhorn K r c z1 j))) = 0 := by
      rw [hsupport1,hzero]; ring
    have he := equal_potential_equality_outputs hK hr hc hz1 (fun j => hz1 (P j)) hpot1 hs
    have hp := congrFun he p
    rw [sinkhorn_swap e hKsym hrsym hcsym,hS1',hS1'] at hp
    simp only [P,Equiv.swap_apply_left,Equiv.swap_apply_right] at hp
    exact mul_left_cancel₀ (ne_of_gt heta) hp
  have hab : a p = a q ∧ b p = b q := by
    rcases heither with he | he
    · refine ⟨he,hforceB ?_⟩
      rw [hH0,he]
      ring
    · refine ⟨hforceA ?_,he⟩
      rw [hH1,he]
      ring
  have hPa := fixed_swap_of_pair_eq hab.1
  have hPb := fixed_swap_of_pair_eq hab.2
  have hPa' : ∀ j, a (Equiv.swap p q j) = a j := fun j => congrFun hPa j
  have hPb' : ∀ j, b (Equiv.swap p q j) = b j := fun j => congrFun hPb j
  refine ⟨hPa,hPb,?_⟩
  have hS0'' : ∀ j, sinkhorn K r c (fun j => (a j)^2/b j) j = lam*b j := by
    simpa only [hPb'] using hS0
  have hS1'' : ∀ j, sinkhorn K r c (fun j => (b j)^2/a j) j = eta*a j := by
    simpa only [hPa'] using hS1
  exact BDRS.NoPeriodTwo.no_projective_two_cycle hK hr hc ha hb hlam heta hS0'' hS1''

#print axioms no_transposition_four_cycle
end
end BDRS.TranspositionFour
