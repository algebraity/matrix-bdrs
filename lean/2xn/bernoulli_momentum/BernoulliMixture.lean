import BernoulliMoments

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def tiltedProbability (p x y : ℝ) : ℝ := p*y/(x*(1-p)+p*y)

lemma tiltedProbability_bounds {p x y : ℝ} (hp : 0 < p) (hp1 : p < 1)
    (hx : 0 < x) (hy : 0 < y) :
    0 < tiltedProbability p x y ∧ tiltedProbability p x y < 1 := by
  have hd : 0 < x*(1-p)+p*y := add_pos (mul_pos hx (sub_pos.2 hp1)) (mul_pos hp hy)
  exact ⟨div_pos (mul_pos hp hy) hd,(div_lt_one hd).2 (by nlinarith [mul_pos hx (sub_pos.2 hp1)])⟩

lemma mixture_correction {p V x y : ℝ} (hp : 0 < p) (hp1 : p < 1)
    (hx : 0 < x) (hy : 0 < y) :
    (1-V/(p*(1-p)))*p+(V/(p*(1-p)))*tiltedProbability p x y =
      p+V*(y-x)/(x*(1-p)+p*y) := by
  have hd : 0 < x*(1-p)+p*y := add_pos (mul_pos hx (sub_pos.2 hp1)) (mul_pos hp hy)
  unfold tiltedProbability
  field_simp [ne_of_gt hp,ne_of_gt (sub_pos.2 hp1),ne_of_gt hd]
  ring

lemma output_probability_bounds {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    0 < rho*x/(scalarMap k c rho x y+rho*x) ∧
      rho*x/(scalarMap k c rho x y+rho*x) < 1 := by
  have hz := scalarMap_pos hk hc hrho hx hy
  have hd : 0 < scalarMap k c rho x y+rho*x := add_pos hz (mul_pos hrho hx)
  exact ⟨div_pos (mul_pos hrho hx) hd,(div_lt_one hd).2 (by linarith)⟩

/-- Exact finite-moment correction, with no division by the variance or state difference. -/
theorem output_probability_correction {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    rho*x/(scalarMap k c rho x y+rho*x) = probability k c x+
      variance k c x*(y-x)/(x*(1-probability k c x)+probability k c x*y) := by
  let A := moment0 k c x
  let B := moment1 k c x
  let C := moment2 k c x
  let P := probability k c x
  let V := variance k c x
  let H := A+(x+y)*B+x*y*C
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hH : 0 < H := by dsimp [H,A,B,C]; positivity
  have hBC : 0 < B+y*C := by dsimp [B,C]; positivity
  have hunit : A+2*x*B+x^2*C=1 := moments_unit_mass hk hcs hx
  have hAm : A=1-2*x*B-x^2*C := by linarith
  have hPm : P=x*(B+x*C) := probability_moments hk hx
  have hV : V=x^2*C-P^2 := by dsimp [V,variance,C,P]; rw [second_moment]
  have hd : x*(1-P)+P*y=x*H := by
    dsimp [H]
    rw [hAm,hPm]
    ring
  have hden : scalarMap k c rho x y+rho*x = rho*H/(B+y*C) := by
    rw [scalarMap_fraction]
    change rho*(A+y*B)/(B+y*C)+rho*x = rho*H/(B+y*C)
    field_simp [ne_of_gt hBC]
    dsimp [H]
    ring
  have hfirst : rho*x/(scalarMap k c rho x y+rho*x) = x*(B+y*C)/H := by
    rw [hden]
    field_simp [ne_of_gt hrho,ne_of_gt hH,ne_of_gt hBC]
  change rho*x/(scalarMap k c rho x y+rho*x) = P+V*(y-x)/(x*(1-P)+P*y)
  rw [hfirst,hd,hV]
  field_simp [ne_of_gt hx,ne_of_gt hH]
  dsimp [H]
  rw [hAm,hPm]
  ring

/-- The accepted Bernoulli probability-mixture identity for the EXACT two-row map. -/
theorem probability_mixture {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    rho*x/(scalarMap k c rho x y+rho*x) =
      (1-fraction k c x)*probability k c x+
        fraction k c x*tiltedProbability (probability k c x) x y := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  rw [output_probability_correction hk hc hcs hrho hx hy]
  exact (mixture_correction hp hp1 hx hy).symm

def rowProbability (rho : ℝ) : ℝ := rho/(1+rho)

/-- Exact rational momentum balance, without a claimed energy inequality. -/
theorem rational_momentum {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hrho : 0 < rho) (hx : 0 < x) (hy : 0 < y) :
    rowProbability rho*(scalarMap k c rho x y-x)/(scalarMap k c rho x y+rho*x)+
      (probability k c x-rowProbability rho) =
    fraction k c x*probability k c x*(1-probability k c x)*(x-y)/
      (x*(1-probability k c x)+probability k c x*y) := by
  have hz := scalarMap_pos hk hc hrho hx hy
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hd : 0 < scalarMap k c rho x y+rho*x := add_pos hz (mul_pos hrho hx)
  have ha : rowProbability rho*(scalarMap k c rho x y-x)/(scalarMap k c rho x y+rho*x) =
      rowProbability rho-rho*x/(scalarMap k c rho x y+rho*x) := by
    unfold rowProbability
    field_simp [ne_of_gt (by linarith : 0 < 1+rho),ne_of_gt hd]
    ring
  have hcoef : fraction k c x*probability k c x*(1-probability k c x) = variance k c x := by
    unfold fraction
    field_simp [ne_of_gt hp,ne_of_gt (sub_pos.2 hp1)]
  rw [ha,output_probability_correction hk hc hcs hrho hx hy,hcoef]
  ring

#print axioms probability_mixture
#print axioms rational_momentum
end
end BDRS.TwoRow.Bernoulli
