import BernoulliLogMomentum

namespace BDRS.TwoRow.Bernoulli
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma probability_derivative {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hx : 0 < x) :
    HasDerivAt (probability k c) (moment1 k c x) x := by
  have hd : ∀ j ∈ (Finset.univ : Finset J), HasDerivAt (fun z => c j*cell k z j)
      (c j*k j/(1+k j*x)^2) x := by
    intro j _
    have hden : 0 < 1+k j*x := by nlinarith [mul_pos (hk j) hx]
    have hcell : HasDerivAt (fun z => cell k z j) (k j/(1+k j*x)^2) x := by
      convert ((hasDerivAt_id x).const_mul (k j)).div
        (((hasDerivAt_id x).const_mul (k j)).const_add 1) (ne_of_gt hden) using 1
      · rfl
      · simp only [id_eq,mul_one,one_mul]
        field_simp [ne_of_gt hden] <;> ring
    simpa only [mul_div_assoc] using hcell.const_mul (c j)
  exact HasDerivAt.fun_sum hd

lemma fraction_factor {k c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hx : 0 < x) :
    (1-fraction k c x)*probability k c x*(1-probability k c x) = x*moment1 k c x := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hcoef : fraction k c x*probability k c x*(1-probability k c x) = variance k c x := by
    unfold fraction
    field_simp [ne_of_gt hp,ne_of_gt (sub_pos.2 hp1)]
  have hh := variance_remainder hk hx (c:=c)
  nlinarith

lemma probability_log_derivative {k c : J → ℝ} {t : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) :
    HasDerivAt (fun u => probability k c (Real.exp u))
      ((1-fraction k c (Real.exp t))*probability k c (Real.exp t)*(1-probability k c (Real.exp t))) t := by
  have hd := (probability_derivative (c:=c) hk (Real.exp_pos t)).comp t (Real.hasDerivAt_exp t)
  convert hd using 1
  · rfl
  · rw [fraction_factor hk hc hcs (Real.exp_pos t)]
    ring

def logitProbability (k c : J → ℝ) (t : ℝ) : ℝ :=
  Real.log (probability k c (Real.exp t))-Real.log (1-probability k c (Real.exp t))

lemma logit_derivative {k c : J → ℝ} {t : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) :
    HasDerivAt (logitProbability k c) (1-fraction k c (Real.exp t)) t := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs (Real.exp_pos t)
  have hder := probability_log_derivative (t:=t) hk hc hcs
  have hh := (hder.log (ne_of_gt hp)).sub
    (((hasDerivAt_const t (1:ℝ)).sub hder).log (ne_of_gt (sub_pos.2 hp1)))
  convert hh using 1
  · rfl
  · dsimp only [Pi.sub_apply]
    field_simp [ne_of_gt hp,ne_of_gt (sub_pos.2 hp1)] <;> ring

/-- The literal ordinary diagonal is coupled to the same Bernoulli coefficient. -/
lemma diagonal_ratio {k c : J → ℝ} {rho x : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1)
    (hrho : 0 < rho) (hx : 0 < x) :
    scalarMap k c rho x x = rho*x*(1-probability k c x)/probability k c x := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hz := scalarMap_pos hk hc hrho hx hx
  have hd : 0 < scalarMap k c rho x x+rho*x := add_pos hz (mul_pos hrho hx)
  have hh := output_probability_correction hk hc hcs hrho hx hx
  simp only [sub_self,mul_zero,zero_div,add_zero] at hh
  have he := (div_eq_iff (ne_of_gt hd)).1 hh
  apply (eq_div_iff (ne_of_gt hp)).2
  nlinarith

def diagonalLog (k c : J → ℝ) (rho t : ℝ) : ℝ :=
  Real.log (scalarMap k c rho (Real.exp t) (Real.exp t))

lemma diagonalLog_identity {k c : J → ℝ} {rho t : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hrho : 0 < rho) :
    diagonalLog k c rho t = t+Real.log rho-logitProbability k c t := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs (Real.exp_pos t)
  unfold diagonalLog
  rw [diagonal_ratio hk hc hcs hrho (Real.exp_pos t),
    Real.log_div (ne_of_gt (mul_pos (mul_pos hrho (Real.exp_pos t)) (sub_pos.2 hp1))) (ne_of_gt hp),
    Real.log_mul (ne_of_gt (mul_pos hrho (Real.exp_pos t))) (ne_of_gt (sub_pos.2 hp1)),
    Real.log_mul (ne_of_gt hrho) (ne_of_gt (Real.exp_pos t)),Real.log_exp]
  dsimp [logitProbability]
  ring

lemma diagonalLog_derivative {k c : J → ℝ} {rho t : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hcs : ∑ j, c j = 1) (hrho : 0 < rho) :
    HasDerivAt (diagonalLog k c rho) (fraction k c (Real.exp t)) t := by
  have hfun : diagonalLog k c rho = fun u => u+Real.log rho-logitProbability k c u :=
    funext (fun _ => diagonalLog_identity hk hc hcs hrho)
  rw [hfun]
  convert ((hasDerivAt_id t).add_const (Real.log rho)).sub (logit_derivative hk hc hcs) using 1
  · funext u
    simp only [Pi.sub_apply,id_eq]
  · ring

#print axioms probability_log_derivative
#print axioms logit_derivative
#print axioms diagonalLog_derivative
end
end BDRS.TwoRow.Bernoulli
