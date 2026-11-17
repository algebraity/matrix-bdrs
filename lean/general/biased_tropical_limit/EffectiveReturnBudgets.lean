import ReturnBallContinuation

namespace BDRS.TropicalCertificate
noncomputable section
set_option maxHeartbeats 100000

lemma errorSeries_nonneg {B : ℝ} (hB : 0≤B) (n : ℕ) : 0≤errorSeries B n :=by
  induction n with
  | zero=>simp [errorSeries]
  | succ n ih=>simpa only [errorSeries] using add_nonneg (mul_nonneg hB ih) (by norm_num : (0:ℝ)≤1)

lemma errorSeries_monotone {B : ℝ} (hB : 1≤B) : Monotone (errorSeries B) :=by
  apply monotone_nat_of_le_succ
  intro n
  have hn:=errorSeries_nonneg (by linarith : 0≤B) n
  have hh:=mul_le_mul_of_nonneg_right hB hn
  simp only [one_mul] at hh
  change errorSeries B n≤B*errorSeries B n+1
  linarith

lemma errorSeries_identity (B : ℝ) (n : ℕ) : (B-1)*errorSeries B n=B^n-1 :=by
  induction n with
  | zero=>simp [errorSeries]
  | succ n ih=>
    rw [errorSeries]
    calc
      (B-1)*(B*errorSeries B n+1)=B*((B-1)*errorSeries B n)+(B-1) :=by ring
      _=B*(B^n-1)+(B-1) :=by rw [ih]
      _=B^(n+1)-1 :=by rw [pow_succ];ring

lemma errorSeries_six (n : ℕ) : errorSeries 6 n=((6:ℝ)^n-1)/5 :=by
  have hh:=errorSeries_identity 6 n
  norm_num at hh
  linarith

lemma productError_succ_formula (B e : ℝ) (n : ℕ) :
    productError B e (n+1)=((n+1:ℕ):ℝ)*B^n*e :=by
  induction n with
  | zero=>simp [productError]
  | succ n ih=>
    rw [productError,ih,pow_succ]
    push_cast
    ring

lemma productError_formula (B e : ℝ) {p : ℕ} (hp : 0<p) :
    productError B e p=(p:ℝ)*B^(p-1)*e :=by
  obtain ⟨n,rfl⟩:=Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hp)
  simpa only [Nat.succ_eq_add_one,Nat.add_sub_cancel] using productError_succ_formula B e n

/-- The reviewed effective radius/value conditions imply EVERY finite prefix domain budget. -/
theorem prefix_budget_six {p n : ℕ} {eta r e : ℝ}
    (heta : 0<eta) (hr : 0<r) (he : 0≤e)
    (hsmall : 24*(6:ℝ)^p*r≤eta) (hvalue : e*errorSeries 6 p≤r/2) (hn : n≤p) :
    (6:ℝ)^n*r+e*errorSeries 6 n≤eta/12 :=by
  have hpow : (6:ℝ)^n≤6^p :=pow_le_pow_right₀ (by norm_num : (1:ℝ)≤6) hn
  have hpone : ∀ k : ℕ,(1:ℝ)≤6^k :=by
    intro k
    induction k with
    | zero=>norm_num
    | succ k ih=>rw [pow_succ];nlinarith
  have hfirst:=mul_le_mul_of_nonneg_right hpow hr.le
  have hsecond:=mul_le_mul_of_nonneg_left (errorSeries_monotone (by norm_num : (1:ℝ)≤6) hn) he
  have hrsmall : r≤eta/24 :=by
    have hh:=mul_le_mul_of_nonneg_right (hpone p) hr.le
    nlinarith
  nlinarith

theorem value_budget_of_power {A T r : ℝ} {p : ℕ}
    (hT : 0<T) (hr : 0<r) (hpower : 4*A*errorSeries 6 p/r≤T) :
    (2*A/T)*errorSeries 6 p≤r/2 :=by
  have hh:=(div_le_iff₀ hr).1 hpower
  rw [div_mul_eq_mul_div]
  apply (div_le_iff₀ hT).2
  nlinarith

theorem derivative_budget_of_power {B T : ℝ} {p : ℕ}
    (hp : 0<p) (hT : 0<T) (hpower : 2*B*(p:ℝ)*(6:ℝ)^(p-1)≤T) :
    productError 6 (B/T) p≤(1:ℝ)/2 :=by
  rw [productError_formula 6 (B/T) hp]
  rw [←mul_div_assoc]
  apply (div_le_iff₀ hT).2
  nlinarith

#print axioms prefix_budget_six
#print axioms value_budget_of_power
#print axioms derivative_budget_of_power
end
end BDRS.TropicalCertificate
