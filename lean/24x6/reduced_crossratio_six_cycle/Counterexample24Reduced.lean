import Binding24Reduced
import Dynamics

namespace BDRS.Cycle.Witness24Reduced
open Filter
open scoped Topology BigOperators Fin.NatCast
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

/-- Q0=R^-2 q, Q1=R^-1 q, and Q(n+2)=R^n q. -/
def Q (n : ℕ) (j : C6) : ℝ := q (j+2-(n:C6))

def M (i : Rows) (j : C6) : ℝ := K i j*Q 1 j

def initialV (j : C6) : ℝ := Q 1 j/Q 0 j

def A (n : ℕ) : Rows → C6 → ℝ := (explicitState K r alpha Q n).1

lemma Q_pos (n : ℕ) (j : C6) : 0 < Q n j := q_pos _

lemma z_from_q (j : C6) : z j = (q (j+1))^2/q (j+2) := by
  fin_cases j <;> norm_num [q,z]

lemma Q_two (n : ℕ) : Q (n+2) = rot (n:C6) q := by
  funext j
  unfold Q rot
  congr 1
  push_cast
  abel

lemma extrap_Q (n : ℕ) : extrap Q n = rot (n:C6) z := by
  funext j
  unfold extrap Q rot
  rw [z_from_q]
  have h1 : j+2-((n+1:ℕ):C6) = (j-(n:C6))+1 := by
    push_cast
    change j+((1:C6)+1)-((n:C6)+1) = (j-(n:C6))+1
    abel
  have h2 : j+2-(n:C6) = (j-(n:C6))+2 := by abel
  rw [h1,h2]

lemma Q_period (n : ℕ) : Q (n+6) = Q n := by
  funext j
  unfold Q
  congr 1
  push_cast <;> norm_num

lemma extrap_period (n : ℕ) : extrap Q (n+6) = extrap Q n := by
  rw [extrap_Q,extrap_Q]
  have h : ((n+6:ℕ):C6) = (n:C6) := by push_cast <;> norm_num
  rw [h]

lemma sinkhorn_Q (n : ℕ) (j : C6) :
    sinkhorn K r c (extrap Q n) j = alpha*Q (n+2) j := by
  rw [extrap_Q, Q_two]
  exact sinkhorn_rot _ _

lemma actual_orbit (n : ℕ) :
    (bdrsStep r c)^[n+1] (M,initialV) = explicitState K r alpha Q n := by
  exact explicit_orbit K_pos r_pos alpha_pos Q_pos sinkhorn_Q n

lemma A_period (n : ℕ) : A (n+6) = A n := by
  unfold A explicitState
  have hn : n+6+2 = (n+2)+6 := by omega
  rw [hn,Q_period,extrap_period]

lemma A_entry_pos (n : ℕ) (i : Rows) (j : C6) : 0 < A n i j := by
  apply div_pos
  · exact mul_pos (mul_pos (mul_pos alpha_pos (r_pos i)) (K_pos i j)) (Q_pos (n+2) j)
  · exact rowDen_pos K_pos
      (fun j => div_pos (sq_pos_of_pos (Q_pos (n+1) j)) (Q_pos n j)) i

lemma A_ratio_zero : A 0 0 1 = 2048*A 0 0 0 := by
  unfold A explicitState
  norm_num [K, exponent, Q, q]
  ring

lemma A_ratio_one : A 1 0 1 = 4096*A 1 0 0 := by
  unfold A explicitState
  norm_num [K, exponent, Q, q]
  ring

lemma A_nonconstant : A 0 ≠ A 1 := by
  intro he
  have h0 := congrFun (congrFun he 0) 0
  have h1 := congrFun (congrFun he 0) 1
  have hr0 := A_ratio_zero
  have hr1 := A_ratio_one
  rw [h0,h1] at hr0
  have hp := A_entry_pos 1 0 0
  linarith

/-- All original iterates and auxiliary vectors remain strictly positive. -/
theorem all_iterates_positive (n : ℕ) :
    (∀ i j, 0 < ((bdrsStep r c)^[n] (M,initialV)).1 i j) ∧
    (∀ j, 0 < ((bdrsStep r c)^[n] (M,initialV)).2 j) := by
  cases n with
  | zero =>
    exact ⟨fun i j => mul_pos (K_pos i j) (Q_pos 1 j),
      fun j => div_pos (Q_pos 1 j) (Q_pos 0 j)⟩
  | succ n =>
    rw [actual_orbit]
    exact ⟨A_entry_pos n,
      fun j => div_pos (mul_pos (pow_pos alpha_pos (n+1)) (Q_pos (n+2) j))
        (Q_pos (n+1) j)⟩

/-- The actual real-valued BDRS matrix sequence for this positive input has no limit. -/
theorem original_matrix_not_convergent :
    ¬ ∃ L : Rows → C6 → ℝ,
      Tendsto (fun n => ((bdrsStep r c)^[n] (M,initialV)).1) atTop (𝓝 L) := by
  rintro ⟨L,hL⟩
  have ht := hL.comp (tendsto_add_atTop_nat 1)
  have ht' : Tendsto A atTop (𝓝 L) := by
    change Tendsto (fun n => (explicitState K r alpha Q n).1) atTop (𝓝 L)
    simpa only [Function.comp_def,actual_orbit] using ht
  exact periodic_six_not_convergent A_period A_nonconstant ⟨L,ht'⟩

/-- Fully explicit strictly positive 24-by-6 counterexample with probability marginals. -/
theorem positive_matrix_counterexample :
    (∀ i j, 0 < M i j) ∧ (∀ i, 0 < r i) ∧ (∀ j, 0 < c j) ∧
    (∀ j, 0 < initialV j) ∧ (∑ i, r i = 1) ∧ (∑ j, c j = 1) ∧
    ¬ ∃ L : Rows → C6 → ℝ,
      Tendsto (fun n => ((bdrsStep r c)^[n] (M,initialV)).1) atTop (𝓝 L) := by
  exact ⟨fun i j => mul_pos (K_pos i j) (Q_pos 1 j), r_pos,c_pos,
    fun j => div_pos (Q_pos 1 j) (Q_pos 0 j),row_mass,column_mass,
    original_matrix_not_convergent⟩

#print axioms positive_matrix_counterexample

end
end BDRS.Cycle.Witness24Reduced
