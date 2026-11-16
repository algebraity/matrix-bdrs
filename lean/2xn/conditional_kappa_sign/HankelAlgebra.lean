import Mathlib.Tactic

namespace BDRS.ConditionalMoments
noncomputable section
set_option maxHeartbeats 0

def minor (m : ℕ → ℝ) (j : ℕ) : ℝ := m j*m (j+2)-(m (j+1))^2
def gap (m : ℕ → ℝ) (j : ℕ) : ℝ := m j*m (j+3)-m (j+1)*m (j+2)
def hankel (m : ℕ → ℝ) : ℝ :=
  m 0*m 2*m 4+2*m 1*m 2*m 3-m 0*(m 3)^2-m 4*(m 1)^2-(m 2)^3
def shift (n : ℕ → ℝ) (t : ℝ) (j : ℕ) : ℝ := n j+t*n (j+1)

theorem three_minor_identities (n : ℕ → ℝ) :
    gap n 1*minor n 0-gap n 0*minor n 1=n 1*hankel n ∧
    minor n 0*minor n 2-(minor n 1)^2=n 2*hankel n ∧
    minor n 2*gap n 0-minor n 1*gap n 1=n 3*hankel n := by
  unfold gap minor hankel
  constructor
  · ring
  · constructor <;> ring

lemma shifted_minors (n : ℕ → ℝ) (t : ℝ) :
    minor (shift n t) 0=minor n 0+t*gap n 0+t^2*minor n 1 ∧
    minor (shift n t) 1=minor n 1+t*gap n 1+t^2*minor n 2 := by
  unfold minor shift gap
  constructor <;> ring

lemma minor_derivative_algebra (n : ℕ → ℝ) (p t : ℝ) :
    (-p*n 1)*shift n t 2+shift n t 0*(-p*n 3)-
        2*shift n t 1*(-p*n 2)=-p*(gap n 0+2*t*minor n 1) ∧
    (-p*n 2)*shift n t 3+shift n t 1*(-p*n 4)-
        2*shift n t 2*(-p*n 3)=-p*(gap n 1+2*t*minor n 2) := by
  unfold shift gap minor
  constructor <;> ring

/-- The quotient numerator identity is universal real polynomial algebra. -/
theorem quotient_numerator_identity (n : ℕ → ℝ) (p t : ℝ) :
    (-p*(gap n 1+2*t*minor n 2))*minor (shift n t) 0-
      minor (shift n t) 1*(-p*(gap n 0+2*t*minor n 1))=
      -p*hankel n*(n 1+2*t*n 2+t^2*n 3) := by
  unfold gap minor shift hankel
  ring

/-- The finite-product identity used in the actual physical factorization. -/
theorem quadratic_product_identity (a b d x y : ℝ) :
    (a+2*x*b+x^2*d)*(a+2*y*b+y^2*d)-(a+(x+y)*b+x*y*d)^2=
      (x-y)^2*(a*d-b^2) := by ring

#print axioms three_minor_identities
#print axioms quotient_numerator_identity
#print axioms quadratic_product_identity
end
end BDRS.ConditionalMoments
