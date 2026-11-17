import LogisticBasics
import ActualElasticity

namespace BDRS.BalancedForce
open BDRS.TwoRow BDRS.TwoRow.Bernoulli
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I]

def force (k c : I → ℝ) (t : ℝ) : ℝ := logitProbability k c t
def forceSlope (k c : I → ℝ) (t : ℝ) : ℝ := 1-fraction k c (Real.exp t)
def forceCurvature (k c : I → ℝ) (t : ℝ) : ℝ :=
  -BDRS.TwoRow.Elasticity.slope c (cell k (Real.exp t))

lemma force_derivative {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : HasDerivAt (force k c) (forceSlope k c t) t :=
  BDRS.TwoRow.Bernoulli.logit_derivative hk hc hcs

lemma forceSlope_pos {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) : 0<forceSlope k c t := by
  have hh:=fraction_bounds hk hc hcs (Real.exp_pos t)
  unfold forceSlope
  linarith

lemma forceSlope_lt_one {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (t : ℝ) : forceSlope k c t<1 := by
  obtain ⟨hp,hp1⟩:=probability_bounds hk hc hcs (Real.exp_pos t)
  have hv:=variance_pos hk hc hcs (Real.exp_pos t) hne
  have hf : 0<fraction k c (Real.exp t) :=
    div_pos hv (mul_pos hp (sub_pos.2 hp1))
  unfold forceSlope
  linarith

lemma force_strictMono {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) : StrictMono (force k c) :=
  strictMono_of_hasDerivAt_pos (force_derivative hk hc hcs) (forceSlope_pos hk hc hcs)

lemma force_continuous {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) : Continuous (force k c) :=
  continuous_iff_continuousAt.2 (fun t=>(force_derivative hk hc hcs t).continuousAt)

lemma forceSlope_derivative {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) :
    HasDerivAt (forceSlope k c) (forceCurvature k c t) t := by
  have hh:=(hasDerivAt_const t (1:ℝ)).sub
    (BDRS.TwoRow.Elasticity.actual_damping_derivative hk hc hcs t)
  convert hh using 1
  · rfl
  · unfold forceCurvature
    ring

lemma forceSlope_continuous {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) : Continuous (forceSlope k c) :=
  continuous_iff_continuousAt.2 (fun t=>(forceSlope_derivative hk hc hcs t).continuousAt)

lemma forceCurvature_bound {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (t : ℝ) :
    |forceCurvature k c t|≤forceSlope k c t*(1-forceSlope k c t) := by
  have hh:=BDRS.TwoRow.Elasticity.actual_damping_derivative_bound hk hc hcs t
  rw [(BDRS.TwoRow.Elasticity.actual_damping_derivative hk hc hcs t).deriv] at hh
  convert hh using 1
  · simp only [forceCurvature,abs_neg]
  · unfold forceSlope
    ring

lemma forceSlope_logit_lipschitz {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (s t : ℝ) :
    |logit (forceSlope k c t)-logit (forceSlope k c s)|≤|t-s| := by
  have hd : ∀ u,HasDerivAt (fun u=>logit (forceSlope k c u))
      (forceCurvature k c u/(forceSlope k c u*(1-forceSlope k c u))) u := by
    intro u
    have hh:=(logit_derivative (forceSlope_pos hk hc hcs u)
      (forceSlope_lt_one hk hc hcs hne u)).comp u (forceSlope_derivative hk hc hcs u)
    convert hh using 1
    · rfl
    · ring
  have hb : ∀ u,|forceCurvature k c u/(forceSlope k c u*(1-forceSlope k c u))|≤1 := by
    intro u
    have hp : 0<forceSlope k c u*(1-forceSlope k c u) :=
      mul_pos (forceSlope_pos hk hc hcs u) (sub_pos.2 (forceSlope_lt_one hk hc hcs hne u))
    rw [abs_div,abs_of_pos hp]
    exact (div_le_one hp).2 (forceCurvature_bound hk hc hcs u)
  have hh:=Convex.norm_image_sub_le_of_norm_deriv_le (s:=Set.univ)
    (f:=fun u=>logit (forceSlope k c u))
    (fun u _=>(hd u).differentiableAt)
    (fun u _=>by rw [(hd u).deriv];simpa only [Real.norm_eq_abs] using hb u)
    (convex_univ : Convex ℝ (Set.univ : Set ℝ)) (Set.mem_univ s) (Set.mem_univ t)
  simpa only [Real.norm_eq_abs,one_mul] using hh

lemma forceSlope_transport {k c : I → ℝ} (hk : ∀ j,0<k j) (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hne : ∃ i j,k i≠k j) (s t : ℝ) :
    forceSlope k c t≤logistic (logit (forceSlope k c s)+|t-s|) := by
  have hh:=forceSlope_logit_lipschitz hk hc hcs hne s t
  have he : logit (forceSlope k c t)≤logit (forceSlope k c s)+|t-s| :=
    by linarith [(abs_le.1 hh).2]
  have hm:=logistic_strictMono.monotone he
  rw [logistic_logit (forceSlope_pos hk hc hcs t) (forceSlope_lt_one hk hc hcs hne t)] at hm
  exact hm

#print axioms force_derivative
#print axioms forceCurvature_bound
#print axioms forceSlope_logit_lipschitz
#print axioms forceSlope_transport
end
end BDRS.BalancedForce
