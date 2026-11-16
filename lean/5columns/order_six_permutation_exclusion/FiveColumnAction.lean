import ColumnNecessity

namespace BDRS.FiveColumnSixExclusion
open BDRS.Cycle BDRS.SixColumnNecessity
noncomputable section
variable {I : Type*} [Fintype I] [Nonempty I]

def cycle32 : Equiv.Perm (Fin 5) where
  toFun := ![1,2,0,4,3]
  invFun := ![2,0,1,4,3]
  left_inv := by intro j; fin_cases j <;> rfl
  right_inv := by intro j; fin_cases j <;> rfl

lemma cycle32_six : cycle32^6=1 := by
  ext j
  fin_cases j <;> decide
lemma two_cycle_points : ∀ j : Fin 5, (cycle32^2) j=j → j=3 ∨ j=4 := by
  decide +kernel

/-- The entire five-column (012)(34) six-phase branch is impossible, for every positive
kernel and row count. Only the two column masses on (34) must agree. -/
theorem no_cycle32_profile {K : I → Fin 5 → ℝ} {r : I → ℝ} {c q : Fin 5 → ℝ}
    (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k) (hc34 : c 3=c 4)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput cycle32 q k) j=
      lam k*direction cycle32 q (k+1) j) :
    ∀ j, q (cycle32 j)=q j := by
  apply at_most_five_profile_constant cycle32 lam hK hr hc hq hlam cycle32_six (by norm_num)
  · intro j hj
    rcases two_cycle_points j hj with rfl|rfl
    · change c 4=c 3
      exact hc34.symm
    · change c 3=c 4
      exact hc34
  · exact hstep

#print axioms no_cycle32_profile
end
end BDRS.FiveColumnSixExclusion
