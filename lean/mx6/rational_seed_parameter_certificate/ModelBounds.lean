import AffinePosterior

namespace BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I H J : Type*} [Fintype I] [Fintype H] [DecidableEq H] [Fintype J]

def model (p : I → J → ℝ) (cs : I → J → Option H) (b : I → ℝ)
    (cm : I → Option H) (target : J → ℝ) (t : H → ℝ) (j : J) : ℝ :=
  (∑ i, b i*factor (cm i) t*posterior (p i) (cs i) t j)-target j
def modelPartial (p : I → J → ℝ) (cs : I → J → Option H) (b : I → ℝ)
    (cm : I → Option H) (t : H → ℝ) (j : J) (h : H) : ℝ :=
  ∑ i, b i*(selector (cm i) h*posterior (p i) (cs i) t j+
    factor (cm i) t*posteriorPartial (p i) (cs i) t j h)
def modelCenterPartial (p : I → J → ℝ) (cs : I → J → Option H) (b : I → ℝ)
    (cm : I → Option H) (j : J) (h : H) : ℝ :=
  ∑ i, b i*(selector (cm i) h*p i j+centerPartial (p i) (cs i) j h)

lemma weighted_derivative_variation {δ P p m q q₀ r : ℝ}
    (hδ : 0≤δ) (hδ1 : δ≤1) (hr : 0≤r) (hr2 : r≤1/2)
    (hP : |P-p|≤4*r) (hm : |m-1|≤r) (hq : |q-q₀|≤16*r)
    (hq₀ : |q₀|≤1) : |(δ*P+m*q)-(δ*p+q₀)|≤30*r := by
  rcases denominator_bounds hr hr2 hm with ⟨hml,hmu⟩
  have hm0 : 0≤m := by linarith
  have hid : (δ*P+m*q)-(δ*p+q₀)=δ*(P-p)+m*(q-q₀)+(m-1)*q₀ := by ring
  rw [hid]
  calc
    |δ*(P-p)+m*(q-q₀)+(m-1)*q₀|≤|δ*(P-p)|+|m*(q-q₀)|+|(m-1)*q₀| :=
      (abs_add_le _ _).trans (add_le_add (abs_add_le _ _) le_rfl)
    _ ≤ δ*(4*r)+m*(16*r)+r := by
      rw [abs_mul,abs_of_nonneg hδ,abs_mul,abs_of_nonneg hm0,abs_mul]
      exact add_le_add
        (add_le_add (mul_le_mul_of_nonneg_left hP hδ) (mul_le_mul_of_nonneg_left hq hm0))
        ((mul_le_mul hm hq₀ (abs_nonneg _) hr).trans_eq (mul_one _))
    _ ≤ 30*r := by nlinarith

/-- A safe bound allowing shared mass/seed controls: 60r per Jacobian entry. -/
theorem modelPartial_variation {p : I → J → ℝ} {cs : I → J → Option H} {b : I → ℝ}
    {cm : I → Option H} {t : H → ℝ} {r : ℝ}
    (hp : ∀ i j, 0≤p i j) (hs : ∀ i, ∑ j, p i j=1)
    (hb : ∀ i, 0≤b i) (hb2 : ∑ i, b i≤2)
    (ht : ∀ h, |t h-1|≤r) (hr : 0≤r) (hr2 : r≤1/2) (j : J) (h : H) :
    |modelPartial p cs b cm t j h-modelCenterPartial p cs b cm j h|≤60*r := by
  unfold modelPartial modelCenterPartial
  rw [←Finset.sum_sub_distrib]
  calc
    |∑ i, (b i*(selector (cm i) h*posterior (p i) (cs i) t j+
      factor (cm i) t*posteriorPartial (p i) (cs i) t j h)-
      b i*(selector (cm i) h*p i j+centerPartial (p i) (cs i) j h))| ≤
      ∑ i, |b i*(selector (cm i) h*posterior (p i) (cs i) t j+
        factor (cm i) t*posteriorPartial (p i) (cs i) t j h)-
        b i*(selector (cm i) h*p i j+centerPartial (p i) (cs i) j h)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, b i*(30*r) := by
      apply Finset.sum_le_sum
      intro i _
      rw [←mul_sub,abs_mul,abs_of_nonneg (hb i)]
      apply mul_le_mul_of_nonneg_left _ (hb i)
      exact weighted_derivative_variation (selector_bounds _ _).1 (selector_bounds _ _).2 hr hr2
        (posterior_variation (hp i) (hs i) ht hr hr2 j) (factor_variation ht hr _)
        (posteriorPartial_variation (hp i) (hs i) ht hr hr2 j h) (centerPartial_bound (hp i) (hs i) j h)
    _ = (∑ i, b i)*(30*r) := by rw [Finset.sum_mul]
    _ ≤ 60*r := by nlinarith

lemma modelPartial_one {p : I → J → ℝ} {cs : I → J → Option H} {b : I → ℝ}
    {cm : I → Option H} (hs : ∀ i, ∑ j, p i j=1) (j : J) (h : H) :
    modelPartial p cs b cm (fun _ => 1) j h=modelCenterPartial p cs b cm j h := by
  unfold modelPartial modelCenterPartial
  simp only [factor_one,posterior_one (hs _),posteriorPartial_one (hs _),one_mul]

#print axioms modelPartial_variation
end
end BDRS.RationalRoot
