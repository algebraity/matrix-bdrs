import LogisticTilt
import CurrentMonotonicity

namespace BDRS.TwoRow.Quadratic
open BDRS.TwoRow BDRS.TwoRow.Reciprocal
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def weight (k c : J → ℝ) (x y : ℝ) (j : J) : ℝ :=
  c j*(1+k j*y)/(1+k j*x)^2

def meanGap (k c : J → ℝ) (x y z : ℝ) : ℝ :=
  (∑ j,weight k c x y j*k j*logistic (k j) z)/denominator k c x y-
    (∑ j,weight k c x y j*logistic (k j) z)/numerator k c x y

lemma weight_pos {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) (j : J) :
    0<weight k c x y j := by
  unfold weight
  have hkj := hk j
  have hcj := hc j
  positivity

lemma weight_sums (k c : J → ℝ) (x y : ℝ) :
    (∑ j,weight k c x y j)=numerator k c x y ∧
      (∑ j,weight k c x y j*k j)=denominator k c x y := by
  constructor
  · rfl
  · apply Finset.sum_congr rfl
    intro j _
    unfold weight
    ring

theorem meanGap_upper {k c : J → ℝ} {x y z : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (hspread : ∀ i j,k i≤(26/5:ℝ)^2*k j) :
    meanGap k c x y z≤(21/31:ℝ)^2 := by
  have hh := tilted_logistic_upper hk (weight_pos hk hc hx hy) hz hspread
  obtain ⟨hN,hD⟩ := weight_sums k c x y
  rw [hN,hD] at hh
  exact hh

lemma weighted_current {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) :
    (∑ j,weight k c x y j*k j*logistic (k j) x)=x*currentMoment k c y x 2 ∧
      (∑ j,weight k c x y j*logistic (k j) x)=x*currentMoment k c y x 1 := by
  constructor
  · unfold currentMoment
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hd : 1+k j*x≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    unfold weight logistic currentWeight
    field_simp [hd]
    <;> ring
  · unfold currentMoment
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hd : 1+k j*x≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    unfold weight logistic currentWeight
    field_simp [hd]
    <;> ring

lemma current_gap_identity {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    meanGap k c x y x=
      x*(currentMoment k c y x 0*currentMoment k c y x 2-
        (currentMoment k c y x 1)^2)/(numerator k c x y*denominator k c x y) := by
  obtain ⟨hN,hD⟩ := current_moment_relations (c:=c) (y:=y) hk hx
  obtain ⟨h1,h2⟩ := weighted_current (c:=c) (y:=y) hk hx
  have hNp := numerator_pos hk hc hx hy
  have hDp := denominator_pos hk hc hx hy
  unfold meanGap
  rw [h1,h2]
  field_simp [ne_of_gt hNp,ne_of_gt hDp]
  rw [hN,hD]
  ring

lemma lag_moment_relations (k c : J → ℝ) (x y : ℝ) :
    numerator k c x y=moment0 k c x+y*moment1 k c x ∧
      denominator k c x y=moment1 k c x+y*moment2 k c x := by
  constructor
  · unfold numerator moment0 moment1
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  · unfold denominator moment1 moment2
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring

lemma weighted_lag {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hx : 0<x) (hy : 0<y) :
    (∑ j,weight k c x y j*k j*logistic (k j) y)=y*moment2 k c x ∧
      (∑ j,weight k c x y j*logistic (k j) y)=y*moment1 k c x := by
  constructor
  · unfold moment2
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hd : 1+k j*x≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    have he : 1+k j*y≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hy])
    unfold weight logistic
    field_simp [hd,he]
    <;> ring
  · unfold moment1
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hd : 1+k j*x≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    have he : 1+k j*y≠0 := ne_of_gt (by nlinarith [mul_pos (hk j) hy])
    unfold weight logistic
    field_simp [hd,he]
    <;> ring

lemma lag_gap_identity {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    meanGap k c x y y=
      y*(moment0 k c x*moment2 k c x-(moment1 k c x)^2)/
        (numerator k c x y*denominator k c x y) := by
  obtain ⟨hN,hD⟩ := lag_moment_relations k c x y
  obtain ⟨h1,h2⟩ := weighted_lag (c:=c) hk hx hy
  have hNp := numerator_pos hk hc hx hy
  have hDp := denominator_pos hk hc hx hy
  unfold meanGap
  rw [h1,h2]
  field_simp [ne_of_gt hNp,ne_of_gt hDp]
  rw [hN,hD]
  ring

lemma meanGap_current_nonneg {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    0≤meanGap k c x y x := by
  rw [current_gap_identity hk hc hx hy]
  exact div_nonneg (mul_nonneg hx.le (current_moment_variance hk hc hx hy))
    (mul_nonneg (numerator_pos hk hc hx hy).le (denominator_pos hk hc hx hy).le)

lemma meanGap_lag_nonneg {k c : J → ℝ} {x y : ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hx : 0<x) (hy : 0<y) :
    0≤meanGap k c x y y := by
  rw [lag_gap_identity hk hc hx hy]
  exact div_nonneg (mul_nonneg hy.le (moment_variance_nonneg hk hc hx))
    (mul_nonneg (numerator_pos hk hc hx hy).le (denominator_pos hk hc hx hy).le)

#print axioms meanGap_upper
#print axioms current_gap_identity
#print axioms lag_gap_identity
end
end BDRS.TwoRow.Quadratic
