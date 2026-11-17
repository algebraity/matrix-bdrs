import ActualCorrelation

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

lemma covariance_symmetric (c f g : J → ℝ) : covariance c f g=covariance c g f := by
  have he : (∑ j,c j*f j*g j)=(∑ j,c j*g j*f j) :=by
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold covariance
  rw [he]
  ring

lemma covariance_sub_right (c f g h : J → ℝ) :
    covariance c f (fun j=>g j-h j)=covariance c f g-covariance c f h := by
  have he : (∑ j,c j*f j*(g j-h j))=(∑ j,c j*f j*g j)-(∑ j,c j*f j*h j) :=by
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hm : average c (fun j=>g j-h j)=average c g-average c h :=by
    unfold average
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold covariance
  rw [he,hm]
  ring

lemma covariance_zero_left (c g : J → ℝ) : covariance c (fun _=>0) g=0 :=by
  simp [covariance,average]

theorem covariance_family_derivative (c : J → ℝ) {f g : ℝ → J → ℝ}
    {fp gp : J → ℝ} {t : ℝ}
    (hf : ∀ j,HasDerivAt (fun v=>f v j) (fp j) t)
    (hg : ∀ j,HasDerivAt (fun v=>g v j) (gp j) t) :
    HasDerivAt (fun v=>covariance c (f v) (g v))
      (covariance c fp (g t)+covariance c (f t) gp) t := by
  have hcross : ∀ j∈(Finset.univ : Finset J),
      HasDerivAt (fun v=>c j*f v j*g v j)
        (c j*(fp j*g t j+f t j*gp j)) t :=by
    intro j _
    convert ((hf j).mul (hg j)).const_mul (c j) using 1
    · funext v
      simp only [Pi.mul_apply]
      ring
  have hmf : HasDerivAt (fun v=>average c (f v)) (average c fp) t :=by
    exact HasDerivAt.fun_sum (fun j _=>(hf j).const_mul (c j))
  have hmg : HasDerivAt (fun v=>average c (g v)) (average c gp) t :=by
    exact HasDerivAt.fun_sum (fun j _=>(hg j).const_mul (c j))
  have hh:=(HasDerivAt.fun_sum hcross).sub (hmf.mul hmg)
  have he : (∑ j,c j*(fp j*g t j+f t j*gp j))=
      (∑ j,c j*fp j*g t j)+(∑ j,c j*f t j*gp j) :=by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  convert hh using 1
  · rfl
  · rw [he]
    unfold covariance
    ring

namespace Model
variable (P : Model J)

lemma endpointCell_derivative_sub (w : ℝ) (j : J) :
    HasDerivAt (fun v=>P.endpointCell v j) (P.endpointCell w j-(P.endpointCell w j)^2) w := by
  convert P.endpointCell_derivative w j using 1
  ring

lemma endpointCov_derivative (w0 w : ℝ) :
    HasDerivAt (P.endpointCov w0)
      (P.endpointCov w0 w-covariance P.c (P.endpointCell w0) (fun j=>(P.endpointCell w j)^2)) w := by
  have hh:=covariance_family_derivative P.c
    (f:=fun _=>P.endpointCell w0) (g:=P.endpointCell)
    (fun j=>hasDerivAt_const w (P.endpointCell w0 j)) (P.endpointCell_derivative_sub w)
  convert hh using 1
  · rfl
  · rw [covariance_zero_left,covariance_sub_right]
    unfold endpointCov
    ring

lemma varianceW_derivative_covariance (w : ℝ) :
    HasDerivAt P.varianceW
      (2*P.varianceW w-2*covariance P.c (P.endpointCell w) (fun j=>(P.endpointCell w j)^2)) w := by
  have hh:=covariance_family_derivative P.c (f:=P.endpointCell) (g:=P.endpointCell)
    (P.endpointCell_derivative_sub w) (P.endpointCell_derivative_sub w)
  have hf : (fun v=>covariance P.c (P.endpointCell v) (P.endpointCell v))=P.varianceW :=
    funext (P.endpointCov_self)
  rw [hf] at hh
  convert hh using 1
  rw [covariance_symmetric P.c (fun j=>P.endpointCell w j-(P.endpointCell w j)^2)
    (P.endpointCell w),covariance_sub_right]
  have he : covariance P.c (P.endpointCell w) (P.endpointCell w)=P.varianceW w :=P.endpointCov_self w
  rw [he]
  ring

theorem correlationSquared_derivative (w0 w : ℝ) :
    HasDerivAt (P.correlationSquared w0)
      (-2*P.endpointCov w0 w*P.endpointNumerator w0 w/
        (P.varianceW w0*(P.varianceW w)^2)) w := by
  have hd:=(P.varianceW_derivative_covariance w).const_mul (P.varianceW w0)
  have hh:=((P.endpointCov_derivative w0 w).pow 2).div hd
    (mul_ne_zero (ne_of_gt (P.varianceW_pos w0)) (ne_of_gt (P.varianceW_pos w)))
  have hself : covariance P.c (P.endpointCell w) (P.endpointCell w)=P.varianceW w :=P.endpointCov_self w
  convert hh using 1
  · rfl
  · simp only [Pi.pow_apply]
    unfold endpointNumerator Correlation.derivativeNumerator
    rw [hself]
    unfold endpointCov
    field_simp [ne_of_gt (P.varianceW_pos w0),ne_of_gt (P.varianceW_pos w)]
    <;>ring

#print axioms endpointCov_derivative
#print axioms varianceW_derivative_covariance
#print axioms correlationSquared_derivative
end Model
end
end BDRS.GlobalArc
