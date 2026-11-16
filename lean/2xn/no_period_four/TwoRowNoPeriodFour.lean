import TwoRowDiagonal
import FourCycleOrder
import TwoRowCycles

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

theorem scalar_four_cycle_constant {k c : J → ℝ} {rho a b u d : ℝ}
    (hk : ∀ j, 0 < k j) (hc : ∀ j, 0 < c j) (hrho : 0 < rho)
    (ha : 0 < a) (hb : 0 < b) (hu : 0 < u) (hd : 0 < d)
    (hr0 : b = scalarMap k c rho a d) (hr1 : u = scalarMap k c rho b a)
    (hr2 : d = scalarMap k c rho u b) (hr3 : a = scalarMap k c rho d u) :
    a=b ∧ a=u ∧ a=d := by
  obtain ⟨s,hs,hfix,hbelow,habove⟩ := scalarMap_diagonal_squeeze hk hc hrho
  exact BDRS.FourCycleOrder.four_cycle_constant (F:=scalarMap k c rho) hs ha hb hu hd
    (fun _ _ _ hx hy hle => scalarMap_previous_antitone hk hc hrho hx hy hle)
    (fun _ _ _ hx hy hlt => scalarMap_previous_product_strict hk hc hrho hx hy hlt)
    hfix hbelow habove hr0 hr1 hr2 hr3

def nextFour : Fin 4 ≃ Fin 4 where
  toFun t := t+1
  invFun t := t-1
  left_inv t := by fin_cases t <;> decide
  right_inv t := by fin_cases t <;> decide

/-- Universal two-row period-four exclusion for actual Sinkhorn maps, arbitrary positive phase gauges. -/
theorem no_projective_four_cycle {K : Fin 2 → J → ℝ} {r : Fin 2 → ℝ} {c : J → ℝ}
    {q : Fin 4 → J → ℝ} {lam : Fin 4 → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hq : ∀ t j, 0 < q t j) (hlam : ∀ t, 0 < lam t)
    (hS : ∀ t j, sinkhorn K r c (fun j => (q t j)^2/q (t-1) j) j = lam t*q (t+1) j) :
    ∀ t, ∃ alpha : ℝ, 0 < alpha ∧ ∀ j, q t j=alpha*q 0 j := by
  have hS' : ∀ t j, sinkhorn K r c (fun j => (q t j)^2/q (nextFour.symm t) j) j = lam t*q (nextFour t) j := hS
  obtain ⟨x,s,hx,hs,himage,hrec,_⟩ :=
    scalar_cycle_of_arbitrary_positive_two_row_matrix nextFour hK hr hc hq hlam hS'
  have h0 := hrec 0
  have h1 := hrec 1
  have h2 := hrec 2
  have h3 := hrec 3
  norm_num [nextFour] at h0 h1 h2 h3
  have hconst := scalar_four_cycle_constant (fun j => div_pos (hK 0 j) (hK 1 j)) hc
    (div_pos (hr 0) (hr 1)) (hx 0) (hx 1) (hx 2) (hx 3) h0.symm h1.symm h2.symm h3.symm
  have hall : ∀ t, x t=x 0 := by
    intro t
    fin_cases t
    · rfl
    · exact hconst.1.symm
    · exact hconst.2.1.symm
    · exact hconst.2.2.symm
  intro t
  refine ⟨s t/s 0,div_pos (hs t) (hs 0),?_⟩
  intro j
  rw [himage,himage,hall]
  field_simp [ne_of_gt (hs 0)]

#print axioms scalar_four_cycle_constant
#print axioms no_projective_four_cycle
end
end BDRS.TwoRow
