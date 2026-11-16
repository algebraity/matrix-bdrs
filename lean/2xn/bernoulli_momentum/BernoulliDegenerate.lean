import BernoulliMoments

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma cell_eq_iff {k : J → ℝ} {x : ℝ} (hk : ∀ j, 0 < k j) (hx : 0 < x) (i j : J) :
    cell k x i = cell k x j ↔ k i = k j := by
  constructor
  · intro h
    have hi : 0 < 1+k i*x := by nlinarith [mul_pos (hk i) hx]
    have hj : 0 < 1+k j*x := by nlinarith [mul_pos (hk j) hx]
    have he := (div_eq_div_iff (ne_of_gt hi) (ne_of_gt hj)).1 h
    nlinarith
  · intro h
    simp only [cell,h]

lemma variance_pos {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x)
    (hne : ∃ i j, k i ≠ k j) : 0 < variance k c x := by
  have h := BDRS.TwoColumn.variance_pos (a:=cell k x) hc (by
    obtain ⟨i,j,hij⟩ := hne
    exact ⟨i,j,fun he => hij ((cell_eq_iff hk hx i j).1 he)⟩)
  simpa only [BDRS.TwoColumn.mass,hcs,one_mul,variance,probability] using h

lemma variance_zero_iff {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    variance k c x = 0 ↔ ∀ i j, k i = k j := by
  constructor
  · intro h i j
    by_contra hij
    have hp := variance_pos hk hc hcs hx ⟨i,j,hij⟩
    linarith
  · intro h
    let i0 : J := Classical.arbitrary J
    have hh : ∀ j, cell k x j = cell k x i0 := fun j => (cell_eq_iff hk hx j i0).2 (h j i0)
    have hp : probability k c x = cell k x i0 := by
      unfold probability
      simp_rw [hh]
      rw [←Finset.sum_mul,hcs,one_mul]
    unfold variance
    simp_rw [hh]
    rw [←Finset.sum_mul,hcs,one_mul,hp]
    ring

lemma fraction_zero_iff {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    fraction k c x = 0 ↔ ∀ i j, k i = k j := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hd : probability k c x*(1-probability k c x) ≠ 0 :=
    ne_of_gt (mul_pos hp (sub_pos.2 hp1))
  have hz : fraction k c x = 0 ↔ variance k c x = 0 := by
    unfold fraction
    rw [div_eq_zero_iff]
    simp only [hd,or_false]
  exact hz.trans (variance_zero_iff hk hc hcs hx)

lemma scalarMap_constant_ratios {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hx : 0 < x) (hy : 0 < y)
    (hconst : ∀ i j, k i = k j) (i0 : J) : scalarMap k c rho x y = rho/k i0 := by
  have hD : denominator k c x y = k i0*numerator k c x y := by
    unfold denominator numerator
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hconst j i0]
    ring
  unfold scalarMap
  rw [hD]
  field_simp [ne_of_gt (hk i0),ne_of_gt (numerator_pos hk hc hx hy)]

#print axioms variance_zero_iff
#print axioms fraction_zero_iff
#print axioms scalarMap_constant_ratios
end
end BDRS.TwoRow.Bernoulli
