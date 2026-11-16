import CompactEightFiveRowLifts
import ColumnFailureLift

namespace BDRS.CompactEightFive
open BDRS.Cycle BDRS.PositiveColumnSplit
noncomputable section

/-- Exact copies of the eight-row point give positive original failures at every m≥8,n≥5.
The input may repeat row and column directions, and the column probabilities may be nonuniform. -/
theorem counterexample_for_every_m_ge_eight_n_ge_five {m n : ℕ} (hm : 8≤m) (hn : 5≤n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ ρ : Fin m → ℝ, ∃ χ v : Fin n → ℝ,
      IsOriginalSixCounterexample M ρ χ v := by
  letI : NeZero m := ⟨by omega⟩
  letI : NeZero n := ⟨by omega⟩
  obtain ⟨M,ρ,v,hM,hρ,hv,hc,hρs,hcs,hper,hinj,hleast,hbad⟩ :=
    counterexample_for_every_m_ge_eight hm
  let g : Fin n → Cols := projection (by norm_num)
  have hg : Function.Surjective g := projection_surjective (by norm_num) hn
  have hbase : IsOriginalSixCounterexample M ρ c v :=
    ⟨hM,hρ,hc,hv,hρs,hcs,hper,hinj,hleast,hbad⟩
  exact ⟨matrixLift g (copyWeight g) M, ρ,
    marginalLift g (copyWeight g) c, vectorLift g v,
    column_split_failure (copyWeight_pos hg) (copyWeight_fiber hg) hbase⟩

#print axioms counterexample_for_every_m_ge_eight_n_ge_five
end
end BDRS.CompactEightFive
