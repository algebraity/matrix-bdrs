import ChordSpeedDescent
import PhysicalCorrelationWork

namespace BDRS.GlobalArc
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

/-- Strict Lyapunov descent of the NEW matching chord energy at every actual nonfixed pair. -/
theorem chordEnergy_pair_strict {q r : ℝ} (hq : q∈P.implicitInterval R)
    (hne : (q,r)≠(P.implicitStar R,P.implicitStar R)) :
    P.chordEnergy R (P.implicitPair R q r) q<P.chordEnergy R q r :=by
  rcases lt_trichotomy r q with hr|he|hr
  · by_cases hs : P.implicitPair R q r≤q
    · exact P.chord_turn_right R hq hr hs
    · have hout : q<P.implicitPair R q r :=lt_of_not_ge hs
      have hv : 0<(1:ℝ)*(q-r) :=by linarith
      have hh:=P.chordSpeedWork_nonturn R (e:=1) (v:=1*(q-r)) (Or.inl rfl) hq hv
        (by rw [P.speedOutput_from_pair R (Or.inl rfl)];linarith)
      unfold chordSpeedWork at hh
      rw [P.speedOutput_from_pair R (Or.inl rfl),P.speedLag_from_pair (Or.inl rfl)] at hh
      exact sub_neg.1 hh
  · subst r
    have hqne : q≠P.implicitStar R :=by
      intro h
      apply hne
      rw [h]
    rw [P.implicitPair_self,P.chordEnergy_self]
    exact P.chord_rest_strict R hq hqne
  · by_cases hs : q≤P.implicitPair R q r
    · exact P.chord_turn_left R hq hr hs
    · have hout : P.implicitPair R q r<q :=lt_of_not_ge hs
      have hv : 0<(-1:ℝ)*(q-r) :=by linarith
      have hh:=P.chordSpeedWork_nonturn R (e:=-1) (v:=(-1)*(q-r)) (Or.inr rfl) hq hv
        (by rw [P.speedOutput_from_pair R (Or.inr rfl)];linarith)
      unfold chordSpeedWork at hh
      rw [P.speedOutput_from_pair R (Or.inr rfl),P.speedLag_from_pair (Or.inr rfl)] at hh
      exact sub_neg.1 hh

lemma chordEnergy_pair_fixed :
    P.chordEnergy R (P.implicitPair R (P.implicitStar R) (P.implicitStar R)) (P.implicitStar R)=0 :=by
  rw [P.implicitPair_self,P.implicitStar_fixed,P.chordEnergy_self,P.chordPotential_star]

theorem chordEnergy_pair_nonincrease {q r : ℝ} (hq : q∈P.implicitInterval R) :
    P.chordEnergy R (P.implicitPair R q r) q≤P.chordEnergy R q r :=by
  by_cases he : (q,r)=(P.implicitStar R,P.implicitStar R)
  · have hqstar:=congrArg Prod.fst he
    have hrstar:=congrArg Prod.snd he
    dsimp only at hqstar hrstar
    rw [hqstar,hrstar,P.chordEnergy_pair_fixed,P.chordEnergy_self,P.chordPotential_star]
  · exact (P.chordEnergy_pair_strict R hq he).le

#print axioms chordEnergy_pair_strict
#print axioms chordEnergy_pair_nonincrease
end Model
end
end BDRS.GlobalArc
