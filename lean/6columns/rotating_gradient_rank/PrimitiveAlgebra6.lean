import NoPeriodTwo

namespace BDRS.PrimitiveSix
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
abbrev C := Fin 6

def reciprocal (h : C → ℝ) (j : C) : ℝ := 1/h j
def half (h : C → ℝ) : C → ℝ := ![h 3,h 4,h 5,h 0,h 1,h 2]
def input (h : C → ℝ) : C → ℝ :=
  ![h 2/(h 1)^2,h 3/(h 2)^2,h 4/(h 3)^2,h 5/(h 4)^2,h 0/(h 5)^2,h 1/(h 0)^2]
def extrapolated (q : C → ℝ) : C → ℝ :=
  ![(q 1)^2/q 2,(q 2)^2/q 3,(q 3)^2/q 4,(q 4)^2/q 5,(q 5)^2/q 0,(q 0)^2/q 1]
def primitiveE (h : C → ℝ) : ℝ := 2*h 0+h 1-h 2-2*h 3-h 4+h 5
def primitiveF (h : C → ℝ) : ℝ := h 1+h 2-h 4-h 5

lemma reciprocal_twice (h : C → ℝ) : reciprocal (reciprocal h)=h := by
  funext j
  simp [reciprocal]
lemma half_reciprocal (h : C → ℝ) : half (reciprocal h)=reciprocal (half h) := by
  funext j
  fin_cases j <;> rfl
lemma half_half (h : C → ℝ) : half (half h)=h := by
  funext j
  fin_cases j <;> rfl
lemma reciprocal_pos {h : C → ℝ} (hh : ∀ j, 0 < h j) (j : C) : 0 < reciprocal h j := one_div_pos.mpr (hh j)
lemma half_pos {h : C → ℝ} (hh : ∀ j, 0 < h j) (j : C) : 0 < half h j := by
  fin_cases j <;> exact hh _
lemma input_pos {h : C → ℝ} (hh : ∀ j, 0 < h j) (j : C) : 0 < input h j := by
  fin_cases j <;> dsimp only [input] <;> exact div_pos (hh _) (sq_pos_of_pos (hh _))
lemma input_reciprocal {q : C → ℝ} (hq : ∀ j, 0 < q j) : input (reciprocal q)=extrapolated q := by
  funext j
  fin_cases j <;> norm_num [input,reciprocal,extrapolated] <;>
    field_simp [ne_of_gt (hq 0),ne_of_gt (hq 1),ne_of_gt (hq 2),ne_of_gt (hq 3),ne_of_gt (hq 4),ne_of_gt (hq 5)]
    <;> ring

lemma reciprocal_difference_identity {e u v z w : ℝ} (hu : u≠0) (hv : v≠0)
    (hue : u-v=e) (hze : z-w=e) :
    e*(z/v^2-w/u^2)=e^2*(v^2+z*(v+u))/(v^2*u^2) := by
  have hu' : u=v+e := by linarith
  have hw' : w=z-e := by linarith
  field_simp [hu,hv]
  rw [hu',hw']
  ring

lemma reciprocal_difference_nonnegative {e u v z w : ℝ} (hu : 0 < u) (hv : 0 < v) (hz : 0 < z)
    (hue : u-v=e) (hze : z-w=e) : 0 ≤ e*(z/v^2-w/u^2) := by
  rw [reciprocal_difference_identity (ne_of_gt hu) (ne_of_gt hv) hue hze]
  positivity

lemma reciprocal_difference_positive {e u v z w : ℝ} (hu : 0 < u) (hv : 0 < v) (hz : 0 < z)
    (hue : u-v=e) (hze : z-w=e) (he : e≠0) : 0 < e*(z/v^2-w/u^2) := by
  rw [reciprocal_difference_identity (ne_of_gt hu) (ne_of_gt hv) hue hze]
  exact div_pos (mul_pos (sq_pos_of_ne_zero he)
    (add_pos (sq_pos_of_pos hv) (mul_pos hz (add_pos hv hu))))
    (mul_pos (sq_pos_of_pos hv) (sq_pos_of_pos hu))

/-- Pairing opposite coordinates leaves independent positive phase gauges. -/
lemma paired_dot_identity (c h z : C → ℝ) (lam mu : ℝ) (hc : half c=c) :
    (∑ j, (z j-half z j)*(c j*h j/lam-c j*half h j/mu))=
      (1/lam+1/mu)*(c 0*(h 0-h 3)*(z 0-z 3)+
        c 1*(h 1-h 4)*(z 1-z 4)+c 2*(h 2-h 5)*(z 2-z 5)) := by
  have hc3 : c 3=c 0 := congrFun hc 0
  have hc4 : c 4=c 1 := congrFun hc 1
  have hc5 : c 5=c 2 := congrFun hc 2
  norm_num [half,Fin.sum_univ_succ]
  rw [hc3,hc4,hc5]
  ring

lemma zero_primitive_contrasts {h : C → ℝ} (hE : primitiveE h=0) (hF : primitiveF h=0) :
    h 0-h 3=h 4-h 1 ∧ h 0-h 3=h 2-h 5 := by
  unfold primitiveE at hE
  unfold primitiveF at hF
  constructor <;> linarith

#print axioms reciprocal_difference_identity
#print axioms paired_dot_identity
end
end BDRS.PrimitiveSix
