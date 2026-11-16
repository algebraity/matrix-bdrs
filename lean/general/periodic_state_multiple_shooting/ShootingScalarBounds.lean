import QuotientBounds

namespace BDRS.Shooting
open BDRS.RationalRoot
noncomputable section

lemma inverse_bound {D r : ℝ} (hr : 0 ≤ r) (hr2 : r ≤ 1/2)
    (hD : |D-1| ≤ r) : 0 < 1/D ∧ 1/D ≤ 2 := by
  obtain ⟨hl, _⟩ := denominator_bounds hr hr2 hD
  have hp : 0 < D := by linarith
  exact ⟨one_div_pos.mpr hp, (div_le_iff₀ hp).2 (by linarith)⟩

lemma inverse_square_bound {D r : ℝ} (hr : 0 ≤ r) (hr2 : r ≤ 1/2)
    (hD : |D-1| ≤ r) : 0 < 1/D^2 ∧ 1/D^2 ≤ 4 := by
  obtain ⟨hl, _⟩ := denominator_bounds hr hr2 hD
  have hp : 0 < D := by linarith
  exact ⟨one_div_pos.mpr (sq_pos_of_pos hp),
    (div_le_iff₀ (sq_pos_of_pos hp)).2 (by nlinarith)⟩

lemma square_variation {x r : ℝ} (hr : 0 ≤ r) (hr2 : r ≤ 1/100)
    (hx : |x-1| ≤ r) : |x^2-1| ≤ 3*r := by
  obtain ⟨hl, hu⟩ := denominator_bounds hr (by linarith) hx
  have he : x^2-1 = (x-1)*(x+1) := by ring
  rw [he, abs_mul, abs_of_pos (by linarith : 0 < x+1)]
  exact (mul_le_mul_of_nonneg_right hx (by linarith)).trans (by nlinarith)

lemma raw_variation {x y r : ℝ} (hr : 0 ≤ r) (hr2 : r ≤ 1/100)
    (hx : |x-1| ≤ r) (hy : |y-1| ≤ r) : |x^2/y-1| ≤ 12*r := by
  have hh := normalized_quotient_variation (p := 1) (A := x^2) (D := y)
    (r := 3*r) (by norm_num) (by norm_num) (by positivity) (by linarith)
    (by simpa using square_variation hr hr2 hx) (hy.trans (by linarith))
  nlinarith [hh]

lemma squared_ratio_variation {x y r : ℝ} (hr : 0 ≤ r) (hr2 : r ≤ 1/100)
    (hx : |x-1| ≤ r) (hy : |y-1| ≤ r) : |x^2/y^2-1| ≤ 22*r := by
  have hxy := square_variation hr hr2 hx
  have hi := inverse_square_variation hr (by linarith) hy
  obtain ⟨hi0, hi4⟩ := inverse_square_bound hr (by linarith) hy
  have hid : x^2/y^2-1 = (x^2-1)*(1/y^2)+(1/y^2-1) := by ring
  rw [hid]
  calc
    |(x^2-1)*(1/y^2)+(1/y^2-1)| ≤ |(x^2-1)*(1/y^2)|+|1/y^2-1| := abs_add_le _ _
    _ ≤ (3*r)*4+10*r := by
      rw [abs_mul, abs_of_pos hi0]
      exact add_le_add (mul_le_mul hxy hi4 hi0.le (by positivity)) hi
    _ = 22*r := by ring

lemma raw_partial_variation {x y a b r : ℝ}
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (hx : |x-1| ≤ r) (hy : |y-1| ≤ r)
    (ha : 0 ≤ a) (ha1 : a ≤ 1) (hb : 0 ≤ b) (hb1 : b ≤ 1) :
    |(2*(x/y)*a-(x^2/y^2)*b)-(2*a-b)| ≤ 30*r := by
  have hxy : |x/y-1| ≤ 4*r := normalized_quotient_variation (p := 1)
    (by norm_num) (by norm_num) hr (by linarith) (by simpa using hx) hy
  have hsq := squared_ratio_variation hr hr2 hx hy
  have hid : (2*(x/y)*a-(x^2/y^2)*b)-(2*a-b) =
      (2*a)*(x/y-1)-b*(x^2/y^2-1) := by ring
  rw [hid]
  calc
    |(2*a)*(x/y-1)-b*(x^2/y^2-1)| ≤ |(2*a)*(x/y-1)|+|b*(x^2/y^2-1)| := abs_sub _ _
    _ ≤ (2*a)*(4*r)+b*(22*r) := by
      rw [abs_mul, abs_of_nonneg (by positivity : 0 ≤ 2*a), abs_mul, abs_of_nonneg hb]
      exact add_le_add (mul_le_mul_of_nonneg_left hxy (by positivity))
        (mul_le_mul_of_nonneg_left hsq hb)
    _ ≤ 30*r := by nlinarith

lemma inverse_partial_variation {D d d₀ r : ℝ}
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (hD : |D-1| ≤ 12*r)
    (hd₀ : |d₀| ≤ 2) (hd : |d-d₀| ≤ 30*r) :
    |d/D^2-d₀| ≤ 360*r := by
  have hi := inverse_square_variation (r := 12*r) (by positivity) (by linarith) hD
  obtain ⟨hi0, hi4⟩ := inverse_square_bound (r := 12*r) (by positivity) (by linarith) hD
  have hid : d/D^2-d₀ = (d-d₀)*(1/D^2)+d₀*(1/D^2-1) := by ring
  rw [hid]
  calc
    |(d-d₀)*(1/D^2)+d₀*(1/D^2-1)| ≤ |(d-d₀)*(1/D^2)|+|d₀*(1/D^2-1)| := abs_add_le _ _
    _ ≤ (30*r)*4+2*(10*(12*r)) := by
      rw [abs_mul, abs_of_pos hi0, abs_mul]
      exact add_le_add (mul_le_mul hd hi4 hi0.le (by positivity))
        (mul_le_mul hd₀ hi (abs_nonneg _) (by norm_num))
    _ = 360*r := by ring

/-- A deliberately loose bound using only the already checked reciprocal estimates. -/
lemma quotient_partial_variation {a b da db da₀ db₀ r : ℝ}
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (ha : |a-1| ≤ 24*r) (hb : |b-1| ≤ 24*r)
    (hda₀ : |da₀| ≤ 2) (hdb₀ : |db₀| ≤ 2)
    (hda : |da-da₀| ≤ 360*r) (hdb : |db-db₀| ≤ 360*r) :
    |(da/b-a*db/b^2)-(da₀-db₀)| ≤ 4000*r := by
  have hi := inverse_variation (r := 24*r) (by positivity) (by linarith) hb
  have hi2 := inverse_square_variation (r := 24*r) (by positivity) (by linarith) hb
  obtain ⟨hbi0, hbi2⟩ := inverse_bound (r := 24*r) (by positivity) (by linarith) hb
  obtain ⟨hbs0, hbs4⟩ := inverse_square_bound (r := 24*r) (by positivity) (by linarith) hb
  obtain ⟨hal, hau⟩ := denominator_bounds (r := 24*r) (by positivity) (by linarith) ha
  have ha0 : 0 < a := by linarith
  have hk0 : 0 < a/b^2 := div_pos ha0 (by
    have hbp : 0 < b := by linarith [(denominator_bounds (by positivity) (by linarith) hb).1]
    exact sq_pos_of_pos hbp)
  have hk6 : a/b^2 ≤ 6 := by
    have hh := mul_le_mul hau hbs4 hbs0.le (by norm_num : (0:ℝ) ≤ 3/2)
    norm_num at hh
    simpa only [div_eq_mul_inv, one_div, one_mul] using hh
  have hk : |a/b^2-1| ≤ 336*r := by
    have hid : a/b^2-1 = (a-1)*(1/b^2)+(1/b^2-1) := by ring
    rw [hid]
    calc
      |(a-1)*(1/b^2)+(1/b^2-1)| ≤ |(a-1)*(1/b^2)|+|1/b^2-1| := abs_add_le _ _
      _ ≤ (24*r)*4+10*(24*r) := by
        rw [abs_mul, abs_of_pos hbs0]
        exact add_le_add (mul_le_mul ha hbs4 hbs0.le (by positivity)) hi2
      _ = 336*r := by ring
  have hterm1 : |da/b-da₀| ≤ 816*r := by
    have hid : da/b-da₀ = (da-da₀)*(1/b)+da₀*(1/b-1) := by ring
    rw [hid]
    calc
      |(da-da₀)*(1/b)+da₀*(1/b-1)| ≤ |(da-da₀)*(1/b)|+|da₀*(1/b-1)| := abs_add_le _ _
      _ ≤ (360*r)*2+2*(2*(24*r)) := by
        rw [abs_mul, abs_of_pos hbi0, abs_mul]
        exact add_le_add (mul_le_mul hda hbi2 hbi0.le (by positivity))
          (mul_le_mul hda₀ hi (abs_nonneg _) (by norm_num))
      _ = 816*r := by ring
  have hterm2 : |a*db/b^2-db₀| ≤ 2832*r := by
    have hid : a*db/b^2-db₀ = (a/b^2)*(db-db₀)+(a/b^2-1)*db₀ := by ring
    rw [hid]
    calc
      |(a/b^2)*(db-db₀)+(a/b^2-1)*db₀| ≤
          |(a/b^2)*(db-db₀)|+|(a/b^2-1)*db₀| := abs_add_le _ _
      _ ≤ 6*(360*r)+(336*r)*2 := by
        rw [abs_mul, abs_of_pos hk0, abs_mul]
        exact add_le_add (mul_le_mul hk6 hdb (abs_nonneg _) (by norm_num))
          (mul_le_mul hk hdb₀ (abs_nonneg _) (by positivity))
      _ = 2832*r := by ring
  have hid : (da/b-a*db/b^2)-(da₀-db₀) = (da/b-da₀)-(a*db/b^2-db₀) := by ring
  rw [hid]
  exact (abs_sub _ _).trans ((add_le_add hterm1 hterm2).trans (by nlinarith))

#print axioms raw_partial_variation
#print axioms quotient_partial_variation
end
end BDRS.Shooting
