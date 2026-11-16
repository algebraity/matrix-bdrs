import FiniteProfiles

namespace BDRS.FiniteQuery
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- All positive factored/cubic/cleared equations share this transition identity. -/
theorem polynomial_transition {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {prev cur next z D : J → ℝ} {a : I → ℝ} {scale gamma : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hprev : ∀ j, 0 < prev j) (hcur : ∀ j, 0 < cur j)
    (hz : ∀ j, 0 < z j) (hs : 0 < scale) (hg : 0 < gamma)
    (hzrel : ∀ j, z j*prev j = scale*(cur j)^2)
    (ha : ∀ i, a i*rowDen K z i = r i)
    (hD : ∀ j, D j = gamma*(∑ i, K i j*a i))
    (hpoly : ∀ j, c j0*next j*D j = c j*D j0) :
    (∀ j, 0 < D j) ∧
      (∀ j, sinkhorn K r c (fun h => (cur h)^2/prev h) j =
        (gamma*c j0/(scale*D j0))*next j) := by
  let raw : J → ℝ := fun h => (cur h)^2/prev h
  have hraw : ∀ j, 0 < raw j := fun j => div_pos (sq_pos_of_pos (hcur j)) (hprev j)
  have haz : ∀ i, a i = r i/rowDen K z i := fun i =>
    (eq_div_iff (ne_of_gt (rowDen_pos hK hz i))).2 (ha i)
  have hDc : ∀ j, D j = gamma*colDen K r z j := by
    intro j
    rw [hD]
    simp only [haz,colDen]
  have hDp : ∀ j, 0 < D j := fun j => by
    rw [hDc]
    exact mul_pos hg (colDen_pos hK hr hz j)
  have hzscale : z = fun j => scale*raw j := by
    funext j
    calc
      z j = (scale*(cur j)^2)/prev j := (eq_div_iff (ne_of_gt (hprev j))).2 (hzrel j)
      _ = scale*raw j := by dsimp [raw]; ring
  have hhom : ∀ j, sinkhorn K r c z j = scale*sinkhorn K r c raw j := by
    rw [hzscale]
    exact sinkhorn_homogeneous (ne_of_gt hs)
      (fun i => ne_of_gt (rowDen_pos hK hraw i))
      (fun j => ne_of_gt (colDen_pos hK hr hraw j))
  refine ⟨hDp,?_⟩
  intro j
  have hp := hpoly j
  have hcol : colDen K r z j = D j/gamma :=
    (eq_div_iff (ne_of_gt hg)).2 (by rw [hDc]; ring)
  have hsz : sinkhorn K r c z j = gamma*c j0/D j0*next j := by
    unfold sinkhorn
    rw [hcol]
    field_simp [ne_of_gt hg,ne_of_gt (hDp j),ne_of_gt (hDp j0)]
    nlinarith
  have heq := hhom j
  rw [hsz] at heq
  dsimp [raw] at heq ⊢
  field_simp [ne_of_gt hs,ne_of_gt (hDp j0)] at heq ⊢
  nlinarith

#print axioms polynomial_transition
end
end BDRS.FiniteQuery
