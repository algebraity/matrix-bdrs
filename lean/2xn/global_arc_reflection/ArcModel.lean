import GramMoments

namespace BDRS.GlobalArc
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]

/-- The extended positive column curve has both endpoint classes attained. -/
structure Model (J : Type*) [Fintype J] where
  c : J → ℝ
  beta : J → ℝ
  c_pos : ∀ j,0<c j
  mass : ∑ j,c j=1
  beta_nonneg : ∀ j,0≤beta j
  beta_le_one : ∀ j,beta j≤1
  zeroIndex : J
  oneIndex : J
  beta_zero : beta zeroIndex=0
  beta_one : beta oneIndex=1

namespace Model
variable (P : Model J)

def L (t : ℝ) (j : J) : ℝ := 1+P.beta j*t
def u (t : ℝ) (j : J) : ℝ := P.beta j/P.L t j
def H (t : ℝ) : ℝ := ∑ j,P.c j/P.L t j
def Q (t : ℝ) : ℝ := ∑ j,P.c j*P.u t j
def A (t : ℝ) : ℝ := ∑ j,P.c j/(P.L t j)^2
def B (t : ℝ) : ℝ := ∑ j,P.c j*P.beta j/(P.L t j)^2
def C (t : ℝ) : ℝ := ∑ j,P.c j*(P.beta j)^2/(P.L t j)^2
def G (t : ℝ) : ℝ := P.C t-(P.Q t)^2
def M (t : ℝ) : ℝ := P.Q t/P.H t

lemma L_pos {t : ℝ} (ht : -1<t) (j : J) : 0<P.L t j := by
  dsimp [L]
  by_cases h : 0≤t
  · nlinarith [mul_nonneg (P.beta_nonneg j) h]
  · have hb := mul_le_mul_of_nonpos_right (P.beta_le_one j) (le_of_not_ge h)
    nlinarith

lemma u_nonneg {t : ℝ} (ht : -1<t) (j : J) : 0≤P.u t j :=
  div_nonneg (P.beta_nonneg j) (P.L_pos ht j).le

@[simp] lemma L_zero (t : ℝ) : P.L t P.zeroIndex=1 := by
  simp [L,P.beta_zero]
@[simp] lemma L_one (t : ℝ) : P.L t P.oneIndex=1+t := by
  simp [L,P.beta_one]
@[simp] lemma u_zero (t : ℝ) : P.u t P.zeroIndex=0 := by
  simp [u,P.beta_zero]
@[simp] lemma u_one (t : ℝ) : P.u t P.oneIndex=1/(1+t) := by
  simp [u,P.beta_one]

lemma H_pos {t : ℝ} (ht : -1<t) : 0<P.H t := by
  have hh := Finset.single_le_sum (fun j _ =>
    (div_pos (P.c_pos j) (P.L_pos ht j)).le) (Finset.mem_univ P.zeroIndex)
  have hp : 0<P.c P.zeroIndex/P.L t P.zeroIndex :=
    div_pos (P.c_pos _) (P.L_pos ht _)
  exact lt_of_lt_of_le hp hh

lemma Q_pos {t : ℝ} (ht : -1<t) : 0<P.Q t := by
  have hh := Finset.single_le_sum (fun j _ =>
    mul_nonneg (P.c_pos j).le (P.u_nonneg ht j)) (Finset.mem_univ P.oneIndex)
  have hp : 0<P.c P.oneIndex*P.u t P.oneIndex := by
    rw [P.u_one]
    exact mul_pos (P.c_pos _) (div_pos (by norm_num) (by linarith))
  exact lt_of_lt_of_le hp hh

lemma H_sub_Q {t : ℝ} (ht : -1<t) :
    P.H t-P.Q t=∑ j,P.c j*(1-P.beta j)/P.L t j := by
  unfold H Q u
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  field_simp [ne_of_gt (P.L_pos ht j)]
  <;> ring

lemma H_sub_Q_pos {t : ℝ} (ht : -1<t) : 0<P.H t-P.Q t := by
  rw [P.H_sub_Q ht]
  have hh := Finset.single_le_sum (fun j _ =>
    div_nonneg (mul_nonneg (P.c_pos j).le (sub_nonneg.2 (P.beta_le_one j)))
      (P.L_pos ht j).le) (Finset.mem_univ P.zeroIndex)
  have hp : 0<P.c P.zeroIndex*(1-P.beta P.zeroIndex)/P.L t P.zeroIndex := by
    simpa only [P.beta_zero,P.L_zero,sub_zero,mul_one,div_one] using P.c_pos P.zeroIndex
  exact lt_of_lt_of_le hp hh

lemma M_bounds {t : ℝ} (ht : -1<t) : 0<P.M t ∧ P.M t<1 := by
  exact ⟨div_pos (P.Q_pos ht) (P.H_pos ht),
    (div_lt_one (P.H_pos ht)).2 (by linarith [P.H_sub_Q_pos ht])⟩

lemma H_add_tQ {t : ℝ} (ht : -1<t) : P.H t+t*P.Q t=1 := by
  rw [←P.mass]
  unfold H Q u
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [L]
  have hn : 1+P.beta j*t≠0 := ne_of_gt (P.L_pos ht j)
  have hn' : 1+t*P.beta j≠0 := by simpa [mul_comm] using hn
  field_simp [hn,hn']
  <;> ring

lemma Q_eq_B_add_tC {t : ℝ} (ht : -1<t) : P.Q t=P.B t+t*P.C t := by
  unfold Q u B C
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [L]
  field_simp [ne_of_gt (P.L_pos ht j)]
  <;> ring

lemma H_eq_A_add_tB {t : ℝ} (ht : -1<t) : P.H t=P.A t+t*P.B t := by
  unfold H A B
  rw [Finset.mul_sum,←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [L]
  field_simp [ne_of_gt (P.L_pos ht j)]
  <;> ring

lemma G_determinant {t : ℝ} (ht : -1<t) :
    P.G t=P.A t*P.C t-(P.B t)^2 := by
  have h0:=P.H_add_tQ ht
  have h1:=P.Q_eq_B_add_tC ht
  have h2:=P.H_eq_A_add_tB ht
  rw [h1,h2] at h0
  have hprod:=congrArg (fun z : ℝ => z*P.C t) h0
  dsimp [G]
  rw [h1]
  nlinarith

lemma second_moment (t : ℝ) :
    (∑ j,P.c j*(P.u t j)^2)=P.C t := by
  unfold C u
  apply Finset.sum_congr rfl
  intro j _
  rw [div_pow]
  ring

lemma G_pos {t : ℝ} (ht : -1<t) : 0<P.G t := by
  have hrich : P.u t P.zeroIndex≠P.u t P.oneIndex := by
    rw [P.u_zero,P.u_one]
    exact ne_of_lt (div_pos (by norm_num) (by linarith))
  have hh:=BDRS.ConditionalMoments.minor_pos (k:=P.u t) P.c_pos
    ⟨P.zeroIndex,P.oneIndex,hrich⟩
  simpa only [BDRS.ConditionalMoments.minor,BDRS.ConditionalMoments.moment,
    zero_add,pow_zero,pow_one,mul_one,P.mass,one_mul,Model.Q,
    P.second_moment,Model.G] using hh

/-- The extended endpoint-Hilbert mean has elasticity at most one. -/
lemma endpoint_variance_remainder {t : ℝ} (ht : -1<t) :
    P.Q t*(P.H t-P.Q t)-(1+t)*P.G t=
      ∑ j,P.c j*P.beta j*(1-P.beta j)/(P.L t j)^2 := by
  have he : P.Q t-(1+t)*P.C t=
      ∑ j,P.c j*P.beta j*(1-P.beta j)/(P.L t j)^2 := by
    unfold Q u C
    rw [Finset.mul_sum,←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    dsimp [L]
    field_simp [ne_of_gt (P.L_pos ht j)]
    ring
  rw [←he]
  have h0:=P.H_add_tQ ht
  have hprod:=congrArg (fun z : ℝ=>z*P.Q t) h0
  dsimp [G]
  nlinarith

lemma endpoint_variance_bound {t : ℝ} (ht : -1<t) :
    (1+t)*P.G t≤P.Q t*(P.H t-P.Q t) := by
  have hh : 0≤∑ j,P.c j*P.beta j*(1-P.beta j)/(P.L t j)^2 := by
    apply Finset.sum_nonneg
    intro j _
    exact div_nonneg (mul_nonneg (mul_nonneg (P.c_pos j).le (P.beta_nonneg j))
      (sub_nonneg.2 (P.beta_le_one j))) (sq_nonneg _)
  rw [←P.endpoint_variance_remainder ht] at hh
  linarith

lemma endpoint_indices_ne : P.zeroIndex≠P.oneIndex := by
  intro hh
  have hz:=P.beta_zero
  rw [hh,P.beta_one] at hz
  norm_num at hz

lemma two_terms_le_sum {f : J → ℝ} (hf : ∀ j,0≤f j) :
    f P.zeroIndex+f P.oneIndex≤∑ j,f j := by
  have hh : (∑ j ∈ ({P.zeroIndex,P.oneIndex}:Finset J),f j)≤∑ j,f j :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      (fun j _ _=>hf j)
  simpa [P.endpoint_indices_ne] using hh

lemma variance_centered (t : ℝ) :
    (∑ j,P.c j*(P.u t j-P.Q t)^2)=P.G t := by
  calc
    (∑ j,P.c j*(P.u t j-P.Q t)^2)=
        (∑ j,(P.c j*(P.u t j)^2-2*P.Q t*(P.c j*P.u t j)+
          (P.Q t)^2*P.c j)) := by
      apply Finset.sum_congr rfl
      intro j _
      ring
    _=P.G t := by
      have hQ : (∑ j,P.c j*P.u t j)=P.Q t := rfl
      simp only [Finset.sum_add_distrib,Finset.sum_sub_distrib,
        ←Finset.mul_sum,P.mass,P.second_moment,hQ]
      dsimp [G]
      ring

/-- A single positive mass at each endpoint forces the arc to be globally complete. -/
lemma endpoint_variance_lower {t : ℝ} (ht : -1<t) :
    P.c P.zeroIndex*P.c P.oneIndex/(1+t)^2≤P.G t := by
  let a:=P.c P.zeroIndex
  let b:=P.c P.oneIndex
  let z:=1/(1+t)
  let m:=P.Q t
  have hab : a+b≤1 := by
    have hh:=P.two_terms_le_sum (fun j=>(P.c_pos j).le)
    simpa only [a,b,P.mass] using hh
  have hlow : a*m^2+b*(z-m)^2≤P.G t := by
    have hh:=P.two_terms_le_sum (fun j=>
      mul_nonneg (P.c_pos j).le (sq_nonneg (P.u t j-P.Q t)))
    rw [P.variance_centered] at hh
    simpa [a,b,z,m,P.u_zero,P.u_one] using hh
  have hab0 : 0≤a+b := add_nonneg (P.c_pos _).le (P.c_pos _).le
  have hscaled:=mul_le_mul_of_nonneg_left hlow hab0
  have hbound : a*b*z^2≤(a+b)*P.G t := by
    nlinarith [sq_nonneg ((a+b)*m-b*z)]
  have hgg:=mul_le_mul_of_nonneg_right hab (P.G_pos ht).le
  have hh : a*b*z^2≤P.G t := by nlinarith
  convert hh using 1
  dsimp [a,b,z]
  field_simp [show 1+t≠0 by linarith]
  <;> ring

#print axioms L_pos
#print axioms G_pos
#print axioms M_bounds
#print axioms endpoint_variance_bound
#print axioms endpoint_variance_lower
end Model
end
end BDRS.GlobalArc
