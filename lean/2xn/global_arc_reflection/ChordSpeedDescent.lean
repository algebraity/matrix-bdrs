import ChordTurnPayments
import ImplicitWorkOrder

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def chordSpeedWork (e q v : ℝ) : ℝ :=
  P.chordEnergy R (P.speedOutput R e q v) q-P.chordEnergy R q (P.speedLag e q v)

lemma chordSpeedWork_derivative (e q v : ℝ) :
    HasDerivAt (P.chordSpeedWork R e q)
      (e*(P.speedCoupling R e q v*P.chordProjection q (P.speedMatch e q v) (P.speedOutput R e q v)-
        P.chordProjection (P.speedLag e q v) q (P.speedLag e q v))) v :=by
  have hout:=(P.chordEnergy_output_derivative R q
    (show P.speedOutput R e q v∈P.implicitInterval R from ⟨P.speedMatch e q v,rfl⟩)).comp v
      (P.speedOutput_derivative R e q v)
  have hlag : HasDerivAt (P.speedLag e q) (-e) v :=by
    convert (hasDerivAt_const v q).sub ((hasDerivAt_id v).const_mul e) using 1
    · funext s
      rfl
    · simp
  have hin:=((P.chordKinetic_derivative_second q (P.speedLag e q v)).comp v hlag).const_add
    (P.chordPotential R q)
  have hh:=hout.sub hin
  convert hh using 1
  · rfl
  · have hi : P.implicitInverse R (P.speedOutput R e q v)=P.speedMatch e q v :=
      P.implicitInverse_apply R _
    rw [hi]
    ring

lemma chord_nonturn_work_right {q r : ℝ} (hr : r<q)
    (hs : q≤P.arcDiagonal R (P.reflection q r)) :
    P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection q (P.reflection q r) (P.arcDiagonal R (P.reflection q r))-
      P.chordProjection r q r<0 :=by
  obtain ⟨theta,ht0,ht1,hE⟩:=P.reflection_damped q r
  have hU : q≤P.reflection q r :=by nlinarith
  have hlen : P.reflection q r-q≤q-r :=by nlinarith
  have htransport:=P.actual_projected_kernel_bound_right R q r hU (hr.le.trans hs)
  have hlength:=P.chordProjection_length_comparison_right hr.le hU hlen
  have hh:=mul_le_mul_of_nonneg_left hlength R.correlationRate_bounds.1.le
  have hp:=P.chordProjection_pos hr r
  have hstrict:=mul_pos (sub_pos.2 R.correlationRate_bounds.2) hp
  linarith

lemma chord_nonturn_work_left {q r : ℝ} (hr : q<r)
    (hs : P.arcDiagonal R (P.reflection q r)≤q) :
    P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection (P.reflection q r) q (P.arcDiagonal R (P.reflection q r))-
      P.chordProjection q r r<0 :=by
  obtain ⟨theta,ht0,ht1,hE⟩:=P.reflection_damped q r
  have hU : P.reflection q r≤q :=by nlinarith
  have hlen : q-P.reflection q r≤r-q :=by nlinarith
  have htransport:=P.actual_projected_kernel_bound_left R q r hU (hs.trans hr.le)
  have hlength:=P.chordProjection_length_comparison_left hU hr.le hlen
  have hh:=mul_le_mul_of_nonneg_left hlength R.correlationRate_bounds.1.le
  have hp:=P.chordProjection_pos hr r
  have hstrict:=mul_pos (sub_pos.2 R.correlationRate_bounds.2) hp
  linarith

/-- Strict finite-speed loss for EVERY nonturn, including inward output beyond the matched input. -/
theorem chordSpeedWork_derivative_nonturn {e v : ℝ} (he : e=1 ∨ e=-1) (q : ℝ) (hv : 0<v)
    (hs : 0≤e*(P.speedOutput R e q v-q)) : deriv (P.chordSpeedWork R e q) v<0 :=by
  rw [(P.chordSpeedWork_derivative R e q v).deriv]
  rcases he with rfl|rfl
  · have hr : P.speedLag 1 q v<q :=by dsimp [speedLag];linarith
    have hs' : q≤P.arcDiagonal R (P.reflection q (P.speedLag 1 q v)) :=by
      change 0≤1*(P.arcDiagonal R (P.reflection q (P.speedLag 1 q v))-q) at hs
      linarith
    simpa only [one_mul,speedCoupling,speedMatch,speedOutput] using P.chord_nonturn_work_right R hr hs'
  · have hr : q<P.speedLag (-1) q v :=by dsimp [speedLag];linarith
    have hs' : P.arcDiagonal R (P.reflection q (P.speedLag (-1) q v))≤q :=by
      change 0≤(-1)*(P.arcDiagonal R (P.reflection q (P.speedLag (-1) q v))-q) at hs
      linarith
    have hh:=P.chord_nonturn_work_left R hr hs'
    have ho:=P.chordProjection_reverse (P.speedMatch (-1) q v) q (P.speedOutput R (-1) q v)
    have hi:=P.chordProjection_reverse q (P.speedLag (-1) q v) (P.speedLag (-1) q v)
    dsimp only [speedCoupling,speedMatch,speedOutput] at *
    rw [ho,hi]
    linarith

lemma chordSpeedWork_continuous (e q : ℝ) : Continuous (P.chordSpeedWork R e q) :=
  continuous_iff_continuousAt.2 (fun v=>(P.chordSpeedWork_derivative R e q v).continuousAt)

lemma chordSpeedWork_nonturn_strictAntiOn {e : ℝ} (he : e=1 ∨ e=-1) (q : ℝ)
    {a b : ℝ} (ha : 0≤a)
    (hs : ∀ t∈Icc a b,0≤e*(P.speedOutput R e q t-q)) :
    StrictAntiOn (P.chordSpeedWork R e q) (Icc a b) :=by
  apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (P.chordSpeedWork_continuous R e q).continuousOn
  intro t ht
  have ht' : t∈Ioo a b :=by simpa using ht
  exact P.chordSpeedWork_derivative_nonturn R he q (ha.trans_lt ht'.1) (hs t ⟨ht'.1.le,ht'.2.le⟩)

lemma chordSpeedWork_at_zero (e q : ℝ) :
    P.chordSpeedWork R e q 0=P.chordEnergy R (P.arcDiagonal R q) q-P.chordPotential R q :=by
  simp [chordSpeedWork,speedLag,P.speedOutput_zero,P.chordEnergy_self]

lemma chordSpeedWork_at_current {e : ℝ} (q a : ℝ) (ha : P.speedOutput R e q a=q) :
    P.chordSpeedWork R e q a=-P.chordKinetic q (P.speedLag e q a) :=by
  unfold chordSpeedWork chordEnergy
  rw [ha,P.chordKinetic_self]
  ring

theorem chordSpeedWork_nonturn {e : ℝ} (he : e=1 ∨ e=-1) {q v : ℝ}
    (hq : q∈P.implicitInterval R) (hv : 0<v)
    (hout : 0<e*(P.speedOutput R e q v-q)) : P.chordSpeedWork R e q v<0 :=by
  by_cases hstart : 0≤e*(P.arcDiagonal R q-q)
  · have hnonturn : ∀ t∈Icc (0:ℝ) v,0≤e*(P.speedOutput R e q t-q) :=by
      intro t ht
      have hm:=P.speedOutput_oriented_mono R he q ht.1
      rw [P.speedOutput_zero] at hm
      nlinarith
    have hm:=P.chordSpeedWork_nonturn_strictAntiOn R he q (by norm_num : (0:ℝ)≤0) hnonturn
    have hh:=hm (left_mem_Icc.2 hv.le) (right_mem_Icc.2 hv.le) hv
    rw [P.chordSpeedWork_at_zero] at hh
    linarith [P.chord_rest_nonincrease R hq]
  · have h0 : e*P.speedOutput R e q 0≤e*q :=by rw [P.speedOutput_zero];nlinarith
    have h1 : e*q≤e*P.speedOutput R e q v :=by nlinarith
    obtain ⟨a,ha,houta⟩:=P.speedOutput_threshold R he q q hv.le h0 h1
    have hav : a<v :=by
      rcases lt_or_eq_of_le ha.2 with h|h
      · exact h
      · rw [h] at houta
        rw [houta] at hout
        simp at hout
    have hnonturn : ∀ t∈Icc a v,0≤e*(P.speedOutput R e q t-q) :=by
      intro t ht
      have hm:=P.speedOutput_oriented_mono R he q ht.1
      rw [houta] at hm
      nlinarith
    have hm:=P.chordSpeedWork_nonturn_strictAntiOn R he q ha.1 hnonturn
    have hh:=hm (left_mem_Icc.2 ha.2) (right_mem_Icc.2 ha.2) hav
    rw [P.chordSpeedWork_at_current R q a houta] at hh
    linarith [P.chordKinetic_nonneg q (P.speedLag e q a)]

#print axioms chordSpeedWork_derivative
#print axioms chordSpeedWork_derivative_nonturn
#print axioms chordSpeedWork_nonturn
end Model
end
end BDRS.GlobalArc
