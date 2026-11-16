import C4RowMixture

namespace BDRS.ParametricQuarticTail
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 5
abbrev T := Fin 4
def q (t : ℝ) : C → ℝ := ![2*t,t,1,t/8,1]
def z (t : ℝ) : C → ℝ := ![t^2,8/t,t/128,4*t,1]
def Z (t : ℝ) : C → ℝ := ![128*t^3,1024,t^2,512*t^2,128*t]
def c : C → ℝ := BDRS.PartialRotation5.c
def D (t : ℝ) : ℝ := 65*t^3+4352*t^2+1024
def p (t : ℝ) (j : C) : ℝ := (![64*t^3,1024,t^3,4096*t^2,256*t^2] j)/D t
def S (t : ℝ) : ℝ := 128*t^3+513*t^2+1024

lemma q_pos {t : ℝ} (ht : 0 < t) (j : C) : 0 < q t j := by
  fin_cases j <;> norm_num [q] <;> positivity
lemma z_pos {t : ℝ} (ht : 0 < t) (j : C) : 0 < z t j := by
  fin_cases j <;> norm_num [z] <;> positivity
lemma Z_pos {t : ℝ} (ht : 0 < t) (j : C) : 0 < Z t j := by
  fin_cases j <;> norm_num [Z] <;> positivity
lemma c_pos (j : C) : 0 < c j := BDRS.PartialRotation5.c_pos j
lemma c_invariant (k : T) (j : C) : c (BDRS.C4RowMixture.idx k j)=c j :=
  BDRS.PartialRotation5.c_invariant k j
lemma D_pos {t : ℝ} (ht : 0 < t) : 0 < D t := by unfold D; positivity
lemma S_pos {t : ℝ} (ht : 0 < t) : 0 < S t := by unfold S; positivity

lemma scaled_input {t : ℝ} (ht : 0 < t) (j : C) : Z t j=(128*t)*z t j := by
  fin_cases j <;> norm_num [Z,z] <;> field_simp [ne_of_gt ht] <;> ring

lemma phase_input_from_q {t : ℝ} (ht : 0 < t) (k : T) (j : C) :
    BDRS.C4RowMixture.phase (z t) k j=
      (BDRS.C4RowMixture.phase (q t) (k+1) j)^2/BDRS.C4RowMixture.phase (q t) (k+2) j := by
  fin_cases k <;> fin_cases j <;>
    norm_num [BDRS.C4RowMixture.phase,BDRS.C4RowMixture.back,BDRS.PartialRotation5.back,q,z] <;>
    field_simp [ne_of_gt ht] <;> ring

lemma alpha_value {t : ℝ} (ht : 0 < t) :
    BDRS.C4RowMixture.alpha c (Z t) (q t)=D t/(6*t) := by
  norm_num [BDRS.C4RowMixture.alpha,c,BDRS.PartialRotation5.c,Z,q,D,Fin.sum_univ_succ]
  field_simp [ne_of_gt ht]
  <;> ring

lemma target_value {t : ℝ} (ht : 0 < t) (j : C) :
    BDRS.C4RowMixture.target c (Z t) (q t) j=p t j := by
  unfold BDRS.C4RowMixture.target
  rw [alpha_value ht]
  fin_cases j <;> norm_num [c,BDRS.PartialRotation5.c,Z,q,p]
  all_goals field_simp [ne_of_gt ht,ne_of_gt (D_pos ht)] <;> ring

lemma moving_sum (t : ℝ) : Z t 0+Z t 1+Z t 2+Z t 3=S t := by
  norm_num [Z,S]
  ring

#print axioms target_value
#print axioms phase_input_from_q
end
end BDRS.ParametricQuarticTail
