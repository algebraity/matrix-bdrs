import ShootingModel
import ShootingScalarBounds

namespace BDRS.Shooting
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

lemma probability_average_difference_bound {T : Type*} [Fintype T]
    {w f g : T → ℝ} {b : ℝ} (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1)
    (hf : ∀ i, |f i-g i| ≤ b) :
    |(∑ i, w i*f i)-(∑ i, w i*g i)| ≤ b := by
  have hh := probability_average_bound hw hs hf
  simpa only [mul_sub, Finset.sum_sub_distrib] using hh

lemma selected_raw_variation {t : H → ℝ} {r : ℝ} (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : Option H) :
    |raw cur prev t-1| ≤ 12*r :=
  raw_variation hr hr2 (factor_variation ht hr cur) (factor_variation ht hr prev)

lemma selected_rawPartial_variation {t : H → ℝ} {r : ℝ} (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : Option H) (h : H) :
    |rawPartial cur prev t h-rawCenter cur prev h| ≤ 30*r :=
  raw_partial_variation hr hr2 (factor_variation ht hr cur) (factor_variation ht hr prev)
    (selector_bounds cur h).1 (selector_bounds cur h).2
    (selector_bounds prev h).1 (selector_bounds prev h).2

lemma rowD_variation {p : J → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0 ≤ p j) (hs : ∑ j, p j = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) :
    |rowD p cur prev t-1| ≤ 12*r :=
  probability_average_variation hp hs (fun j => selected_raw_variation ht hr hr2 (cur j) (prev j))

lemma rowD_pos {p : J → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0 ≤ p j) (hs : ∑ j, p j = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) :
    0 < rowD p cur prev t := by
  have hh := (denominator_bounds (r := 12*r) (by positivity) (by linarith)
    (rowD_variation hp hs ht hr hr2 cur prev)).1
  linarith

lemma rowDPartial_variation {p : J → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0 ≤ p j) (hs : ∑ j, p j = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) (h : H) :
    |rowDPartial p cur prev t h-rowDCenter p cur prev h| ≤ 30*r :=
  probability_average_difference_bound hp hs
    (fun j => selected_rawPartial_variation ht hr hr2 (cur j) (prev j) h)

lemma mix_variation {p : I → J → ℝ} {w : I → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hw : ∀ i, 0 ≤ w i) (hws : ∑ i, w i = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) :
    |mix p w cur prev t-1| ≤ 24*r := by
  have hh := probability_average_variation hw hws (fun i =>
    inverse_variation (r := 12*r) (by positivity) (by linarith)
      (rowD_variation (hp i) (hs i) ht hr hr2 cur prev))
  simpa only [mix, div_eq_mul_inv, one_mul, show 2*(12*r) = 24*r by ring] using hh

lemma mix_pos {p : I → J → ℝ} {w : I → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hw : ∀ i, 0 ≤ w i) (hws : ∑ i, w i = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) :
    0 < mix p w cur prev t := by
  have hh := (denominator_bounds (r := 24*r) (by positivity) (by linarith)
    (mix_variation hp hs hw hws ht hr hr2 cur prev)).1
  linarith

lemma mixPartial_variation {p : I → J → ℝ} {w : I → ℝ} {t : H → ℝ} {r : ℝ}
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hw : ∀ i, 0 ≤ w i) (hws : ∑ i, w i = 1) (ht : ∀ h, |t h-1| ≤ r)
    (hr : 0 ≤ r) (hr2 : r ≤ 1/100) (cur prev : J → Option H) (h : H) :
    |mixPartial p w cur prev t h-mixCenter p w cur prev h| ≤ 360*r := by
  have hh := probability_average_difference_bound hw hws (fun i =>
    inverse_partial_variation hr hr2 (rowD_variation (hp i) (hs i) ht hr hr2 cur prev)
      (rowDCenter_bound (hp i) (hs i) cur prev h)
      (rowDPartial_variation (hp i) (hs i) ht hr hr2 cur prev h))
  unfold mixPartial mixCenter
  rw [neg_sub_neg, abs_sub_comm]
  simpa only [mul_div_assoc] using hh

/-- Uniform entrywise Jacobian variation, independent of the number of variables.
The constant8000 is intentionally loose to reuse frozen reciprocal primitives. -/
theorem equationPartial_variation {p : I → J → ℝ} {wa wb : I → ℝ}
    {t : H → ℝ} {r A : ℝ}
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hwa : ∀ i, 0 ≤ wa i) (hwas : ∑ i, wa i = 1)
    (hwb : ∀ i, 0 ≤ wb i) (hwbs : ∑ i, wb i = 1)
    (ht : ∀ h, |t h-1| ≤ r) (hr : 0 ≤ r) (hr2 : r ≤ 1/100)
    (hA : 0 ≤ A) (hA2 : A ≤ 2) (cur prev : J → Option H) (next : Option H) (h : H) :
    |equationPartial p wa wb cur prev next A t h-equationCenter p wa wb cur prev next A h| ≤ 8000*r := by
  have hh := quotient_partial_variation hr hr2
    (mix_variation hp hs hwa hwas ht hr hr2 cur prev)
    (mix_variation hp hs hwb hwbs ht hr hr2 cur prev)
    (mixCenter_bound hp hs hwa hwas cur prev h)
    (mixCenter_bound hp hs hwb hwbs cur prev h)
    (mixPartial_variation hp hs hwa hwas ht hr hr2 cur prev h)
    (mixPartial_variation hp hs hwb hwbs ht hr hr2 cur prev h)
  have hid : equationPartial p wa wb cur prev next A t h-
      equationCenter p wa wb cur prev next A h =
      A*((mixPartial p wa cur prev t h/mix p wb cur prev t-
        mix p wa cur prev t*mixPartial p wb cur prev t h/(mix p wb cur prev t)^2)-
        (mixCenter p wa cur prev h-mixCenter p wb cur prev h)) := by
    unfold equationPartial equationCenter
    ring
  rw [hid, abs_mul, abs_of_nonneg hA]
  exact (mul_le_mul_of_nonneg_left hh hA).trans (by nlinarith)

#print axioms equationPartial_variation
end
end BDRS.Shooting
