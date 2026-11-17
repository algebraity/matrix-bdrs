import FixedPowerConvergence

namespace BDRS.RankTwoNeighborhood
open Set Filter Function
open scoped Topology
noncomputable section
variable {X : Type*} [MetricSpace X] [CompleteSpace X]

/-- One fixed-center ball is a self-map and attracting basin under a strict
Lipschitz bound and a small center drift. Neither self-mapping nor a supplied
moving fixed point is assumed. -/
theorem fixed_center_ball_attraction {f : X → X} {center : X} {a : ℝ} {q : NNReal}
    (ha : 0<a) (hq : q<1)
    (hL : LipschitzOnWith q f (Metric.closedBall center a))
    (hshift : dist (f center) center≤(1-(q:ℝ))*a/2) :
    ∃ z : X,dist z center≤a/2 ∧ IsFixedPt f z ∧
      (∀ x∈Metric.closedBall center a,Tendsto (fun n => f^[n] x) atTop (𝓝 z)) ∧
      (∀ w∈Metric.closedBall center a,IsFixedPt f w → w=z) := by
  have hcenter : center∈Metric.closedBall center a := by simp [ha.le]
  have hqR : (q:ℝ)<1 := hq
  have hmap : MapsTo f (Metric.closedBall center a) (Metric.closedBall center a) := by
    intro x hx
    have hxa : dist x center≤a := hx
    have hdist := hL.dist_le_mul x hx center hcenter
    have htri := dist_triangle (f x) (f center) center
    have hscaled := mul_le_mul_of_nonneg_left hxa q.coe_nonneg
    change dist (f x) center≤a
    nlinarith
  obtain ⟨z,hzB,hz,hlim,hunique⟩ :=
    BDRS.FiniteIterateCertificate.converges_on_closed_invariant_set
      Metric.isClosed_closedBall ⟨center,hcenter⟩ hmap hL.continuousOn
      (by norm_num : 0<(1:ℕ)) hq (by simpa using hL)
  have hdist := hL.dist_le_mul z hzB center hcenter
  have htri := dist_triangle (f z) (f center) center
  have hfix : f z=z := hz
  rw [hfix] at hdist htri
  have hzhalf : dist z center≤a/2 := by nlinarith
  exact ⟨z,hzhalf,hz,hlim,hunique⟩

#print axioms fixed_center_ball_attraction
end
end BDRS.RankTwoNeighborhood
