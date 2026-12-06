import A34Fixed
import Mathlib

/-! # Soundness of the fixed-point interval arithmetic -/

namespace BDRS.A34
noncomputable section
open Iv

def Ur : ℝ := ((U : ℤ) : ℝ)
set_option exponentiation.threshold 2000 in
lemma U_eq : U = 2 ^ 768 := by unfold U; norm_num
lemma U_pos : (0 : ℤ) < U := by rw [U_eq]; positivity
lemma Ur_pos : 0 < Ur := by unfold Ur; exact_mod_cast U_pos
lemma Ur_eq : Ur = 2 ^ 768 := by unfold Ur; rw [U_eq]; push_cast; ring

/-- `x` lies in the interval `a`. -/
def Mem (a : Iv) (x : ℝ) : Prop := (a.lo : ℝ) ≤ x * Ur ∧ x * Ur ≤ a.hi

lemma ediv_le (m d : ℤ) (hd : 0 < d) : ((m / d : ℤ) : ℝ) ≤ (m : ℝ) / d := by
  rw [le_div_iff₀ (by exact_mod_cast hd)]
  exact_mod_cast Int.ediv_mul_le m hd.ne'

lemma le_cdiv (m d : ℤ) (hd : 0 < d) : (m : ℝ) / d ≤ (cdiv m d : ℝ) := by
  unfold cdiv
  have := ediv_le (-m) d hd
  push_cast at this ⊢
  rw [neg_div] at this
  linarith

lemma lin_bounds {a1 a2 X c : ℝ} (h1 : a1 ≤ X) (h2 : X ≤ a2) :
    min (a1 * c) (a2 * c) ≤ X * c ∧ X * c ≤ max (a1 * c) (a2 * c) := by
  rcases le_total 0 c with hc | hc
  · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right h1 hc),
      (mul_le_mul_of_nonneg_right h2 hc).trans (le_max_right _ _)⟩
  · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right h2 hc),
      (mul_le_mul_of_nonpos_right h1 hc).trans (le_max_left _ _)⟩

lemma corner_bounds {a1 a2 b1 b2 X Y : ℝ} (ha1 : a1 ≤ X) (ha2 : X ≤ a2) (hb1 : b1 ≤ Y)
    (hb2 : Y ≤ b2) :
    min (min (a1 * b1) (a1 * b2)) (min (a2 * b1) (a2 * b2)) ≤ X * Y ∧
      X * Y ≤ max (max (a1 * b1) (a1 * b2)) (max (a2 * b1) (a2 * b2)) := by
  obtain ⟨l1, u1⟩ := lin_bounds (c := Y) ha1 ha2
  have e1 := lin_bounds (X := Y) (c := a1) hb1 hb2
  have e2 := lin_bounds (X := Y) (c := a2) hb1 hb2
  simp only [mul_comm Y] at e1 e2
  simp only [mul_comm b1, mul_comm b2] at e1 e2
  constructor
  · calc min (min (a1 * b1) (a1 * b2)) (min (a2 * b1) (a2 * b2)) ≤ min (a1 * Y) (a2 * Y) :=
          min_le_min e1.1 e2.1
      _ ≤ X * Y := l1
  · calc X * Y ≤ max (a1 * Y) (a2 * Y) := u1
      _ ≤ _ := max_le_max e1.2 e2.2

lemma min4_cast (a b c d : ℤ) :
    ((min4 a b c d : ℤ) : ℝ) = min (min (a : ℝ) b) (min (c : ℝ) d) := by
  unfold min4; push_cast; rfl
lemma max4_cast (a b c d : ℤ) :
    ((max4 a b c d : ℤ) : ℝ) = max (max (a : ℝ) b) (max (c : ℝ) d) := by
  unfold max4; push_cast; rfl

lemma mem_add {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (Iv.add a b) (x + y) := by
  unfold Mem Iv.add at *; push_cast; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

lemma mem_sub {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (Iv.sub a b) (x - y) := by
  unfold Mem Iv.sub at *; push_cast; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

lemma mem_neg {a : Iv} {x : ℝ} (hx : Mem a x) : Mem (Iv.neg a) (-x) := by
  unfold Mem Iv.neg at *; push_cast; constructor <;> linarith [hx.1, hx.2]

lemma mem_mul {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (Iv.mul a b) (x * y) := by
  have hc := corner_bounds (X := x * Ur) (Y := y * Ur) hx.1 hx.2 hy.1 hy.2
  have hU := Ur_pos
  unfold Mem Iv.mul
  dsimp only
  constructor
  · have h1 := ediv_le (min4 (a.lo * b.lo) (a.lo * b.hi) (a.hi * b.lo) (a.hi * b.hi)) U U_pos
    rw [min4_cast] at h1
    push_cast at h1
    have h2 : min (min ((a.lo : ℝ) * b.lo) (a.lo * b.hi)) (min ((a.hi : ℝ) * b.lo) (a.hi * b.hi))
        / Ur ≤ x * y * Ur := by
      rw [div_le_iff₀ hU]; nlinarith [hc.1]
    exact h1.trans h2
  · have h1 := le_cdiv (max4 (a.lo * b.lo) (a.lo * b.hi) (a.hi * b.lo) (a.hi * b.hi)) U U_pos
    rw [max4_cast] at h1
    push_cast at h1
    have h2 : x * y * Ur ≤ max (max ((a.lo : ℝ) * b.lo) (a.lo * b.hi))
        (max ((a.hi : ℝ) * b.lo) (a.hi * b.hi)) / Ur := by
      rw [le_div_iff₀ hU]; nlinarith [hc.2]
    exact h2.trans h1

lemma mem_dvi {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) (hb : 0 < b.lo) :
    Mem (Iv.dvi a b) (x / y) := by
  have hU := Ur_pos
  have hY : 0 < y * Ur := lt_of_lt_of_le (by exact_mod_cast hb) hy.1
  have hy0 : 0 < y := by nlinarith
  have hb1 : (0:ℝ) < b.lo := by exact_mod_cast hb
  have hb2 : (0:ℝ) < b.hi := lt_of_lt_of_le hb1 (hy.1.trans hy.2)
  have hval : x / y * Ur = (x * Ur) * (Ur / (y * Ur)) := by field_simp
  have hinv1 : Ur / b.hi ≤ Ur / (y * Ur) := div_le_div_of_nonneg_left hU.le hY hy.2
  have hinv2 : Ur / (y * Ur) ≤ Ur / b.lo := div_le_div_of_nonneg_left hU.le hb1 hy.1
  have hc := corner_bounds (X := x * Ur) (Y := Ur / (y * Ur)) hx.1 hx.2 hinv1 hinv2
  have e : ∀ m n : ℤ, (0 : ℝ) < n → (m : ℝ) * (Ur / n) = ((m * U : ℤ) : ℝ) / n := by
    intro m n _; push_cast; unfold Ur; ring
  unfold Mem Iv.dvi
  dsimp only
  rw [hval]
  have hb2' : (0:ℤ) < b.hi := by exact_mod_cast hb2
  rw [e _ _ hb2, e _ _ hb1, e _ _ hb2, e _ _ hb1] at hc
  constructor
  · rw [min4_cast]
    refine le_trans ?_ hc.1
    rw [min_comm (((a.lo * U : ℤ) : ℝ) / b.hi), min_comm (((a.hi * U : ℤ) : ℝ) / b.hi)]
    exact min_le_min (min_le_min (ediv_le _ _ hb) (ediv_le _ _ hb2'))
      (min_le_min (ediv_le _ _ hb) (ediv_le _ _ hb2'))
  · rw [max4_cast]
    refine le_trans hc.2 ?_
    rw [max_comm (((a.lo * U : ℤ) : ℝ) / b.hi), max_comm (((a.hi * U : ℤ) : ℝ) / b.hi)]
    exact max_le_max (max_le_max (le_cdiv _ _ hb) (le_cdiv _ _ hb2'))
      (max_le_max (le_cdiv _ _ hb) (le_cdiv _ _ hb2'))

lemma mem_divn {a : Iv} {x : ℝ} (hx : Mem a x) {k : ℤ} (hk : 0 < k) :
    Mem (Iv.divn a k) (x / k) := by
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  unfold Mem Iv.divn at *
  rw [div_mul_eq_mul_div]
  constructor
  · exact (ediv_le _ _ hk).trans (div_le_div_of_nonneg_right hx.1 hk'.le)
  · exact (div_le_div_of_nonneg_right hx.2 hk'.le).trans (le_cdiv _ _ hk)

lemma mem_sqPos {a : Iv} {x : ℝ} (hx : Mem a x) (h0 : 0 ≤ x) : Mem (Iv.sqPos a) (x ^ 2) := by
  have hU := Ur_pos
  unfold Mem Iv.sqPos
  dsimp only
  have hl : ((max a.lo 0 : ℤ) : ℝ) ≤ x * Ur := by
    push_cast; exact max_le hx.1 (by positivity)
  have hl0 : (0 : ℝ) ≤ ((max a.lo 0 : ℤ) : ℝ) := by push_cast; exact le_max_right _ _
  have hxx : x ^ 2 * Ur = (x * Ur) * (x * Ur) / Ur := by field_simp
  constructor
  · have h1 := ediv_le (max a.lo 0 * max a.lo 0) U U_pos
    push_cast at h1 ⊢
    refine h1.trans ?_
    rw [hxx]
    apply div_le_div_of_nonneg_right _ hU.le
    have := mul_le_mul hl hl hl0 (by positivity)
    push_cast at this
    exact this
  · have h1 := le_cdiv (a.hi * a.hi) U U_pos
    push_cast at h1 ⊢
    refine le_trans ?_ h1
    rw [hxx]
    apply div_le_div_of_nonneg_right _ hU.le
    have h2 : x * Ur ≤ a.hi := hx.2
    nlinarith [mul_nonneg h0 hU.le]

lemma mem_one : Mem Iv.one 1 := by unfold Mem Iv.one; simp [Ur]
lemma mem_zero : Mem Iv.zero 0 := by unfold Mem Iv.zero; simp

lemma mem_iff_bounds {a : Iv} {x : ℝ} : Mem a x ↔ (a.lo : ℝ) / Ur ≤ x ∧ x ≤ (a.hi : ℝ) / Ur := by
  unfold Mem; rw [div_le_iff₀ Ur_pos, le_div_iff₀ Ur_pos]


end
end BDRS.A34
