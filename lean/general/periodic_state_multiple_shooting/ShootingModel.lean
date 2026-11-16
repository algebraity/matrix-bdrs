import AffinePosterior

namespace BDRS.Shooting
open BDRS.RationalRoot
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

def raw (cur prev : Option H) (t : H → ℝ) : ℝ := (factor cur t)^2/factor prev t
def rawPartial (cur prev : Option H) (t : H → ℝ) (h : H) : ℝ :=
  2*(factor cur t/factor prev t)*selector cur h-
    ((factor cur t)^2/(factor prev t)^2)*selector prev h
def rawCenter (cur prev : Option H) (h : H) : ℝ := 2*selector cur h-selector prev h

def rowD (p : J → ℝ) (cur prev : J → Option H) (t : H → ℝ) : ℝ :=
  ∑ j, p j*raw (cur j) (prev j) t
def rowDPartial (p : J → ℝ) (cur prev : J → Option H) (t : H → ℝ) (h : H) : ℝ :=
  ∑ j, p j*rawPartial (cur j) (prev j) t h
def rowDCenter (p : J → ℝ) (cur prev : J → Option H) (h : H) : ℝ :=
  ∑ j, p j*rawCenter (cur j) (prev j) h

def mix (p : I → J → ℝ) (w : I → ℝ) (cur prev : J → Option H) (t : H → ℝ) : ℝ :=
  ∑ i, w i/rowD (p i) cur prev t
def mixPartial (p : I → J → ℝ) (w : I → ℝ) (cur prev : J → Option H)
    (t : H → ℝ) (h : H) : ℝ :=
  -(∑ i, w i*rowDPartial (p i) cur prev t h/(rowD (p i) cur prev t)^2)
def mixCenter (p : I → J → ℝ) (w : I → ℝ) (cur prev : J → Option H) (h : H) : ℝ :=
  -(∑ i, w i*rowDCenter (p i) cur prev h)

def equation (p : I → J → ℝ) (wa wb : I → ℝ) (cur prev : J → Option H)
    (next : Option H) (A : ℝ) (t : H → ℝ) : ℝ :=
  A*(mix p wa cur prev t/mix p wb cur prev t)-factor next t
def equationPartial (p : I → J → ℝ) (wa wb : I → ℝ) (cur prev : J → Option H)
    (next : Option H) (A : ℝ) (t : H → ℝ) (h : H) : ℝ :=
  A*(mixPartial p wa cur prev t h/mix p wb cur prev t-
    mix p wa cur prev t*mixPartial p wb cur prev t h/(mix p wb cur prev t)^2)-selector next h
def equationCenter (p : I → J → ℝ) (wa wb : I → ℝ) (cur prev : J → Option H)
    (next : Option H) (A : ℝ) (h : H) : ℝ :=
  A*(mixCenter p wa cur prev h-mixCenter p wb cur prev h)-selector next h

lemma probability_average_bound {T : Type*} [Fintype T] {w f : T → ℝ} {b : ℝ}
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1) (hf : ∀ i, |f i| ≤ b) :
    |∑ i, w i*f i| ≤ b := by
  calc
    |∑ i, w i*f i| ≤ ∑ i, |w i*f i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, w i*b := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul, abs_of_nonneg (hw i)]
      exact mul_le_mul_of_nonneg_left (hf i) (hw i)
    _ = b := by rw [← Finset.sum_mul, hs, one_mul]

lemma probability_average_variation {T : Type*} [Fintype T] {w f : T → ℝ} {b : ℝ}
    (hw : ∀ i, 0 ≤ w i) (hs : ∑ i, w i = 1) (hf : ∀ i, |f i-1| ≤ b) :
    |(∑ i, w i*f i)-1| ≤ b := by
  have he : (∑ i, w i*f i)-1 = ∑ i, w i*(f i-1) := by
    simp_rw [mul_sub, mul_one]
    rw [Finset.sum_sub_distrib, hs]
  rw [he]
  exact probability_average_bound hw hs hf

lemma raw_one (cur prev : Option H) : raw cur prev (fun _ => 1) = 1 := by
  simp [raw, factor_one]
lemma rawPartial_one (cur prev : Option H) (h : H) :
    rawPartial cur prev (fun _ => 1) h = rawCenter cur prev h := by
  simp [rawPartial, rawCenter, factor_one]
lemma rowD_one {p : J → ℝ} (hs : ∑ j, p j = 1) (cur prev : J → Option H) :
    rowD p cur prev (fun _ => 1) = 1 := by simp [rowD, raw_one, hs]
lemma rowDPartial_one (p : J → ℝ) (cur prev : J → Option H) (h : H) :
    rowDPartial p cur prev (fun _ => 1) h = rowDCenter p cur prev h := by
  simp only [rowDPartial, rowDCenter, rawPartial_one]
lemma mix_one {p : I → J → ℝ} {w : I → ℝ}
    (hp : ∀ i, ∑ j, p i j = 1) (hw : ∑ i, w i = 1) (cur prev : J → Option H) :
    mix p w cur prev (fun _ => 1) = 1 := by simp [mix, rowD_one (hp _), hw]
lemma mixPartial_one {p : I → J → ℝ} (w : I → ℝ)
    (hp : ∀ i, ∑ j, p i j = 1) (cur prev : J → Option H) (h : H) :
    mixPartial p w cur prev (fun _ => 1) h = mixCenter p w cur prev h := by
  simp [mixPartial, mixCenter, rowD_one (hp _), rowDPartial_one]

lemma equation_one {p : I → J → ℝ} {wa wb : I → ℝ}
    (hp : ∀ i, ∑ j, p i j = 1) (hwa : ∑ i, wa i = 1) (hwb : ∑ i, wb i = 1)
    (cur prev : J → Option H) (next : Option H) (A : ℝ) :
    equation p wa wb cur prev next A (fun _ => 1) = A-1 := by
  simp [equation, mix_one hp hwa, mix_one hp hwb, factor_one]

lemma equationPartial_one {p : I → J → ℝ} {wa wb : I → ℝ}
    (hp : ∀ i, ∑ j, p i j = 1) (hwa : ∑ i, wa i = 1) (hwb : ∑ i, wb i = 1)
    (cur prev : J → Option H) (next : Option H) (A : ℝ) (h : H) :
    equationPartial p wa wb cur prev next A (fun _ => 1) h =
      equationCenter p wa wb cur prev next A h := by
  unfold equationPartial equationCenter
  rw [mix_one hp hwa, mix_one hp hwb, mixPartial_one wa hp, mixPartial_one wb hp]
  ring

lemma rawCenter_bound (cur prev : Option H) (h : H) : |rawCenter cur prev h| ≤ 2 := by
  have ha := selector_bounds cur h
  have hb := selector_bounds prev h
  unfold rawCenter
  exact abs_le.mpr ⟨by linarith, by linarith⟩

lemma rowDCenter_bound {p : J → ℝ} (hp : ∀ j, 0 ≤ p j) (hs : ∑ j, p j = 1)
    (cur prev : J → Option H) (h : H) : |rowDCenter p cur prev h| ≤ 2 :=
  probability_average_bound hp hs (fun j => rawCenter_bound (cur j) (prev j) h)

lemma mixCenter_bound {p : I → J → ℝ} {w : I → ℝ}
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hw : ∀ i, 0 ≤ w i) (hws : ∑ i, w i = 1)
    (cur prev : J → Option H) (h : H) : |mixCenter p w cur prev h| ≤ 2 := by
  unfold mixCenter
  rw [abs_neg]
  exact probability_average_bound hw hws (fun i => rowDCenter_bound (hp i) (hs i) cur prev h)

#print axioms equationPartial_one
end
end BDRS.Shooting
