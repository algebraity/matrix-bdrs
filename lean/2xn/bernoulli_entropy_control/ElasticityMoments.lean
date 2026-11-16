import BernoulliResponse

namespace BDRS.TwoRow.Elasticity
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

def mean (c P : J → ℝ) : ℝ := ∑ j,c j*P j
def activity (c P : J → ℝ) : ℝ := ∑ j,c j*P j*(1-P j)
def leftMoment (c P : J → ℝ) : ℝ := ∑ j,c j*(P j)^2*(1-P j)
def rightMoment (c P : J → ℝ) : ℝ := ∑ j,c j*P j*(1-P j)^2
def damping (c P : J → ℝ) : ℝ := 1-activity c P/(mean c P*(1-mean c P))
def slope (c P : J → ℝ) : ℝ :=
  (-(activity c P-2*leftMoment c P)*(mean c P*(1-mean c P))+
    (activity c P)^2*(1-2*mean c P))/(mean c P*(1-mean c P))^2

lemma mean_bounds {c P : J → ℝ} (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hP : ∀ j,0<P j ∧ P j<1) : 0<mean c P ∧ mean c P<1 := by
  have hp : 0<mean c P := Finset.sum_pos
    (fun j _ => mul_pos (hc j) (hP j).1) Finset.univ_nonempty
  have hh : 0<∑ j,c j*(1-P j) := Finset.sum_pos
    (fun j _ => mul_pos (hc j) (sub_pos.mpr (hP j).2)) Finset.univ_nonempty
  have he : (∑ j,c j*(1-P j))=1-mean c P := by
    simp only [mul_sub,mul_one,Finset.sum_sub_distrib,hcs,mean]
  rw [he] at hh
  exact ⟨hp,by linarith⟩

lemma activity_pos {c P : J → ℝ} (hc : ∀ j,0<c j) (hP : ∀ j,0<P j ∧ P j<1) :
    0<activity c P := Finset.sum_pos
  (fun j _ => mul_pos (mul_pos (hc j) (hP j).1) (sub_pos.mpr (hP j).2))
  Finset.univ_nonempty

lemma activity_identity (c P : J → ℝ) :
    activity c P=mean c P-∑ j,c j*(P j)^2 := by
  unfold activity mean
  rw [← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  ring

lemma moments_sum (c P : J → ℝ) : leftMoment c P+rightMoment c P=activity c P := by
  unfold leftMoment rightMoment activity
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  ring

lemma activity_le {c P : J → ℝ} (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1) :
    activity c P≤mean c P*(1-mean c P) := by
  have hh := BDRS.TwoColumn.variance_nonneg (r:=c) (a:=P) hc
  simp only [BDRS.TwoColumn.mass,hcs,one_mul] at hh
  rw [activity_identity]
  change 0≤(∑ i,c i*P i^2)-(mean c P)^2 at hh
  nlinarith

/-- The two tilted variances supply both sharp damping-derivative bounds. -/
theorem cauchy_moment_bounds {c P : J → ℝ} (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hP : ∀ j,0<P j ∧ P j<1) :
    (activity c P)^2≤(1-mean c P)*leftMoment c P ∧
      (activity c P)^2≤mean c P*rightMoment c P := by
  have h1 := BDRS.TwoColumn.variance_nonneg (r:=fun j => c j*(1-P j)) (a:=P)
    (fun j => mul_pos (hc j) (sub_pos.mpr (hP j).2))
  have h2 := BDRS.TwoColumn.variance_nonneg (r:=fun j => c j*P j) (a:=fun j => 1-P j)
    (fun j => mul_pos (hc j) (hP j).1)
  have hm1 : BDRS.TwoColumn.mass (fun j => c j*(1-P j))=1-mean c P := by
    simp only [BDRS.TwoColumn.mass,mul_sub,mul_one,Finset.sum_sub_distrib,hcs,mean]
  have hs1 : (∑ j,c j*(1-P j)*(P j)^2)=leftMoment c P := by
    unfold leftMoment
    apply Finset.sum_congr rfl
    intro j hj
    ring
  have ha1 : (∑ j,c j*(1-P j)*P j)=activity c P := by
    unfold activity
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [hm1,hs1,ha1] at h1
  change 0≤mean c P*rightMoment c P-(activity c P)^2 at h2
  constructor <;> linarith

lemma rate_sandwich {p m u v : ℝ} (hp : 0<p) (hp1 : p<1)
    (huv : u+v=m) (hu : m^2≤(1-p)*u) (hv : m^2≤p*v) :
    |(-(m-2*u)*(p*(1-p))+m^2*(1-2*p))/(p*(1-p))^2|≤
      (1-m/(p*(1-p)))*(1-(1-m/(p*(1-p)))) := by
  let M := p*(1-p)
  let N := -(m-2*u)*M+m^2*(1-2*p)
  have hM : 0<M := mul_pos hp (sub_pos.mpr hp1)
  have he1 : N+(M-m)*m=2*p*((1-p)*u-m^2) := by dsimp [N,M]; ring
  have he2 : (M-m)*m-N=2*(1-p)*(p*v-m^2) := by
    rw [show v=m-u by linarith]
    dsimp [N,M]
    ring
  have hN : |N|≤(M-m)*m := by
    apply abs_le.mpr
    have h1 := mul_nonneg (by positivity : 0≤2*p) (sub_nonneg.mpr hu)
    have h2 := mul_nonneg (by positivity : 0≤2*(1-p)) (sub_nonneg.mpr hv)
    constructor <;> linarith
  change |N/M^2|≤(1-m/M)*(1-(1-m/M))
  calc
    |N/M^2|=|N|/M^2 := by rw [abs_div,abs_of_pos (sq_pos_of_pos hM)]
    _ ≤((M-m)*m)/M^2 := div_le_div_of_nonneg_right hN (sq_nonneg M)
    _ =(1-m/M)*(1-(1-m/M)) := by field_simp [ne_of_gt hM] <;> ring

theorem damping_range {c P : J → ℝ} (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hP : ∀ j,0<P j ∧ P j<1) :
    0≤damping c P ∧ damping c P<1 := by
  obtain ⟨hp,hp1⟩ := mean_bounds hc hcs hP
  have hM := mul_pos hp (sub_pos.mpr hp1)
  have hm := activity_pos hc hP
  have hle := (div_le_one hM).mpr (activity_le hc hcs (P:=P))
  have hpos := div_pos hm hM
  unfold damping
  constructor <;> linarith

theorem slope_bound {c P : J → ℝ} (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hP : ∀ j,0<P j ∧ P j<1) :
    |slope c P|≤damping c P*(1-damping c P) := by
  obtain ⟨hp,hp1⟩ := mean_bounds hc hcs hP
  obtain ⟨hu,hv⟩ := cauchy_moment_bounds hc hcs hP
  exact rate_sandwich hp hp1 (moments_sum c P) hu hv

theorem slope_quarter_bound {c P : J → ℝ} (hc : ∀ j,0<c j)
    (hcs : ∑ j,c j=1) (hP : ∀ j,0<P j ∧ P j<1) : |slope c P|≤1/4 := by
  have hh := slope_bound hc hcs hP
  nlinarith [sq_nonneg (damping c P-1/2)]

#print axioms cauchy_moment_bounds
#print axioms slope_bound
#print axioms slope_quarter_bound
end
end BDRS.TwoRow.Elasticity
