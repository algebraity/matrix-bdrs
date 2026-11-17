import MixedChordTurnPayments
import MixedArcSpeed

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

def chordSpeedWork (e q v : ℝ) : ℝ :=
  R.chordEnergy P (R.speedOutput P e q v) q-R.chordEnergy P q (P.speedLag e q v)

lemma chordSpeedWork_derivative (e q v : ℝ) :
    HasDerivAt (R.chordSpeedWork P e q)
      (e*(R.speedCoupling P e q v*P.chordProjection q (P.speedMatch e q v) (R.speedOutput P e q v)-
        P.chordProjection (P.speedLag e q v) q (P.speedLag e q v))) v :=by
  have hout:=(R.chordEnergy_output_derivative P q
    (show R.speedOutput P e q v∈R.implicitInterval P from ⟨P.speedMatch e q v,rfl⟩)).comp v
      (R.speedOutput_derivative P e q v)
  have hlag : HasDerivAt (P.speedLag e q) (-e) v :=by
    convert (hasDerivAt_const v q).sub ((hasDerivAt_id v).const_mul e) using 1
    · funext s
      rfl
    · simp
  have hin:=((P.chordKinetic_derivative_second q (P.speedLag e q v)).comp v hlag).const_add
    (R.chordPotential P q)
  have hh:=hout.sub hin
  convert hh using 1
  · rfl
  · have hi : R.implicitInverse P (R.speedOutput P e q v)=P.speedMatch e q v :=
      R.implicitInverse_apply P _
    rw [hi]
    ring

lemma chord_nonturn_work_right {q r : ℝ} (hr : r<q)
    (hs : q≤R.arcDiagonal P (P.reflection q r)) :
    R.arcSlope P (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection q (P.reflection q r) (R.arcDiagonal P (P.reflection q r))-
      P.chordProjection r q r<0 :=by
  obtain ⟨theta,ht0,ht1,hE⟩:=P.reflection_damped q r
  have hU : q≤P.reflection q r :=by nlinarith
  have hlen : P.reflection q r-q≤q-r :=by nlinarith
  have htransport:=R.actual_projected_kernel_bound_right P q r hU (hr.le.trans hs)
  have hlength:=P.chordProjection_length_comparison_right hr.le hU hlen
  have hh:=mul_le_mul_of_nonneg_left hlength R.correlationRate_bounds.1.le
  have hp:=P.chordProjection_pos hr r
  have hstrict:=mul_pos (sub_pos.2 R.correlationRate_bounds.2) hp
  linarith

lemma chord_nonturn_work_left {q r : ℝ} (hr : q<r)
    (hs : R.arcDiagonal P (P.reflection q r)≤q) :
    R.arcSlope P (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection (P.reflection q r) q (R.arcDiagonal P (P.reflection q r))-
      P.chordProjection q r r<0 :=by
  obtain ⟨theta,ht0,ht1,hE⟩:=P.reflection_damped q r
  have hU : P.reflection q r≤q :=by nlinarith
  have hlen : q-P.reflection q r≤r-q :=by nlinarith
  have htransport:=R.actual_projected_kernel_bound_left P q r hU (hs.trans hr.le)
  have hlength:=P.chordProjection_length_comparison_left hU hr.le hlen
  have hh:=mul_le_mul_of_nonneg_left hlength R.correlationRate_bounds.1.le
  have hp:=P.chordProjection_pos hr r
  have hstrict:=mul_pos (sub_pos.2 R.correlationRate_bounds.2) hp
  linarith

/-- Strict finite-speed loss for EVERY nonturn, including inward output beyond the matched input. -/
theorem chordSpeedWork_derivative_nonturn {e v : ℝ} (he : e=1 ∨ e=-1) (q : ℝ) (hv : 0<v)
    (hs : 0≤e*(R.speedOutput P e q v-q)) : deriv (R.chordSpeedWork P e q) v<0 :=by
  rw [(R.chordSpeedWork_derivative P e q v).deriv]
  rcases he with rfl|rfl
  · have hr : P.speedLag 1 q v<q :=by dsimp [speedLag];linarith
    have hs' : q≤R.arcDiagonal P (P.reflection q (P.speedLag 1 q v)) :=by
      change 0≤1*(R.arcDiagonal P (P.reflection q (P.speedLag 1 q v))-q) at hs
      linarith
    simpa only [one_mul,speedCoupling,speedMatch,speedOutput] using R.chord_nonturn_work_right P hr hs'
  · have hr : q<P.speedLag (-1) q v :=by dsimp [speedLag];linarith
    have hs' : R.arcDiagonal P (P.reflection q (P.speedLag (-1) q v))≤q :=by
      change 0≤(-1)*(R.arcDiagonal P (P.reflection q (P.speedLag (-1) q v))-q) at hs
      linarith
    have hh:=R.chord_nonturn_work_left P hr hs'
    have ho:=P.chordProjection_reverse (P.speedMatch (-1) q v) q (R.speedOutput P (-1) q v)
    have hi:=P.chordProjection_reverse q (P.speedLag (-1) q v) (P.speedLag (-1) q v)
    dsimp only [speedCoupling,speedMatch,speedOutput] at *
    rw [ho,hi]
    linarith

lemma chordSpeedWork_continuous (e q : ℝ) : Continuous (R.chordSpeedWork P e q) :=
  continuous_iff_continuousAt.2 (fun v=>(R.chordSpeedWork_derivative P e q v).continuousAt)

lemma chordSpeedWork_nonturn_strictAntiOn {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a b : ℝ} (ha : 0≤a)
    (hs : ∀ t∈Icc a b,0≤e*(R.speedOutput P e q t-q)) :
    StrictAntiOn (R.chordSpeedWork P e q) (Icc a b) :=by
  apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (R.chordSpeedWork_continuous P e q).continuousOn
  intro t ht
  have ht' : t∈Ioo a b :=by simpa using ht
  exact R.chordSpeedWork_derivative_nonturn P he q (ha.trans_lt ht'.1) (hs t ⟨ht'.1.le,ht'.2.le⟩)

lemma chordSpeedWork_at_zero (e q : ℝ) :
    R.chordSpeedWork P e q 0=R.chordEnergy P (R.arcDiagonal P q) q-R.chordPotential P q :=by
  simp [chordSpeedWork,speedLag,R.speedOutput_zero P,R.chordEnergy_self P]

lemma chordSpeedWork_at_current {e : ℝ} (q a : ℝ) (ha : R.speedOutput P e q a=q) :
    R.chordSpeedWork P e q a=-P.chordKinetic q (P.speedLag e q a) :=by
  unfold chordSpeedWork chordEnergy
  rw [ha,P.chordKinetic_self]
  ring

theorem chordSpeedWork_nonturn {e : ℝ} (he : e=1 ∨ e=-1) {q v : ℝ}
    (hq : q∈R.implicitInterval P) (hv : 0<v)
    (hout : 0<e*(R.speedOutput P e q v-q)) : R.chordSpeedWork P e q v<0 :=by
  by_cases hstart : 0≤e*(R.arcDiagonal P q-q)
  · have hnonturn : ∀ t∈Icc (0:ℝ) v,0≤e*(R.speedOutput P e q t-q) :=by
      intro t ht
      have hm:=R.speedOutput_oriented_mono P he q ht.1
      rw [R.speedOutput_zero P] at hm
      nlinarith
    have hm:=R.chordSpeedWork_nonturn_strictAntiOn P he q (by norm_num : (0:ℝ)≤0) hnonturn
    have hh:=hm (left_mem_Icc.2 hv.le) (right_mem_Icc.2 hv.le) hv
    rw [R.chordSpeedWork_at_zero P] at hh
    linarith [R.chord_rest_nonincrease P hq]
  · have h0 : e*R.speedOutput P e q 0≤e*q :=by rw [R.speedOutput_zero P];nlinarith
    have h1 : e*q≤e*R.speedOutput P e q v :=by nlinarith
    obtain ⟨a,ha,houta⟩:=R.speedOutput_threshold P he q q hv.le h0 h1
    have hav : a<v :=by
      rcases lt_or_eq_of_le ha.2 with h|h
      · exact h
      · rw [h] at houta
        rw [houta] at hout
        simp at hout
    have hnonturn : ∀ t∈Icc a v,0≤e*(R.speedOutput P e q t-q) :=by
      intro t ht
      have hm:=R.speedOutput_oriented_mono P he q ht.1
      rw [houta] at hm
      nlinarith
    have hm:=R.chordSpeedWork_nonturn_strictAntiOn P he q ha.1 hnonturn
    have hh:=hm (left_mem_Icc.2 ha.2) (right_mem_Icc.2 ha.2) hav
    rw [R.chordSpeedWork_at_current P q a houta] at hh
    linarith [P.chordKinetic_nonneg q (P.speedLag e q a)]

#print axioms chordSpeedWork_derivative
#print axioms chordSpeedWork_derivative_nonturn
#print axioms chordSpeedWork_nonturn
end Response
end
end BDRS.RankTwoArc
