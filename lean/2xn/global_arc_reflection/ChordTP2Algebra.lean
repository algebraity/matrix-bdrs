import CorrelationMonotonicity

namespace BDRS.GlobalArc.Chord
open Matrix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

def coefficients (x y : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  !![1,x+y-2,(x-1)*(y-1);0,x,x*(y-1);0,y,y*(x-1)]
def polynomialRow (A : Matrix (Fin 3) (Fin 3) ℝ) (i : Fin 3) (t : ℝ) : ℝ :=
  A i 0+A i 1*t+A i 2*t^2
def evaluations (A : Matrix (Fin 3) (Fin 3) ℝ) (beta : J → ℝ) : Matrix J (Fin 3) ℝ :=
  fun j i=>polynomialRow A i (beta j)
def crossMoment (c : J → ℝ) (f g : Matrix J (Fin 3) ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
  fun i k=>∑ j,c j*f j i*g j k

lemma coefficients_det (x y : ℝ) : (coefficients x y).det=x*y*(x-y) :=by
  rw [Matrix.det_fin_three]
  norm_num [coefficients]
  ring

lemma coefficients_values (x y t : ℝ) :
    polynomialRow (coefficients x y) 0 t=(1+(x-1)*t)*(1+(y-1)*t) ∧
    polynomialRow (coefficients x y) 1 t=x*t*(1+(y-1)*t) ∧
    polynomialRow (coefficients x y) 2 t=y*t*(1+(x-1)*t) :=by
  simp only [polynomialRow,coefficients,Matrix.of_apply]
  norm_num
  constructor
  · ring
  constructor <;>ring

/-- Finite polynomial evaluation transport through ONE unnormalized moment Gram. -/
lemma crossMoment_transport (c beta : J → ℝ) (A B : Matrix (Fin 3) (Fin 3) ℝ) :
    crossMoment c (evaluations A beta) (evaluations B beta)=
      A*BDRS.ConditionalMoments.gram c beta 3*B.transpose :=by
  change Fin 3 → Fin 3 → ℝ at A B
  ext i k
  change (∑ j,c j*(A i 0+A i 1*beta j+A i 2*(beta j)^2)*
      (B k 0+B k 1*beta j+B k 2*(beta j)^2))=
    ∑ s : Fin 3,(∑ r : Fin 3,A i r*(∑ j,c j*(beta j)^(r.val+s.val)))*B k s
  simp only [Fin.sum_univ_three,Fin.val_zero,Fin.val_one,Fin.val_two]
  norm_num only [Nat.reduceAdd]
  simp only [Finset.mul_sum,Finset.sum_mul]
  repeat rw [←Finset.sum_add_distrib]
  simp only [Finset.sum_mul]
  repeat rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma crossMoment_transport_det (c beta : J → ℝ) (x1 x2 y1 y2 : ℝ) :
    (crossMoment c (evaluations (coefficients x1 x2) beta)
      (evaluations (coefficients y1 y2) beta)).det=
      x1*x2*y1*y2*(x2-x1)*(y2-y1)*
        BDRS.ConditionalMoments.hankel (BDRS.ConditionalMoments.moment c beta) :=by
  rw [crossMoment_transport,Matrix.det_mul,Matrix.det_mul,Matrix.det_transpose,
    coefficients_det,coefficients_det,BDRS.ConditionalMoments.gram_three_det]
  ring

lemma crossMoment_covariance_det (c f1 f2 g1 g2 : J → ℝ) (hc : ∑ j,c j=1) :
    (crossMoment c (fun j=>![1,f1 j,f2 j]) (fun j=>![1,g1 j,g2 j])).det=
      covariance c f1 g1*covariance c f2 g2-covariance c f1 g2*covariance c f2 g1 :=by
  rw [Matrix.det_fin_three]
  simp [crossMoment,hc]
  unfold covariance average
  ring

#print axioms coefficients_det
#print axioms crossMoment_transport_det
#print axioms crossMoment_covariance_det
end
end BDRS.GlobalArc.Chord
