import ThirtyThreeSixCounterexample
import CounterexampleLifts

namespace BDRS.ThirtyThreeSix
open BDRS.Cycle BDRS.CounterexampleLifts
noncomputable section

/-- The 33×6 input satisfies the shape-independent periodic counterexample predicate. -/
theorem thirty_three_by_six_periodic_counterexample :
    ∃ M : Fin 33 → Fin 6 → ℝ, ∃ r' : Fin 33 → ℝ, ∃ c' v : Fin 6 → ℝ,
      IsPeriodicCounterexample 6 M r' c' v := by
  obtain ⟨M,v,hM,hv,_,hr,hc,hrs,hcs,hper,hinj,hleast,hbad⟩ :=
    thirty_three_by_six_period_six_counterexample
  refine ⟨M,r,c,v,⟨hM,hr,hc,hv,hrs,hcs,hbad⟩,?_,hinj,hleast⟩
  intro n
  simpa only [show n+6+1 = n+7 by omega] using hper n

/-- Positive row and column copies of the input give a counterexample with least
tail period six and six distinct phases at every shape with at least thirty-three rows and six columns. -/
theorem thirty_three_by_six_counterexample_for_every_m_ge_thirty_three_n_ge_six {m n : ℕ} (hm : 33≤m) (hn : 6≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v : Fin n → ℝ,
      IsPeriodicCounterexample 6 M r' c' v :=
  periodic_counterexample_lift hm hn thirty_three_by_six_periodic_counterexample

#print axioms thirty_three_by_six_counterexample_for_every_m_ge_thirty_three_n_ge_six
end
end BDRS.ThirtyThreeSix
