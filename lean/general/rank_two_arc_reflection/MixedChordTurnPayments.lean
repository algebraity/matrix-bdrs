import MixedChordPotential

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

lemma chordEnergy_self (q : ℝ) : R.chordEnergy P q q=R.chordPotential P q :=by
  simp [chordEnergy]

lemma chordEnergy_output_continuousOn (q : ℝ) :
    ContinuousOn (fun t=>R.chordEnergy P t q) (R.implicitInterval P) :=
  fun _ ht=>(R.chordEnergy_output_derivative P q ht).continuousAt.continuousWithinAt

/-- Inverse ordering pays the outgoing chord for a reversed output below the current state. -/
lemma chord_payment_below {q U : ℝ} (hq : q∈R.implicitInterval P)
    (hU : q≤U) (hs : R.arcDiagonal P U≤q) :
    R.chordEnergy P (R.arcDiagonal P U) q≤R.chordPotential P q :=by
  let s:=R.arcDiagonal P U
  have hsm : s∈R.implicitInterval P :=⟨U,rfl⟩
  have hsub : Icc s q⊆R.implicitInterval P :=(R.implicitInterval_ordConnected P).out hsm hq
  have hm : MonotoneOn (fun t=>R.chordEnergy P t q) (Icc s q) :=by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
      ((R.chordEnergy_output_continuousOn P q).mono hsub)
      (fun t ht=>(R.chordEnergy_output_derivative P q (hsub (interior_subset ht))).differentiableAt.differentiableWithinAt)
    intro t ht
    have ht' : t∈Ioo s q :=by simpa using ht
    have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
    rw [(R.chordEnergy_output_derivative P q htm).deriv]
    have hi:=(R.implicitInverse_strictMonoOn P).monotoneOn hsm htm ht'.1.le
    change R.implicitInverse P (R.arcDiagonal P U)≤R.implicitInverse P t at hi
    rw [R.implicitInverse_apply P] at hi
    have hp:=(P.chordProjection_strictMono q t).monotone (hU.trans hi)
    simpa only [P.chordProjection_self] using hp
  have hh:=hm (left_mem_Icc.2 hs) (right_mem_Icc.2 hs) hs
  dsimp only at hh
  rwa [R.chordEnergy_self P] at hh

lemma chord_payment_above {q U : ℝ} (hq : q∈R.implicitInterval P)
    (hU : U≤q) (hs : q≤R.arcDiagonal P U) :
    R.chordEnergy P (R.arcDiagonal P U) q≤R.chordPotential P q :=by
  let s:=R.arcDiagonal P U
  have hsm : s∈R.implicitInterval P :=⟨U,rfl⟩
  have hsub : Icc q s⊆R.implicitInterval P :=(R.implicitInterval_ordConnected P).out hq hsm
  have hm : AntitoneOn (fun t=>R.chordEnergy P t q) (Icc q s) :=by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      ((R.chordEnergy_output_continuousOn P q).mono hsub)
      (fun t ht=>(R.chordEnergy_output_derivative P q (hsub (interior_subset ht))).differentiableAt.differentiableWithinAt)
    intro t ht
    have ht' : t∈Ioo q s :=by simpa using ht
    have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
    rw [(R.chordEnergy_output_derivative P q htm).deriv]
    have hi:=(R.implicitInverse_strictMonoOn P).monotoneOn htm hsm ht'.2.le
    change R.implicitInverse P t≤R.implicitInverse P (R.arcDiagonal P U) at hi
    rw [R.implicitInverse_apply P] at hi
    have hp:=(P.chordProjection_strictMono q t).monotone (hi.trans hU)
    simpa only [P.chordProjection_self] using hp
  have hh:=hm (left_mem_Icc.2 hs) (right_mem_Icc.2 hs) hs
  dsimp only at hh
  rwa [R.chordEnergy_self P] at hh

theorem chord_rest_strict {q : ℝ} (hq : q∈R.implicitInterval P) (hne : q≠R.implicitStar P) :
    R.chordEnergy P (R.arcDiagonal P q) q<R.chordPotential P q :=by
  let s:=R.arcDiagonal P q
  have hsm : s∈R.implicitInterval P :=⟨q,rfl⟩
  rcases lt_or_gt_of_ne hne with hqz|hzq
  · have hqs : q<s :=(R.arcDiagonal_restoring_below P hqz).1
    have hsub : Icc q s⊆R.implicitInterval P :=(R.implicitInterval_ordConnected P).out hq hsm
    have hm : StrictAntiOn (fun t=>R.chordEnergy P t q) (Icc q s) :=by
      apply strictAntiOn_of_deriv_neg (convex_Icc _ _) ((R.chordEnergy_output_continuousOn P q).mono hsub)
      intro t ht
      have ht' : t∈Ioo q s :=by simpa using ht
      have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
      rw [(R.chordEnergy_output_derivative P q htm).deriv]
      have hi:=R.implicitInverse_strictMonoOn P htm hsm ht'.2
      change R.implicitInverse P t<R.implicitInverse P (R.arcDiagonal P q) at hi
      rw [R.implicitInverse_apply P] at hi
      exact P.chordProjection_neg hi t
    have hh:=hm (left_mem_Icc.2 hqs.le) (right_mem_Icc.2 hqs.le) hqs
    dsimp only at hh
    rwa [R.chordEnergy_self P] at hh
  · have hsq : s<q :=(R.arcDiagonal_restoring_above P hzq).2
    have hsub : Icc s q⊆R.implicitInterval P :=(R.implicitInterval_ordConnected P).out hsm hq
    have hm : StrictMonoOn (fun t=>R.chordEnergy P t q) (Icc s q) :=by
      apply strictMonoOn_of_deriv_pos (convex_Icc _ _) ((R.chordEnergy_output_continuousOn P q).mono hsub)
      intro t ht
      have ht' : t∈Ioo s q :=by simpa using ht
      have htm:=hsub ⟨ht'.1.le,ht'.2.le⟩
      rw [(R.chordEnergy_output_derivative P q htm).deriv]
      have hi:=R.implicitInverse_strictMonoOn P hsm htm ht'.1
      change R.implicitInverse P (R.arcDiagonal P q)<R.implicitInverse P t at hi
      rw [R.implicitInverse_apply P] at hi
      exact P.chordProjection_pos hi t
    have hh:=hm (left_mem_Icc.2 hsq.le) (right_mem_Icc.2 hsq.le) hsq
    dsimp only at hh
    rwa [R.chordEnergy_self P] at hh

lemma chord_rest_nonincrease {q : ℝ} (hq : q∈R.implicitInterval P) :
    R.chordEnergy P (R.arcDiagonal P q) q≤R.chordPotential P q :=by
  by_cases he : q=R.implicitStar P
  · rw [he,R.implicitStar_fixed P,R.chordEnergy_self P]
  · exact (R.chord_rest_strict P hq he).le

theorem chord_turn_right {q r : ℝ} (hq : q∈R.implicitInterval P) (hr : r<q)
    (hs : R.arcDiagonal P (P.reflection q r)≤q) :
    R.chordEnergy P (R.arcDiagonal P (P.reflection q r)) q<R.chordEnergy P q r :=by
  have hU : q<P.reflection q r :=by
    have hh:=P.reflection_strictAnti q hr
    simpa only [P.reflection_self] using hh
  have hp:=R.chord_payment_below P hq hU.le hs
  have hk:=P.chordKinetic_pos (ne_of_gt hr)
  unfold chordEnergy at *
  linarith

theorem chord_turn_left {q r : ℝ} (hq : q∈R.implicitInterval P) (hr : q<r)
    (hs : q≤R.arcDiagonal P (P.reflection q r)) :
    R.chordEnergy P (R.arcDiagonal P (P.reflection q r)) q<R.chordEnergy P q r :=by
  have hU : P.reflection q r<q :=by
    have hh:=P.reflection_strictAnti q hr
    simpa only [P.reflection_self] using hh
  have hp:=R.chord_payment_above P hq hU.le hs
  have hk:=P.chordKinetic_pos (ne_of_lt hr)
  unfold chordEnergy at *
  linarith

#print axioms chord_payment_below
#print axioms chord_payment_above
#print axioms chord_rest_strict
#print axioms chord_turn_right
#print axioms chord_turn_left
end Response
end
end BDRS.RankTwoArc
