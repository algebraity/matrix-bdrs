import MixedChordSpeedDescent

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

/-- Strict Lyapunov descent of the NEW matching chord energy at every actual nonfixed pair. -/
theorem chordEnergy_pair_strict {q r : ℝ} (hq : q∈R.implicitInterval P)
    (hne : (q,r)≠(R.implicitStar P,R.implicitStar P)) :
    R.chordEnergy P (R.implicitPair P q r) q<R.chordEnergy P q r :=by
  rcases lt_trichotomy r q with hr|he|hr
  · by_cases hs : R.implicitPair P q r≤q
    · exact R.chord_turn_right P hq hr hs
    · have hout : q<R.implicitPair P q r :=lt_of_not_ge hs
      have hv : 0<(1:ℝ)*(q-r) :=by linarith
      have hh:=R.chordSpeedWork_nonturn P (e:=1) (v:=1*(q-r)) (Or.inl rfl) hq hv
        (by rw [R.speedOutput_from_pair P (Or.inl rfl)];linarith)
      unfold chordSpeedWork at hh
      rw [R.speedOutput_from_pair P (Or.inl rfl),P.speedLag_from_pair (Or.inl rfl)] at hh
      exact sub_neg.1 hh
  · subst r
    have hqne : q≠R.implicitStar P :=by
      intro h
      apply hne
      rw [h]
    rw [R.implicitPair_self P,R.chordEnergy_self P]
    exact R.chord_rest_strict P hq hqne
  · by_cases hs : q≤R.implicitPair P q r
    · exact R.chord_turn_left P hq hr hs
    · have hout : R.implicitPair P q r<q :=lt_of_not_ge hs
      have hv : 0<(-1:ℝ)*(q-r) :=by linarith
      have hh:=R.chordSpeedWork_nonturn P (e:=-1) (v:=(-1)*(q-r)) (Or.inr rfl) hq hv
        (by rw [R.speedOutput_from_pair P (Or.inr rfl)];linarith)
      unfold chordSpeedWork at hh
      rw [R.speedOutput_from_pair P (Or.inr rfl),P.speedLag_from_pair (Or.inr rfl)] at hh
      exact sub_neg.1 hh

lemma chordEnergy_pair_fixed :
    R.chordEnergy P (R.implicitPair P (R.implicitStar P) (R.implicitStar P)) (R.implicitStar P)=0 :=by
  rw [R.implicitPair_self P,R.implicitStar_fixed P,R.chordEnergy_self P,R.chordPotential_star P]

theorem chordEnergy_pair_nonincrease {q r : ℝ} (hq : q∈R.implicitInterval P) :
    R.chordEnergy P (R.implicitPair P q r) q≤R.chordEnergy P q r :=by
  by_cases he : (q,r)=(R.implicitStar P,R.implicitStar P)
  · have hqstar:=congrArg Prod.fst he
    have hrstar:=congrArg Prod.snd he
    dsimp only at hqstar hrstar
    rw [hqstar,hrstar,R.chordEnergy_pair_fixed P,R.chordEnergy_self P,R.chordPotential_star P]
  · exact (R.chordEnergy_pair_strict P hq he).le

#print axioms chordEnergy_pair_strict
#print axioms chordEnergy_pair_nonincrease
end Response
end
end BDRS.RankTwoArc
