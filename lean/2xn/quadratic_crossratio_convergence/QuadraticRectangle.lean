import Mathlib.Tactic

namespace BDRS.TwoRow.Quadratic
noncomputable section
set_option maxHeartbeats 0

def energy (x y : ℝ) : ℝ := 5*x^2-2*x*y+2*y^2

lemma energy_lower (x y : ℝ) : x^2+y^2≤energy x y := by
  unfold energy
  nlinarith [sq_nonneg (y-x),sq_nonneg x]

lemma energy_upper (x y : ℝ) : energy x y≤6*(x^2+y^2) := by
  unfold energy
  nlinarith [sq_nonneg (x+y),sq_nonneg y]

lemma energy_nonneg (x y : ℝ) : 0≤energy x y :=
  (add_nonneg (sq_nonneg x) (sq_nonneg y)).trans (energy_lower x y)

lemma quadratic_nonneg_of_minor {a b d : ℝ} (ha : 0<a) (hdet : 0≤a*d-b^2)
    (x y : ℝ) : 0≤a*x^2+2*b*x*y+d*y^2 := by
  have hh : 0≤(a*x+b*y)^2+(a*d-b^2)*y^2 :=
    add_nonneg (sq_nonneg _) (mul_nonneg hdet (sq_nonneg y))
  have hid : (a*x+b*y)^2+(a*d-b^2)*y^2=a*(a*x^2+2*b*x*y+d*y^2) := by ring
  rw [hid] at hh
  exact nonneg_of_mul_nonneg_right hh ha

lemma corner00 (x y : ℝ) : 0≤(99/100:ℝ)*energy x y-energy 0 x := by
  have hh := quadratic_nonneg_of_minor (a:=(59/20:ℝ)) (b:=(-99/100:ℝ))
    (d:=(99/50:ℝ)) (by norm_num) (by norm_num) x y
  convert hh using 1 <;> unfold energy <;> ring

lemma corner10 (x y : ℝ) :
    0≤(99/100:ℝ)*energy x y-energy ((23/25:ℝ)*x) x := by
  have hh := quadratic_nonneg_of_minor (a:=(279/500:ℝ)) (b:=(-99/100:ℝ))
    (d:=(99/50:ℝ)) (by norm_num) (by norm_num) x y
  convert hh using 1 <;> unfold energy <;> ring

lemma corner01 (x y : ℝ) :
    0≤(99/100:ℝ)*energy x y-energy (-(23/50:ℝ)*y) x := by
  have hh := quadratic_nonneg_of_minor (a:=(59/20:ℝ)) (b:=(-29/20:ℝ))
    (d:=(461/500:ℝ)) (by norm_num) (by norm_num) x y
  convert hh using 1 <;> unfold energy <;> ring

lemma corner11 (x y : ℝ) :
    0≤(99/100:ℝ)*energy x y-energy ((23/25:ℝ)*x-(23/50:ℝ)*y) x := by
  have hh := quadratic_nonneg_of_minor (a:=(279/500:ℝ)) (b:=(333/500:ℝ))
    (d:=(461/500:ℝ)) (by norm_num) (by norm_num) x y
  convert hh using 1 <;> unfold energy <;> ring

/-- One fixed positive quadratic form contracts the entire independent rectangle. -/
theorem rectangle_energy_contraction {a b : ℝ}
    (ha0 : 0≤a) (ha1 : a≤(23/25:ℝ)) (hb0 : 0≤b) (hb1 : b≤(23/50:ℝ))
    (x y : ℝ) : energy (a*x-b*y) x≤(99/100:ℝ)*energy x y := by
  let p : ℝ := a/(23/25:ℝ)
  let q : ℝ := b/(23/50:ℝ)
  have hp0 : 0≤p := div_nonneg ha0 (by norm_num)
  have hp1 : p≤1 := (div_le_one₀ (by norm_num : (0:ℝ)<23/25)).2 ha1
  have hq0 : 0≤q := div_nonneg hb0 (by norm_num)
  have hq1 : q≤1 := (div_le_one₀ (by norm_num : (0:ℝ)<23/50)).2 hb1
  have hid : (99/100:ℝ)*energy x y-energy (a*x-b*y) x=
      (1-p)*(1-q)*((99/100:ℝ)*energy x y-energy 0 x)+
      p*(1-q)*((99/100:ℝ)*energy x y-energy ((23/25:ℝ)*x) x)+
      (1-p)*q*((99/100:ℝ)*energy x y-energy (-(23/50:ℝ)*y) x)+
      p*q*((99/100:ℝ)*energy x y-energy ((23/25:ℝ)*x-(23/50:ℝ)*y) x)+
      5*a*((23/25:ℝ)-a)*x^2+5*b*((23/50:ℝ)-b)*y^2 := by
    dsimp only [p,q,energy]
    ring
  have h00 := mul_nonneg (mul_nonneg (sub_nonneg.2 hp1) (sub_nonneg.2 hq1)) (corner00 x y)
  have h10 := mul_nonneg (mul_nonneg hp0 (sub_nonneg.2 hq1)) (corner10 x y)
  have h01 := mul_nonneg (mul_nonneg (sub_nonneg.2 hp1) hq0) (corner01 x y)
  have h11 := mul_nonneg (mul_nonneg hp0 hq0) (corner11 x y)
  have hd0 : 0≤5*a*((23/25:ℝ)-a)*x^2 := by positivity
  have hd1 : 0≤5*b*((23/50:ℝ)-b)*y^2 := by positivity
  linarith

#print axioms rectangle_energy_contraction
end
end BDRS.TwoRow.Quadratic
