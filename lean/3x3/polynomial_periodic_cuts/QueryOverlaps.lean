import FiniteProfiles

namespace BDRS.FiniteQuery
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ColumnOverlap BDRS.HybridOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A valid column cross bound gives a formal certificate with EXACT quotient C.
No unnecessary attainment premise is needed for this stronger implication. -/
theorem column_cross_certificate {K : I → J → ℝ} {C : J → J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hC : ∀ j h, 0 < C j h)
    (hcross : ∀ i l j h, K i j*K l h ≤ C j h*K i h*K l j) :
    ∃ lower upper : J → J → ℝ,
      (∀ j h, 0 < lower j h) ∧ (∀ j h, 0 < upper j h) ∧
      (∀ i j h, lower j h*K i h ≤ K i j) ∧
      (∀ i j h, K i j ≤ upper j h*K i h) ∧
      (∀ j h, upper j h/lower j h = C j h) := by
  have hmin : ∀ j h, ∃ i : I, ∀ l, K i j/K i h ≤ K l j/K l h := by
    intro j h
    obtain ⟨i,_,hi⟩ := Finset.exists_min_image Finset.univ (fun i : I => K i j/K i h)
      Finset.univ_nonempty
    exact ⟨i,fun l => hi l (Finset.mem_univ _)⟩
  choose idx hidx using hmin
  let lower : J → J → ℝ := fun j h => K (idx j h) j/K (idx j h) h
  let upper : J → J → ℝ := fun j h => C j h*lower j h
  have hlp : ∀ j h, 0 < lower j h := fun j h => div_pos (hK _ _) (hK _ _)
  refine ⟨lower,upper,hlp,fun j h => mul_pos (hC j h) (hlp j h),?_,?_,?_⟩
  · intro i j h
    exact (le_div_iff₀ (hK i h)).mp (hidx j h i)
  · intro i j h
    calc
      K i j ≤ (C j h*K i h*K (idx j h) j)/K (idx j h) h :=
        (le_div_iff₀ (hK _ _)).2 (hcross i (idx j h) j h)
      _ = upper j h*K i h := by dsimp [upper,lower]; ring
  · intro j h
    exact mul_div_cancel_right₀ (C j h) (ne_of_gt (hlp j h))

/-- The actual positive theta/tau equations bind the finite overlap weights. -/
theorem query_overlap_polynomial_cuts {p : ℕ} [NeZero p]
    {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    {BR : I → I → ℝ} {BC : J → J → ℝ} {theta : I → ℝ} {tau : J → ℝ} {g : ℝ}
    {q : Fin p → J → ℝ} {lam : Fin p → ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hmass : ∑ i, r i = ∑ j, c j)
    (hq : ∀ t j, 0 < q t j) (hlam : ∀ t, 0 < lam t)
    (hanchor : ∀ t, q t j0 = 1)
    (hrec : ∀ t j, sinkhorn K r c (fun h => (q t h)^2/q (t-1) h) j = lam t*q (t+1) j)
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
  obtain ⟨lower,upper,hlp,hup,hlo,hhi,hratio⟩ := column_cross_certificate hK hBC hcol
  have hthetaeq : theta = overlapWeight r BR := by
    funext i
    exact (eq_div_iff (ne_of_gt (Finset.sum_pos (fun l _ => mul_pos (hr l) (hBR l i))
      Finset.univ_nonempty))).2 (htheta i)
  have htaueq : tau = columnWeight c lower upper := by
    funext j
    dsimp [columnWeight]
    simp only [hratio]
    exact (eq_div_iff (ne_of_gt (Finset.sum_pos
      (fun h _ => mul_pos (hc h) (sq_pos_of_pos (hBC h j))) Finset.univ_nonempty))).2 (htau j)
  have hglob : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h := by
    intro i l j h
    apply (hrow i l j h).trans
    simpa only [mul_assoc] using mul_le_mul_of_nonneg_right (hglobal i l)
      (mul_nonneg (hK l j).le (hK i h).le)
  have hh := finite_profile_polynomial_cuts j0 hK hr hc hmass hq hlam hanchor hrec
    hnonconstant hBR hrow hlp hup hlo hhi hg hglob
  simpa only [←hthetaeq,←htaueq] using hh

#print axioms column_cross_certificate
#print axioms query_overlap_polynomial_cuts
end
end BDRS.FiniteQuery
