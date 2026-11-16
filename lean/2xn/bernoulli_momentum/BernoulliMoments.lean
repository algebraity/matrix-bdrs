import TwoRowProperties

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def cell (k : J → ℝ) (x : ℝ) (j : J) : ℝ := k j*x/(1+k j*x)
def probability (k c : J → ℝ) (x : ℝ) : ℝ := ∑ j, c j*cell k x j
def variance (k c : J → ℝ) (x : ℝ) : ℝ :=
  (∑ j, c j*(cell k x j)^2)-(probability k c x)^2
def fraction (k c : J → ℝ) (x : ℝ) : ℝ :=
  variance k c x/(probability k c x*(1-probability k c x))

lemma cell_bounds {k : J → ℝ} {x : ℝ} (hk : ∀ j, 0 < k j) (hx : 0 < x) (j : J) :
    0 < cell k x j ∧ cell k x j < 1 := by
  have hpos := mul_pos (hk j) hx
  have hd : 0 < 1+k j*x := by linarith
  exact ⟨div_pos hpos hd,(div_lt_one hd).2 (by linarith)⟩

lemma probability_bounds {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    0 < probability k c x ∧ probability k c x < 1 := by
  have hp : 0 < probability k c x := Finset.sum_pos
    (fun j _ => mul_pos (hc j) (cell_bounds hk hx j).1) Finset.univ_nonempty
  have hrem : 0 < ∑ j, c j*(1-cell k x j) := Finset.sum_pos
    (fun j _ => mul_pos (hc j) (sub_pos.2 (cell_bounds hk hx j).2)) Finset.univ_nonempty
  have heq : (∑ j, c j*(1-cell k x j)) = 1-probability k c x := by
    simp only [mul_sub,mul_one,Finset.sum_sub_distrib,hcs,probability]
  exact ⟨hp,by rw [heq] at hrem; linarith⟩

lemma probability_moments {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hx : 0 < x) :
    probability k c x = x*(moment1 k c x+x*moment2 k c x) := by
  unfold probability moment1 moment2
  rw [mul_add]
  simp only [Finset.mul_sum]
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [cell]
  field_simp [ne_of_gt (by nlinarith [mul_pos (hk j) hx] : 0 < 1+k j*x)]

lemma second_moment {k c : J → ℝ} {x : ℝ} :
    (∑ j, c j*(cell k x j)^2) = x^2*moment2 k c x := by
  unfold moment2
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [cell]
  simp only [div_pow,mul_pow]
  ring

lemma moments_unit_mass {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    moment0 k c x+2*x*moment1 k c x+x^2*moment2 k c x = 1 := by
  rw [←hcs]
  unfold moment0 moment1 moment2
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  field_simp [ne_of_gt (by nlinarith [mul_pos (hk j) hx] : 0 < 1+k j*x)]
  ring

lemma variance_nonneg {k c : J → ℝ} {x : ℝ}
    (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) : 0 ≤ variance k c x := by
  have h := BDRS.TwoColumn.variance_nonneg (a:=cell k x) hc
  simpa only [BDRS.TwoColumn.mass,hcs,one_mul,variance,probability] using h

lemma variance_remainder {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hx : 0 < x) :
    probability k c x*(1-probability k c x)-variance k c x = x*moment1 k c x := by
  dsimp [variance]
  rw [second_moment,probability_moments hk hx]
  ring

lemma fraction_bounds {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    0 ≤ fraction k c x ∧ fraction k c x < 1 := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hd : 0 < probability k c x*(1-probability k c x) := mul_pos hp (sub_pos.2 hp1)
  have hrem := variance_remainder hk hx (c:=c)
  have hB := (moments_pos hk hc hx).2.1
  exact ⟨div_nonneg (variance_nonneg hc hcs) hd.le,
    (div_lt_one hd).2 (by nlinarith [mul_pos hx hB])⟩

#print axioms probability_bounds
#print axioms fraction_bounds
end
end BDRS.TwoRow.Bernoulli
