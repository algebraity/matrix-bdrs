import PrimitiveAlgebra6

namespace BDRS.PrimitiveSix
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

/-- Two actual opposite phases force half-turn invariance when the
reciprocal profile has no primitive six-component. The gauges stay independent. -/
theorem reciprocal_two_phases_force_halfturn {K : I → C → ℝ} {r : I → ℝ}
    {c h : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hh : ∀ j, 0 < h j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hp1 : h 0-h 3=h 4-h 1) (hp2 : h 0-h 3=h 2-h 5)
    (hS0 : ∀ j, sinkhorn K r c (input h) j=lam*reciprocal h j)
    (hS3 : ∀ j, sinkhorn K r c (half (input h)) j=mu*half (reciprocal h) j) : half h=h := by
  have hD0 := colDen_of_sinkhorn hK hr (input_pos hh) (reciprocal_pos hh) hlam hS0
  have hD3 := colDen_of_sinkhorn hK hr (half_pos (input_pos hh))
    (half_pos (reciprocal_pos hh)) hmu hS3
  have hg0 (j : C) : colDen K r (input h) j=c j*h j/lam := by
    rw [hD0]
    unfold reciprocal
    field_simp [ne_of_gt (hh j),ne_of_gt hlam]
  have hg3 (j : C) : colDen K r (half (input h)) j=c j*half h j/mu := by
    rw [hD3,half_reciprocal]
    unfold reciprocal
    field_simp [ne_of_gt (half_pos hh j),ne_of_gt hmu]
  have hanti := colDen_antimonotone hK hr (input_pos hh) (half_pos (input_pos hh))
  simp_rw [hg0,hg3] at hanti
  rw [paired_dot_identity c h (input h) lam mu hcHalf] at hanti
  have hterm1 : 0 ≤ (h 1-h 4)*(input h 1-input h 4) := by
    change 0 ≤ (h 1-h 4)*(h 3/(h 2)^2-h 0/(h 5)^2)
    exact reciprocal_difference_nonnegative (hh 5) (hh 2) (hh 3)
      (by linarith [hp1,hp2]) (by linarith [hp1])
  have hterm2 : 0 ≤ (h 2-h 5)*(input h 2-input h 5) := by
    change 0 ≤ (h 2-h 5)*(h 4/(h 3)^2-h 1/(h 0)^2)
    exact reciprocal_difference_nonnegative (hh 0) (hh 3) (hh 4)
      (by linarith [hp2]) (by linarith [hp1,hp2])
  have heq : h 0=h 3 := by
    by_contra hne
    have hterm0 : 0 < (h 0-h 3)*(input h 0-input h 3) := by
      change 0 < (h 0-h 3)*(h 2/(h 1)^2-h 5/(h 4)^2)
      exact reciprocal_difference_positive (hh 4) (hh 1) (hh 2) hp1.symm hp2.symm (sub_ne_zero.mpr hne)
    have hpairs : 0 < c 0*(h 0-h 3)*(input h 0-input h 3)+
        c 1*(h 1-h 4)*(input h 1-input h 4)+c 2*(h 2-h 5)*(input h 2-input h 5) := by
      have h0 := mul_pos (hc 0) hterm0
      have h1 := mul_nonneg (hc 1).le hterm1
      have h2 := mul_nonneg (hc 2).le hterm2
      nlinarith
    have hpre : 0 < 1/lam+1/mu := add_pos (one_div_pos.mpr hlam) (one_div_pos.mpr hmu)
    have hbad := mul_pos hpre hpairs
    linarith
  funext j
  fin_cases j <;> norm_num [half] <;> linarith [hp1,hp2,heq]

theorem two_phases_force_halfturn {K : I → C → ℝ} {r : I → ℝ} {c q : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hp1 : reciprocal q 0-reciprocal q 3=reciprocal q 4-reciprocal q 1)
    (hp2 : reciprocal q 0-reciprocal q 3=reciprocal q 2-reciprocal q 5)
    (hS0 : ∀ j, sinkhorn K r c (extrapolated q) j=lam*q j)
    (hS3 : ∀ j, sinkhorn K r c (half (extrapolated q)) j=mu*half q j) : half q=q := by
  have hh := reciprocal_two_phases_force_halfturn (h:=reciprocal q)
    hK hr hc (reciprocal_pos hq) hcHalf hlam hmu hp1 hp2
    (by simpa only [input_reciprocal hq,reciprocal_twice] using hS0)
    (by simpa only [input_reciprocal hq,reciprocal_twice] using hS3)
  have hrec := congrArg reciprocal hh
  rw [←half_reciprocal,reciprocal_twice] at hrec
  exact hrec

theorem primitive_component_nonzero {K : I → C → ℝ} {r : I → ℝ} {c q : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ j, 0 < q j) (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu)
    (hnon : half q≠q)
    (hS0 : ∀ j, sinkhorn K r c (extrapolated q) j=lam*q j)
    (hS3 : ∀ j, sinkhorn K r c (half (extrapolated q)) j=mu*half q j) :
    0 < (primitiveE (reciprocal q))^2+(primitiveF (reciprocal q))^2 := by
  by_contra hn
  have hs := le_of_not_gt hn
  have hEsq : (primitiveE (reciprocal q))^2=0 := by nlinarith [sq_nonneg (primitiveF (reciprocal q))]
  have hFsq : (primitiveF (reciprocal q))^2=0 := by nlinarith [sq_nonneg (primitiveE (reciprocal q))]
  have hE := (sq_eq_zero_iff).mp hEsq
  have hF := (sq_eq_zero_iff).mp hFsq
  obtain ⟨hp1,hp2⟩ := zero_primitive_contrasts hE hF
  exact hnon (two_phases_force_halfturn hK hr hc hq hcHalf hlam hmu hp1 hp2 hS0 hS3)

def rotate (k : C) (q : C → ℝ) (j : C) : ℝ := q (j-k)
lemma rotate_zero (q : C → ℝ) : rotate 0 q=q := by funext j; simp [rotate]
lemma rotate_three (q : C → ℝ) : rotate 3 q=half q := by
  funext j
  fin_cases j <;> rfl
lemma extrapolated_formula (q : C → ℝ) (j : C) :
    extrapolated q j=(q (j+1))^2/q (j+2) := by
  fin_cases j <;> rfl

/-- A full actual six-rotation profile needs a nonzero primitive component,
under only opposite-pair equality of positive column masses. -/
theorem primitive_nonzero_of_six_phases {K : I → C → ℝ} {r : I → ℝ} {c q : C → ℝ}
    (lam : C → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hq : ∀ j, 0 < q j) (hcHalf : half c=c)
    (hrot : Function.Injective (fun k : C => rotate k q)) (hlam : ∀ k, 0 < lam k)
    (hS : ∀ k j, sinkhorn K r c (rotate k (extrapolated q)) j=lam k*rotate k q j) :
    0 < (primitiveE (reciprocal q))^2+(primitiveF (reciprocal q))^2 := by
  apply primitive_component_nonzero hK hr hc hq hcHalf (hlam 0) (hlam 3)
  · intro hh
    have he : rotate 3 q=rotate 0 q := by rw [rotate_three,rotate_zero,hh]
    have hf : (3:C)=0 := hrot he
    norm_num at hf
  · simpa only [rotate_zero] using hS 0
  · simpa only [rotate_three] using hS 3

def exampleQ : C → ℝ := ![1/7,1/2,1/4,1/5,1/4,1/2]
theorem no_example_opposite_phases {K : I → C → ℝ} {r : I → ℝ} {c : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hcHalf : half c=c) (hlam : 0 < lam) (hmu : 0 < mu) :
    ¬ ((∀ j, sinkhorn K r c (extrapolated exampleQ) j=lam*exampleQ j) ∧
      (∀ j, sinkhorn K r c (half (extrapolated exampleQ)) j=mu*half exampleQ j)) := by
  rintro ⟨hS0,hS3⟩
  have hq : ∀ j, 0 < exampleQ j := by intro j; fin_cases j <;> norm_num [exampleQ]
  have hhalf := two_phases_force_halfturn hK hr hc hq hcHalf hlam hmu
    (by norm_num [reciprocal,exampleQ]) (by norm_num [reciprocal,exampleQ]) hS0 hS3
  have hh := congrFun hhalf 0
  norm_num [half,exampleQ] at hh

#print axioms reciprocal_two_phases_force_halfturn
#print axioms primitive_component_nonzero
#print axioms primitive_nonzero_of_six_phases
#print axioms no_example_opposite_phases
end
end BDRS.PrimitiveSix
