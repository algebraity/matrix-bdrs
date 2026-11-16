import Mathlib.Tactic
import Mathlib.Analysis.SpecificLimits.Basic

namespace BDRS.OverlapPrimitives
open Filter
open scoped BigOperators Topology
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J]

/-- A common positive part of all stochastic rows controls every output coordinate. -/
theorem common_row_bounds {A : I → J → ℝ} {h v : J → ℝ} {Θ lo hi : ℝ}
    (hcommon : ∀ i j, h j ≤ A i j)
    (hrow : ∀ i, ∑ j, A i j = 1) (hmass : ∑ j, h j = Θ)
    (hv : ∀ j, lo ≤ v j ∧ v j ≤ hi) (i : I) :
    (∑ j, h j*v j)+(1-Θ)*lo ≤ ∑ j, A i j*v j ∧
    (∑ j, A i j*v j) ≤ (∑ j, h j*v j)+(1-Θ)*hi := by
  have hres : ∀ j, 0 ≤ A i j-h j := fun j => sub_nonneg.2 (hcommon i j)
  have hm : (∑ j, (A i j-h j)) = 1-Θ := by rw [Finset.sum_sub_distrib,hrow,hmass]
  have hd : (∑ j, A i j*v j) = (∑ j, h j*v j)+(∑ j, (A i j-h j)*v j) := by
    rw [←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro j _
    ring
  have hlo : (1-Θ)*lo ≤ ∑ j, (A i j-h j)*v j := by
    rw [←hm,Finset.sum_mul]
    exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hv j).1 (hres j))
  have hhi : (∑ j, (A i j-h j)*v j) ≤ (1-Θ)*hi := by
    rw [←hm,Finset.sum_mul]
    exact Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hv j).2 (hres j))
  rw [hd]
  constructor <;> linarith

/-- Coordinate form of oscillation contraction, with no maximum/minimum implementation premise. -/
theorem common_row_difference_bound {A : I → J → ℝ} {h v : J → ℝ} {Θ lo hi : ℝ}
    (hcommon : ∀ i j, h j ≤ A i j)
    (hrow : ∀ i, ∑ j, A i j = 1) (hmass : ∑ j, h j = Θ)
    (hv : ∀ j, lo ≤ v j ∧ v j ≤ hi) (i l : I) :
    (∑ j, A i j*v j)-(∑ j, A l j*v j) ≤ (1-Θ)*(hi-lo) := by
  have h1 := (common_row_bounds hcommon hrow hmass hv i).2
  have h2 := (common_row_bounds hcommon hrow hmass hv l).1
  nlinarith

lemma inertial_two_step_bound {κ a b c d E : ℝ}
    (hκ : 0 ≤ κ) (hκ3 : κ ≤ 1/3) (hE : 0 ≤ E)
    (ha : a ≤ E) (hb : b ≤ E) (hc : c ≤ κ*(2*b+a)) (hd : d ≤ κ*(2*c+b)) :
    c ≤ (3*κ)*E ∧ d ≤ (3*κ)*E := by
  have hc' : c ≤ (3*κ)*E := by nlinarith
  have hscale : (3*κ)*E ≤ E := by nlinarith
  constructor
  · exact hc'
  · nlinarith

/-- Every nonnegative inertial error recurrence with κ<1/3 has explicit two-step geometric decay. -/
theorem inertial_error_geometric {κ : ℝ} {e : ℕ → ℝ}
    (hκ : 0 ≤ κ) (hκ3 : κ < 1/3) (he : ∀ n, 0 ≤ e n)
    (hrec : ∀ n, e (n+2) ≤ κ*(2*e (n+1)+e n)) :
    ∀ n, e (2*n) ≤ (3*κ)^n*max (e 0) (e 1) ∧
      e (2*n+1) ≤ (3*κ)^n*max (e 0) (e 1) := by
  intro n
  induction n with
  | zero => simp
  | succ n ih =>
    have hmax : 0 ≤ max (e 0) (e 1) := (he 0).trans (le_max_left _ _)
    have hE : 0 ≤ (3*κ)^n*max (e 0) (e 1) := by positivity
    have hh := inertial_two_step_bound hκ hκ3.le hE ih.1 ih.2 (hrec (2*n)) (hrec (2*n+1))
    constructor
    · convert hh.1 using 1 <;> ring
    · convert hh.2 using 1 <;> ring

theorem inertial_error_tendsto_zero {κ : ℝ} {e : ℕ → ℝ}
    (hκ : 0 ≤ κ) (hκ3 : κ < 1/3) (he : ∀ n, 0 ≤ e n)
    (hrec : ∀ n, e (n+2) ≤ κ*(2*e (n+1)+e n)) :
    Tendsto e atTop (𝓝 0) := by
  have hp := inertial_error_geometric hκ hκ3 he hrec
  have hall : ∀ n, e n ≤ (3*κ)^(n/2)*max (e 0) (e 1) := by
    intro n
    by_cases h0 : n%2 = 0
    · have hn : 2*(n/2) = n := by omega
      simpa only [hn] using (hp (n/2)).1
    · have hn : 2*(n/2)+1 = n := by omega
      simpa only [hn] using (hp (n/2)).2
  have hdiv : Tendsto (fun n : ℕ => n/2) atTop atTop := by
    apply tendsto_atTop.2
    intro b
    exact eventually_atTop.2 ⟨2*b,by intro n hn; omega⟩
  have hpow := (tendsto_pow_atTop_nhds_zero_of_lt_one
    (show 0 ≤ 3*κ by positivity) (show 3*κ < 1 by linarith)).comp hdiv
  have ht : Tendsto (fun n : ℕ => (3*κ)^(n/2)*max (e 0) (e 1)) atTop (𝓝 0) := by
    simpa only [zero_mul,Function.comp_def] using hpow.mul_const (max (e 0) (e 1))
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht he hall

#print axioms common_row_difference_bound
#print axioms inertial_error_tendsto_zero
#print axioms inertial_error_geometric
end
end BDRS.OverlapPrimitives
