import ChordGlobalDescent
import CompactDescent

namespace BDRS.GlobalArc
open Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

lemma arcPoint_continuous : Continuous P.arcPoint :=
  continuous_iff_continuousAt.2 (fun q=>(P.arcPoint_derivative q).continuousAt)

lemma arc_extrapWeight_continuous (j : J) :
    Continuous (fun p : ℝ × ℝ=>P.extrapWeight (P.arcPoint p.1) (P.arcPoint p.2) j) :=by
  have hx : Continuous (fun p : ℝ × ℝ=>P.L (P.arcPoint p.1) j) :=
    continuous_const.add (continuous_const.mul (P.arcPoint_continuous.comp continuous_fst))
  have hy : Continuous (fun p : ℝ × ℝ=>P.L (P.arcPoint p.2) j) :=
    continuous_const.add (continuous_const.mul (P.arcPoint_continuous.comp continuous_snd))
  exact (continuous_const.mul hy).div (hx.pow 2)
    (fun p=>pow_ne_zero 2 (ne_of_gt (P.L_pos (P.arcPoint_domain p.1) j)))

lemma arc_rawMean_continuous :
    Continuous (fun p : ℝ × ℝ=>P.rawMean (P.arcPoint p.1) (P.arcPoint p.2)) :=by
  have hN : Continuous (fun p : ℝ × ℝ=>P.N (P.arcPoint p.1) (P.arcPoint p.2)) :=by
    apply continuous_finsetSum
    intro j _
    exact P.arc_extrapWeight_continuous j
  have hB : Continuous (fun p : ℝ × ℝ=>P.rawNumerator (P.arcPoint p.1) (P.arcPoint p.2)) :=by
    apply continuous_finsetSum
    intro j _
    exact (P.arc_extrapWeight_continuous j).mul continuous_const
  exact hB.div hN (fun p=>ne_of_gt (P.N_pos (P.arcPoint_domain p.1) (P.arcPoint_domain p.2)))

lemma arc_matched_continuous :
    Continuous (fun p : ℝ × ℝ=>P.matched (P.arcPoint p.1) (P.arcPoint p.2)) :=by
  apply continuous_iff_continuousAt.2
  intro p
  have hb:=P.rawMean_bounds (P.arcPoint_domain p.1) (P.arcPoint_domain p.2)
  exact ContinuousAt.comp
    (f:=fun z : ℝ × ℝ=>P.rawMean (P.arcPoint z.1) (P.arcPoint z.2))
    (g:=P.ordinaryInverse) (P.ordinaryInverse_continuousAt hb.1 hb.2) P.arc_rawMean_continuous.continuousAt

lemma reflection_continuous : Continuous (fun p : ℝ × ℝ=>P.reflection p.1 p.2) :=by
  apply continuous_iff_continuousAt.2
  intro p
  exact ContinuousAt.comp
    (f:=fun z : ℝ × ℝ=>P.matched (P.arcPoint z.1) (P.arcPoint z.2))
    (g:=P.coordinate) (P.coordinate_derivative (P.matched_domain _ _)).continuousAt
      P.arc_matched_continuous.continuousAt

lemma implicitPair_continuous : Continuous (fun p : ℝ × ℝ=>P.implicitPair R p.1 p.2) :=by
  exact Continuous.comp (g:=P.arcDiagonal R) (f:=fun p : ℝ × ℝ=>P.reflection p.1 p.2)
    (P.arcDiagonal_continuous R) P.reflection_continuous

abbrev ChordState := {q : ℝ // q∈P.implicitInterval R}
abbrev ChordPair := P.ChordState R × P.ChordState R

def chordStateEnergy (p : P.ChordPair R) : ℝ :=P.chordEnergy R p.1.val p.2.val
def chordStateMap (p : P.ChordPair R) : P.ChordPair R :=
  (⟨P.implicitPair R p.1.val p.2.val,⟨P.reflection p.1.val p.2.val,rfl⟩⟩,p.1)
def chordStateFixed : P.ChordPair R :=
  (⟨P.implicitStar R,P.implicitStar_mem R⟩,⟨P.implicitStar R,P.implicitStar_mem R⟩)

lemma chordStateEnergy_continuous : Continuous (P.chordStateEnergy R) :=by
  have hq : Continuous (fun p : P.ChordPair R=>p.1.val) :=continuous_subtype_val.comp continuous_fst
  have hr : Continuous (fun p : P.ChordPair R=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  have hV : Continuous (fun p : P.ChordPair R=>P.chordPotential R p.1.val) :=by
    exact (P.chordPotential_continuousOn R).comp_continuous hq (fun p=>p.1.property)
  have hB : Continuous (fun p : P.ChordPair R=>P.chordKinetic p.1.val p.2.val) :=by
    exact Continuous.comp (g:=fun p : ℝ × ℝ=>P.chordKinetic p.1 p.2)
      (f:=fun p : P.ChordPair R=>(p.1.val,p.2.val)) P.chordKinetic_continuous (hq.prodMk hr)
  exact hV.add hB

lemma chordStateMap_continuous : Continuous (P.chordStateMap R) :=by
  have hq : Continuous (fun p : P.ChordPair R=>p.1.val) :=continuous_subtype_val.comp continuous_fst
  have hr : Continuous (fun p : P.ChordPair R=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  have ho : Continuous (fun p : P.ChordPair R=>P.implicitPair R p.1.val p.2.val) :=by
    exact Continuous.comp (g:=fun p : ℝ × ℝ=>P.implicitPair R p.1 p.2)
      (f:=fun p : P.ChordPair R=>(p.1.val,p.2.val)) (P.implicitPair_continuous R) (hq.prodMk hr)
  have hs : Continuous (fun p : P.ChordPair R=>
      (⟨P.implicitPair R p.1.val p.2.val,⟨P.reflection p.1.val p.2.val,rfl⟩⟩ : P.ChordState R)) :=
    ho.subtype_mk _
  exact hs.prodMk continuous_fst

lemma chordStateEnergy_nonneg (p : P.ChordPair R) : 0≤P.chordStateEnergy R p :=
  P.chordEnergy_nonneg R p.1.property p.2.val

lemma chordStateEnergy_nonincrease (p : P.ChordPair R) :
    P.chordStateEnergy R (P.chordStateMap R p)≤P.chordStateEnergy R p :=
  P.chordEnergy_pair_nonincrease R p.1.property

lemma chordStateEnergy_strict (p : P.ChordPair R) (hp : p≠P.chordStateFixed R) :
    P.chordStateEnergy R (P.chordStateMap R p)<P.chordStateEnergy R p :=by
  apply P.chordEnergy_pair_strict R p.1.property
  intro hreal
  apply hp
  apply Prod.ext
  · apply Subtype.ext
    exact congrArg Prod.fst hreal
  · apply Subtype.ext
    exact congrArg Prod.snd hreal

/-- Strict actual chord energy settles the entire compact history, including aperiodic histories. -/
theorem chord_compact_history_converges {S : Set (P.ChordPair R)} (hS : IsCompact S)
    {z : ℕ → P.ChordPair R} (hz : ∀ n,z n∈S)
    (hrec : ∀ n,z (n+1)=P.chordStateMap R (z n)) :
    Tendsto z atTop (𝓝 (P.chordStateFixed R)) :=by
  exact BDRS.BalancedForce.compact_descent_converges hS (P.chordStateEnergy_continuous R)
    (P.chordStateMap_continuous R) hz hrec (fun p _=>P.chordStateEnergy_nonneg R p)
      (fun p _=>P.chordStateEnergy_nonincrease R p) (fun p _ hp=>P.chordStateEnergy_strict R p hp)

#print axioms reflection_continuous
#print axioms chordStateEnergy_continuous
#print axioms chordStateMap_continuous
#print axioms chord_compact_history_converges
end Model
end
end BDRS.GlobalArc
