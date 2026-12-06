import A34RegionSound

/-! # Quadratic path bounds and the guard region along a plateau skip -/

namespace BDRS.A34
noncomputable section
open Iv
attribute [local irreducible] U

lemma lowQ_le (c0 c1 c2 N : ℤ) (t : ℝ) (ht0 : 0 ≤ t) (htN : t ≤ N) :
    (lowQ c0 c1 c2 N : ℝ) ≤ c0 + c1 * t + c2 * t ^ 2 := by
  unfold lowQ
  have hN0 : (0 : ℝ) ≤ N := ht0.trans htN
  have hb : ((min c0 (c0 + N * c1 + N * N * c2) : ℤ) : ℝ) ≤ c0 + c1 * t + c2 * t ^ 2 ∨
      (0 < c2 ∧ c1 < 0 ∧ -c1 ≤ 2 * c2 * N) := by
    by_cases hc : 0 < c2 ∧ c1 < 0 ∧ -c1 ≤ 2 * c2 * N
    · exact Or.inr hc
    · left
      push_cast
      rcases le_or_gt c2 0 with h2 | h2
      · -- concave: above the chord
        have h2' : (c2 : ℝ) ≤ 0 := by exact_mod_cast h2
        have : (c0 : ℝ) + c1 * t + c2 * t ^ 2 ≥
            (1 - t / N) * c0 + (t / N) * (c0 + N * c1 + N * N * c2) := by
          rcases eq_or_lt_of_le hN0 with hN | hN
          · have : t = 0 := by linarith
            subst this; simp
          · rw [ge_iff_le, ← sub_nonneg]
            have e : (c0 : ℝ) + c1 * t + c2 * t ^ 2 - ((1 - t / N) * c0 + t / N * (c0 + N * c1 + N * N * c2))
                = -(c2 : ℝ) * t * (N - t) := by field_simp; ring
            rw [e]; have := mul_nonneg (mul_nonneg (neg_nonneg.2 h2') ht0) (sub_nonneg.2 htN); linarith
        rcases eq_or_lt_of_le hN0 with hN | hN
        · have : t = 0 := by linarith
          subst this; simp
        · have hw : 0 ≤ t / N := div_nonneg ht0 hN.le
          have hw1 : t / N ≤ 1 := (div_le_one hN).2 htN
          have := min_le_left (c0 : ℝ) (c0 + N * c1 + N * N * c2)
          have := min_le_right (c0 : ℝ) (c0 + N * c1 + N * N * c2)
          nlinarith
      · have h2' : (0 : ℝ) < c2 := by exact_mod_cast h2
        rcases le_or_gt 0 c1 with h1 | h1
        · have h1' : (0 : ℝ) ≤ c1 := by exact_mod_cast h1
          have := min_le_left (c0 : ℝ) (c0 + N * c1 + N * N * c2)
          nlinarith [mul_nonneg h1' ht0, mul_nonneg h2'.le (sq_nonneg t)]
        · -- decreasing on [0, N] since the vertex is beyond N
          have hv : ¬(-c1 ≤ 2 * c2 * N) := fun h => hc ⟨h2, h1, h⟩
          push_neg at hv
          have hv' : (2 : ℝ) * c2 * N < -c1 := by exact_mod_cast hv
          have := min_le_right (c0 : ℝ) (c0 + N * c1 + N * N * c2)
          nlinarith [mul_nonneg (sub_nonneg.2 htN) h2'.le, mul_nonneg (sub_nonneg.2 htN) ht0]
  split_ifs with hc
  · push_cast
    rcases hb with hb | ⟨h2, -, -⟩
    · push_cast at hb; exact (min_le_left _ _).trans hb
    · have h2' : (0 : ℝ) < c2 := by exact_mod_cast h2
      have hq : (c0 : ℝ) - ((cdiv (c1 * c1) (4 * c2) : ℤ) : ℝ) ≤ c0 + c1 * t + c2 * t ^ 2 := by
        have h4 : (0 : ℤ) < 4 * c2 := by omega
        have hcd := le_cdiv (c1 * c1) (4 * c2) h4
        push_cast at hcd
        have : (c1 : ℝ) * c1 / (4 * c2) ≥ -(c1 * t + c2 * t ^ 2) := by
          rw [ge_iff_le, le_div_iff₀ (by positivity)]
          nlinarith [sq_nonneg (2 * c2 * t + c1)]
        linarith
      exact (min_le_right _ _).trans hq
  · rcases hb with hb | h
    · exact hb
    · exact absurd h hc

lemma mem_scaleN {a : Iv} {x : ℝ} (hx : Mem a x) {N : ℤ} (hN : 0 ≤ N) : Mem (scaleN a N) (N * x) := by
  have hN' : (0 : ℝ) ≤ N := by exact_mod_cast hN
  unfold Mem scaleN; push_cast
  constructor <;> nlinarith [hx.1, hx.2]

lemma mem_pad {a : Iv} {x y : ℝ} (hx : Mem a x) {e : ℤ} (hxy : |y - x| * Ur ≤ e) : Mem (pad a e) y := by
  have hU := Ur_pos
  have h := abs_le.1 (show |y * Ur - x * Ur| ≤ (e : ℝ) by rw [← sub_mul, abs_mul, abs_of_pos hU]; exact hxy)
  unfold Mem pad; push_cast
  constructor <;> linarith [hx.1, hx.2, h.1, h.2]

lemma pathLow_le {g dv da : Iv} {g0 dv0 da0 : ℝ} (hg : Mem g g0) (hdv : Mem dv dv0) (hda : Mem da da0)
    (N : ℤ) (n : ℕ) (hn : (n : ℤ) ≤ N) :
    (pathLow g dv da N : ℝ) ≤ (g0 + n * dv0 + (n * (n + 1) / 2 : ℝ) * da0) * Ur := by
  unfold pathLow
  have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  have hnN : (n : ℝ) ≤ N := by exact_mod_cast hn
  refine (lowQ_le _ _ _ N n hn0 hnN).trans ?_
  have hc1 : (((2 * dv.lo + da.lo) / 2 : ℤ) : ℝ) ≤ dv0 * Ur + da0 * Ur / 2 := by
    have := ediv_le (2 * dv.lo + da.lo) 2 (by norm_num)
    push_cast at this; linarith [hdv.1, hda.1]
  have hc2 : ((da.lo / 2 : ℤ) : ℝ) ≤ da0 * Ur / 2 := by
    have := ediv_le da.lo 2 (by norm_num)
    push_cast at this; linarith [hda.1]
  have e : (g0 + n * dv0 + (n * (n + 1) / 2 : ℝ) * da0) * Ur =
      g0 * Ur + (dv0 * Ur + da0 * Ur / 2) * n + (da0 * Ur / 2) * n ^ 2 := by ring
  rw [e]
  have h1 := mul_le_mul_of_nonneg_right hc1 hn0
  have h2 := mul_le_mul_of_nonneg_right hc2 (sq_nonneg (n : ℝ))
  linarith [hg.1]

/-- Real plateau acceleration (normalized against row 2). -/
def aPR (m l : Fin 3) : ℝ := if l = 2 then 0 else AccPlat m l - AccPlat m 2

lemma mem_aPlat (m : Fin 3) (hok : platOk m = true) (k : Fin 3) : Mem (acoord m k) (aPR m k) := by
  simp only [platOk, Bool.and_eq_true] at hok
  have h : ∀ i, neglogOk (platArg m i) = true := by
    intro i; fin_cases i
    · exact hok.1.1
    · exact hok.1.2
    · exact hok.2
  have hm : ∀ i, Mem (neglogIv (platArg m i)) (AccPlat m i) := fun i =>
    mem_neglogIv (mem_platArg m i) (h i)
  fin_cases k
  · exact mem_sub (hm 0) (hm 2)
  · exact mem_sub (hm 1) (hm 2)
  · simp [acoord, aPR]; exact mem_zero

/-- Predicted positions and velocities after `n` plateau steps. -/
def pyF (m : Fin 3) (σ0 : E4) (n : ℕ) (l : Fin 3) : ℝ :=
  xOf σ0 l + n * vOf σ0 l + (n * (n + 1) / 2 : ℝ) * aPR m l
def pvF (m : Fin 3) (σ0 : E4) (n : ℕ) (l : Fin 3) : ℝ := vOf σ0 l + n * aPR m l

lemma mem_ycoord {e : Enc} {σ0 : E4} (h0 : Mem e.y0.v (σ0 0)) (h1 : Mem e.y1.v (σ0 1)) (l : Fin 3) :
    Mem (ycoord e l) (xOf σ0 l) := by
  fin_cases l
  · exact h0
  · exact h1
  · exact mem_zero
lemma mem_vcoord {e : Enc} {σ0 : E4} (h0 : Mem e.v0.v (σ0 2)) (h1 : Mem e.v1.v (σ0 3)) (l : Fin 3) :
    Mem (vcoord e l) (vOf σ0 l) := by
  fin_cases l
  · exact h0
  · exact h1
  · exact mem_zero

lemma lin_interp_abs (w0 dd : ℝ) (n N : ℕ) (hn : n ≤ N) :
    |w0 + n * dd| ≤ max |w0| |w0 + N * dd| := by
  rcases Nat.eq_zero_or_pos N with hN | hN
  · subst hN; have : n = 0 := by omega
    subst this; simp
  · have hNr : (0 : ℝ) < N := by exact_mod_cast hN
    have hnr : (n : ℝ) ≤ N := by exact_mod_cast hn
    have t0 : 0 ≤ (n : ℝ) / N := by positivity
    have t1 : (n : ℝ) / N ≤ 1 := (div_le_one hNr).2 hnr
    have ec : w0 + n * dd = (1 - n / N) * w0 + (n / N) * (w0 + (N : ℝ) * dd) := by field_simp; ring
    rw [ec]
    refine (abs_add_le _ _).trans ?_
    rw [abs_mul, abs_mul, abs_of_nonneg (by linarith : (0 : ℝ) ≤ 1 - n / N), abs_of_nonneg t0]
    have := le_max_left |w0| |w0 + N * dd|
    have := le_max_right |w0| |w0 + N * dd|
    nlinarith

lemma guard_one (m l : Fin 3) {e : Enc} {N : ℕ} {ex ev : ℤ} (hg : guardOk m l e N ex ev = true)
    (hok : platOk m = true) {σ0 : E4}
    (hy0 : Mem e.y0.v (σ0 0)) (hy1 : Mem e.y1.v (σ0 1)) (hv0 : Mem e.v0.v (σ0 2))
    (hv1 : Mem e.v1.v (σ0 3)) (n : ℕ) (hn : n ≤ N) (σ : E4)
    (hx : ∀ j, |xOf σ j - pyF m σ0 n j| * Ur ≤ ex) (hv : ∀ j, |vOf σ j - pvF m σ0 n j| * Ur ≤ ev) :
    (-(SPRc : ℝ) ≤ xOf σ l - xOf σ m ∧ xOf σ l - xOf σ m ≤ -(GAPc : ℝ)) ∧
      (-(Wc : ℝ) ≤ vOf σ l - vOf σ m ∧ vOf σ l - vOf σ m ≤ (Wc : ℝ)) := by
  have hU := Ur_pos
  have hUr : ((U : ℤ) : ℝ) = Ur := rfl
  simp only [guardOk, Bool.and_eq_true, decide_eq_true_eq] at hg
  obtain ⟨⟨⟨hlow, hhigh⟩, hw0⟩, hwN⟩ := hg
  have hy := mem_ycoord hy0 hy1
  have hvv := mem_vcoord hv0 hv1
  have ha := mem_aPlat m hok
  have hnN : ((n : ℕ) : ℤ) ≤ (N : ℤ) := by exact_mod_cast hn
  have pl := pathLow_le (mem_sub (hy m) (hy l)) (mem_sub (hvv m) (hvv l)) (mem_sub (ha m) (ha l)) N n hnN
  have pu := pathLow_le (mem_neg (mem_sub (hy m) (hy l))) (mem_neg (mem_sub (hvv m) (hvv l)))
    (mem_neg (mem_sub (ha m) (ha l))) N n hnN
  set gP := pyF m σ0 n m - pyF m σ0 n l with hgP
  have epred : gP = (xOf σ0 m - xOf σ0 l) + n * (vOf σ0 m - vOf σ0 l) +
      (n * (n + 1) / 2 : ℝ) * (aPR m m - aPR m l) := by rw [hgP]; unfold pyF; ring
  have pl' : (pathLow (Iv.sub (ycoord e m) (ycoord e l)) (Iv.sub (vcoord e m) (vcoord e l))
      (Iv.sub (acoord m m) (acoord m l)) N : ℝ) ≤ gP * Ur := by rw [epred]; exact pl
  have pu' : (pathLow (Iv.neg (Iv.sub (ycoord e m) (ycoord e l))) (Iv.neg (Iv.sub (vcoord e m) (vcoord e l)))
      (Iv.neg (Iv.sub (acoord m m) (acoord m l))) N : ℝ) ≤ -gP * Ur :=
    pu.trans (le_of_eq (by rw [epred]; ring))
  have hlow' : (GAPc : ℝ) * Ur + 2 * ex ≤ (pathLow (Iv.sub (ycoord e m) (ycoord e l))
      (Iv.sub (vcoord e m) (vcoord e l)) (Iv.sub (acoord m m) (acoord m l)) N : ℝ) := by
    rw [← hUr]; exact_mod_cast hlow
  have hhigh' : -(pathLow (Iv.neg (Iv.sub (ycoord e m) (ycoord e l))) (Iv.neg (Iv.sub (vcoord e m) (vcoord e l)))
      (Iv.neg (Iv.sub (acoord m m) (acoord m l))) N : ℝ) + 2 * ex ≤ (SPRc : ℝ) * Ur := by
    rw [← hUr]; exact_mod_cast hhigh
  have em : |xOf σ m - pyF m σ0 n m| * Ur = |(xOf σ m - pyF m σ0 n m) * Ur| := by
    rw [abs_mul, abs_of_pos hU]
  have elx : |xOf σ l - pyF m σ0 n l| * Ur = |(xOf σ l - pyF m σ0 n l) * Ur| := by
    rw [abs_mul, abs_of_pos hU]
  have am := abs_le.1 (em ▸ hx m)
  have al := abs_le.1 (elx ▸ hx l)
  have gap_lo : (GAPc : ℝ) * Ur ≤ (xOf σ m - xOf σ l) * Ur := by
    have : (xOf σ m - xOf σ l) * Ur = gP * Ur + (xOf σ m - pyF m σ0 n m) * Ur -
        (xOf σ l - pyF m σ0 n l) * Ur := by rw [hgP]; ring
    rw [this]; linarith [am.1, al.2]
  have gap_hi : (xOf σ m - xOf σ l) * Ur ≤ (SPRc : ℝ) * Ur := by
    have : (xOf σ m - xOf σ l) * Ur = gP * Ur + (xOf σ m - pyF m σ0 n m) * Ur -
        (xOf σ l - pyF m σ0 n l) * Ur := by rw [hgP]; ring
    rw [this]; linarith [am.2, al.1]
  -- velocities
  set wP := pvF m σ0 n l - pvF m σ0 n m with hwP
  have ewn : wP = (vOf σ0 l - vOf σ0 m) + n * (-(aPR m m - aPR m l)) := by rw [hwP]; unfold pvF; ring
  have hm0 := mem_abs_le (mem_sub (hvv l) (hvv m))
  have hmN := mem_abs_le (mem_add (mem_sub (hvv l) (hvv m))
    (mem_scaleN (mem_neg (mem_sub (ha m) (ha l))) (Nat.cast_nonneg N : (0 : ℤ) ≤ N)))
  have hwabs : |wP| * Ur + 2 * ev ≤ (Wc : ℝ) * Ur := by
    rw [ewn]
    have hli := mul_le_mul_of_nonneg_right
      (lin_interp_abs (vOf σ0 l - vOf σ0 m) (-(aPR m m - aPR m l)) n N hn) hU.le
    have b0 : (magn (Iv.sub (vcoord e l) (vcoord e m)) : ℝ) + 2 * ev ≤ (Wc : ℝ) * Ur := by
      rw [← hUr]; exact_mod_cast hw0
    have bN : (magn (Iv.add (Iv.sub (vcoord e l) (vcoord e m))
        (scaleN (Iv.neg (Iv.sub (acoord m m) (acoord m l))) N)) : ℝ) + 2 * ev ≤ (Wc : ℝ) * Ur := by
      rw [← hUr]; exact_mod_cast hwN
    rcases le_total |vOf σ0 l - vOf σ0 m| |vOf σ0 l - vOf σ0 m + N * (-(aPR m m - aPR m l))| with h | h
    · rw [max_eq_right h] at hli
      have : |vOf σ0 l - vOf σ0 m + (N : ℝ) * (-(aPR m m - aPR m l))| * Ur ≤
          (magn (Iv.add (Iv.sub (vcoord e l) (vcoord e m))
            (scaleN (Iv.neg (Iv.sub (acoord m m) (acoord m l))) N)) : ℝ) := by
        convert hmN using 3
      linarith
    · rw [max_eq_left h] at hli; linarith
  have vm := abs_le.1 ((show |vOf σ m - pvF m σ0 n m| * Ur = |(vOf σ m - pvF m σ0 n m) * Ur| by
    rw [abs_mul, abs_of_pos hU]) ▸ hv m)
  have vl := abs_le.1 ((show |vOf σ l - pvF m σ0 n l| * Ur = |(vOf σ l - pvF m σ0 n l) * Ur| by
    rw [abs_mul, abs_of_pos hU]) ▸ hv l)
  have wsplit : (vOf σ l - vOf σ m) * Ur = wP * Ur + (vOf σ l - pvF m σ0 n l) * Ur -
      (vOf σ m - pvF m σ0 n m) * Ur := by rw [hwP]; ring
  have wb := abs_le.1 (show |wP * Ur| ≤ |wP| * Ur by rw [abs_mul, abs_of_pos hU])
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · have := le_of_mul_le_mul_right gap_hi hU; linarith
  · have := le_of_mul_le_mul_right gap_lo hU; linarith
  · have : -(Wc : ℝ) * Ur ≤ (vOf σ l - vOf σ m) * Ur := by rw [wsplit]; linarith [wb.1, vl.1, vm.2]
    have := le_of_mul_le_mul_right this hU; linarith
  · have : (vOf σ l - vOf σ m) * Ur ≤ (Wc : ℝ) * Ur := by rw [wsplit]; linarith [wb.2, vl.2, vm.1]
    exact le_of_mul_le_mul_right this hU

end
end BDRS.A34
