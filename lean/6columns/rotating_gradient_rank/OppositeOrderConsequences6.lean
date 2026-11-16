import OppositeOrder6

namespace BDRS.PrimitiveSix
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
def alternating (h : C → ℝ) : ℝ := contrasts h 0+contrasts h 1+contrasts h 2

lemma one_positive_two_nonpositive {a b c : ℝ} (ha : 0<a) (hb : b≤0) (hc : c≤0) :
    0<a^2+b^2+c^2-2*a*b-2*a*c-2*b*c := by
  have hn : 0≤ -2*a*(b+c) := mul_nonneg_of_nonpos_of_nonpos (by linarith) (add_nonpos hb hc)
  nlinarith [sq_pos_of_pos ha,sq_nonneg (b-c)]

lemma opposite_sign_quadratic {a b c : ℝ} (ha : 0<a) (hb : b<0) :
    0<a^2+b^2+c^2-2*a*b-2*a*c-2*b*c := by
  by_cases hc : c≤0
  · exact one_positive_two_nonpositive ha hb.le hc
  · have hh := one_positive_two_nonpositive (a:= -b) (b:= -a) (c:= -c)
      (by linarith) (by linarith) (by linarith)
    nlinarith

lemma mixed_sign_quadratic {a b c : ℝ} (hp : 0<a ∨ 0<b ∨ 0<c) (hn : a<0 ∨ b<0 ∨ c<0) :
    0<a^2+b^2+c^2-2*a*b-2*a*c-2*b*c := by
  rcases hp with ha|hb|hc
  · rcases hn with ha'|hb'|hc'
    · linarith
    · exact opposite_sign_quadratic ha hb'
    · have hh := opposite_sign_quadratic (a:=a) (b:=c) (c:=b) ha hc'
      nlinarith
  · rcases hn with ha'|hb'|hc'
    · have hh := opposite_sign_quadratic (a:=b) (b:=a) (c:=c) hb ha'
      nlinarith
    · linarith
    · have hh := opposite_sign_quadratic (a:=b) (b:=c) (c:=a) hb hc'
      nlinarith
  · rcases hn with ha'|hb'|hc'
    · have hh := opposite_sign_quadratic (a:=c) (b:=a) (c:=b) hc ha'
      nlinarith
    · have hh := opposite_sign_quadratic (a:=c) (b:=b) (c:=a) hc hb'
      nlinarith
    · linarith

lemma quadratic_identity (h : C → ℝ) :
    (primitiveE h)^2+3*(primitiveF h)^2-(alternating h)^2=
      3*((contrasts h 0)^2+(contrasts h 1)^2+(contrasts h 2)^2-
        2*contrasts h 0*contrasts h 1-2*contrasts h 0*contrasts h 2-2*contrasts h 1*contrasts h 2) := by
  norm_num [primitiveE,primitiveF,alternating,contrasts]
  ring

lemma quadratic_bound_of_straddle {h : C → ℝ}
    (hp : ∃ j, 0<contrasts h j) (hn : ∃ j, contrasts h j<0) :
    (alternating h)^2<(primitiveE h)^2+3*(primitiveF h)^2 := by
  have hpos : 0<contrasts h 0 ∨ 0<contrasts h 1 ∨ 0<contrasts h 2 := by
    obtain ⟨j,hj⟩ := hp
    fin_cases j
    · exact Or.inl hj
    · exact Or.inr (Or.inl hj)
    · exact Or.inr (Or.inr hj)
  have hneg : contrasts h 0<0 ∨ contrasts h 1<0 ∨ contrasts h 2<0 := by
    obtain ⟨j,hj⟩ := hn
    fin_cases j
    · exact Or.inl hj
    · exact Or.inr (Or.inl hj)
    · exact Or.inr (Or.inr hj)
  have hh := mixed_sign_quadratic hpos hneg
  have hid := quadratic_identity h
  nlinarith

variable {I : Type*} [Fintype I] [Nonempty I]

theorem alternating_component_bound {K : I → C → ℝ} {r : I → ℝ} {c q : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (hq : ∀ j, 0<q j) (hcHalf : half c=c) (hlam : 0<lam) (hmu : 0<mu) (hnon : half q≠q)
    (hS0 : ∀ j, sinkhorn K r c (extrapolated q) j=lam*q j)
    (hS3 : ∀ j, sinkhorn K r c (half (extrapolated q)) j=mu*half q j) :
    (alternating (reciprocal q))^2<(primitiveE (reciprocal q))^2+3*(primitiveF (reciprocal q))^2 := by
  obtain ⟨hp,hn⟩ := opposite_contrasts_straddle hK hr hc hq hcHalf hlam hmu hnon hS0 hS3
  exact quadratic_bound_of_straddle hp hn

def orderedExampleH : C → ℝ := ![8,3,4,5,5,3]
def boundaryExampleH : C → ℝ := ![2,1,1,1,1,1]

theorem no_ordered_example {K : I → C → ℝ} {r : I → ℝ} {c : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (hcHalf : half c=c) (hlam : 0<lam) (hmu : 0<mu) :
    ¬ ((∀ j, sinkhorn K r c (input orderedExampleH) j=lam*reciprocal orderedExampleH j) ∧
      (∀ j, sinkhorn K r c (half (input orderedExampleH)) j=mu*half (reciprocal orderedExampleH) j)) := by
  rintro ⟨hS0,hS3⟩
  have hh := reciprocal_halfturn_of_nonnegative_contrasts hK hr hc
    (by intro j; fin_cases j <;> norm_num [orderedExampleH]) hcHalf hlam hmu
    (by intro j; fin_cases j <;> norm_num [contrasts,orderedExampleH]) hS0 hS3
  have he := congrFun hh 0
  norm_num [half,orderedExampleH] at he

/-- This boundary has zero raw pairing; strictness in gradient values is essential. -/
theorem no_zero_pairing_boundary_example {K : I → C → ℝ} {r : I → ℝ} {c : C → ℝ} {lam mu : ℝ}
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (hcHalf : half c=c) (hlam : 0<lam) (hmu : 0<mu) :
    ¬ ((∀ j, sinkhorn K r c (input boundaryExampleH) j=lam*reciprocal boundaryExampleH j) ∧
      (∀ j, sinkhorn K r c (half (input boundaryExampleH)) j=mu*half (reciprocal boundaryExampleH) j)) := by
  rintro ⟨hS0,hS3⟩
  have hh := reciprocal_halfturn_of_nonnegative_contrasts hK hr hc
    (by intro j; fin_cases j <;> norm_num [boundaryExampleH]) hcHalf hlam hmu
    (by intro j; fin_cases j <;> norm_num [contrasts,boundaryExampleH]) hS0 hS3
  have he := congrFun hh 0
  norm_num [half,boundaryExampleH] at he

#print axioms alternating_component_bound
#print axioms no_ordered_example
#print axioms no_zero_pairing_boundary_example
end
end BDRS.PrimitiveSix
