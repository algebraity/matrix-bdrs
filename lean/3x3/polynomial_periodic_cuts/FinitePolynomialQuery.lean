import PolynomialTransitions
import QueryPairBounds

namespace BDRS.FiniteQuery
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A positive finite polynomial assignment has all four nonstrict hybrid cuts.
Positive input/gradient gauges unify the three immutable query encodings. -/
theorem polynomial_query_overlap_cuts {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {BR : I → I → ℝ} {BC : J → J → ℝ} {theta : I → ℝ} {tau : J → ℝ} {g : ℝ}
    {q z D : Fin p → J → ℝ} {a : Fin p → I → ℝ} {scale gamma : Fin p → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j) (hq : ∀ t j, 0 < q t j)
    (hz : ∀ t j, 0 < z t j) (hs : ∀ t, 0 < scale t) (hgam : ∀ t, 0 < gamma t)
    (hanchor : ∀ t, q t j0 = 1)
    (hzrel : ∀ t j, z t j*q (t-1) j = scale t*(q t j)^2)
    (ha : ∀ t i, a t i*rowDen K (z t) i = r i)
    (hD : ∀ t j, D t j = gamma t*(∑ i, K i j*a t i))
    (hpoly : ∀ t j, c j0*q (t+1) j*D t j = c j*D t j0)
    (hnonconstant : ∃ t j, q t j ≠ q 0 j)
    (hBR : ∀ i l, 0 < BR i l) (hBC : ∀ j h, 0 < BC j h)
    (hrow : ∀ i l j h, K i j*K l h ≤ BR i l*K l j*K i h)
    (hcol : ∀ i l j h, K i j*K l h ≤ BC j h*K i h*K l j)
    (hg : 1 ≤ g) (hglobal : ∀ i l, BR i l ≤ g^2)
    (htheta : ∀ i, theta i*(∑ l, r l*BR l i) = r i)
    (htau : ∀ j, tau j*(∑ h, c h*(BC h j)^2) = c j) :
    (g+1)^2 ≤ 3*(g-1)^2 ∧
      g+1 ≤ 3*(g-1)*(1-∑ i, theta i) ∧
      g+1 ≤ 3*(g-1)*(1-∑ j, tau j) ∧
      1 ≤ 3*(1-∑ i, theta i)*(1-∑ j, tau j) := by
  have htrans := fun t => polynomial_transition j0 hK hr hc (hq (t-1)) (hq t)
    (hz t) (hs t) (hgam t) (hzrel t) (ha t) (hD t) (hpoly t)
  let lam : Fin p → ℝ := fun t => gamma t*c j0/(scale t*D t j0)
  have hl : ∀ t, 0 < lam t := fun t =>
    div_pos (mul_pos (hgam t) (hc j0)) (mul_pos (hs t) ((htrans t).1 j0))
  have hrec : ∀ t j, sinkhorn K r c (fun h => (q t h)^2/q (t-1) h) j = lam t*q (t+1) j :=
    fun t => (htrans t).2
  exact query_overlap_polynomial_cuts j0 hK hr hc hmass hq hl hanchor hrec hnonconstant
    hBR hBC hrow hcol hg hglobal htheta htau

#print axioms polynomial_query_overlap_cuts
end
end BDRS.FiniteQuery
