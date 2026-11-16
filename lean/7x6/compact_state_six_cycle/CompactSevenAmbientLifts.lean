import CompactSevenRowLifts
import ColumnFailureLift

namespace BDRS.CompactSeven
open BDRS.Cycle BDRS.PositiveColumnSplit
noncomputable section

/-- Exact copies of the seven-row point give positive original failures at every m≥7,n≥6.
The input may repeat row and column directions, and the column probabilities may be nonuniform. -/
theorem counterexample_for_every_m_ge_seven_n_ge_six {m n : ℕ} (hm : 7≤m) (hn : 6≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ ρ : Fin m → ℝ, ∃ χ v : Fin n → ℝ,
      IsOriginalSixCounterexample M ρ χ v := by
  letI : NeZero m := ⟨by omega⟩
  letI : NeZero n := ⟨by omega⟩
  obtain ⟨M,ρ,v,hM,hρ,hv,hc,hρs,hcs,hper,hinj,hleast,hbad⟩ :=
    counterexample_for_every_m_ge_seven hm
  let g : Fin n → Cols := projection (by norm_num)
  have hg : Function.Surjective g := projection_surjective (by norm_num) hn
  have hbase : IsOriginalSixCounterexample M ρ c v :=
    ⟨hM,hρ,hc,hv,hρs,hcs,hper,hinj,hleast,hbad⟩
  exact ⟨matrixLift g (copyWeight g) M, ρ,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_failure (copyWeight_pos hg) (copyWeight_fiber hg) hbase⟩

#print axioms counterexample_for_every_m_ge_seven_n_ge_six
end
end BDRS.CompactSeven
