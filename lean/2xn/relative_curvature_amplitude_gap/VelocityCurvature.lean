import ElasticityCurvature

namespace BDRS.RelativeAmplitude
noncomputable section
set_option maxHeartbeats 0

def tilt (a b v : ℝ) : ℝ := b*Real.exp (-v)/(a+b*Real.exp (-v))
def beta (A B C v : ℝ) : ℝ := tilt B C v-tilt A B v
def betaSlope (A B C v : ℝ) : ℝ :=
  beta A B C v*(tilt B C v+tilt A B v-1)
def response (A B C v : ℝ) : ℝ :=
  Real.log (A+B*Real.exp (-v))-Real.log (B+C*Real.exp (-v))-
    Real.log (A+B)+Real.log (B+C)
def velocityEta (A B C v : ℝ) : ℝ := beta A B C v*(1-beta A B C v)

lemma tilt_bounds {a b : ℝ} (ha : 0<a) (hb : 0<b) (v : ℝ) :
    0<tilt a b v ∧ tilt a b v<1 := by
  have he := Real.exp_pos (-v)
  have hd : 0<a+b*Real.exp (-v) := by positivity
  exact ⟨div_pos (mul_pos hb he) hd,(div_lt_one hd).mpr (by linarith)⟩

lemma tilt_derivative {a b : ℝ} (ha : 0<a) (hb : 0<b) (v : ℝ) :
    HasDerivAt (tilt a b) (-tilt a b v*(1-tilt a b v)) v := by
  have hd : 0<a+b*Real.exp (-v) := by positivity
  have he : HasDerivAt (fun u : ℝ => Real.exp (-u)) (-Real.exp (-v)) v := by
    simpa using (hasDerivAt_id v).neg.exp
  have hh := (he.const_mul b).div ((he.const_mul b).const_add a) (ne_of_gt hd)
  convert hh using 1
  · rfl
  · dsimp [tilt]
    field_simp [ne_of_gt hd] <;> ring

lemma beta_identity {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C) (v : ℝ) :
    beta A B C v=Real.exp (-v)*(A*C-B^2)/
      ((B+C*Real.exp (-v))*(A+B*Real.exp (-v))) := by
  have hd1 : 0<B+C*Real.exp (-v) := by positivity
  have hd2 : 0<A+B*Real.exp (-v) := by positivity
  unfold beta tilt
  field_simp [ne_of_gt hd1,ne_of_gt hd2] <;> ring

lemma beta_bounds {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (v : ℝ) : 0≤beta A B C v ∧ beta A B C v<1 := by
  obtain ⟨hP,hP1⟩ := tilt_bounds hB hC v
  obtain ⟨hQ,hQ1⟩ := tilt_bounds hA hB v
  have hnn : 0≤beta A B C v := by
    rw [beta_identity hA hB hC v]
    exact div_nonneg (mul_nonneg (Real.exp_pos _).le (sub_nonneg.mpr hAC))
      (by positivity)
  exact ⟨hnn,by unfold beta; linarith⟩

lemma beta_derivative {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C) (v : ℝ) :
    HasDerivAt (beta A B C) (betaSlope A B C v) v := by
  have hh := (tilt_derivative hB hC v).sub (tilt_derivative hA hB v)
  convert hh using 1
  · rfl
  · dsimp [betaSlope,beta]
    ring

lemma beta_derivative_bound {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (v : ℝ) : |betaSlope A B C v|≤velocityEta A B C v := by
  obtain ⟨hP,hP1⟩ := tilt_bounds hB hC v
  obtain ⟨hQ,hQ1⟩ := tilt_bounds hA hB v
  obtain ⟨hb,hb1⟩ := beta_bounds hA hB hC hAC v
  have hh : |tilt B C v+tilt A B v-1|≤1-beta A B C v := by
    apply abs_le.mpr
    dsimp [beta]
    constructor <;> linarith
  dsimp only [betaSlope,velocityEta]
  rw [abs_mul,abs_of_nonneg hb]
  exact mul_le_mul_of_nonneg_left hh hb

lemma response_derivative {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C) (v : ℝ) :
    HasDerivAt (response A B C) (beta A B C v) v := by
  have hd1 : 0<A+B*Real.exp (-v) := by positivity
  have hd2 : 0<B+C*Real.exp (-v) := by positivity
  have he : HasDerivAt (fun u : ℝ => Real.exp (-u)) (-Real.exp (-v)) v := by
    simpa using (hasDerivAt_id v).neg.exp
  have hh := ((((he.const_mul B).const_add A).log (ne_of_gt hd1)).sub
    (((he.const_mul C).const_add B).log (ne_of_gt hd2))).sub_const (Real.log (A+B))
  have ht := hh.add_const (Real.log (B+C))
  convert ht using 1
  · rfl
  · dsimp [beta,tilt]
    ring

lemma velocityEta_nonneg {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (v : ℝ) : 0≤velocityEta A B C v := by
  obtain ⟨hb,hb1⟩ := beta_bounds hA hB hC hAC v
  exact mul_nonneg hb (by linarith)

lemma velocityEta_derivative {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C) (v : ℝ) :
    HasDerivAt (velocityEta A B C)
      (betaSlope A B C v*(1-2*beta A B C v)) v := by
  have hd := beta_derivative hA hB hC v
  have hh := hd.mul ((hasDerivAt_const v (1:ℝ)).sub hd)
  convert hh using 1
  · rfl
  · dsimp only [Pi.sub_apply]
    ring

lemma velocityEta_derivative_bound {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (v : ℝ) :
    |betaSlope A B C v*(1-2*beta A B C v)|≤velocityEta A B C v := by
  obtain ⟨hb,hb1⟩ := beta_bounds hA hB hC hAC v
  have hh : |1-2*beta A B C v|≤1 := by
    apply abs_le.mpr
    constructor <;> linarith
  rw [abs_mul]
  exact (mul_le_mul (beta_derivative_bound hA hB hC hAC v) hh (abs_nonneg _)
    (velocityEta_nonneg hA hB hC hAC v)).trans_eq (mul_one _)

theorem velocityEta_transport {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (s v : ℝ) :
    velocityEta A B C v≤Real.exp |v-s| * velocityEta A B C s :=
  BDRS.TwoRow.Elasticity.nonnegative_relative_transport
    (fun u => velocityEta_derivative hA hB hC u)
    (velocityEta_nonneg hA hB hC hAC)
    (velocityEta_derivative_bound hA hB hC hAC) s v

theorem response_curvature {A B C : ℝ} (hA : 0<A) (hB : 0<B) (hC : 0<C)
    (hAC : B^2≤A*C) (v : ℝ) :
    |deriv (deriv (response A B C)) v|≤
      Real.exp |v| * (beta A B C 0*(1-beta A B C 0)) := by
  have hfun : deriv (response A B C)=beta A B C := by
    funext u
    exact (response_derivative hA hB hC u).deriv
  rw [hfun,(beta_derivative hA hB hC v).deriv]
  exact (beta_derivative_bound hA hB hC hAC v).trans
    (by simpa only [sub_zero,velocityEta] using velocityEta_transport hA hB hC hAC 0 v)

#print axioms beta_derivative_bound
#print axioms velocityEta_transport
#print axioms response_curvature
end
end BDRS.RelativeAmplitude
