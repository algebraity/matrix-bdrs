import ConjugatedPhysicalFamily
import UniformAbsorber

namespace BDRS.RankTwoNeighborhood
open Set Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

structure ParameterBounds where
  lowK : ℝ
  highK : ℝ
  lowR : ℝ
  highR : ℝ
  lowC : ℝ
  highC : ℝ
  lowK_pos : 0<lowK
  lowR_pos : 0<lowR
  lowC_pos : 0<lowC
  gapK : lowK<highK
  gapR : lowR<highR
  gapC : lowC<highC

def parameterBox (b : ParameterBounds) : Set (Parameter I J) :=
  {p | (∀ i j,b.lowK<p.1 i j ∧ p.1 i j<b.highK) ∧
    (∀ i,b.lowR<p.2.1 i ∧ p.2.1 i<b.highR) ∧
    (∀ j,b.lowC<p.2.2 j ∧ p.2.2 j<b.highC)}

theorem parameterBox_open (b : ParameterBounds) : IsOpen (parameterBox (I:=I) (J:=J) b) := by
  classical
  unfold parameterBox
  simp_rw [Set.ofPred_and,Set.ofPred_forall]
  apply IsOpen.inter
  · apply isOpen_iInter_of_finite
    intro i
    apply isOpen_iInter_of_finite
    intro j
    exact (isOpen_lt continuous_const
      (show Continuous (fun p : Parameter I J => p.1 i j) by fun_prop)).inter
        (isOpen_lt (show Continuous (fun p : Parameter I J => p.1 i j) by fun_prop) continuous_const)
  · apply IsOpen.inter
    · apply isOpen_iInter_of_finite
      intro i
      exact (isOpen_lt continuous_const
        (show Continuous (fun p : Parameter I J => p.2.1 i) by fun_prop)).inter
          (isOpen_lt (show Continuous (fun p : Parameter I J => p.2.1 i) by fun_prop) continuous_const)
    · apply isOpen_iInter_of_finite
      intro j
      exact (isOpen_lt continuous_const
        (show Continuous (fun p : Parameter I J => p.2.2 j) by fun_prop)).inter
          (isOpen_lt (show Continuous (fun p : Parameter I J => p.2.2 j) by fun_prop) continuous_const)

theorem exists_positive_parameter_box (p : Parameter I J)
    (hK : ∀ i j,0<p.1 i j) (hr : ∀ i,0<p.2.1 i) (hc : ∀ j,0<p.2.2 j) :
    ∃ b : ParameterBounds,p∈parameterBox b := by
  classical
  let v : (I × J) ⊕ (I ⊕ J) → ℝ := Sum.elim (fun ij => p.1 ij.1 ij.2) (Sum.elim p.2.1 p.2.2)
  have hv : ∀ t,0<v t := by
    intro t
    rcases t with ⟨i,j⟩|i|j
    · exact hK i j
    · exact hr i
    · exact hc j
  obtain ⟨imin,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  obtain ⟨imax,_,hmax⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  let lo := v imin/2
  let hi := v imax+1
  have hlo : 0<lo := half_pos (hv imin)
  have hlower : ∀ t,lo<v t := by
    intro t
    have hh := hmin t (Finset.mem_univ _)
    dsimp [lo]
    linarith [hv imin]
  have hupper : ∀ t,v t<hi := by
    intro t
    have hh := hmax t (Finset.mem_univ _)
    dsimp [hi]
    linarith
  have hgap : lo<hi := (hlower imin).trans (hupper imin)
  let b : ParameterBounds := ⟨lo,hi,lo,hi,lo,hi,hlo,hlo,hlo,hgap,hgap,hgap⟩
  refine ⟨b,?_,?_,?_⟩
  · intro i j
    exact ⟨hlower (Sum.inl (i,j)),hupper (Sum.inl (i,j))⟩
  · intro i
    exact ⟨hlower (Sum.inr (Sum.inl i)),hupper (Sum.inr (Sum.inl i))⟩
  · intro j
    exact ⟨hlower (Sum.inr (Sum.inr j)),hupper (Sum.inr (Sum.inr j))⟩

abbrev BoxParameters (b : ParameterBounds) (I J : Type*) [Fintype I] [Fintype J] :=
  parameterBox (I:=I) (J:=J) b

theorem box_parameter_positive (b : ParameterBounds) (p : BoxParameters b I J) :
    (∀ i j,0<p.val.1 i j) ∧ (∀ i,0<p.val.2.1 i) ∧ (∀ j,0<p.val.2.2 j) := by
  exact ⟨fun i j => b.lowK_pos.trans (p.property.1 i j).1,
    fun i => b.lowR_pos.trans (p.property.2.1 i).1,
    fun j => b.lowC_pos.trans (p.property.2.2 j).1⟩

theorem box_conjugated_joint_continuous {Y : Type*} [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    (b : ParameterBounds) (j0 : J) (C : PairState J j0 ≃L[ℝ] Y) :
    Continuous (fun q : BoxParameters b I J × Y =>
      coordinateConjugate C (logPairMap q.1.val.1 q.1.val.2.1 q.1.val.2.2 j0) q.2) := by
  apply continuous_iff_continuousAt.2
  intro q
  obtain ⟨hK,hr,hc⟩ := box_parameter_positive b q.1
  have hi : Continuous (fun t : BoxParameters b I J × Y => (t.1.val,t.2)) :=
    (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
  have hiq : ContinuousAt (fun t : BoxParameters b I J × Y => (t.1.val,t.2)) q := hi.continuousAt
  have hh := (conjugatedPhysicalFamily_contDiffAt j0 C (q.1.val,q.2) hK hr hc).continuousAt.comp
    (f:=fun t : BoxParameters b I J × Y => (t.1.val,t.2)) (x:=q) hiq
  simpa only [Function.comp_def,conjugatedPhysicalFamily_eq_actual] using hh

theorem box_common_absorber (b : ParameterBounds) (j0 : J) :
    let B := Metric.closedBall (0 : PairState J j0) (absorbingRadius b.lowK b.highK b.lowC b.highC)
    IsCompact B ∧ Convex ℝ B ∧
      ∀ p : BoxParameters b I J,(∀ x,(logPairMap p.val.1 p.val.2.1 p.val.2.2 j0)^[2] x∈B) := by
  dsimp only
  refine ⟨isCompact_closedBall _ _,convex_closedBall _ _,?_⟩
  intro p
  obtain ⟨hK,hr,hc⟩ := box_parameter_positive b p
  have hh := common_compact_absorber j0 hK hr hc b.lowK_pos
    (b.lowK_pos.trans b.gapK) b.lowC_pos (b.lowC_pos.trans b.gapC) b.gapK.le b.gapC.le
    (fun i j => (p.property.1 i j).1.le) (fun i j => (p.property.1 i j).2.le)
    (fun j => (p.property.2.2 j).1.le) (fun j => (p.property.2.2 j).2.le)
  exact hh.2.2.2.2

#print axioms exists_positive_parameter_box
#print axioms box_conjugated_joint_continuous
#print axioms box_common_absorber
end
end BDRS.RankTwoNeighborhood
