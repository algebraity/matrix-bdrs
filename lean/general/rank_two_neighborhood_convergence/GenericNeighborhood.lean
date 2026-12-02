import CompactFiniteEntry
import FixedBallAttraction
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section
set_option maxHeartbeats 250000

/-- Generic local-to-global openness with ALL premises explicit. The physical
client must derive the common absorber, actual local derivative/norm and the
entire base-pair basin; an original-current-one premise is insufficient. -/
theorem global_attraction_neighborhood {P X : Type*} [TopologicalSpace P]
    [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
    (F : P → X → X) (D : P → X → X →L[ℝ] X)
    (hF : Continuous (fun q : P × X => F q.1 q.2))
    (hder : ∀ p x,HasFDerivAt (F p) (D p x) x)
    (p0 : P) (center : X)
    (hD : ContinuousAt (fun q : P × X => D q.1 q.2) (p0,center))
    (hDlt : ‖D p0 center‖<1) (hfixed : F p0 center=center)
    {B : Set X} (hB : IsCompact B) (habsorb : ∀ p x,(F p)^[2] x∈B)
    (hbase : ∀ x,Tendsto (fun n => (F p0)^[n] x) atTop (𝓝 center)) :
    ∃ U : Set P,IsOpen U ∧ p0∈U ∧
      ∀ p∈U,∃ z : X,IsFixedPt (F p) z ∧
        ∀ x,Tendsto (fun n => (F p)^[n] x) atTop (𝓝 z) := by
  classical
  obtain ⟨qr,hDqr,hqr1⟩ := exists_between hDlt
  let q : NNReal := ⟨qr,(norm_nonneg _).trans hDqr.le⟩
  have hq : q<1 := hqr1
  have hnorm : {t : P × X | ‖D t.1 t.2‖<qr}∈𝓝 (p0,center) :=
    hD.norm.tendsto.eventually (Iio_mem_nhds hDqr)
  rw [nhds_prod_eq] at hnorm
  obtain ⟨V0,hV0,W,hW,hsub⟩ := Filter.mem_prod_iff.1 hnorm
  obtain ⟨V,hVV,hVopen,hp0V⟩ := mem_nhds_iff.1 hV0
  obtain ⟨eps,heps,hballW⟩ := Metric.mem_nhds_iff.1 hW
  let a : ℝ := eps/2
  have ha : 0<a := half_pos heps
  have hclosedW : Metric.closedBall center a⊆W := by
    intro x hx
    apply hballW
    change dist x center<eps
    change dist x center≤a at hx
    dsimp [a] at hx
    linarith
  have hL : ∀ p∈V,LipschitzOnWith q (F p) (Metric.closedBall center a) := by
    intro p hp
    apply Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun x hx => (hder p x).hasFDerivWithinAt)
    · intro x hx
      have hh : ‖D p x‖<qr := hsub
        (show (p,x)∈V0 ×ˢ W from ⟨hVV hp,hclosedW hx⟩)
      exact NNReal.coe_le_coe.1 hh.le
    · exact convex_closedBall center a
  let shiftRadius : ℝ := (1-(q:ℝ))*a/2
  have hshiftRadius : 0<shiftRadius := by
    dsimp [shiftRadius,q]
    exact div_pos (mul_pos (sub_pos.2 hqr1) ha) (by norm_num)
  let Vshift : Set P := (fun p => F p center) ⁻¹' Metric.ball center shiftRadius
  have hVshift : IsOpen Vshift := Metric.isOpen_ball.preimage
    (hF.comp (continuous_id.prodMk continuous_const))
  have hp0shift : p0∈Vshift := by
    change dist (F p0 center) center<shiftRadius
    rw [hfixed,dist_self]
    exact hshiftRadius
  have hsmallmap : MapsTo (F p0) (Metric.ball center (a/2)) (Metric.ball center (a/2)) := by
    intro x hx
    have hx' : x∈Metric.closedBall center a := by
      change dist x center≤a
      change dist x center<a/2 at hx
      linarith
    have hc' : center∈Metric.closedBall center a := by simp [ha.le]
    have hh := (hL p0 hp0V).dist_le_mul x hx' center hc'
    rw [hfixed] at hh
    change dist (F p0 x) center<a/2
    change dist x center<a/2 at hx
    have hprod := mul_nonneg (sub_nonneg.2 (show (q:ℝ)≤1 from hq.le))
      (dist_nonneg (x:=x) (y:=center))
    nlinarith
  have hentry : ∀ x∈B,∃ n,(F p0)^[n] x∈Metric.ball center (a/2) := by
    intro x hx
    exact ((hbase x).eventually (Metric.ball_mem_nhds center (half_pos ha))).exists
  have hF0 : Continuous (F p0) := hF.comp (continuous_const.prodMk continuous_id)
  obtain ⟨N,hN⟩ := compact_uniform_entry hB Metric.isOpen_ball hF0 hsmallmap hentry
  obtain ⟨Ventry,hVentry,hp0entry,hentryV⟩ := parameter_uniform_entry hF p0 hB Metric.isOpen_ball hN
  let U : Set P := V∩(Vshift∩Ventry)
  refine ⟨U,hVopen.inter (hVshift.inter hVentry),⟨hp0V,hp0shift,hp0entry⟩,?_⟩
  intro p hp
  have hshift : dist (F p center) center≤(1-(q:ℝ))*a/2 := hp.2.1.le
  obtain ⟨z,hzhalf,hz,hbasin,hunique⟩ := fixed_center_ball_attraction ha hq (hL p hp.1) hshift
  refine ⟨z,hz,?_⟩
  intro x
  have hprefix : (F p)^[N+2] x∈Metric.closedBall center a := by
    have hh := hentryV p hp.2.2 (habsorb p x)
    change dist ((F p)^[N] ((F p)^[2] x)) center<a/2 at hh
    rw [←Function.iterate_add_apply] at hh
    change dist ((F p)^[N+2] x) center≤a
    linarith
  have ht := hbasin ((F p)^[N+2] x) hprefix
  apply (tendsto_add_atTop_iff_nat (f:=fun n => (F p)^[n] x) (N+2)).1
  simpa only [←Function.iterate_add_apply] using ht

#print axioms global_attraction_neighborhood
end
end BDRS.RankTwoNeighborhood
