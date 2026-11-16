import PermutationMixture4

namespace BDRS.PureFourMixture
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 4
abbrev C5 := Fin 5
abbrev T := Fin 4
def per (t : T) : C ≃ C := Equiv.subRight t
def inc (j : C) : C5 := ⟨j.val,lt_trans j.isLt (by decide)⟩
def take (v : C5 → ℝ) (j : C) : ℝ := v (inc j)
def zeroLift (s : C → ℝ) : C5 → ℝ := ![s 0,s 1,s 2,s 3,0]

lemma phase_take (v : C5 → ℝ) (t : T) (j : C) :
    BDRS.PermutationMixture4.phase per (take v) t j=BDRS.C4RowMixture.phase v t (inc j) := by
  change v (inc ((per t).symm j))=v (BDRS.C4RowMixture.back t (inc j))
  apply congrArg v
  fin_cases t <;> fin_cases j <;> decide

lemma zeroLift_nonnegative {s : C → ℝ} (hs : ∀ j, 0 < s j) (j : C5) : 0 ≤ zeroLift s j := by
  fin_cases j
  · exact (hs 0).le
  · exact (hs 1).le
  · exact (hs 2).le
  · exact (hs 3).le
  · exact le_rfl

lemma idx_compatible (s : C → ℝ) (t : T) (j : C) :
    zeroLift s (BDRS.C4RowMixture.idx t (inc j))=s (per t j) := by
  fin_cases t <;> fin_cases j <;>
    norm_num [zeroLift,inc,per,Equiv.subRight,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx,
      Fin.sub_def,Fin.neg_def]

lemma L_matches (Z : C5 → ℝ) (s : C → ℝ) (t : T) :
    BDRS.C4RowMixture.L Z (zeroLift s) t=BDRS.PermutationMixture4.L per (take Z) s t := by
  fin_cases t <;>
    norm_num [BDRS.C4RowMixture.L,BDRS.PermutationMixture4.L,zeroLift,take,inc,per,
      Equiv.subRight,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx,
      Fin.sub_def,Fin.neg_def,Fin.sum_univ_succ] <;> ring

lemma response_matches (Z : C5 → ℝ) (s : C → ℝ) (j : C) :
    BDRS.C4RowMixture.response Z (zeroLift s) (inc j)=
      BDRS.PermutationMixture4.response per (take Z) s j := by
  unfold BDRS.C4RowMixture.response BDRS.PermutationMixture4.response
  change Z (inc j)/4*(∑ t, zeroLift s (BDRS.C4RowMixture.idx t (inc j))/BDRS.C4RowMixture.L Z (zeroLift s) t)=_
  apply congrArg (fun x : ℝ => Z (inc j)/4*x)
  apply Finset.sum_congr rfl
  intro t _
  rw [idx_compatible,L_matches]

lemma response_fixed_zero (Z : C5 → ℝ) (s : C → ℝ) :
    BDRS.C4RowMixture.response Z (zeroLift s) 4=0 := by
  norm_num [BDRS.C4RowMixture.response,zeroLift,BDRS.C4RowMixture.idx,
    BDRS.PartialRotation5.idx,Fin.sum_univ_succ]

lemma sum_first_four (f : C5 → ℝ) : (∑ j, f j)=(∑ j : C, f (inc j))+f 4 := by
  norm_num [Fin.sum_univ_succ,inc]
  ring

lemma separator_matches (Y Z : C5 → ℝ) (s : C → ℝ) :
    BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.response Z (zeroLift s))=
      BDRS.PermutationMixture4.separator (take Y) (BDRS.PermutationMixture4.response per (take Z) s) := by
  unfold BDRS.C4RowMixture.separator BDRS.PermutationMixture4.separator
  rw [sum_first_four]
  simp_rw [response_matches]
  rw [response_fixed_zero,mul_zero,add_zero]
  rfl

/-- Only the four positive moving seed entries enter the denominators.
The fifth zero is an auxiliary polynomial coordinate, never an actual column. -/
lemma boundary_L_pos {Z : C5 → ℝ} (hZ : ∀ j, 0 < Z j)
    {s : C → ℝ} (hs : ∀ j, 0 < s j) (t : T) : 0 < BDRS.C4RowMixture.L Z (zeroLift s) t := by
  rw [L_matches]
  exact BDRS.PermutationMixture4.L_pos per (fun j => hZ (inc j)) hs t

lemma denominator_identity_of_L_pos (Y Z s : C5 → ℝ)
    (hL : ∀ t, 0 < BDRS.C4RowMixture.L Z s t) :
    4*BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.response Z s)*
      (BDRS.C4RowMixture.L Z s 0*BDRS.C4RowMixture.L Z s 1*
        BDRS.C4RowMixture.L Z s 2*BDRS.C4RowMixture.L Z s 3)=BDRS.C4RowMixture.numerator Y Z s := by
  rw [BDRS.C4RowMixture.separator_response]
  norm_num [Fin.sum_univ_succ,BDRS.C4RowMixture.numerator]
  field_simp [ne_of_gt (hL 0),ne_of_gt (hL 1),ne_of_gt (hL 2),ne_of_gt (hL 3)]
  <;> ring

lemma response_nonnegative_of_L_pos (Y Z s : C5 → ℝ)
    (hL : ∀ t, 0 < BDRS.C4RowMixture.L Z s t) (hn : 0 ≤ BDRS.C4RowMixture.numerator Y Z s) :
    0 ≤ BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.response Z s) := by
  have hp : 0 < BDRS.C4RowMixture.L Z s 0*BDRS.C4RowMixture.L Z s 1*
      BDRS.C4RowMixture.L Z s 2*BDRS.C4RowMixture.L Z s 3 :=
    mul_pos (mul_pos (mul_pos (hL 0) (hL 1)) (hL 2)) (hL 3)
  have hid := denominator_identity_of_L_pos Y Z s hL
  by_contra hh
  have hs : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.response Z s) < 0 := lt_of_not_ge hh
  have hm := mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by norm_num : (0:ℝ)<4) hs) hp
  rw [hid] at hm
  linarith

variable {I : Type*} [Fintype I] [Nonempty I]

/-- Fresh positive four-column actual-phase interface. No fifth actual
kernel column or zero column marginal is introduced. -/
theorem no_actual_phase_of_boundary_numerator {M : I → C → ℝ} {r : I → ℝ}
    {c q : C → ℝ} {Y Z : C5 → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j) (hinv : ∀ t j, c (per t j)=c j)
    (hlam : ∀ t, 0 < lam t)
    (hnum : ∀ s : C → ℝ, (∀ j, 0 < s j) → 0 ≤ BDRS.C4RowMixture.numerator Y Z (zeroLift s))
    (htarget : BDRS.PermutationMixture4.separator (take Y)
      (BDRS.PermutationMixture4.target c (take Z) q) < 0) :
    ¬ (∀ t j, sinkhorn M r c (BDRS.PermutationMixture4.phase per (take Z) t) j=
      lam t*BDRS.PermutationMixture4.phase per q t j) := by
  apply BDRS.PermutationMixture4.no_actual_phase_of_response
    (Y:=take Y) (Z:=take Z) (q:=q) (c:=c) per lam hM hr hc
    (fun j => hZ (inc j)) hq hinv hlam
  · intro s hs
    change 0 ≤ BDRS.PermutationMixture4.separator (take Y)
      (BDRS.PermutationMixture4.response per (take Z) s)
    rw [←separator_matches]
    exact response_nonnegative_of_L_pos Y Z (zeroLift s) (boundary_L_pos hZ hs) (hnum s hs)
  · exact htarget

#print axioms no_actual_phase_of_boundary_numerator
end
end BDRS.PureFourMixture
