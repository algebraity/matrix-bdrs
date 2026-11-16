import ProjectiveReduction

namespace BDRS.RealRotatingSix
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators Fin.NatCast
noncomputable section
abbrev C6 := Fin 6
def rot (k : C6) (q : C6 → ℝ) (j : C6) : ℝ := q (j-k)
def z (q : C6 → ℝ) (j : C6) : ℝ := (q (j+1))^2/q (j+2)
def alpha (q : C6 → ℝ) : ℝ := (∑ j, z q j/q j)/6
def target (q : C6 → ℝ) (j : C6) : ℝ := z q j/(6*alpha q*q j)
def c (_ : C6) : ℝ := 1/6
def Q (q : C6 → ℝ) (n : ℕ) (j : C6) : ℝ := q (j+2-(n:C6))
def initialV (q : C6 → ℝ) (j : C6) : ℝ := Q q 1 j/Q q 0 j

lemma z_pos {q : C6 → ℝ} (hq : ∀ j, 0<q j) (j : C6) : 0<z q j :=
  div_pos (sq_pos_of_pos (hq (j+1))) (hq (j+2))
lemma alpha_pos {q : C6 → ℝ} (hq : ∀ j, 0<q j) : 0<alpha q :=
  div_pos (Finset.sum_pos (fun j _ => div_pos (z_pos hq j) (hq j)) Finset.univ_nonempty) (by norm_num)
lemma Q_pos {q : C6 → ℝ} (hq : ∀ j, 0<q j) (n : ℕ) (j : C6) : 0<Q q n j := hq _
lemma c_pos (j : C6) : 0<c j := by norm_num [c]
lemma column_mass : (∑ j, c j)=1 := by norm_num [c,Fin.sum_univ_succ]

lemma target_mass {q : C6 → ℝ} (hq : ∀ j, 0<q j) : (∑ j, target q j)=1 := by
  have h6 : 6*alpha q=(∑ j, z q j/q j) := by unfold alpha; ring
  have ht : ∀ j, target q j=(z q j/q j)/(6*alpha q) := by
    intro j
    unfold target
    field_simp [ne_of_gt (alpha_pos hq),ne_of_gt (hq j)]
    <;> ring
  simp_rw [ht]
  rw [←Finset.sum_div,←h6,div_self (ne_of_gt (mul_pos (by norm_num : (0:ℝ)<6) (alpha_pos hq)))]

lemma target_relation {q : C6 → ℝ} (hq : ∀ j, 0<q j) (j : C6) :
    target q j/z q j=c j/(alpha q*q j) := by
  unfold target c
  field_simp [ne_of_gt (z_pos hq j),ne_of_gt (alpha_pos hq),ne_of_gt (hq j)]
  <;> ring

lemma Q_two (q : C6 → ℝ) (n : ℕ) : Q q (n+2)=rot (n:C6) q := by
  funext j
  unfold Q rot
  congr 1
  push_cast
  abel

lemma extrap_Q (q : C6 → ℝ) (n : ℕ) : extrap (Q q) n=rot (n:C6) (z q) := by
  funext j
  unfold extrap Q rot z
  have h1 : j+2-((n+1:ℕ):C6)=(j-(n:C6))+1 := by
    push_cast
    change j+((1:C6)+1)-((n:C6)+1)=(j-(n:C6))+1
    abel
  have h2 : j+2-(n:C6)=(j-(n:C6))+2 := by abel
  rw [h1,h2]

lemma Q_period (q : C6 → ℝ) (n : ℕ) : Q q (n+6)=Q q n := by
  funext j
  unfold Q
  congr 1
  push_cast <;> norm_num

lemma extrap_period (q : C6 → ℝ) (n : ℕ) : extrap (Q q) (n+6)=extrap (Q q) n := by
  rw [extrap_Q,extrap_Q]
  have h : ((n+6:ℕ):C6)=(n:C6) := by push_cast <;> norm_num
  rw [h]

lemma rot_sum (q : C6 → ℝ) (k : C6) : (∑ j, rot k q j)=∑ j, q j := Equiv.sum_comp (Equiv.subRight k) q

/-- Positive finite rotations that agree projectively agree literally, by their equal coordinate sums. -/
lemma normalized_rot_injective {q : C6 → ℝ} (hq : ∀ j, 0<q j)
    (hrot : Function.Injective (fun k : C6 => rot k q)) :
    Function.Injective (fun k : C6 => ProjectiveReduction.normalize (0:C6) (rot k q)) := by
  intro n m h
  let t : ℝ := rot n q 0/rot m q 0
  have hqn : ∀ j, 0<rot n q j := fun j => hq _
  have hqm : ∀ j, 0<rot m q j := fun j => hq _
  have heq : ∀ j, rot n q j=t*rot m q j := by
    intro j
    have hj := congrFun h j
    have hc := (div_eq_div_iff (ne_of_gt (hqn 0)) (ne_of_gt (hqm 0))).1 hj
    dsimp only [t]
    rw [div_mul_eq_mul_div]
    exact (eq_div_iff (ne_of_gt (hqm 0))).2 (by nlinarith [hc])
  have hsum : (∑ j, q j)=t*(∑ j, q j) := by
    calc
      (∑ j, q j)=∑ j, rot n q j := (rot_sum q n).symm
      _ = ∑ j, t*rot m q j := Finset.sum_congr rfl (fun j _ => heq j)
      _ = t*(∑ j, q j) := by rw [←Finset.mul_sum,rot_sum]
  have hR : 0<∑ j, q j := Finset.sum_pos (fun j _ => hq j) Finset.univ_nonempty
  have ht : t=1 := by nlinarith
  apply hrot
  funext j
  simpa only [ht,one_mul] using heq j

lemma normalized_q_phases_injective {q : C6 → ℝ} (hq : ∀ j, 0<q j)
    (hrot : Function.Injective (fun k : C6 => rot k q)) : Function.Injective
      (fun n : Fin 6 => ProjectiveReduction.normalize (0:C6) (Q q (n.val+2))) := by
  intro n m h
  dsimp only at h
  rw [Q_two,Q_two] at h
  have hn : ((n.val:ℕ):C6)=n := by apply Fin.ext; simp
  have hm : ((m.val:ℕ):C6)=m := by apply Fin.ext; simp
  rw [hn,hm] at h
  exact normalized_rot_injective hq hrot h

/-- The three fixed coordinates used by the new18 certificate suffice for full rotation period six. -/
lemma rotation_injective_of_two_inequalities {q : C6 → ℝ}
    (h24 : q 2≠q 4) (h25 : q 2≠q 5) : Function.Injective (fun k : C6 => rot k q) := by
  intro n m h
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  have h3 := congrFun h 3
  have h4 := congrFun h 4
  have h5 := congrFun h 5
  fin_cases n <;> fin_cases m
  all_goals first
    | rfl
    | (exfalso; apply h24; norm_num [rot] at h0 h1 h2 h3 h4 h5; linarith)
    | (exfalso; apply h25; norm_num [rot] at h0 h1 h2 h3 h4 h5; linarith)

#print axioms normalized_q_phases_injective
#print axioms rotation_injective_of_two_inequalities
end
end BDRS.RealRotatingSix
