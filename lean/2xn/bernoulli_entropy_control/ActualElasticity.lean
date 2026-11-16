import ElasticityMoments

namespace BDRS.TwoRow.Elasticity
open BDRS.TwoRow BDRS.TwoRow.Bernoulli
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

lemma log_cell_derivative {k : J → ℝ} (hk : ∀ j,0<k j) (t : ℝ) (j : J) :
    HasDerivAt (fun u => cell k (Real.exp u) j)
      (cell k (Real.exp t) j*(1-cell k (Real.exp t) j)) t := by
  have hp : 0<1+k j*Real.exp t := by nlinarith [mul_pos (hk j) (Real.exp_pos t)]
  have hh := ((Real.hasDerivAt_exp t).const_mul (k j)).div
    (((Real.hasDerivAt_exp t).const_mul (k j)).const_add 1) (ne_of_gt hp)
  convert hh using 1
  · rfl
  · dsimp [cell]
    field_simp [ne_of_gt hp] <;> ring

lemma actual_activity {k c : J → ℝ} {x : ℝ} (hk : ∀ j,0<k j) (hx : 0<x) :
    activity c (cell k x)=x*moment1 k c x := by
  unfold activity moment1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j hj
  have hp : 0<1+k j*x := by nlinarith [mul_pos (hk j) hx]
  unfold cell
  field_simp [ne_of_gt hp] <;> ring

/-- The finite-moment damping is the already formal physical Bernoulli fraction. -/
lemma actual_damping {k c : J → ℝ} {x : ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hx : 0<x) : damping c (cell k x)=fraction k c x := by
  obtain ⟨hp,hp1⟩ := probability_bounds hk hc hcs hx
  have hM : 0<probability k c x*(1-probability k c x) := mul_pos hp (sub_pos.mpr hp1)
  have hh := fraction_factor hk hc hcs hx
  unfold damping
  change 1-activity c (cell k x)/(probability k c x*(1-probability k c x))=fraction k c x
  rw [actual_activity hk hx]
  field_simp [ne_of_gt hM]
  nlinarith

lemma mean_log_derivative {k c : J → ℝ} (hk : ∀ j,0<k j) (t : ℝ) :
    HasDerivAt (fun u => mean c (cell k (Real.exp u)))
      (activity c (cell k (Real.exp t))) t := by
  apply HasDerivAt.fun_sum
  intro j hj
  simpa only [mul_assoc] using (log_cell_derivative hk t j).const_mul (c j)

lemma activity_log_derivative {k c : J → ℝ} (hk : ∀ j,0<k j) (t : ℝ) :
    HasDerivAt (fun u => activity c (cell k (Real.exp u)))
      (activity c (cell k (Real.exp t))-2*leftMoment c (cell k (Real.exp t))) t := by
  have hd : ∀ j ∈ (Finset.univ : Finset J),
      HasDerivAt (fun u => c j*cell k (Real.exp u) j*(1-cell k (Real.exp u) j))
        (c j*cell k (Real.exp t) j*(1-cell k (Real.exp t) j)*
          (1-2*cell k (Real.exp t) j)) t := by
    intro j hj
    have hh := ((log_cell_derivative hk t j).const_mul (c j)).mul
      ((hasDerivAt_const t (1:ℝ)).sub (log_cell_derivative hk t j))
    convert hh using 1 <;> simp only [Pi.sub_apply] <;> ring
  have he : (∑ j,c j*cell k (Real.exp t) j*(1-cell k (Real.exp t) j)*
      (1-2*cell k (Real.exp t) j)) =
      activity c (cell k (Real.exp t))-2*leftMoment c (cell k (Real.exp t)) := by
    unfold activity leftMoment
    rw [Finset.mul_sum,← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  have hh := HasDerivAt.fun_sum hd
  rw [he] at hh
  exact hh

/-- Exact derivative of the SAME fixed physical damping function. -/
theorem actual_damping_derivative {k c : J → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) :
    HasDerivAt (fun u => fraction k c (Real.exp u))
      (slope c (cell k (Real.exp t))) t := by
  let P := cell k (Real.exp t)
  have hP : ∀ j,0<P j ∧ P j<1 := fun j => cell_bounds hk (Real.exp_pos t) j
  obtain ⟨hp,hp1⟩ := mean_bounds hc hcs hP
  have hM : 0<mean c P*(1-mean c P) := mul_pos hp (sub_pos.mpr hp1)
  have hdP := mean_log_derivative (c:=c) hk t
  have hdM := hdP.mul ((hasDerivAt_const t (1:ℝ)).sub hdP)
  have hdA := activity_log_derivative (c:=c) hk t
  have hh := (hasDerivAt_const t (1:ℝ)).sub (hdA.div hdM (ne_of_gt hM))
  have hfun : (fun u => fraction k c (Real.exp u))=
      (fun u => 1-activity c (cell k (Real.exp u))/
        (mean c (cell k (Real.exp u))*(1-mean c (cell k (Real.exp u))))) := by
    funext u
    exact (actual_damping hk hc hcs (Real.exp_pos u)).symm
  rw [hfun]
  convert hh using 1
  dsimp [slope]
  ring

theorem actual_damping_derivative_bound {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (t : ℝ) :
    |deriv (fun u => fraction k c (Real.exp u)) t|≤
      fraction k c (Real.exp t)*(1-fraction k c (Real.exp t)) := by
  rw [(actual_damping_derivative hk hc hcs t).deriv]
  rw [← actual_damping hk hc hcs (Real.exp_pos t)]
  exact slope_bound hc hcs (fun j => cell_bounds hk (Real.exp_pos t) j)

theorem actual_damping_derivative_quarter {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) (t : ℝ) :
    |deriv (fun u => fraction k c (Real.exp u)) t|≤1/4 := by
  rw [(actual_damping_derivative hk hc hcs t).deriv]
  exact slope_quarter_bound hc hcs (fun j => cell_bounds hk (Real.exp_pos t) j)

#print axioms actual_damping
#print axioms actual_damping_derivative
#print axioms actual_damping_derivative_bound
#print axioms actual_damping_derivative_quarter
end
end BDRS.TwoRow.Elasticity
