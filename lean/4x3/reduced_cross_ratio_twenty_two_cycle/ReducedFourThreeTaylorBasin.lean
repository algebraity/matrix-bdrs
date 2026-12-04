import ReducedFourThreeTaylorData

namespace BDRS.ReducedFourThree
open BDRS.ProjectiveCycle Filter Metric Set Taylor
open scoped Topology
noncomputable section

theorem taylor_basin_radius : taylorData.ballRadius = 1/100 := by
  norm_num [TaylorBasinData.ballRadius, taylorData, basinRadiusNum, basinRadiusDen]

theorem taylor_basin_factor : taylorData.factor ≤ 98216/100000 := by
  rw [TaylorBasinData.factor, taylor_basin_radius]
  norm_num [taylorData, amount, unit, basinBoundNum]

/-- A radius-one-hundredth closed ball in the rational similarity chart lies in
the basin of the attracting period-twenty-two cycle. The forty-four-step return
contracts distance to the phase-zero point throughout the ball. -/
theorem reduced_four_three_taylor_basin :
    ∃ u : Controls → ℝ, (∀ h, |u h-1| ≤ rootTol) ∧ (∀ o, model.F u o = 0) ∧
      ∀ x ∈ closedBall (chartCoordinates u) (1/100),
        ((positiveStateStep K r c 2)^[44] (stateInChart x) =
          stateInChart (taylorData.returnMap u x)) ∧
        (dist (taylorData.returnMap u x) (chartCoordinates u) ≤
          (98216/100000)*dist x (chartCoordinates u)) ∧
        (∀ t : Times,
          Tendsto (fun n : ℕ => (positiveStateStep K r c 2)^[22*n+t.val] (stateInChart x))
            atTop (𝓝 (phaseState u t))) := by
  obtain ⟨u, hs, hF⟩ := exists_shooting_root
  have hu : ∀ h, |u h-1| ≤ rootTol := by
    intro h
    have hc := hs h
    norm_num [rootTol] at hc ⊢
    exact hc
  refine ⟨u,hu,hF,?_⟩
  intro x hx
  rw [← taylor_basin_radius] at hx
  refine ⟨taylorData_checked.physical_return hu hF hx, ?_, fun t =>
    taylorData_checked.converges hu hF hx t⟩
  exact (taylorData_checked.radial_contraction hu hx).trans
    (mul_le_mul_of_nonneg_right taylor_basin_factor dist_nonneg)

#print axioms reduced_four_three_taylor_basin
end
end BDRS.ReducedFourThree
