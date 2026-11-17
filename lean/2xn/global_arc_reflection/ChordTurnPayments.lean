import ChordPotential

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

lemma chordEnergy_self (q : ℝ) : P.chordEnergy R q q=P.chordPotential R q :=by
  simp [chordEnergy]

lemma chordEnergy_output_continuousOn (q : ℝ) :
    ContinuousOn (fun t=>P.chordEnergy R t q) (P.implicitInterval R) :=
  fun _ ht=>(P.chordEnergy_output_derivative R q ht).continuousAt.continuousWithinAt

/-- Inverse ordering pays the outgoing chord for a reversed output below the current state. -/
lemma chord_payment_below {q U : ℝ} (hq : q∈P.implicitInterval R)
    (hU : q≤U) (hs : P.arcDiagonal R U≤q) :
    P.chordEnergy R (P.arcDiagonal R U) q≤P.chordPotential R q :=by
  let s:=P.arcDiagonal R U
  have hsm : s∈P.implicitInterval R :=⟨U,rfl⟩
  have hsub : Icc s q⊆P.implicitInterval R :=(P.implicitInterval_ordConnected R).out hsm hq
  have hm : MonotoneOn (fun t=>P.chordEnergy R t q) (Icc s q) :=by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      ((P.chordEnergy_output_continuousOn R q).mono hsub)
      (fun t ht=>(P.chordEnergy_output_derivative R q (hsub (interior_subset ht))).differentiableAt.differentiableWithinAt)
    intro t ht
    have ht' : t∈Ioo s q :=by simpa using ht
    have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
    rw [(P.chordEnergy_output_derivative R q htm).deriv]
    have hi:=(P.implicitInverse_strictMonoOn R).monotoneOn hsm htm ht'.1.le
    change P.implicitInverse R (P.arcDiagonal R U)≤P.implicitInverse R t at hi
    rw [P.implicitInverse_apply] at hi
    have hp:=(P.chordProjection_strictMono q t).monotone (hU.trans hi)
    simpa only [P.chordProjection_self] using hp
  have hh:=hm (left_mem_Icc.2 hs) (right_mem_Icc.2 hs) hs
  dsimp only at hh
  rwa [P.chordEnergy_self] at hh

lemma chord_payment_above {q U : ℝ} (hq : q∈P.implicitInterval R)
    (hU : U≤q) (hs : q≤P.arcDiagonal R U) :
    P.chordEnergy R (P.arcDiagonal R U) q≤P.chordPotential R q :=by
  let s:=P.arcDiagonal R U
  have hsm : s∈P.implicitInterval R :=⟨U,rfl⟩
  have hsub : Icc q s⊆P.implicitInterval R :=(P.implicitInterval_ordConnected R).out hq hsm
  have hm : AntitoneOn (fun t=>P.chordEnergy R t q) (Icc q s) :=by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      ((P.chordEnergy_output_continuousOn R q).mono hsub)
      (fun t ht=>(P.chordEnergy_output_derivative R q (hsub (interior_subset ht))).differentiableAt.differentiableWithinAt)
    intro t ht
    have ht' : t∈Ioo q s :=by simpa using ht
    have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
    rw [(P.chordEnergy_output_derivative R q htm).deriv]
    have hi:=(P.implicitInverse_strictMonoOn R).monotoneOn htm hsm ht'.2.le
    change P.implicitInverse R t≤P.implicitInverse R (P.arcDiagonal R U) at hi
    rw [P.implicitInverse_apply] at hi
    have hp:=(P.chordProjection_strictMono q t).monotone (hi.trans hU)
    simpa only [P.chordProjection_self] using hp
  have hh:=hm (left_mem_Icc.2 hs) (right_mem_Icc.2 hs) hs
  dsimp only at hh
  rwa [P.chordEnergy_self] at hh

theorem chord_rest_strict {q : ℝ} (hq : q∈P.implicitInterval R) (hne : q≠P.implicitStar R) :
    P.chordEnergy R (P.arcDiagonal R q) q<P.chordPotential R q :=by
  let s:=P.arcDiagonal R q
  have hsm : s∈P.implicitInterval R :=⟨q,rfl⟩
  rcases lt_or_gt_of_ne hne with hqz|hzq
  · have hqs : q<s :=(P.arcDiagonal_restoring_below R hqz).1
    have hsub : Icc q s⊆P.implicitInterval R :=(P.implicitInterval_ordConnected R).out hq hsm
    have hm : StrictAntiOn (fun t=>P.chordEnergy R t q) (Icc q s) :=by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) ((P.chordEnergy_output_continuousOn R q).mono hsub)
      intro t ht
      have ht' : t∈Ioo q s :=by simpa using ht
      have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
      rw [(P.chordEnergy_output_derivative R q htm).deriv]
      have hi:=P.implicitInverse_strictMonoOn R htm hsm ht'.2
      change P.implicitInverse R t<P.implicitInverse R (P.arcDiagonal R q) at hi
      rw [P.implicitInverse_apply] at hi
      exact P.chordProjection_neg hi t
    have hh:=hm (left_mem_Icc.2 hqs.le) (right_mem_Icc.2 hqs.le) hqs
    dsimp only at hh
    rwa [P.chordEnergy_self] at hh
  · have hsq : s<q :=(P.arcDiagonal_restoring_above R hzq).2
    have hsub : Icc s q⊆P.implicitInterval R :=(P.implicitInterval_ordConnected R).out hsm hq
    have hm : StrictMonoOn (fun t=>P.chordEnergy R t q) (Icc s q) :=by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) ((P.chordEnergy_output_continuousOn R q).mono hsub)
      intro t ht
      have ht' : t∈Ioo s q :=by simpa using ht
      have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
      rw [(P.chordEnergy_output_derivative R q htm).deriv]
      have hi:=P.implicitInverse_strictMonoOn R hsm htm ht'.1
      change P.implicitInverse R (P.arcDiagonal R q)<P.implicitInverse R t at hi
      rw [P.implicitInverse_apply] at hi
      exact P.chordProjection_pos hi t
    have hh:=hm (left_mem_Icc.2 hsq.le) (right_mem_Icc.2 hsq.le) hsq
    dsimp only at hh
    rwa [P.chordEnergy_self] at hh

lemma chord_rest_nonincrease {q : ℝ} (hq : q∈P.implicitInterval R) :
    P.chordEnergy R (P.arcDiagonal R q) q≤P.chordPotential R q :=by
  by_cases he : q=P.implicitStar R
  · rw [he,P.implicitStar_fixed,P.chordEnergy_self]
  · exact (P.chord_rest_strict R hq he).le

theorem chord_turn_right {q r : ℝ} (hq : q∈P.implicitInterval R) (hr : r<q)
    (hs : P.arcDiagonal R (P.reflection q r)≤q) :
    P.chordEnergy R (P.arcDiagonal R (P.reflection q r)) q<P.chordEnergy R q r :=by
  have hU : q<P.reflection q r :=by
    have hh:=P.reflection_strictAnti q hr
    simpa only [P.reflection_self] using hh
  have hp:=P.chord_payment_below R hq hU.le hs
  have hk:=P.chordKinetic_pos (ne_of_gt hr)
  unfold chordEnergy at *
  linarith

theorem chord_turn_left {q r : ℝ} (hq : q∈P.implicitInterval R) (hr : q<r)
    (hs : q≤P.arcDiagonal R (P.reflection q r)) :
    P.chordEnergy R (P.arcDiagonal R (P.reflection q r)) q<P.chordEnergy R q r :=by
  have hU : P.reflection q r<q :=by
    have hh:=P.reflection_strictAnti q hr
    simpa only [P.reflection_self] using hh
  have hp:=P.chord_payment_above R hq hU.le hs
  have hk:=P.chordKinetic_pos (ne_of_lt hr)
  unfold chordEnergy at *
  linarith

#print axioms chord_payment_below
#print axioms chord_payment_above
#print axioms chord_rest_strict
#print axioms chord_turn_right
#print axioms chord_turn_left
end Model
end
end BDRS.GlobalArc
