import ArcModel
import Mathlib.Algebra.Order.BigOperators.Ring.Finset

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

def average (w f : J → ℝ) : ℝ := ∑ j,w j*f j
def covariance (w f g : J → ℝ) : ℝ :=
  (∑ j,w j*f j*g j)-average w f*average w g

lemma sum_affine (w u : J → ℝ) (a b : ℝ) :
    (∑ j,w j*(a*u j+b))=a*average w u+b*(∑ j,w j) := by
  unfold average
  rw [Finset.mul_sum,Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma covariance_center_first {w u v : J → ℝ} {m : ℝ}
    (hm : average w u=m) :
    covariance w u v=∑ j,w j*(u j-m)*v j := by
  unfold covariance
  rw [hm]
  unfold average
  rw [Finset.mul_sum,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma covariance_centered {w f g : J → ℝ} (hw : ∑ j,w j=1) :
    covariance w f g=∑ j,w j*(f j-average w f)*(g j-average w g) := by
  let m:=average w f
  let n:=average w g
  have hm : (∑ j,w j*f j)=m := rfl
  have hn : (∑ j,w j*g j)=n := rfl
  calc
    covariance w f g=(∑ j,w j*f j*g j)-m*n := rfl
    _=(∑ j,(w j*f j*g j-m*(w j*g j)-n*(w j*f j)+(m*n)*w j)) := by
      simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,
        ←Finset.mul_sum,hw,hm,hn]
      ring
    _=(∑ j,w j*(f j-average w f)*(g j-average w g)) := by
      apply Finset.sum_congr rfl
      intro j _
      dsimp [m,n]
      ring

lemma covariance_difference_subtract_affine {c p u v : J → ℝ} {m a b : ℝ}
    (hc : ∑ j,c j=1) (hp : ∑ j,p j=1)
    (hcm : average c u=m) (hpm : average p u=m) :
    covariance c u v-covariance p u v=
      ∑ j,(c j-p j)*((u j-m)*v j-(a*u j+b)) := by
  have he : (∑ j,c j*(a*u j+b))=(∑ j,p j*(a*u j+b)) := by
    rw [sum_affine,sum_affine,hcm,hpm,hc,hp]
  rw [covariance_center_first hcm,covariance_center_first hpm]
  calc
    (∑ j,c j*(u j-m)*v j)-(∑ j,p j*(u j-m)*v j)=
        (∑ j,c j*(u j-m)*v j)-(∑ j,p j*(u j-m)*v j)-
          ((∑ j,c j*(a*u j+b))-(∑ j,p j*(a*u j+b))) := by rw [he];ring
    _=∑ j,(c j-p j)*((u j-m)*v j-(a*u j+b)) := by
      rw [←Finset.sum_sub_distrib,←Finset.sum_sub_distrib,←Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro j _
      ring

lemma weighted_cauchy {w f g : J → ℝ} (hw : ∀ j,0≤w j) :
    (∑ j,w j*f j*g j)^2≤(∑ j,w j*(f j)^2)*(∑ j,w j*(g j)^2) := by
  have hh:=Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ:Finset J)
    (fun j=>Real.sqrt (w j)*f j) (fun j=>Real.sqrt (w j)*g j)
  have hcross : (∑ j,(Real.sqrt (w j)*f j)*(Real.sqrt (w j)*g j))=
      ∑ j,w j*f j*g j := by
    apply Finset.sum_congr rfl
    intro j _
    calc
      (Real.sqrt (w j)*f j)*(Real.sqrt (w j)*g j)=
          (Real.sqrt (w j))^2*f j*g j := by ring
      _=w j*f j*g j := by rw [Real.sq_sqrt (hw j)]
  have hsqf : (∑ j,(Real.sqrt (w j)*f j)^2)=∑ j,w j*(f j)^2 := by
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_pow,Real.sq_sqrt (hw j)]
  have hsqg : (∑ j,(Real.sqrt (w j)*g j)^2)=∑ j,w j*(g j)^2 := by
    apply Finset.sum_congr rfl
    intro j _
    rw [mul_pow,Real.sq_sqrt (hw j)]
  rwa [hcross,hsqf,hsqg] at hh

theorem covariance_cauchy {w f g : J → ℝ} (hw : ∀ j,0≤w j) (hws : ∑ j,w j=1) :
    (covariance w f g)^2≤covariance w f f*covariance w g g := by
  have hh:=weighted_cauchy (f:=fun j=>f j-average w f)
    (g:=fun j=>g j-average w g) hw
  have hcross:=covariance_centered (f:=f) (g:=g) hws
  have hf:=covariance_centered (f:=f) (g:=f) hws
  have hg:=covariance_centered (f:=g) (g:=g) hws
  have hf' : covariance w f f=∑ j,w j*(f j-average w f)^2 := by
    rw [hf]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hg' : covariance w g g=∑ j,w j*(g j-average w g)^2 := by
    rw [hg]
    apply Finset.sum_congr rfl
    intro j _
    ring
  rw [←hcross,←hf',←hg'] at hh
  exact hh

namespace Model
variable (P : Model J)

lemma covariance_u_self (t : ℝ) : covariance P.c (P.u t) (P.u t)=P.G t := by
  have hs : (∑ j,P.c j*P.u t j*P.u t j)=P.C t := by
    rw [←P.second_moment t]
    apply Finset.sum_congr rfl
    intro j _
    ring
  unfold covariance average
  rw [hs]
  change P.C t-P.Q t*P.Q t=P.G t
  dsimp [G]
  ring

end Model
#print axioms covariance_centered
#print axioms weighted_cauchy
#print axioms covariance_cauchy
end
end BDRS.GlobalArc
