import StrictInterpolation
import ColumnEquations

namespace BDRS.StrictHermite
open Matrix
open scoped BigOperators ComplexOrder
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [DecidableEq I]

/-- All remaining residues are strictly positive; the ambient number is at most m+1. -/
theorem positive_finite_interpolation {R : ℝ} {x q d : I → ℝ}
    (hR : 0<R) (hx : Function.Injective x) (hxp : ∀ i, 0<x i)
    (hB : (hermiteB R x q d).PosDef) (hG : Matrix.PosDef (loewner1 x q d)) :
    ∃ (S : Finset (Option I)) (s c : S → ℝ),
      S.Nonempty ∧ S.card≤Fintype.card I+1 ∧
      (∀ j, 0<s j) ∧ (∀ j, 0<c j) ∧ (∑ j, c j)=R ∧
      ∀ i, (∑ j, c j/(x i+s j))=q i ∧
        (∑ j, c j/(x i+s j)^2)=d i := by
  classical
  obtain ⟨s,c,S,hS,hpos,hm,hv⟩ := strict_hermite_positive_masses hR hx hxp hB hG
  refine ⟨S,(fun j => s j),(fun j => c j),hS,?_,?_,?_,?_,?_⟩
  · simpa only [Fintype.card_option] using Finset.card_le_univ S
  · intro j
    exact (hpos j j.property).1
  · intro j
    exact (hpos j j.property).2
  · simpa only [Finset.sum_coe_sort] using hm
  · intro i
    constructor
    · exact (Finset.sum_coe_sort S (fun j => c j/(x i+s j))).trans (hv i).1
    · exact (Finset.sum_coe_sort S (fun j => c j/(x i+s j)^2)).trans (hv i).2

lemma response_partial_fraction {s x : ℝ} (hs : 0<s) (hx : 0<x) (rho y z : ℝ) :
    BDRS.TwoRow.response rho y x z (1/s) =
      -rho+(z-rho*y+2*rho*x)/(x+s)+(y-x)*(z+rho*x)/(x+s)^2 := by
  have h1 : x+s≠0 := ne_of_gt (add_pos hx hs)
  have h2 : 1+1/s*x≠0 := ne_of_gt (by positivity)
  unfold BDRS.TwoRow.response
  field_simp [ne_of_gt hs,h1,h2]
  <;> ring

variable {J : Type*} [Fintype J] [Nonempty J]

theorem response_sum_of_jets {s c : J → ℝ} {x : ℝ}
    (hs : ∀ j, 0<s j) (hx : 0<x) (rho y z : ℝ) :
    (∑ j, c j*BDRS.TwoRow.response rho y x z (1/s j)) =
      -rho*(∑ j,c j)+(z-rho*y+2*rho*x)*(∑ j,c j/(x+s j))+
        (y-x)*(z+rho*x)*(∑ j,c j/(x+s j)^2) := by
  simp_rw [response_partial_fraction (hs _) hx]
  rw [Finset.mul_sum,Finset.mul_sum,Finset.mul_sum,
    ← Finset.sum_add_distrib,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j hj
  ring

theorem scalar_transition_of_jets {s c : J → ℝ} {rho R q d x y z : ℝ}
    (hs : ∀ j, 0<s j) (hc : ∀ j, 0<c j) (hx : 0<x) (hy : 0<y)
    (hm : (∑ j,c j)=R) (hq : (∑ j,c j/(x+s j))=q)
    (hd : (∑ j,c j/(x+s j)^2)=d)
    (hphase : (z-rho*y+2*rho*x)*q+(y-x)*(z+rho*x)*d=rho*R) :
    BDRS.TwoRow.scalarMap (fun j => 1/s j) c rho x y=z := by
  apply (BDRS.TwoRow.scalarMap_eq_iff_column_equation
    (fun j => one_div_pos.mpr (hs j)) hc hx hy).mpr
  rw [response_sum_of_jets hs hx,hm,hq,hd]
  linarith

#print axioms positive_finite_interpolation
#print axioms scalar_transition_of_jets

end
end BDRS.StrictHermite
