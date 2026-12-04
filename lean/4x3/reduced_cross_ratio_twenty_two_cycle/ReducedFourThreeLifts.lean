import ReducedFourThreeCounterexample
import CounterexampleLifts

namespace BDRS.ReducedFourThree
open BDRS.Cycle BDRS.CounterexampleLifts
noncomputable section

/-- The 4×3 input satisfies the shape-independent periodic counterexample predicate. -/
theorem four_by_three_periodic_counterexample :
    ∃ M : Fin 4 → Fin 3 → ℝ, ∃ r' : Fin 4 → ℝ, ∃ c' v : Fin 3 → ℝ,
      IsPeriodicCounterexample 22 M r' c' v := by
  obtain ⟨M,v,hM,hv,_,hr,hc,hrs,hcs,hper,hinj,hleast,hbad⟩ :=
    four_by_three_period_twenty_two_counterexample
  refine ⟨M,r,c,v,⟨hM,hr,hc,hv,hrs,hcs,hbad⟩,?_,hinj,hleast⟩
  intro n
  simpa only [show n+22+1 = n+23 by omega] using hper n

/-- Positive row and column copies of the input give a counterexample with least
tail period twenty-two and twenty-two distinct phases at every shape with at least four rows and three columns. -/
theorem four_by_three_counterexample_for_every_m_ge_four_n_ge_three {m n : ℕ} (hm : 4≤m) (hn : 3≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v : Fin n → ℝ,
      IsPeriodicCounterexample 22 M r' c' v :=
  periodic_counterexample_lift hm hn four_by_three_periodic_counterexample

#print axioms four_by_three_counterexample_for_every_m_ge_four_n_ge_three
end
end BDRS.ReducedFourThree
