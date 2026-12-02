import ComplementParameters
import PhysicalLocalCoordinates
import ConjugatedPhysicalFamily
import FixedBallAttraction
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.SymmetricComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section
set_option maxHeartbeats 400000

lemma anchoredLog_ones_zero : anchoredLog (0 : Index) ones=0 := by
  apply Subtype.ext
  funext j
  simp [anchoredLog,ones]

lemma actual_log_pair_zero {a : ℝ} (ha : a<1) :
    logPairMap (kernel a) ones ones (0 : Index) 0=0 := by
  have hfix : ∀ j,sinkhorn (kernel a) ones ones ones j=ones j :=
    ordinary_ones ha
  have hlog := logColumnMap_fixed_of_fixed_column (0 : Index)
    (kernel_pos ha) ones_pos ones_pos ones_pos (by rfl) hfix
  rw [anchoredLog_ones_zero] at hlog
  simp [logPairMap,hlog]

/-- The actual positive physical map has an open attracting neighborhood of
zero. Its contracting frame, derivative bound, invariant ball and limiting
fixed point are all derived; no local-basin or stability premise remains. -/
theorem actual_open_local_basin {a : ℝ} (ha : a<1) :
    ∃ U : Set (PairState Index (0 : Index)),IsOpen U ∧ 0∈U ∧
      ∀ x∈U,Tendsto
        (fun n => (logPairMap (kernel a) ones ones (0 : Index))^[n] x)
        atTop (𝓝 0) := by
  classical
  let X := PairState Index (0 : Index)
  let F : X → X := logPairMap (kernel a) ones ones (0 : Index)
  have hfix : ∀ j,sinkhorn (kernel a) ones ones ones j=ones j :=
    ordinary_ones ha
  obtain ⟨C,q0,hq0,hq1,hC⟩ :=
    positive_fixed_column_has_contracting_pair_frame (0 : Index)
      (kernel_pos ha) ones_pos ones_pos ones_pos (by rfl) hfix
  let Y := EuclideanSpace ℝ
    (Fin (Module.finrank ℝ (columnMeanZero ones)) ⊕
      Fin (Module.finrank ℝ (columnMeanZero ones)))
  let g : Y → Y := coordinateConjugate C F
  have hC0 : ∀ v : X,‖C (fderiv ℝ F 0 v)‖≤q0*‖C v‖ := by
    have hp0 : (anchoredLog (0 : Index) ones,anchoredLog (0 : Index) ones)=(0 : X) :=
      Prod.ext anchoredLog_ones_zero anchoredLog_ones_zero
    rw [hp0] at hC
    exact hC
  have hder (y : Y) : HasFDerivAt g (fderiv ℝ g y) y := by
    have hh := coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt (0 : Index) (kernel_pos ha)
        ones_pos ones_pos (C.symm y))
    rw [C.apply_symm_apply] at hh
    exact hh.differentiableAt.hasFDerivAt
  have hDlt : ‖fderiv ℝ g 0‖<1 := by
    have hh := coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt (0 : Index) (kernel_pos ha)
        ones_pos ones_pos (0 : X)).differentiableAt.hasFDerivAt
    have heq : fderiv ℝ g 0=coordinateDerivative C (fderiv ℝ F 0) := by
      simpa only [map_zero] using hh.fderiv
    rw [heq]
    exact (coordinateDerivative_norm_le C _ hq0 hC0).trans_lt hq1
  have hi : ContinuousAt
      (fun y : Y => ((kernel a,ones,ones),y)) (0 : Y) :=
    (continuous_const.prodMk continuous_id).continuousAt
  have hD : ContinuousAt (fun y : Y => fderiv ℝ g y) (0 : Y) :=
    (conjugated_state_derivative_continuousAt (0 : Index) C
      ((kernel a,ones,ones),(0 : Y)) (kernel_pos ha) ones_pos ones_pos).comp hi
  obtain ⟨qr,hDqr,hqr1⟩ := exists_between hDlt
  let q : NNReal := ⟨qr,(norm_nonneg _).trans hDqr.le⟩
  have hq : q<1 := hqr1
  have hnorm : {y : Y | ‖fderiv ℝ g y‖<qr}∈𝓝 (0 : Y) :=
    hD.norm.tendsto.eventually (Iio_mem_nhds hDqr)
  obtain ⟨eps,heps,hball⟩ := Metric.mem_nhds_iff.1 hnorm
  let R : ℝ := eps/2
  have hR : 0<R := half_pos heps
  have hL : LipschitzOnWith q g (Metric.closedBall (0 : Y) R) := by
    apply Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun y hy => (hder y).hasFDerivWithinAt)
    · intro y hy
      have hy' : y∈Metric.ball (0 : Y) eps := by
        change dist y 0<eps
        change dist y 0≤R at hy
        dsimp [R] at hy
        linarith
      have hh : ‖fderiv ℝ g y‖<qr := hball hy'
      exact NNReal.coe_le_coe.1 hh.le
    · exact convex_closedBall (0 : Y) R
  have hgzero : g 0=0 := by
    simp [g,coordinateConjugate,F,actual_log_pair_zero ha]
  have hshift : dist (g 0) 0≤(1-(q : ℝ))*R/2 := by
    rw [hgzero,dist_self]
    exact div_nonneg (mul_nonneg (sub_nonneg.2 (show (q : ℝ)≤1 from hq.le))
      hR.le) (by norm_num)
  obtain ⟨z,_,hz,hbasin,hunique⟩ := fixed_center_ball_attraction hR hq hL hshift
  have hzeroBall : (0 : Y)∈Metric.closedBall (0 : Y) R := by simp [hR.le]
  have hzero : (0 : Y)=z := hunique 0 hzeroBall hgzero
  let U : Set X := C ⁻¹' Metric.ball (0 : Y) R
  refine ⟨U,Metric.isOpen_ball.preimage C.continuous,?_,?_⟩
  · change C 0∈Metric.ball (0 : Y) R
    simpa only [map_zero,Metric.mem_ball,dist_self] using hR
  · intro x hx
    have hCx : C x∈Metric.closedBall (0 : Y) R := by
      change dist (C x) 0≤R
      have hx' : dist (C x) 0<R := hx
      exact hx'.le
    have ht := hbasin (C x) hCx
    rw [←hzero] at ht
    have hh := C.symm.continuous.continuousAt.tendsto.comp ht
    simpa only [Function.comp_def,g,coordinateConjugate_iterate,
      C.symm_apply_apply,map_zero] using hh

#print axioms actual_log_pair_zero
#print axioms actual_open_local_basin
end
end BDRS.SymmetricComplement
