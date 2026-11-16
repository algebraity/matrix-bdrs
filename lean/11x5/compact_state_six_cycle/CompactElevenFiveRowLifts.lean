import CompactElevenFiveCounterexample
import PositiveRowSplit

namespace BDRS.CompactElevenFive
open BDRS.Cycle BDRS.GroupedRows BDRS.PositiveRowSplit Filter
open scoped BigOperators Topology
noncomputable section

def rowProjection {m : ℕ} (i : Fin m) : Rows :=
  if hi : i.val < 11 then ⟨i.val, hi⟩ else 0

lemma rowProjection_surjective {m : ℕ} (hm : 11 ≤ m) : Function.Surjective (@rowProjection m) := by
  intro l
  refine ⟨⟨l.val, by omega⟩, ?_⟩
  simp [rowProjection, l.isLt]

/-- Exact positive row subdivisions give failure at every m×5 with m≥11.
The larger lifted inputs may repeat row directions. -/
theorem counterexample_for_every_m_ge_eleven {m : ℕ} (hm : 11 ≤ m) :
    ∃ M : Fin m → Cols → ℝ, ∃ ρ : Fin m → ℝ, ∃ v : Cols → ℝ,
      (∀ i j, 0 < M i j) ∧ (∀ i, 0 < ρ i) ∧ (∀ j, 0 < v j) ∧
      (∀ j, 0 < c j) ∧ (∑ i, ρ i = 1) ∧ (∑ j, c j = 1) ∧
      (∀ n, ((bdrsStep ρ c)^[n+7] (M,v)).1 = ((bdrsStep ρ c)^[n+1] (M,v)).1) ∧
      Function.Injective (fun k : Times => ((bdrsStep ρ c)^[k.val+1] (M,v)).1) ∧
      (∀ d, 0 < d →
        (∀ n, ((bdrsStep ρ c)^[n+d+1] (M,v)).1 = ((bdrsStep ρ c)^[n+1] (M,v)).1) → 6 ≤ d) ∧
      ¬ ∃ X : Fin m → Cols → ℝ,
        Tendsto (fun n => ((bdrsStep ρ c)^[n] (M,v)).1) atTop (𝓝 X) := by
  letI : NeZero m := ⟨by omega⟩
  obtain ⟨M, v, hM, hv, hr, hc, hrs, hcs, hperiod, hinj, hleast, hbad⟩ := eleven_by_five_counterexample
  let g : Fin m → Rows := rowProjection
  have hg : Function.Surjective g := rowProjection_surjective hm
  let ρ := splitMass g r
  let L : Fin m → Cols → ℝ := groupedMatrix M g (fun _ => 1)
  have hρ : ∀ i, 0 < ρ i := splitMass_pos hg hr
  have hmass : groupMass g ρ = r := groupMass_splitMass hg r
  have htail (n k : ℕ) :
      ((bdrsStep ρ c)^[n+1] (L,v)).1 = ((bdrsStep ρ c)^[k+1] (L,v)).1 ↔
      ((bdrsStep r c)^[n+1] (M,v)).1 = ((bdrsStep r c)^[k+1] (M,v)).1 := by
    have hh := original_tail_equal_iff (g := g) (r := ρ) (a := fun _ => 1)
      hM (fun _ => by norm_num) hg hρ hc hv n k
    simpa only [hmass] using hh
  refine ⟨L, ρ, v, groupedMatrix_pos hM (fun _ => by norm_num), hρ, hv, hc, ?_, hcs, ?_, ?_, ?_, ?_⟩
  · exact (splitMass_sum hg r).trans hrs
  · intro n
    exact (htail (n+6) n).mpr (hperiod n)
  · intro a b hab
    exact hinj ((htail a.val b.val).mp hab)
  · intro d hd hper
    exact hleast d hd (fun n => (htail (n+d) n).mp (hper n))
  · exact split_original_not_convergent hM hg hr hc hv hbad

#print axioms counterexample_for_every_m_ge_eleven
end
end BDRS.CompactElevenFive
