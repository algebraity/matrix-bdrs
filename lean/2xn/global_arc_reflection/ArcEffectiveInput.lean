import ArcMeanInverse
import ArcMatch

namespace BDRS.GlobalArc
open Filter Set
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J)

def ordinaryInverse (a : ℝ) : ℝ :=
  Real.exp (P.meanIso.symm (Real.log (1-a)-Real.log a))-1
def matched (x y : ℝ) : ℝ := P.ordinaryInverse (P.rawMean x y)

lemma ordinaryInverse_domain (a : ℝ) : -1<P.ordinaryInverse a := by
  unfold ordinaryInverse
  linarith [Real.exp_pos (P.meanIso.symm (Real.log (1-a)-Real.log a))]

lemma ordinaryInverse_match {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    P.M (P.ordinaryInverse a)=a :=
  P.meanIso_inverse_match ha ha1

lemma ordinaryInverse_M {x : ℝ} (hx : -1<x) : P.ordinaryInverse (P.M x)=x := by
  let w:=Real.log (1+x)
  have he : Real.exp w-1=x := by
    dsimp [w]
    rw [Real.exp_log (by linarith : 0<1+x)]
    ring
  have hz : Real.log (1-P.M x)-Real.log (P.M x)=P.meanOdds w := by
    dsimp [meanOdds,meanW]
    rw [he]
  unfold ordinaryInverse
  rw [hz]
  change Real.exp (P.meanIso.symm (P.meanIso w))-1=x
  rw [P.meanIso.symm_apply_apply]
  exact he

lemma ordinaryInverse_continuousAt {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    ContinuousAt P.ordinaryInverse a := by
  have hsub : ContinuousAt (fun z : ℝ=>1-z) a :=
    continuousAt_const.sub continuousAt_id
  have hlog : ContinuousAt (fun z : ℝ=>Real.log (1-z)-Real.log z) a :=
    ((Real.continuousAt_log (ne_of_gt (sub_pos.2 ha1))).comp
      (f:=fun z : ℝ=>1-z) hsub).sub (Real.continuousAt_log (ne_of_gt ha))
  have hi:=P.meanIso.symm.continuous.continuousAt.comp
    (f:=fun z : ℝ=>Real.log (1-z)-Real.log z) hlog
  exact (Real.continuous_exp.continuousAt.comp hi).sub continuousAt_const

lemma ordinaryInverse_derivative {a : ℝ} (ha : 0<a) (ha1 : a<1) :
    HasDerivAt P.ordinaryInverse
      (-(P.H (P.ordinaryInverse a))^2/P.G (P.ordinaryInverse a)) a := by
  let R:=P.ordinaryInverse a
  have hR : -1<R := P.ordinaryInverse_domain a
  have hn : -P.G R/(P.H R)^2≠0 :=
    div_ne_zero (neg_ne_zero.2 (ne_of_gt (P.G_pos hR)))
      (pow_ne_zero 2 (ne_of_gt (P.H_pos hR)))
  have he : ∀ᶠ b in 𝓝 a,P.M (P.ordinaryInverse b)=b := by
    filter_upwards [isOpen_Ioo.mem_nhds (show a∈Ioo (0:ℝ) 1 from ⟨ha,ha1⟩)] with b hb
    exact P.ordinaryInverse_match hb.1 hb.2
  have hh:=(P.M_derivative hR).of_local_left_inverse
    (P.ordinaryInverse_continuousAt ha ha1) hn he
  convert hh using 1
  dsimp [R]
  field_simp [ne_of_gt (P.G_pos hR),ne_of_gt (P.H_pos hR)]
  <;>ring

lemma matched_domain (x y : ℝ) : -1<P.matched x y :=
  P.ordinaryInverse_domain (P.rawMean x y)

lemma matched_match {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    P.M (P.matched x y)=P.rawMean x y :=
  P.ordinaryInverse_match (P.rawMean_bounds hx hy).1 (P.rawMean_bounds hx hy).2

lemma matched_self {x : ℝ} (hx : -1<x) : P.matched x x=x := by
  unfold matched
  rw [P.rawMean_self hx,P.ordinaryInverse_M hx]

lemma matched_ne_current {x y : ℝ} (hx : -1<x) (hy : -1<y) (hne : y≠x) :
    P.matched x y≠x := by
  intro hh
  have hm:=P.matched_match hx hy
  rw [hh,←P.rawMean_self hx] at hm
  exact hne ((P.rawMean_strictMonoOn hx).injOn hy hx hm.symm)

lemma matched_lag_derivative {x y : ℝ} (hx : -1<x) (hy : -1<y) :
    HasDerivAt (P.matched x)
      (-P.G x/((P.tiltNormalizer x y (P.matched x y))^2*P.G (P.matched x y))) y := by
  have hb:=P.rawMean_bounds hx hy
  have hh:=(P.ordinaryInverse_derivative hb.1 hb.2).comp y
    (P.rawMean_lag_derivative hx hy)
  convert hh using 1
  · rfl
  · have hR:=P.matched_domain x y
    rw [P.tiltNormalizer_matched hx hy hR (P.matched_match hx hy)]
    change -P.G x/((P.N x y/P.H (P.matched x y))^2*P.G (P.matched x y))=
      (-(P.H (P.matched x y))^2/P.G (P.matched x y))*(P.G x/(P.N x y)^2)
    field_simp [ne_of_gt (P.N_pos hx hy),ne_of_gt (P.H_pos hR),ne_of_gt (P.G_pos hR)]
    <;>ring

#print axioms ordinaryInverse_match
#print axioms ordinaryInverse_derivative
#print axioms matched_match
#print axioms matched_ne_current
#print axioms matched_lag_derivative
end Model
end
end BDRS.GlobalArc
