import ColumnFailureLift
import CompactFiveRowLifts
import CompactNineRowLifts

namespace BDRS.PositiveColumnSplit
open BDRS.Cycle
noncomputable section

/-- Ambient-shape failures from the full five-column point by positive row/column copies.
The copied input may have repeated row and column directions. -/
theorem counterexample_for_m_ge_twelve_n_ge_five {m n : ℕ} (hm : 12≤m) (hn : 5≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r : Fin m → ℝ, ∃ c v : Fin n → ℝ,
      IsOriginalSixCounterexample M r c v := by
  letI : NeZero m := ⟨by omega⟩
  letI : NeZero n := ⟨by omega⟩
  obtain ⟨M,r,v,hM,hr,hv,hc,hrs,hcs,hper,hinj,hleast,hbad⟩ :=
    BDRS.CompactFive.counterexample_for_every_m_ge_twelve hm
  let g : Fin n → Fin 5 := projection (by norm_num)
  have hg : Function.Surjective g := projection_surjective (by norm_num) hn
  have hbase : IsOriginalSixCounterexample M r BDRS.CompactFive.c v :=
    ⟨hM,hr,hc,hv,hrs,hcs,hper,hinj,hleast,hbad⟩
  exact ⟨matrixLift g (copyWeight g) M, r,
    marginalLift g (copyWeight g) BDRS.CompactFive.c, vectorLift g v,
    column_split_failure (copyWeight_pos hg) (copyWeight_fiber hg) hbase⟩

/-- The nine-row six-column point similarly supplies every m≥9,n≥6. -/
theorem counterexample_for_m_ge_nine_n_ge_six {m n : ℕ} (hm : 9≤m) (hn : 6≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r : Fin m → ℝ, ∃ c v : Fin n → ℝ,
      IsOriginalSixCounterexample M r c v := by
  letI : NeZero m := ⟨by omega⟩
  letI : NeZero n := ⟨by omega⟩
  obtain ⟨M,r,v,hM,hr,hv,hc,hrs,hcs,hper,hinj,hleast,hbad⟩ :=
    BDRS.CompactNine.counterexample_for_every_m_ge_nine hm
  let g : Fin n → Fin 6 := projection (by norm_num)
  have hg : Function.Surjective g := projection_surjective (by norm_num) hn
  have hbase : IsOriginalSixCounterexample M r BDRS.CompactNine.c v :=
    ⟨hM,hr,hc,hv,hrs,hcs,hper,hinj,hleast,hbad⟩
  exact ⟨matrixLift g (copyWeight g) M, r,
    marginalLift g (copyWeight g) BDRS.CompactNine.c, vectorLift g v,
    column_split_failure (copyWeight_pos hg) (copyWeight_fiber hg) hbase⟩

#print axioms counterexample_for_m_ge_twelve_n_ge_five
#print axioms counterexample_for_m_ge_nine_n_ge_six
end
end BDRS.PositiveColumnSplit
