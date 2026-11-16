import Cycle

namespace BDRS.PartialRotation5
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 5
abbrev T := Fin 4

/-- Right rotations of the four moving seed coordinates; the fifth is fixed. -/
def idx : T → C → C :=
  ![![0,1,2,3,4], ![3,0,1,2,4], ![2,3,0,1,4], ![1,2,3,0,4]]
def back : T → C → C :=
  ![![0,1,2,3,4], ![1,2,3,0,4], ![2,3,0,1,4], ![3,0,1,2,4]]
lemma idx_back (t : T) (j : C) : idx t (back t j)=j := by
  fin_cases t <;> fin_cases j <;> decide
lemma back_idx (t : T) (j : C) : back t (idx t j)=j := by
  fin_cases t <;> fin_cases j <;> decide
def rowPerm (t : T) : C ≃ C := ⟨idx t,back t,back_idx t,idx_back t⟩

def q : C → ℝ := ![16384,8192,1,1024,1]
def c : C → ℝ := ![1/6,1/6,1/6,1/6,1/3]
def z : C → ℝ := ![67108864,1/1024,64,32768,1]
def Z : C → ℝ := ![68719476736,1,65536,33554432,1024]
def alpha : ℝ := 35181821953/50331648
def p : C → ℝ := fun j => (![34359738368,1,536870912,268435456,16777216] j : ℝ)/35181821953
def phaseQ (t : T) (j : C) : ℝ := q (back t j)
def phaseZ (t : T) (j : C) : ℝ := Z (back t j)
def phaseInput (t : T) (j : C) : ℝ := z (back t j)

lemma q_pos (j : C) : 0 < q j := by fin_cases j <;> norm_num [q]
lemma c_pos (j : C) : 0 < c j := by fin_cases j <;> norm_num [c]
lemma z_pos (j : C) : 0 < z j := by fin_cases j <;> norm_num [z]
lemma Z_pos (j : C) : 0 < Z j := by fin_cases j <;> norm_num [Z]
lemma Z_scale (j : C) : Z j=1024*z j := by fin_cases j <;> norm_num [Z,z]
lemma c_invariant (t : T) (j : C) : c (idx t j)=c j := by
  fin_cases t <;> fin_cases j <;> norm_num [idx,c]
lemma phase_target_identity (t : T) (j : C) :
    (c (idx t j)/phaseQ t (idx t j))/(∑ h, c h*phaseZ t h/phaseQ t h)=p j/Z j := by
  fin_cases t <;> fin_cases j <;>
    norm_num [idx,back,c,phaseQ,phaseZ,q,Z,p,Fin.sum_univ_succ]
lemma z_from_profile (t : T) (j : C) :
    phaseInput t j=(phaseQ (t+1) j)^2/phaseQ (t+2) j := by
  fin_cases t <;> fin_cases j <;> norm_num [phaseInput,phaseQ,z,q,back]
lemma alpha_value : (∑ j, c j*z j/q j)=alpha := by
  norm_num [c,z,q,alpha,Fin.sum_univ_succ]
lemma target_probability : (∑ j, p j)=1 := by norm_num [p,Fin.sum_univ_succ]

def seedSum (s : C → ℝ) : ℝ := ∑ j, s j
def L (s : C → ℝ) (t : T) : ℝ := ∑ j, Z j*s (idx t j)
def N (v s : C → ℝ) (t : T) : ℝ := ∑ j, v j*Z j*s (idx t j)
def numerator (v s : C → ℝ) : ℝ :=
  N v s 0*L s 1*L s 2*L s 3 + N v s 1*L s 0*L s 2*L s 3 +
  N v s 2*L s 0*L s 1*L s 3 + N v s 3*L s 0*L s 1*L s 2
def polynomial (v : C → ℝ) (d : ℕ) (s : C → ℝ) : ℝ := (seedSum s)^d*numerator v s
def response (s : C → ℝ) (j : C) : ℝ := Z j/4*∑ t, s (idx t j)/L s t
def separator (v a : C → ℝ) : ℝ := ∑ j, v j*a j

lemma L_pos {s : C → ℝ} (hs : ∀ j, 0 < s j) (t : T) : 0 < L s t :=
  Finset.sum_pos (fun j _ => mul_pos (Z_pos j) (hs (idx t j))) Finset.univ_nonempty
lemma seedSum_pos {s : C → ℝ} (hs : ∀ j, 0 < s j) : 0 < seedSum s :=
  Finset.sum_pos (fun j _ => hs j) Finset.univ_nonempty

lemma separator_response (v s : C → ℝ) :
    separator v (response s)=1/4*∑ t, N v s t/L s t := by
  unfold separator response N
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro t _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma denominator_identity (v : C → ℝ) {s : C → ℝ} (hs : ∀ j, 0 < s j) :
    4*separator v (response s)*(L s 0*L s 1*L s 2*L s 3)=numerator v s := by
  rw [separator_response]
  have h0 := ne_of_gt (L_pos hs 0)
  have h1 := ne_of_gt (L_pos hs 1)
  have h2 := ne_of_gt (L_pos hs 2)
  have h3 := ne_of_gt (L_pos hs 3)
  norm_num [Fin.sum_univ_succ,numerator]
  field_simp [h0,h1,h2,h3]
  <;> ring

lemma polynomial_positive_implies_separator_positive (v : C → ℝ) (d : ℕ)
    {s : C → ℝ} (hs : ∀ j, 0 < s j) (hpoly : 0 < polynomial v d s) :
    0 < separator v (response s) := by
  have hseed := seedSum_pos hs
  have h0 := L_pos hs 0
  have h1 := L_pos hs 1
  have h2 := L_pos hs 2
  have h3 := L_pos hs 3
  have hnum : 0 < numerator v s := by
    exact (mul_pos_iff_of_pos_left (pow_pos hseed d)).1 hpoly
  have hh := denominator_identity v hs
  have hprod : 0 < L s 0*L s 1*L s 2*L s 3 := by positivity
  have hsep : 0 < 4*separator v (response s) := by
    apply (mul_pos_iff_of_pos_right hprod).1
    rwa [hh]
  linarith

theorem no_positive_response_mixture {I : Type*} [Fintype I] [Nonempty I]
    (v : C → ℝ) (w : I → ℝ) (s : I → C → ℝ)
    (hw : ∀ i, 0 < w i) (hs : ∀ i j, 0 < s i j)
    (hpositive : ∀ a : C → ℝ, (∀ j, 0 < a j) → 0 < separator v (response a))
    (htarget : separator v p ≤ 0) :
    ¬ (∀ j, ∑ i, w i*response (s i) j=p j) := by
  intro hmatch
  have hpos : 0 < ∑ i, w i*separator v (response (s i)) :=
    Finset.sum_pos (fun i _ => mul_pos (hw i) (hpositive (s i) (hs i))) Finset.univ_nonempty
  have hlinear : (∑ i, w i*separator v (response (s i)))=separator v p := by
    unfold separator
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    calc
      (∑ i, w i*(v j*response (s i) j))=v j*(∑ i, w i*response (s i) j) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = v j*p j := by rw [hmatch j]
  rw [hlinear] at hpos
  linarith

#print axioms no_positive_response_mixture
end
end BDRS.PartialRotation5
