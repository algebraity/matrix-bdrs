import ChordContinuity
import OriginalCorrelationWork

namespace BDRS.GlobalArc
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 100000
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

def rawLower (_P : Model J) (R : RowParameters) : ℝ :=R.rho/(R.low+R.width)
def rawUpper (_P : Model J) (R : RowParameters) : ℝ :=R.rho/R.low
def rawInterval (_P : Model J) (R : RowParameters) : Set ℝ :=Icc (_P.rawLower R) (_P.rawUpper R)
def rawSquare (_P : Model J) (R : RowParameters) : Set (ℝ × ℝ) :=_P.rawInterval R ×ˢ _P.rawInterval R
def rawArcOutput (p : ℝ × ℝ) : ℝ :=
  P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho p.1 p.2)
def compactArcImage : Set ℝ :=P.rawArcOutput R '' P.rawSquare R

lemma rawLower_pos : 0<P.rawLower R :=div_pos R.rho_pos (add_pos R.low_pos R.width_pos)
lemma rawUpper_pos : 0<P.rawUpper R :=div_pos R.rho_pos R.low_pos

lemma rawInterval_pos {x : ℝ} (hx : x∈P.rawInterval R) : 0<x :=
  lt_of_lt_of_le (P.rawLower_pos R) hx.1

lemma physical_scalar_strict_bounds {x y : ℝ} (hx : 0<x) (hy : 0<y) :
    P.rawLower R<BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho x y ∧
      BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho x y<P.rawUpper R :=by
  have hm:=P.rawMean_bounds (P.physicalChart_domain R hx) (P.physicalChart_domain R hy)
  rw [P.physical_scalar_mean R hx hy]
  have hd : 0<R.low+R.width*P.rawMean (P.physicalChart R x) (P.physicalChart R y) :=by
    have hp:=mul_pos R.width_pos hm.1
    linarith [R.low_pos]
  have hlo : R.low<R.low+R.width*P.rawMean (P.physicalChart R x) (P.physicalChart R y) :=by
    nlinarith [mul_pos R.width_pos hm.1]
  have hhi : R.low+R.width*P.rawMean (P.physicalChart R x) (P.physicalChart R y)<R.low+R.width :=by
    nlinarith [mul_pos R.width_pos (sub_pos.2 hm.2)]
  constructor
  · exact (div_lt_div_iff₀ (add_pos R.low_pos R.width_pos) hd).2
      (mul_lt_mul_of_pos_left hhi R.rho_pos)
  · exact (div_lt_div_iff₀ hd R.low_pos).2 (mul_lt_mul_of_pos_left hlo R.rho_pos)

lemma physicalArc_continuousAt {x : ℝ} (hx : 0<x) : ContinuousAt (P.physicalArc R) x :=by
  have hd : 0<1+R.low*x :=by nlinarith [mul_pos R.low_pos hx]
  have hc : ContinuousAt (P.physicalChart R) x :=
    (continuousAt_const.mul continuousAt_id).div
      (continuousAt_const.add (continuousAt_const.mul continuousAt_id)) (ne_of_gt hd)
  have hp : 0<1+P.physicalChart R x :=by linarith [P.physicalChart_pos R hx]
  have hw : ContinuousAt (P.physicalW R) x :=(continuousAt_const.add hc).log (ne_of_gt hp)
  exact ContinuousAt.comp (f:=P.physicalW R) (g:=P.hilbertArc)
    (P.hilbertArc_derivative _).continuousAt hw

lemma raw_scalar_continuousOn :
    ContinuousOn (fun p : ℝ × ℝ=>BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho p.1 p.2)
      (P.rawSquare R) :=by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  have hx : ∀ p∈P.rawSquare R,0<p.1 :=fun p hp=>P.rawInterval_pos R hp.1
  have hy : ∀ p∈P.rawSquare R,0<p.2 :=fun p hp=>P.rawInterval_pos R hp.2
  have hc : ContinuousOn (fun p : ℝ × ℝ=>(Real.log p.1,Real.log p.2)) (P.rawSquare R) :=
    (continuous_fst.continuousOn.log (fun p hp=>ne_of_gt (hx p hp))).prodMk
      (continuous_snd.continuousOn.log (fun p hp=>ne_of_gt (hy p hp)))
  have hlog:= (BDRS.TwoRow.OneSided.logMap_continuous (P.physicalRatios_pos R) P.c_pos R.rho_pos).comp_continuousOn hc
  have he:=Real.continuous_exp.comp_continuousOn hlog
  apply he.congr
  intro p hp
  simp only [Function.comp_def,BDRS.TwoRow.OneSided.logMap,Real.exp_log (hx p hp),Real.exp_log (hy p hp)]
  exact (Real.exp_log (BDRS.TwoRow.scalarMap_pos (P.physicalRatios_pos R) P.c_pos R.rho_pos (hx p hp) (hy p hp))).symm

lemma rawArcOutput_continuousOn : ContinuousOn (P.rawArcOutput R) (P.rawSquare R) :=by
  letI : Nonempty J:=⟨P.zeroIndex⟩
  intro p hp
  have hpos:=BDRS.TwoRow.scalarMap_pos (P.physicalRatios_pos R) P.c_pos R.rho_pos
    (P.rawInterval_pos R hp.1) (P.rawInterval_pos R hp.2)
  exact ContinuousAt.comp_continuousWithinAt
    (f:=fun z : ℝ × ℝ=>BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho z.1 z.2)
    (g:=P.physicalArc R) (P.physicalArc_continuousAt R hpos) (P.raw_scalar_continuousOn R p hp)

lemma compactArcImage_compact : IsCompact (P.compactArcImage R) :=by
  have hC : IsCompact (P.rawSquare R) :=isCompact_Icc.prod isCompact_Icc
  exact hC.image_of_continuousOn (P.rawArcOutput_continuousOn R)

lemma compactArcImage_subset : P.compactArcImage R⊆P.implicitInterval R :=by
  rintro q ⟨p,hp,rfl⟩
  exact P.physicalArc_output_mem R (P.rawInterval_pos R hp.1) (P.rawInterval_pos R hp.2)

theorem arc_history_converges_of_compact {C : Set ℝ} (hC : IsCompact C)
    (hCJ : C⊆P.implicitInterval R) {q : ℕ → ℝ} (hq : ∀ n,q n∈C)
    (hrec : ∀ n,q (n+2)=P.implicitPair R (q (n+1)) (q n)) :
    Tendsto q atTop (𝓝 (P.implicitStar R)) :=by
  let CS : Set (P.ChordState R):=Subtype.val ⁻¹' C
  have hCS : IsCompact CS :=
    Topology.IsInducing.subtypeVal.isCompact_preimage' hC (by
      intro x hx
      exact ⟨⟨x,hCJ hx⟩,rfl⟩)
  let S : Set (P.ChordPair R):=CS ×ˢ CS
  have hS : IsCompact S:=hCS.prod hCS
  let z : ℕ → P.ChordPair R:=fun n=>(⟨q (n+1),hCJ (hq (n+1))⟩,⟨q n,hCJ (hq n)⟩)
  have hz : ∀ n,z n∈S :=fun n=>⟨hq (n+1),hq n⟩
  have hr : ∀ n,z (n+1)=P.chordStateMap R (z n) :=by
    intro n
    apply Prod.ext
    · apply Subtype.ext
      change q (n+1+1)=P.implicitPair R (q (n+1)) (q n)
      simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec n
    · rfl
  have hl:=P.chord_compact_history_converges R hS hz hr
  have hc : Continuous (fun p : P.ChordPair R=>p.2.val) :=continuous_subtype_val.comp continuous_snd
  simpa only [Function.comp_def,z,chordStateFixed] using hc.continuousAt.tendsto.comp hl

/-- The compact set and finite prefix are derived from the SAME actual positive scalar map. -/
theorem physical_arc_history_converges {X : ℕ → ℝ} (hX : ∀ n,0<X n)
    (hrec : ∀ n,X (n+2)=BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho (X (n+1)) (X n)) :
    Tendsto (fun n=>P.physicalArc R (X n)) atTop (𝓝 (P.implicitStar R)) :=by
  have hbounds : ∀ n,X (n+2)∈P.rawInterval R :=by
    intro n
    rw [hrec n]
    have hh:=P.physical_scalar_strict_bounds R (hX (n+1)) (hX n)
    exact ⟨hh.1.le,hh.2.le⟩
  let q : ℕ → ℝ:=fun n=>P.physicalArc R (X (n+4))
  have hq : ∀ n,q n∈P.compactArcImage R :=by
    intro n
    refine ⟨(X (n+3),X (n+2)),?_,?_⟩
    · exact ⟨by simpa only [Nat.add_assoc,Nat.reduceAdd] using hbounds (n+1),hbounds n⟩
    · change P.physicalArc R (BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho (X (n+3)) (X (n+2)))=
        P.physicalArc R (X (n+4))
      rw [show X (n+4)=BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho (X (n+3)) (X (n+2)) by
        simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec (n+2)]
  have hqr : ∀ n,q (n+2)=P.implicitPair R (q (n+1)) (q n) :=by
    intro n
    dsimp [q]
    rw [show X (n+2+4)=BDRS.TwoRow.scalarMap (P.physicalRatios R) P.c R.rho (X (n+1+4)) (X (n+4)) by
      simpa only [Nat.add_assoc,Nat.reduceAdd] using hrec (n+4)]
    exact P.physicalArc_scalarMap R (hX (n+1+4)) (hX (n+4))
  have ht:=P.arc_history_converges_of_compact R (P.compactArcImage_compact R)
    (P.compactArcImage_subset R) hq hqr
  exact (tendsto_add_atTop_iff_nat (f:=fun n=>P.physicalArc R (X n)) 4).1 ht

#print axioms physical_scalar_strict_bounds
#print axioms compactArcImage_compact
#print axioms arc_history_converges_of_compact
#print axioms physical_arc_history_converges
end Model
end
end BDRS.GlobalArc
