import PartialRotation5

namespace BDRS.C4RowMixture
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 5
abbrev T := Fin 4
abbrev idx := BDRS.PartialRotation5.idx
abbrev back := BDRS.PartialRotation5.back
abbrev rowPerm := BDRS.PartialRotation5.rowPerm
def phase (a : C → ℝ) (t : T) (j : C) : ℝ := a (back t j)
def L (Z s : C → ℝ) (t : T) : ℝ := ∑ j, Z j*s (idx t j)
def N (Y Z s : C → ℝ) (t : T) : ℝ := ∑ j, Y j*Z j*s (idx t j)
def numerator (Y Z s : C → ℝ) : ℝ :=
  N Y Z s 0*L Z s 1*L Z s 2*L Z s 3+
  N Y Z s 1*L Z s 0*L Z s 2*L Z s 3+
  N Y Z s 2*L Z s 0*L Z s 1*L Z s 3+
  N Y Z s 3*L Z s 0*L Z s 1*L Z s 2
def response (Z s : C → ℝ) (j : C) : ℝ := Z j/4*∑ t, s (idx t j)/L Z s t
def separator (Y a : C → ℝ) : ℝ := ∑ j, Y j*a j

lemma L_pos {Z s : C → ℝ} (hZ : ∀ j, 0 < Z j) (hs : ∀ j, 0 < s j) (t : T) : 0 < L Z s t :=
  Finset.sum_pos (fun j _ => mul_pos (hZ j) (hs (idx t j))) Finset.univ_nonempty

lemma separator_response (Y Z s : C → ℝ) :
    separator Y (response Z s)=1/4*∑ t, N Y Z s t/L Z s t := by
  unfold separator response N
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro t _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem denominator_identity (Y : C → ℝ) {Z s : C → ℝ}
    (hZ : ∀ j, 0 < Z j) (hs : ∀ j, 0 < s j) :
    4*separator Y (response Z s)*(L Z s 0*L Z s 1*L Z s 2*L Z s 3)=numerator Y Z s := by
  rw [separator_response]
  have h0 := ne_of_gt (L_pos hZ hs 0)
  have h1 := ne_of_gt (L_pos hZ hs 1)
  have h2 := ne_of_gt (L_pos hZ hs 2)
  have h3 := ne_of_gt (L_pos hZ hs 3)
  norm_num [Fin.sum_univ_succ,numerator]
  field_simp [h0,h1,h2,h3]
  <;> ring

theorem response_separator_nonnegative (Y : C → ℝ) {Z s : C → ℝ}
    (hZ : ∀ j, 0 < Z j) (hs : ∀ j, 0 < s j) (hn : 0 ≤ numerator Y Z s) :
    0 ≤ separator Y (response Z s) := by
  have hprod : 0 < L Z s 0*L Z s 1*L Z s 2*L Z s 3 :=
    mul_pos (mul_pos (mul_pos (L_pos hZ hs 0) (L_pos hZ hs 1)) (L_pos hZ hs 2)) (L_pos hZ hs 3)
  have hid := denominator_identity Y hZ hs
  by_contra hh
  have hneg : separator Y (response Z s) < 0 := lt_of_not_ge hh
  have hm := mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by norm_num : (0:ℝ) < 4) hneg) hprod
  rw [hid] at hm
  linarith

theorem response_separator_positive (Y : C → ℝ) {Z s : C → ℝ}
    (hZ : ∀ j, 0 < Z j) (hs : ∀ j, 0 < s j) (hn : 0 < numerator Y Z s) :
    0 < separator Y (response Z s) := by
  have hprod : 0 < L Z s 0*L Z s 1*L Z s 2*L Z s 3 :=
    mul_pos (mul_pos (mul_pos (L_pos hZ hs 0) (L_pos hZ hs 1)) (L_pos hZ hs 2)) (L_pos hZ hs 3)
  have hid := denominator_identity Y hZ hs
  have hh : 0 < 4*separator Y (response Z s) := by
    apply (mul_pos_iff_of_pos_right hprod).1
    rwa [hid]
  linarith

lemma separator_mixture {I : Type*} [Fintype I] (Y Z : C → ℝ) (w : I → ℝ) (s : I → C → ℝ) :
    (∑ i, w i*separator Y (response Z (s i)))=
      separator Y (fun j => ∑ i, w i*response Z (s i) j) := by
  unfold separator
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro i _
  ring

#print axioms denominator_identity
#print axioms response_separator_nonnegative
#print axioms response_separator_positive
end
end BDRS.C4RowMixture
