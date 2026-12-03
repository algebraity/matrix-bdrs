import RefinedFiveFourCounterexample
import CounterexampleLifts

namespace BDRS.RefinedFiveFour
open BDRS.Cycle BDRS.CounterexampleLifts
noncomputable section

/-- The refined 5×4 input satisfies the shape-independent periodic counterexample predicate. -/
theorem refined_periodic_counterexample :
    ∃ M : Fin 5 → Fin 4 → ℝ, ∃ r' : Fin 5 → ℝ, ∃ c' v : Fin 4 → ℝ,
      IsPeriodicCounterexample 10 M r' c' v := by
  obtain ⟨M,v,hM,hv,_,hr,hc,hrs,hcs,hper,hinj,hleast,hbad⟩ :=
    refined_five_by_four_counterexample
  refine ⟨M,r,c,v,⟨hM,hr,hc,hv,hrs,hcs,hbad⟩,?_,hinj,hleast⟩
  intro n
  simpa only [show n+10+1 = n+11 by omega] using hper n

/-- Positive row and column copies of the refined input give a counterexample with least
tail period ten and ten distinct phases at every shape with at least five rows and four columns. -/
theorem refined_counterexample_for_every_m_ge_five_n_ge_four {m n : ℕ} (hm : 5≤m) (hn : 4≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v : Fin n → ℝ,
      IsPeriodicCounterexample 10 M r' c' v :=
  periodic_counterexample_lift hm hn refined_periodic_counterexample

#print axioms refined_counterexample_for_every_m_ge_five_n_ge_four
end
end BDRS.RefinedFiveFour
