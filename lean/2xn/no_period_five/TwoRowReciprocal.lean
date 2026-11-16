import TwoRowNoPeriodFour

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

theorem scalarMap_diagonal_monotone {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho)
    (hx : 0<x) (hy : 0<y) (hxy : x≤y) : scalarMap k c rho x x≤scalarMap k c rho y y := by
  let u : J → ℝ := fun j => 1/k j
  have hu : ∀ j, 0<u j := fun j => one_div_pos.2 (hk j)
  have hnonneg : ∀ t, 0≤BDRS.TwoColumn.slope c u (Real.exp t) := by
    intro t
    have he := Real.exp_pos t
    have hv := BDRS.TwoColumn.variance_nonneg (a:=fun j => 1/(Real.exp t+u j)) hc
    have hnum : 0≤BDRS.TwoColumn.mass c*BDRS.TwoColumn.A2 c u (Real.exp t)-
        (BDRS.TwoColumn.H1 c u (Real.exp t))^2 := by
      simpa [BDRS.TwoColumn.A2,BDRS.TwoColumn.H1,div_pow,one_pow,mul_div_assoc,div_eq_mul_inv] using hv
    exact div_nonneg (mul_nonneg he.le hnum)
      (mul_pos (BDRS.TwoColumn.H1_pos hc hu he) (BDRS.TwoColumn.H2_pos hc hu he)).le
  have hm : Monotone (BDRS.TwoColumn.sigma c u rho) := monotone_of_hasDerivAt_nonneg
    (fun _ => BDRS.TwoColumn.sigma_derivative hc hu) hnonneg
  have h := hm (Real.log_le_log hx hxy)
  apply (Real.log_le_log_iff (scalarMap_pos hk hc hrho hx hx) (scalarMap_pos hk hc hrho hy hy)).1
  simpa only [log_scalarMap_diagonal hk hc hrho hx,log_scalarMap_diagonal hk hc hrho hy] using h

theorem scalarMap_reciprocal {k c : J → ℝ} {rho x y : ℝ}
    (hk : ∀ j, 0<k j) (hc : ∀ j, 0<c j) (hrho : 0<rho) (hx : 0<x) (hy : 0<y) :
    scalarMap (fun j => 1/k j) c (1/rho) (1/x) (1/y)=1/scalarMap k c rho x y := by
  have h0 : moment0 (fun j => 1/k j) c (1/x)=x^2*moment2 k c x := by
    unfold moment0 moment2
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hden : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    have hden2 : 1+k j*x*2+(k j)^2*x^2 ≠ 0 := by
      have h : 1+k j*x*2+(k j)^2*x^2=(1+k j*x)^2 := by ring
      rw [h]
      exact pow_ne_zero 2 hden
    field_simp [ne_of_gt (hk j),ne_of_gt hx,hden]
    <;> ring_nf
    <;> field_simp [hden,hden2]
    <;> ring
  have h1 : moment1 (fun j => 1/k j) c (1/x)=x^2*moment1 k c x := by
    unfold moment1
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hden : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    have hden2 : 1+k j*x*2+(k j)^2*x^2 ≠ 0 := by
      have h : 1+k j*x*2+(k j)^2*x^2=(1+k j*x)^2 := by ring
      rw [h]
      exact pow_ne_zero 2 hden
    field_simp [ne_of_gt (hk j),ne_of_gt hx,hden]
    <;> ring_nf
    <;> field_simp [hden,hden2]
    <;> ring
  have h2 : moment2 (fun j => 1/k j) c (1/x)=x^2*moment0 k c x := by
    unfold moment2 moment0
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    have hden : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
    have hden2 : 1+k j*x*2+(k j)^2*x^2 ≠ 0 := by
      have h : 1+k j*x*2+(k j)^2*x^2=(1+k j*x)^2 := by ring
      rw [h]
      exact pow_ne_zero 2 hden
    field_simp [ne_of_gt (hk j),ne_of_gt hx,hden]
    <;> ring_nf
    <;> field_simp [hden,hden2]
    <;> ring
  rw [scalarMap_fraction,scalarMap_fraction,h0,h1,h2]
  obtain ⟨hA,hB,hC⟩ := moments_pos hk hc hx
  have hN : 0<moment0 k c x+y*moment1 k c x := by positivity
  have hD : 0<moment1 k c x+y*moment2 k c x := by positivity
  field_simp [ne_of_gt hrho,ne_of_gt hx,ne_of_gt hy,ne_of_gt hN,ne_of_gt hD]
  <;> ring

#print axioms scalarMap_diagonal_monotone
#print axioms scalarMap_reciprocal
end
end BDRS.TwoRow
