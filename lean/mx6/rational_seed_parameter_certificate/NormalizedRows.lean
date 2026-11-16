import AffinePosterior

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {H J : Type*} [Fintype H] [DecidableEq H] [Fintype J] [Nonempty J]

def normalizeRow (a : J → ℝ) (j : J) : ℝ := a j/(∑ h, a h)

lemma normalizeRow_nonneg {a : J → ℝ} (ha : ∀ j, 0<a j) (j : J) : 0≤normalizeRow a j := by
  apply le_of_lt
  exact div_pos (ha j) (Finset.sum_pos (fun h _ => ha h) Finset.univ_nonempty)

lemma normalizeRow_sum {a : J → ℝ} (ha : ∀ j, 0<a j) : ∑ j, normalizeRow a j=1 := by
  unfold normalizeRow
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (Finset.sum_pos (fun h _ => ha h) Finset.univ_nonempty))

/-- Normalizing row numerators at the center leaves every controlled posterior unchanged. -/
lemma normalized_posterior_eq {a : J → ℝ} {c : J → Option H} {t : H → ℝ}
    (ha : ∀ j, 0<a j) (ht : ∀ h, 0<t h) (j : J) :
    posterior (normalizeRow a) c t j=a j*factor (c j) t/(∑ h, a h*factor (c h) t) := by
  have hf : ∀ h, 0<factor (c h) t := by
    intro h
    cases c h with
    | none => exact zero_lt_one
    | some k => exact ht k
  have h0 : (∑ h, a h)≠0 := ne_of_gt (Finset.sum_pos (fun h _ => ha h) Finset.univ_nonempty)
  have h1 : (∑ h, a h*factor (c h) t)≠0 :=
    ne_of_gt (Finset.sum_pos (fun h _ => mul_pos (ha h) (hf h)) Finset.univ_nonempty)
  have hsum : (∑ h, a h/(∑ k, a k)*factor (c h) t)=
      (∑ h, a h*factor (c h) t)/(∑ k, a k) := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro h _
    ring
  simp only [posterior,denominator,numerator,normalizeRow]
  rw [hsum]
  field_simp [h0,h1]

#print axioms normalized_posterior_eq
end
end BDRS.RationalRoot
