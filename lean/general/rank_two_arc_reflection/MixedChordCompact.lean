import MixedChordGlobalDescent
import ChordContinuity

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

lemma implicitPair_continuous : Continuous (fun p : ℝ × ℝ=>R.implicitPair P p.1 p.2) :=by
  exact Continuous.comp (g:=R.arcDiagonal P) (f:=fun p : ℝ × ℝ=>P.reflection p.1 p.2)
    (R.arcDiagonal_continuous P) P.reflection_continuous

abbrev ChordState := {q : ℝ // q∈R.implicitInterval P}
abbrev ChordPair := R.ChordState P × R.ChordState P

def chordStateEnergy (p : R.ChordPair P) : ℝ :=R.chordEnergy P p.1.val p.2.val
def chordStateMap (p : R.ChordPair P) : R.ChordPair P :=
  (⟨R.implicitPair P p.1.val p.2.val,⟨P.reflection p.1.val p.2.val,rfl⟩⟩,p.1)
def chordStateFixed : R.ChordPair P :=
  (⟨R.implicitStar P,R.implicitStar_mem P⟩,⟨R.implicitStar P,R.implicitStar_mem P⟩)

lemma chordStateEnergy_continuous : Continuous (R.chordStateEnergy P) :=by
  have hq : Continuous (fun p : R.ChordPair P=>p.1.val) :=continuous_subtype_val.comp continuous_fst
  have hr : Continuous (fun p : R.ChordPair P=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  have hV : Continuous (fun p : R.ChordPair P=>R.chordPotential P p.1.val) :=by
    exact (R.chordPotential_continuousOn P).comp_continuous hq (fun p=>p.1.property)
  have hB : Continuous (fun p : R.ChordPair P=>P.chordKinetic p.1.val p.2.val) :=by
    exact Continuous.comp (g:=fun p : ℝ × ℝ=>P.chordKinetic p.1 p.2)
      (f:=fun p : R.ChordPair P=>(p.1.val,p.2.val)) P.chordKinetic_continuous (hq.prodMk hr)
  exact hV.add hB

lemma chordStateMap_continuous : Continuous (R.chordStateMap P) :=by
  have hq : Continuous (fun p : R.ChordPair P=>p.1.val) :=continuous_subtype_val.comp continuous_fst
  have hr : Continuous (fun p : R.ChordPair P=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  have ho : Continuous (fun p : R.ChordPair P=>R.implicitPair P p.1.val p.2.val) :=by
    exact Continuous.comp (g:=fun p : ℝ × ℝ=>R.implicitPair P p.1 p.2)
      (f:=fun p : R.ChordPair P=>(p.1.val,p.2.val)) (R.implicitPair_continuous P) (hq.prodMk hr)
  have hs : Continuous (fun p : R.ChordPair P=>
      (⟨R.implicitPair P p.1.val p.2.val,⟨P.reflection p.1.val p.2.val,rfl⟩⟩ : R.ChordState P)) :=
    ho.subtype_mk _
  exact hs.prodMk continuous_fst

lemma chordStateEnergy_nonneg (p : R.ChordPair P) : 0≤R.chordStateEnergy P p :=
  R.chordEnergy_nonneg P p.1.property p.2.val

lemma chordStateEnergy_nonincrease (p : R.ChordPair P) :
    R.chordStateEnergy P (R.chordStateMap P p)≤R.chordStateEnergy P p :=
  R.chordEnergy_pair_nonincrease P p.1.property

lemma chordStateEnergy_strict (p : R.ChordPair P) (hp : p≠R.chordStateFixed P) :
    R.chordStateEnergy P (R.chordStateMap P p)<R.chordStateEnergy P p :=by
  apply R.chordEnergy_pair_strict P p.1.property
  intro hreal
  apply hp
  apply Prod.ext
  · apply Subtype.ext
    exact congrArg Prod.fst hreal
  · apply Subtype.ext
    exact congrArg Prod.snd hreal

/-- Strict actual chord energy settles the entire compact history, including aperiodic histories. -/
theorem chord_compact_history_converges {S : Set (R.ChordPair P)} (hS : IsCompact S)
    {z : ℕ → R.ChordPair P} (hz : ∀ n,z n∈S)
    (hrec : ∀ n,z (n+1)=R.chordStateMap P (z n)) :
    Tendsto z atTop (𝓝 (R.chordStateFixed P)) :=by
  exact BDRS.BalancedForce.compact_descent_converges hS (R.chordStateEnergy_continuous P)
    (R.chordStateMap_continuous P) hz hrec (fun p _=>R.chordStateEnergy_nonneg P p)
      (fun p _=>R.chordStateEnergy_nonincrease P p) (fun p _ hp=>R.chordStateEnergy_strict P p hp)

#print axioms chordStateEnergy_continuous
#print axioms chordStateMap_continuous
#print axioms chord_compact_history_converges

theorem arc_history_converges_of_compact {C : Set ℝ} (hC : IsCompact C)
    (hCJ : C⊆R.implicitInterval P) {q : ℕ → ℝ} (hq : ∀ n,q n∈C)
    (hrec : ∀ n,q (n+2)=R.implicitPair P (q (n+1)) (q n)) :
    Tendsto q atTop (𝓝 (R.implicitStar P)) :=by
  let CS : Set (R.ChordState P):=Subtype.val ⁻¹' C
  have hCS : IsCompact CS :=
    Topology.IsInducing.subtypeVal.isCompact_preimage' hC (by
      intro x hx
      exact ⟨⟨x,hCJ hx⟩,rfl⟩)
  let S : Set (R.ChordPair P):=CS ×ˢ CS
  have hS : IsCompact S:=hCS.prod hCS
  let z : ℕ → R.ChordPair P:=fun n=>(⟨q (n+1),hCJ (hq (n+1))⟩,⟨q n,hCJ (hq n)⟩)
  have hz : ∀ n,z n∈S :=fun n=>⟨hq (n+1),hq n⟩
  have hr : ∀ n,z (n+1)=R.chordStateMap P (z n) :=by
    intro n
    apply Prod.ext
    · apply Subtype.ext
      change q (n+1+1)=R.implicitPair P (q (n+1)) (q n)
      simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec n
    · rfl
  have hl:=R.chord_compact_history_converges P hS hz hr
  have hc : Continuous (fun p : R.ChordPair P=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  simpa only [Function.comp_def,z,chordStateFixed] using hc.continuousAt.tendsto.comp hl

#print axioms arc_history_converges_of_compact
end Response
end
end BDRS.RankTwoArc
