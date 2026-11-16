import ShootingModel

namespace BDRS.Shooting
open scoped BigOperators
noncomputable section
variable {I J H : Type*} [Fintype I] [Fintype J] [Fintype H] [DecidableEq H]

lemma rowDCenter_approx {p phat : J → ℝ} {eps : ℝ}
    (heps : 0 ≤ eps) (hp : ∀ j, |p j-phat j| ≤ eps)
    (cur prev : J → Option H) (h : H) :
    |rowDCenter p cur prev h-rowDCenter phat cur prev h| ≤
      2*(Fintype.card J : ℝ)*eps := by
  have hid : rowDCenter p cur prev h-rowDCenter phat cur prev h =
      ∑ j, (p j-phat j)*rawCenter (cur j) (prev j) h := by
    simp only [rowDCenter, sub_mul, Finset.sum_sub_distrib]
  rw [hid]
  calc
    |∑ j, (p j-phat j)*rawCenter (cur j) (prev j) h| ≤
        ∑ j, |(p j-phat j)*rawCenter (cur j) (prev j) h| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _j : J, eps*2 := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul]
      exact mul_le_mul (hp j) (rawCenter_bound (cur j) (prev j) h) (abs_nonneg _) heps
    _ = 2*(Fintype.card J : ℝ)*eps := by simp; ring

lemma mixCenter_approx {p phat : I → J → ℝ} {w what : I → ℝ} {eps : ℝ}
    (heps : 0 ≤ eps) (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hpapprox : ∀ i j, |p i j-phat i j| ≤ eps) (hwapprox : ∀ i, |w i-what i| ≤ eps)
    (hhat : ∀ i, 0 ≤ what i ∧ what i ≤ 1) (cur prev : J → Option H) (h : H) :
    |mixCenter p w cur prev h-mixCenter phat what cur prev h| ≤
      (Fintype.card I : ℝ)*(2+2*(Fintype.card J : ℝ))*eps := by
  unfold mixCenter
  rw [neg_sub_neg, abs_sub_comm]
  have hid : (∑ i, w i*rowDCenter (p i) cur prev h)-
      (∑ i, what i*rowDCenter (phat i) cur prev h) =
      ∑ i, ((w i-what i)*rowDCenter (p i) cur prev h+
        what i*(rowDCenter (p i) cur prev h-rowDCenter (phat i) cur prev h)) := by
    rw [← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    ring
  rw [hid]
  calc
    |∑ i, ((w i-what i)*rowDCenter (p i) cur prev h+
        what i*(rowDCenter (p i) cur prev h-rowDCenter (phat i) cur prev h))| ≤
      ∑ i, |(w i-what i)*rowDCenter (p i) cur prev h+
        what i*(rowDCenter (p i) cur prev h-rowDCenter (phat i) cur prev h)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ _i : I, (eps*2+1*(2*(Fintype.card J : ℝ)*eps)) := by
      apply Finset.sum_le_sum
      intro i _
      apply (abs_add_le _ _).trans
      rw [abs_mul, abs_mul, abs_of_nonneg (hhat i).1]
      exact add_le_add
        (mul_le_mul (hwapprox i) (rowDCenter_bound (hp i) (hs i) cur prev h) (abs_nonneg _) heps)
        (mul_le_mul (hhat i).2 (rowDCenter_approx heps (hpapprox i) cur prev h)
          (abs_nonneg _) (by norm_num))
    _ = (Fintype.card I : ℝ)*(2+2*(Fintype.card J : ℝ))*eps := by simp; ring

/-- A selector-generic entry error for rounded center probabilities, with Ahat=1. -/
theorem equationCenter_approx {p phat : I → J → ℝ} {wa wb wahat wbhat : I → ℝ}
    {A delta eps : ℝ} (heps : 0 ≤ eps)
    (hp : ∀ i j, 0 ≤ p i j) (hs : ∀ i, ∑ j, p i j = 1)
    (hwa : ∀ i, 0 ≤ wa i) (hwas : ∑ i, wa i = 1)
    (hwb : ∀ i, 0 ≤ wb i) (hwbs : ∑ i, wb i = 1)
    (hpapprox : ∀ i j, |p i j-phat i j| ≤ eps)
    (hwaapprox : ∀ i, |wa i-wahat i| ≤ eps) (hwbapprox : ∀ i, |wb i-wbhat i| ≤ eps)
    (hwahat : ∀ i, 0 ≤ wahat i ∧ wahat i ≤ 1)
    (hwbhat : ∀ i, 0 ≤ wbhat i ∧ wbhat i ≤ 1)
    (hA : |A-1| ≤ delta) (cur prev : J → Option H) (next : Option H) (h : H) :
    |equationCenter p wa wb cur prev next A h-
      equationCenter phat wahat wbhat cur prev next 1 h| ≤
      4*delta+2*(Fintype.card I : ℝ)*(2+2*(Fintype.card J : ℝ))*eps := by
  have ha := mixCenter_approx heps hp hs hpapprox hwaapprox hwahat cur prev h
  have hb := mixCenter_approx heps hp hs hpapprox hwbapprox hwbhat cur prev h
  have hdiff : |mixCenter p wa cur prev h-mixCenter p wb cur prev h| ≤ 4 :=
    (abs_sub _ _).trans ((add_le_add (mixCenter_bound hp hs hwa hwas cur prev h)
      (mixCenter_bound hp hs hwb hwbs cur prev h)).trans_eq (by norm_num))
  have hid : equationCenter p wa wb cur prev next A h-
      equationCenter phat wahat wbhat cur prev next 1 h =
      (A-1)*(mixCenter p wa cur prev h-mixCenter p wb cur prev h)+
      (mixCenter p wa cur prev h-mixCenter phat wahat cur prev h)-
      (mixCenter p wb cur prev h-mixCenter phat wbhat cur prev h) := by
    unfold equationCenter
    ring
  rw [hid]
  have hfirst : |(A-1)*(mixCenter p wa cur prev h-mixCenter p wb cur prev h)| ≤ delta*4 := by
    rw [abs_mul]
    exact mul_le_mul hA hdiff (abs_nonneg _) (hA.trans' (abs_nonneg _))
  exact ((abs_sub _ _).trans (add_le_add (abs_add_le _ _) le_rfl)).trans
    ((add_le_add (add_le_add hfirst ha) hb).trans (by ring_nf; rfl))

#print axioms equationCenter_approx
end
end BDRS.Shooting
