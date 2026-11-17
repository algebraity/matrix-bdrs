import ArcSOSAlgebra
import ArcCovarianceTools

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

def matchedDensity (c u : J → ℝ) (e d D : ℝ) (j : J) : ℝ :=
  c j*(1+d*u j)/(D*(1+e*u j)^2)

/-- Both normalizations and the common mean will be derived from the physical match. -/
theorem covariance_square_gap {c u : J → ℝ} {e d D : ℝ}
    (hc : ∑ j,c j=1) (hp : ∑ j,matchedDensity c u e d D j=1)
    (hmean : average (matchedDensity c u e d D) u=average c u)
    (hD : D≠0) (hde : d-e≠0)
    (heu : ∀ j,1+e*u j≠0) (hdu : ∀ j,1+d*u j≠0) :
    covariance c u (fun j=>u j/(1+d*u j))-
        covariance (matchedDensity c u e d D) u (fun j=>u j/(1+d*u j))=
      (1+d*average c u)/(D^2*(d-e)^2)*
        ∑ j,c j*(residual e d D (u j))^2/((1+e*u j)^2*(1+d*u j)) := by
  let m:=average c u
  let lam:=-(1+d*m)/(D*(d-e)^2)
  let a:=-m+lam*D*(2*e-d)
  let b:=-lam*(1-D)
  have he:=covariance_difference_subtract_affine
    (v:=fun j=>u j/(1+d*u j)) (a:=a) (b:=b) hc hp rfl hmean
  rw [he,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have ht : (u j-m)*(u j/(1+d*u j))-(a*u j+b)=
      lam*residual e d D (u j)/(1+d*u j) := by
    dsimp [a,b,lam]
    convert lag_subtraction (m:=m) (u:=u j) hD hde (hdu j) using 1 <;>ring
  rw [ht]
  dsimp [matchedDensity,lam,m]
  unfold residual
  have heuc : 1+u j*e≠0 := by simpa [mul_comm] using heu j
  have hduc : 1+u j*d≠0 := by simpa [mul_comm] using hdu j
  field_simp [hD,hde,heu j,hdu j,heuc,hduc]
  <;>ring

theorem covariance_square_gap_nonneg {c u : J → ℝ} {e d D : ℝ}
    (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hp : ∑ j,matchedDensity c u e d D j=1)
    (hmean : average (matchedDensity c u e d D) u=average c u)
    (hD : 0<D) (hde : d-e≠0) (hm : 0<1+d*average c u)
    (heu : ∀ j,0<1+e*u j) (hdu : ∀ j,0<1+d*u j) :
    covariance (matchedDensity c u e d D) u (fun j=>u j/(1+d*u j))≤
      covariance c u (fun j=>u j/(1+d*u j)) := by
  have hid:=covariance_square_gap hcs hp hmean (ne_of_gt hD) hde
    (fun j=>ne_of_gt (heu j)) (fun j=>ne_of_gt (hdu j))
  have hsum : 0≤∑ j,c j*(residual e d D (u j))^2/
      ((1+e*u j)^2*(1+d*u j)) := by
    apply Finset.sum_nonneg
    intro j _
    exact div_nonneg (mul_nonneg (hc j).le (sq_nonneg _))
      (mul_nonneg (sq_nonneg _) (hdu j).le)
  have hfactor : 0≤(1+d*average c u)/(D^2*(d-e)^2) :=
    div_nonneg hm.le (mul_nonneg (sq_nonneg _) (sq_nonneg _))
  have hh:=mul_nonneg hfactor hsum
  rw [←hid] at hh
  linarith

theorem covariance_square_gap_pos {c u : J → ℝ} {e d D : ℝ}
    (hc : ∀ j,0<c j) (hcs : ∑ j,c j=1)
    (hp : ∑ j,matchedDensity c u e d D j=1)
    (hmean : average (matchedDensity c u e d D) u=average c u)
    (hD : 0<D) (hde : d-e≠0) (hm : 0<1+d*average c u)
    (heu : ∀ j,0<1+e*u j) (hdu : ∀ j,0<1+d*u j)
    (hr : ∃ j,residual e d D (u j)≠0) :
    covariance (matchedDensity c u e d D) u (fun j=>u j/(1+d*u j))<
      covariance c u (fun j=>u j/(1+d*u j)) := by
  have hid:=covariance_square_gap hcs hp hmean (ne_of_gt hD) hde
    (fun j=>ne_of_gt (heu j)) (fun j=>ne_of_gt (hdu j))
  obtain ⟨j,hj⟩:=hr
  have hsum : 0<∑ j,c j*(residual e d D (u j))^2/
      ((1+e*u j)^2*(1+d*u j)) := by
    have hn:=Finset.single_le_sum (fun j _=>div_nonneg
      (mul_nonneg (hc j).le (sq_nonneg (residual e d D (u j))))
      (mul_nonneg (sq_nonneg (1+e*u j)) (hdu j).le)) (Finset.mem_univ j)
    exact lt_of_lt_of_le (div_pos (mul_pos (hc j) (sq_pos_of_ne_zero hj))
      (mul_pos (sq_pos_of_pos (heu j)) (hdu j))) hn
  have hfactor : 0<(1+d*average c u)/(D^2*(d-e)^2) :=
    div_pos hm (mul_pos (sq_pos_of_pos hD) (sq_pos_of_ne_zero hde))
  have hh:=mul_pos hfactor hsum
  rw [←hid] at hh
  linarith

#print axioms covariance_square_gap
#print axioms covariance_square_gap_nonneg
#print axioms covariance_square_gap_pos
end
end BDRS.GlobalArc
