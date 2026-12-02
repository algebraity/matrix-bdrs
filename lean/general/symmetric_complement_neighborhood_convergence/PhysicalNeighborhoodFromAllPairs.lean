import ParameterBox
import GenericNeighborhood
import PhysicalLocalCoordinates

namespace BDRS.ComplementNeighborhood
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood Set Filter Function
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 400000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A generic physical implication from an ACTUAL globally attracting base.
Only its base fixed column/all-pairs premise is supplied; every local frame,
parameter box, compact absorber and nearby entry/convergence fact is derived.
The literal complementary final client discharges BOTH base premises. -/
theorem physical_neighborhood_from_allpairs
    {K : I → J → ℝ} {r : I → ℝ} {c u : J → ℝ} (j0 : J)
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hu : ∀ j,0<u j) (hu0 : u j0=1) (hfix : ∀ j,sinkhorn K r c u j=u j)
    (hbase : ∀ x,Tendsto (fun n => (logPairMap K r c j0)^[n] x) atTop
      (𝓝 (anchoredLog j0 u,anchoredLog j0 u))) :
    ∃ U : Set (Parameter I J),IsOpen U ∧ (K,r,c)∈U ∧
      ∀ p∈U,(∀ i j,0<p.1 i j) ∧ (∀ i,0<p.2.1 i) ∧ (∀ j,0<p.2.2 j) ∧
        ∃ z : PairState J j0,IsFixedPt (logPairMap p.1 p.2.1 p.2.2 j0) z ∧
          ∀ x,Tendsto (fun n => (logPairMap p.1 p.2.1 p.2.2 j0)^[n] x) atTop (𝓝 z) := by
  classical
  have hlog := logColumnMap_fixed_of_fixed_column j0 hK hr hc hu hu0 hfix
  obtain ⟨C,q,hq0,hq1,hC⟩ := positive_fixed_column_has_contracting_pair_frame
    j0 hK hr hc hu hu0 hfix
  let Y := EuclideanSpace ℝ
    (Fin (Module.finrank ℝ (columnMeanZero c)) ⊕ Fin (Module.finrank ℝ (columnMeanZero c)))
  let x0 : PairState J j0 := (anchoredLog j0 u,anchoredLog j0 u)
  let center : Y := C x0
  obtain ⟨b,hbox⟩ := exists_positive_parameter_box (K,r,c) hK hr hc
  let p0 : BoxParameters b I J := ⟨(K,r,c),hbox⟩
  let F : BoxParameters b I J → Y → Y := fun p =>
    coordinateConjugate C (logPairMap p.val.1 p.val.2.1 p.val.2.2 j0)
  let D : BoxParameters b I J → Y → Y →L[ℝ] Y := fun p y => fderiv ℝ (F p) y
  have hF : Continuous (fun t : BoxParameters b I J × Y => F t.1 t.2) :=
    box_conjugated_joint_continuous b j0 C
  have hder : ∀ p y,HasFDerivAt (F p) (D p y) y := by
    intro p y
    obtain ⟨hKp,hrp,hcp⟩ := box_parameter_positive b p
    have hh := coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt j0 hKp hrp hcp (C.symm y))
    rw [C.apply_symm_apply] at hh
    exact hh.differentiableAt.hasFDerivAt
  have hD : ContinuousAt (fun t : BoxParameters b I J × Y => D t.1 t.2) (p0,center) := by
    have hi : Continuous (fun t : BoxParameters b I J × Y => (t.1.val,t.2)) :=
      (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
    exact (conjugated_state_derivative_continuousAt j0 C ((K,r,c),center) hK hr hc).comp
      (f:=fun t : BoxParameters b I J × Y => (t.1.val,t.2)) (x:=(p0,center)) hi.continuousAt
  have hDlt : ‖D p0 center‖<1 := by
    have hh := coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt j0 hK hr hc x0)
    have heq : D p0 center=coordinateDerivative C (fderiv ℝ (logPairMap K r c j0) x0) := by
      rw [fderiv_logPairMap_eq j0 hK hr hc]
      exact hh.fderiv
    rw [heq]
    exact (coordinateDerivative_norm_le C _ hq0 hC).trans_lt hq1
  have hfixedraw : logPairMap K r c j0 x0=x0 := by
    change (logColumnMap K r c j0 ((2:ℝ) • anchoredLog j0 u-anchoredLog j0 u),
      anchoredLog j0 u)=(anchoredLog j0 u,anchoredLog j0 u)
    have he : (2:ℝ) • anchoredLog j0 u-anchoredLog j0 u=anchoredLog j0 u := by module
    rw [he,hlog]
  have hfixed : F p0 center=center := by
    change C (logPairMap K r c j0 (C.symm (C x0)))=C x0
    rw [C.symm_apply_apply,hfixedraw]
  let B0 : Set (PairState J j0) := Metric.closedBall 0
    (absorbingRadius b.lowK b.highK b.lowC b.highC)
  let B : Set Y := C '' B0
  obtain ⟨hB0,_,habs0⟩ := box_common_absorber (I:=I) b j0
  have hB : IsCompact B := hB0.image C.continuous
  have habs : ∀ p y,(F p)^[2] y∈B := by
    intro p y
    rw [coordinateConjugate_iterate]
    exact ⟨_,habs0 p (C.symm y),rfl⟩
  have hbaseY : ∀ y,Tendsto (fun n => (F p0)^[n] y) atTop (𝓝 center) :=
    coordinateConjugate_all_attracted C hbase
  obtain ⟨V,hV,hp0,hatt⟩ := global_attraction_neighborhood F D hF hder p0 center
    hD hDlt hfixed hB habs hbaseY
  let U : Set (Parameter I J) := Subtype.val '' V
  refine ⟨U,(parameterBox_open b).isOpenMap_subtype_val V hV,⟨p0,hp0,rfl⟩,?_⟩
  intro p hp
  obtain ⟨v,hv,rfl⟩ := hp
  obtain ⟨hKv,hrv,hcv⟩ := box_parameter_positive b v
  obtain ⟨z,hz,hlim⟩ := hatt v hv
  refine ⟨hKv,hrv,hcv,C.symm z,?_,?_⟩
  · change logPairMap v.val.1 v.val.2.1 v.val.2.2 j0 (C.symm z)=C.symm z
    have hh := congrArg C.symm hz
    simpa only [F,coordinateConjugate,C.symm_apply_apply] using hh
  · intro x
    have hh := C.symm.continuous.continuousAt.tendsto.comp (hlim (C x))
    simpa only [Function.comp_def,F,coordinateConjugate_iterate,C.symm_apply_apply] using hh

#print axioms physical_neighborhood_from_allpairs
end
end BDRS.ComplementNeighborhood
