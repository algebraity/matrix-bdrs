import Checker
import Mathlib.Tactic

/-!
# Semantics of the integer interval arithmetic

An interval `⟨lo, hi⟩` of integers represents `[lo/U, hi/U]` with `U = 2⁴⁸`. Each primitive
operation of the checker encloses the corresponding real operation.
-/

namespace BDRS.CR43.Checker
noncomputable section

/-- The scale `U = 2⁴⁸` as a real number. -/
def Ur : ℝ := 281474976710656

lemma Ur_pos : 0 < Ur := by unfold Ur; norm_num
lemma U_cast : ((U : ℤ) : ℝ) = Ur := by unfold U Ur; norm_num
lemma U_pos : (0 : ℤ) < U := by unfold U; norm_num

/-- `x` lies in the interval `I`. -/
def Mem (I : Iv) (x : ℝ) : Prop := (I.lo : ℝ) ≤ x * Ur ∧ x * Ur ≤ I.hi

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

lemma corner_bounds {a1 a2 b1 b2 X Y : ℝ} (ha1 : a1 ≤ X) (ha2 : X ≤ a2) (hb1 : b1 ≤ Y) (hb2 : Y ≤ b2) :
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

lemma min4_cast (a b c d : ℤ) : ((min4 a b c d : ℤ) : ℝ) = min (min (a : ℝ) b) (min (c : ℝ) d) := by
  unfold min4; push_cast; rfl
lemma max4_cast (a b c d : ℤ) : ((max4 a b c d : ℤ) : ℝ) = max (max (a : ℝ) b) (max (c : ℝ) d) := by
  unfold max4; push_cast; rfl

lemma mem_add {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (add a b) (x + y) := by
  unfold Mem add at *; push_cast; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

lemma mem_sub {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (sub a b) (x - y) := by
  unfold Mem sub at *; push_cast; constructor <;> linarith [hx.1, hx.2, hy.1, hy.2]

lemma mem_mul {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (mul a b) (x * y) := by
  have hc := corner_bounds (X := x * Ur) (Y := y * Ur) hx.1 hx.2 hy.1 hy.2
  have hU := Ur_pos
  unfold Mem mul mulRaw
  constructor
  · have h1 := ediv_le (min4 (a.lo * b.lo) (a.lo * b.hi) (a.hi * b.lo) (a.hi * b.hi)) U U_pos
    rw [min4_cast, U_cast] at h1
    push_cast at h1
    have h2 : min (min ((a.lo : ℝ) * b.lo) (a.lo * b.hi)) (min ((a.hi : ℝ) * b.lo) (a.hi * b.hi)) / Ur
        ≤ x * y * Ur := by
      rw [div_le_iff₀ hU]; nlinarith [hc.1]
    exact h1.trans h2
  · have h1 := le_cdiv (max4 (a.lo * b.lo) (a.lo * b.hi) (a.hi * b.lo) (a.hi * b.hi)) U U_pos
    rw [max4_cast, U_cast] at h1
    push_cast at h1
    have h2 : x * y * Ur ≤ max (max ((a.lo : ℝ) * b.lo) (a.lo * b.hi)) (max ((a.hi : ℝ) * b.lo) (a.hi * b.hi)) / Ur := by
      rw [le_div_iff₀ hU]; nlinarith [hc.2]
    exact h2.trans h1

lemma mem_dv {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) (hb : 0 < b.lo) :
    Mem (dv a b) (x / y) := by
  have hU := Ur_pos
  have hY : 0 < y * Ur := lt_of_lt_of_le (by exact_mod_cast hb) hy.1
  have hy0 : 0 < y := by nlinarith
  have hb1 : (0:ℝ) < b.lo := by exact_mod_cast hb
  have hb2 : (0:ℝ) < b.hi := lt_of_lt_of_le hb1 (hy.1.trans hy.2)
  -- (x/y) U = (x U) * (U / (y U)).
  have hval : x / y * Ur = (x * Ur) * (Ur / (y * Ur)) := by field_simp
  have hinv1 : Ur / b.hi ≤ Ur / (y * Ur) := div_le_div_of_nonneg_left hU.le hY hy.2
  have hinv2 : Ur / (y * Ur) ≤ Ur / b.lo := div_le_div_of_nonneg_left hU.le hb1 hy.1
  have hc := corner_bounds (X := x * Ur) (Y := Ur / (y * Ur)) hx.1 hx.2 hinv1 hinv2
  have e : ∀ m n : ℤ, (0 : ℝ) < n → (m : ℝ) * (Ur / n) = ((m * U : ℤ) : ℝ) / n := by
    intro m n _; push_cast; rw [U_cast]; ring
  unfold Mem dv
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

lemma mem_absv {a : Iv} {x : ℝ} (hx : Mem a x) : Mem (absv a) |x| := by
  have hU := Ur_pos
  unfold Mem absv at *
  have habs : |x| * Ur = |x * Ur| := by rw [abs_mul, abs_of_pos hU]
  rw [habs]
  push_cast
  constructor
  · apply max_le (abs_nonneg _) (max_le ?_ ?_)
    · exact hx.1.trans (le_abs_self _)
    · linarith [neg_abs_le (x * Ur), hx.2]
  · rcases le_total 0 (x * Ur) with h | h
    · rw [abs_of_nonneg h]; exact hx.2.trans (le_max_right _ _)
    · rw [abs_of_nonpos h]; exact (neg_le_neg hx.1).trans (le_max_left _ _)

lemma mem_sq {a : Iv} {x : ℝ} (hx : Mem a x) : Mem (sq a) (x ^ 2) := by
  have := mem_mul (mem_absv hx) (mem_absv hx)
  unfold sq sqAbs
  have e : x ^ 2 = |x| * |x| := by rw [abs_mul_abs_self, pow_two]
  rw [e]; exact this

lemma mem_divInt {a : Iv} {x : ℝ} (hx : Mem a x) {k : ℤ} (hk : 0 < k) :
    Mem (divInt a k) (x / k) := by
  have hk' : (0:ℝ) < k := by exact_mod_cast hk
  unfold Mem divInt at *
  rw [div_mul_eq_mul_div]
  constructor
  · exact (ediv_le _ _ hk).trans (div_le_div_of_nonneg_right hx.1 hk'.le)
  · exact (div_le_div_of_nonneg_right hx.2 hk'.le).trans (le_cdiv _ _ hk)

lemma mem_imin {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (imin a b) (min x y) := by
  have hU := Ur_pos
  unfold Mem imin at *
  rw [min_mul_of_nonneg _ _ hU.le]
  push_cast
  exact ⟨min_le_min hx.1 hy.1, min_le_min hx.2 hy.2⟩

lemma mem_imax {a b : Iv} {x y : ℝ} (hx : Mem a x) (hy : Mem b y) : Mem (imax a b) (max x y) := by
  have hU := Ur_pos
  unfold Mem imax at *
  rw [max_mul_of_nonneg _ _ hU.le]
  push_cast
  exact ⟨max_le_max hx.1 hy.1, max_le_max hx.2 hy.2⟩

lemma mem_point (c : ℤ) : Mem (point c) ((c : ℝ) / Ur) := by
  have hU := Ur_pos
  unfold Mem point; field_simp; simp

lemma mem_widen {a : Iv} {x y : ℝ} (hx : Mem a x) (hxy : |y - x| * Ur ≤ 1) : Mem (widen a) y := by
  unfold Mem widen at *
  have hU := Ur_pos
  have h := abs_le.1 (show |y * Ur - x * Ur| ≤ 1 by rw [← sub_mul, abs_mul, abs_of_pos hU]; exact hxy)
  push_cast
  constructor <;> linarith [hx.1, hx.2, h.1, h.2]

lemma mem_lo_le {a : Iv} {x : ℝ} (hx : Mem a x) : (a.lo : ℝ) / Ur ≤ x := by
  rw [div_le_iff₀ Ur_pos]; exact hx.1

lemma mem_le_hi {a : Iv} {x : ℝ} (hx : Mem a x) : x ≤ (a.hi : ℝ) / Ur := by
  rw [le_div_iff₀ Ur_pos]; exact hx.2

/-- Exact constants. -/
lemma mem_const {n : ℤ} {q : ℝ} (h : (n : ℝ) = q * Ur) : Mem ⟨n, n⟩ q := by
  unfold Mem; simp [h]

lemma mem_of_bounds {lo hi : ℤ} {q : ℝ} (h1 : (lo : ℝ) ≤ q * Ur) (h2 : q * Ur ≤ hi) :
    Mem ⟨lo, hi⟩ q := ⟨h1, h2⟩

end
end BDRS.CR43.Checker
