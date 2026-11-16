import QuotientBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {H J : Type*} [Fintype H] [DecidableEq H] [Fintype J]

def factor (c : Option H) (t : H → ℝ) : ℝ := match c with
  | none => 1
  | some h => t h
def selector (c : Option H) (h : H) : ℝ := if c=some h then 1 else 0
def numerator (p : J → ℝ) (c : J → Option H) (t : H → ℝ) (j : J) : ℝ :=
  p j*factor (c j) t
def denominator (p : J → ℝ) (c : J → Option H) (t : H → ℝ) : ℝ :=
  ∑ j, numerator p c t j
def denominatorPartial (p : J → ℝ) (c : J → Option H) (h : H) : ℝ :=
  ∑ j, p j*selector (c j) h
def posterior (p : J → ℝ) (c : J → Option H) (t : H → ℝ) (j : J) : ℝ :=
  numerator p c t j/denominator p c t
def posteriorPartial (p : J → ℝ) (c : J → Option H) (t : H → ℝ) (j : J) (h : H) : ℝ :=
  p j*selector (c j) h/denominator p c t-
    numerator p c t j*denominatorPartial p c h/(denominator p c t)^2
def centerPartial (p : J → ℝ) (c : J → Option H) (j : J) (h : H) : ℝ :=
  p j*selector (c j) h-p j*denominatorPartial p c h

lemma factor_one (c : Option H) : factor c (fun _ => 1)=1 := by cases c <;> rfl
lemma selector_bounds (c : Option H) (h : H) : 0≤selector c h ∧ selector c h≤1 := by
  unfold selector; split_ifs <;> norm_num
lemma factor_variation {t : H → ℝ} {r : ℝ} (ht : ∀ h, |t h-1|≤r) (hr : 0≤r)
    (c : Option H) : |factor c t-1|≤r := by
  cases c with
  | none => simpa [factor] using hr
  | some h => exact ht h

lemma probability_le_one {p : J → ℝ} (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (j : J) : p j≤1 := by
  rw [←hs]
  exact Finset.single_le_sum (fun h _ => hp h) (Finset.mem_univ j)

lemma numerator_variation {p : J → ℝ} {c : J → Option H} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0≤p j) (ht : ∀ h, |t h-1|≤r) (hr : 0≤r) (j : J) :
    |numerator p c t j-p j|≤r*p j := by
  have hid : numerator p c t j-p j=p j*(factor (c j) t-1) := by unfold numerator; ring
  rw [hid,abs_mul,abs_of_nonneg (hp j)]
  exact (mul_le_mul_of_nonneg_left (factor_variation ht hr _) (hp j)).trans_eq (mul_comm _ _)

lemma denominator_variation {p : J → ℝ} {c : J → Option H} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (ht : ∀ h, |t h-1|≤r) (hr : 0≤r) :
    |denominator p c t-1|≤r := by
  have hid : denominator p c t-1=∑ j, (numerator p c t j-p j) := by
    rw [Finset.sum_sub_distrib,hs]; rfl
  rw [hid]
  calc
    |∑ j, (numerator p c t j-p j)|≤∑ j, |numerator p c t j-p j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j, r*p j := Finset.sum_le_sum (fun j _ => numerator_variation hp ht hr j)
    _ = r := by rw [←Finset.mul_sum,hs,mul_one]

lemma denominatorPartial_bounds {p : J → ℝ} {c : J → Option H}
    (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (h : H) :
    0≤denominatorPartial p c h ∧ denominatorPartial p c h≤1 := by
  constructor
  · exact Finset.sum_nonneg (fun j _ => mul_nonneg (hp j) (selector_bounds _ _).1)
  · calc
      denominatorPartial p c h≤∑ j, p j := by
        apply Finset.sum_le_sum
        intro j _
        exact (mul_le_mul_of_nonneg_left (selector_bounds (c j) h).2 (hp j)).trans_eq (mul_one _)
      _ = 1 := hs

lemma posterior_variation {p : J → ℝ} {c : J → Option H} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (ht : ∀ h, |t h-1|≤r)
    (hr : 0≤r) (hr2 : r≤1/2) (j : J) : |posterior p c t j-p j|≤4*r :=
  normalized_quotient_variation (hp j) (probability_le_one hp hs j) hr hr2
    (numerator_variation hp ht hr j) (denominator_variation hp hs ht hr)

lemma posteriorPartial_variation {p : J → ℝ} {c : J → Option H} {t : H → ℝ} {r : ℝ}
    (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (ht : ∀ h, |t h-1|≤r)
    (hr : 0≤r) (hr2 : r≤1/2) (j : J) (h : H) :
    |posteriorPartial p c t j h-centerPartial p c j h|≤16*r := by
  exact normalized_quotient_derivative_variation (hp j) (probability_le_one hp hs j)
    (mul_nonneg (hp j) (selector_bounds _ _).1)
    ((mul_le_mul_of_nonneg_left (selector_bounds _ _).2 (hp j)).trans_eq (mul_one _))
    (denominatorPartial_bounds hp hs h).1 (denominatorPartial_bounds hp hs h).2 hr hr2
    (numerator_variation hp ht hr j) (denominator_variation hp hs ht hr)

lemma centerPartial_bound {p : J → ℝ} {c : J → Option H}
    (hp : ∀ j, 0≤p j) (hs : ∑ j, p j=1) (j : J) (h : H) : |centerPartial p c j h|≤1 := by
  exact center_quotient_derivative_bound (hp j) (probability_le_one hp hs j)
    (mul_nonneg (hp j) (selector_bounds _ _).1)
    ((mul_le_mul_of_nonneg_left (selector_bounds _ _).2 (hp j)).trans_eq (mul_one _))
    (denominatorPartial_bounds hp hs h).1 (denominatorPartial_bounds hp hs h).2

lemma posterior_one {p : J → ℝ} {c : J → Option H} (hs : ∑ j, p j=1) (j : J) :
    posterior p c (fun _ => 1) j=p j := by simp [posterior,numerator,denominator,factor_one,hs]
lemma posteriorPartial_one {p : J → ℝ} {c : J → Option H} (hs : ∑ j, p j=1) (j : J) (h : H) :
    posteriorPartial p c (fun _ => 1) j h=centerPartial p c j h := by
  simp [posteriorPartial,centerPartial,numerator,denominator,factor_one,hs]

#print axioms posteriorPartial_variation
end
end BDRS.RationalRoot
