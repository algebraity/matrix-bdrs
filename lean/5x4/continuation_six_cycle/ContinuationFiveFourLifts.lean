import ContinuationFiveFourCounterexample
import ColumnFailureLift

namespace BDRS.ContinuationFiveFour
open BDRS.Cycle BDRS.GroupedRows BDRS.PositiveRowSplit BDRS.PositiveColumnSplit
noncomputable section

/-- Positive row and column subdivisions carry the continued point to every
shape with at least five rows and four columns. -/
theorem counterexample_for_every_m_ge_five_n_ge_four {m n : ℕ} (hm : 5 ≤ m) (hn : 4 ≤ n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ ρ : Fin m → ℝ, ∃ χ v : Fin n → ℝ,
      IsOriginalSixCounterexample M ρ χ v := by
  letI : NeZero m := ⟨by omega⟩
  letI : NeZero n := ⟨by omega⟩
  obtain ⟨M, v, hM, hv, hr, hc, hrs, hcs, hperiod, hinj, hleast, hbad⟩ :=
    five_by_four_counterexample
  let g : Fin m → Rows := projection (by norm_num)
  have hg : Function.Surjective g := projection_surjective (by norm_num) hm
  let ρ := splitMass g r
  let L := groupedMatrix M g (copyWeight g)
  have hρ : ∀ i, 0 < ρ i := splitMass_pos hg hr
  have hmass : groupMass g ρ = r := groupMass_splitMass hg r
  have htail (a b : ℕ) :
      ((bdrsStep ρ c)^[a+1] (L,v)).1 = ((bdrsStep ρ c)^[b+1] (L,v)).1 ↔
      ((bdrsStep r c)^[a+1] (M,v)).1 = ((bdrsStep r c)^[b+1] (M,v)).1 := by
    have h := original_tail_equal_iff (g := g) (r := ρ) hM (copyWeight_pos hg)
      hg hρ hc hv a b
    simpa only [hmass] using h
  have hrow : IsOriginalSixCounterexample L ρ c v := by
    refine ⟨groupedMatrix_pos hM (copyWeight_pos hg), hρ, hc, hv,
      (splitMass_sum hg r).trans hrs, hcs, ?_, ?_, ?_, ?_⟩
    · intro k
      exact (htail (k+6) k).mpr (hperiod k)
    · intro a b hab
      exact hinj ((htail a.val b.val).mp hab)
    · intro d hd hper
      exact hleast d hd (fun k => (htail (k+d) k).mp (hper k))
    · intro hconverges
      have h := (original_convergence_iff hM (copyWeight_pos hg) hg hρ hc hv).mp hconverges
      rw [hmass] at h
      exact hbad h
  let f : Fin n → Cols := projection (by norm_num)
  have hf : Function.Surjective f := projection_surjective (by norm_num) hn
  exact ⟨matrixLift f (copyWeight f) L, ρ, marginalLift f (copyWeight f) c, vectorLift f v,
    column_split_failure (copyWeight_pos hf) (copyWeight_fiber hf) hrow⟩

#print axioms counterexample_for_every_m_ge_five_n_ge_four
end
end BDRS.ContinuationFiveFour
