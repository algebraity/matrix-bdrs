import PhysicalLocalCoordinates
import ConjugatedPhysicalFamily
import FixedBallAttraction
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A physical fixed column derives its full-system local attracting basin.
There is no rank, PSD, supplied norm, stability or entry premise. -/
theorem physical_open_local_basin {K : I → J → ℝ} {r : I → ℝ} {c b : J → ℝ}
    (j0 : J) (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hb : ∀ j,0<b j) (hb0 : b j0=1) (hfix : ∀ j,sinkhorn K r c b j=b j) :
    ∃ U : Set (PairState J j0),IsOpen U ∧ (anchoredLog j0 b,anchoredLog j0 b)∈U ∧
      ∀ x∈U,Tendsto (fun n=>(logPairMap K r c j0)^[n] x) atTop
        (𝓝 (anchoredLog j0 b,anchoredLog j0 b)) := by
  classical
  let X:=PairState J j0
  let F : X → X:=logPairMap K r c j0
  let star : X:=(anchoredLog j0 b,anchoredLog j0 b)
  have hlog:=logColumnMap_fixed_of_fixed_column j0 hK hr hc hb hb0 hfix
  have hfixed : F star=star := by
    change (logColumnMap K r c j0 ((2 : ℝ) • anchoredLog j0 b-anchoredLog j0 b),
      anchoredLog j0 b)=(anchoredLog j0 b,anchoredLog j0 b)
    have he : (2 : ℝ) • anchoredLog j0 b-anchoredLog j0 b=anchoredLog j0 b := by module
    rw [he,hlog]
  obtain ⟨C,q0,hq0,hq1,hC⟩:=
    positive_fixed_column_has_contracting_pair_frame j0 hK hr hc hb hb0 hfix
  let Y:=EuclideanSpace ℝ
    (Fin (Module.finrank ℝ (columnMeanZero c)) ⊕ Fin (Module.finrank ℝ (columnMeanZero c)))
  let g : Y → Y:=coordinateConjugate C F
  let center : Y:=C star
  have hC0 : ∀ v : X,‖C (fderiv ℝ F star v)‖≤q0*‖C v‖:=hC
  have hder (y : Y) : HasFDerivAt g (fderiv ℝ g y) y := by
    have hh:=coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt j0 hK hr hc (C.symm y))
    rw [C.apply_symm_apply] at hh
    exact hh.differentiableAt.hasFDerivAt
  have hDlt : ‖fderiv ℝ g center‖<1 := by
    have hh:=coordinateConjugate_hasFDerivAt C
      (logPairMap_hasFDerivAt j0 hK hr hc star).differentiableAt.hasFDerivAt
    have heq : fderiv ℝ g center=coordinateDerivative C (fderiv ℝ F star) := hh.fderiv
    rw [heq]
    exact (coordinateDerivative_norm_le C _ hq0 hC0).trans_lt hq1
  have hi : ContinuousAt (fun y : Y=>((K,r,c),y)) center :=
    (continuous_const.prodMk continuous_id).continuousAt
  have hD : ContinuousAt (fun y : Y=>fderiv ℝ g y) center :=
    (conjugated_state_derivative_continuousAt j0 C ((K,r,c),center) hK hr hc).comp hi
  obtain ⟨qr,hDqr,hqr1⟩:=exists_between hDlt
  let q : NNReal:=⟨qr,(norm_nonneg _).trans hDqr.le⟩
  have hq : q<1:=hqr1
  have hnorm : {y : Y | ‖fderiv ℝ g y‖<qr}∈𝓝 center :=
    hD.norm.tendsto.eventually (Iio_mem_nhds hDqr)
  obtain ⟨eps,heps,hball⟩:=Metric.mem_nhds_iff.1 hnorm
  let R : ℝ:=eps/2
  have hR : 0<R:=half_pos heps
  have hL : LipschitzOnWith q g (Metric.closedBall center R) := by
    apply Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun y hy=>(hder y).hasFDerivWithinAt)
    · intro y hy
      have hy' : y∈Metric.ball center eps := by
        change dist y center<eps
        change dist y center≤R at hy
        dsimp [R] at hy
        linarith
      exact NNReal.coe_le_coe.1 (hball hy').le
    · exact convex_closedBall center R
  have hgfix : g center=center := by
    change C (F (C.symm (C star)))=C star
    rw [C.symm_apply_apply,hfixed]
  have hshift : dist (g center) center≤(1-(q : ℝ))*R/2 := by
    rw [hgfix,dist_self]
    exact div_nonneg (mul_nonneg (sub_nonneg.2 (show (q : ℝ)≤1 from hq.le)) hR.le)
      (by norm_num)
  obtain ⟨z,_,hz,hbasin,hunique⟩:=fixed_center_ball_attraction hR hq hL hshift
  have hcenterBall : center∈Metric.closedBall center R := by simp [hR.le]
  have hcenter : center=z:=hunique center hcenterBall hgfix
  let U : Set X:=C ⁻¹' Metric.ball center R
  refine ⟨U,Metric.isOpen_ball.preimage C.continuous,?_,?_⟩
  · change C star∈Metric.ball center R
    simpa only [center,Metric.mem_ball,dist_self] using hR
  · intro x hx
    have hCx : C x∈Metric.closedBall center R := by
      change dist (C x) center≤R
      exact (show dist (C x) center<R from hx).le
    have ht:=hbasin (C x) hCx
    rw [←hcenter] at ht
    have hh:=C.symm.continuous.continuousAt.tendsto.comp ht
    simpa only [Function.comp_def,g,coordinateConjugate_iterate,C.symm_apply_apply,center] using hh

#print axioms physical_open_local_basin
end
end BDRS.PairedColumnSynchronization
