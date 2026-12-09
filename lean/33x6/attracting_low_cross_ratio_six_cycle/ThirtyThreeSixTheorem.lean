import ThirtyThreeSixAttracting
import AttractingSpectral

/-!
# The attracting 33×6 counterexample with every cross-ratio below 2^48

* `thirty_three_by_six_theorem`: the 33×6 data `(M, r, c, v)`, with least period 6 for both the
  BDRS matrices and the normalized log states, 6 pairwise distinct phases, nonconvergence, an
  attracting cycle with rate `7911/10000`, every multiplier of the cycle of modulus at most
  `7911/10000 < 0.792`, and largest cross-ratio in `(2^47, 2^48)`.
* `thirty_three_by_six_attracting_every_shape` (Lemmas 4.5–4.7 applied to the 33×6 example):
  for every `m ≥ 33` and `n ≥ 6` there are data of shape `m × n` that form an attracting
  counterexample of period 6 with rate `7911/10000` and 6 pairwise distinct phases, with every
  cross-ratio below `2^48` and some cross-ratio above `2^47`.
* `thirty_three_by_six_open_failure` (Corollary 4.8 applied to the 33×6 example): for every
  `m ≥ 33` and `n ≥ 6` there is an open set `U` of data, meeting the data set `𝒟_{m,n}` in a set
  of positive Lebesgue measure, such that for every `θ ∈ U ∩ 𝒟_{m,n}` every cross-ratio of `M`
  is below `2^48`, the actual BDRS matrices satisfy `X^{6j+i} → Y_i(θ)` for 6 pairwise distinct
  positive matrices `Y_i(θ)` depending continuously on `θ`, and the BDRS matrices do not converge.

Lemma numbers follow the paper: Lemma 4.5 (lifting), Lemma 4.6 (cross-ratios), Lemma 4.7
(attraction), Corollary 4.8 (persistence).
-/

namespace BDRS.ThirtyThreeSix
open BDRS.Cycle BDRS.Attracting Filter Set
open scoped Topology BigOperators
noncomputable section

/-- **Lemmas 4.5–4.7 for the 33×6 example.** -/
theorem thirty_three_by_six_attracting_every_shape {m n : ℕ} (hm : 33 ≤ m) (hn : 6 ≤ n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v' : Fin n → ℝ,
      IsDistinctAttractingCounterexample 6 (7911 / 10000) M r' c' v' ∧
      CrossRatioLT M (2 ^ 48) ∧ HasCrossRatioAbove M (2 ^ 47) := by
  obtain ⟨M, v, h, hup, hlow⟩ := thirty_three_by_six_attracting
  exact distinct_attracting_counterexample_lift hm hn h hup hlow

lemma isOpen_crossRatioLT {I J : Type*} [Fintype I] [Fintype J] (R : ℝ) :
    IsOpen {θ : Data I J | CrossRatioLT θ.1 R} := by
  simp only [CrossRatioLT, setOf_forall]
  exact isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun l =>
    isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun h =>
      isOpen_lt (by fun_prop) (by fun_prop)

/-- The 33×6 data `(M, r, c, v)`: positive, with marginals summing to one; the
BDRS matrices are periodic from the first update with least period 6, their 6 phases are
pairwise distinct, and they do not converge; the normalized log states `s^k` of the run are
periodic with least period 6 from the start and lie on a cycle `s` that is attracting with rate
`7911/10000`; every multiplier of the cycle has modulus at most `7911/10000`, hence below
`0.792`; and the largest cross-ratio of `M` lies strictly between `2^47` and `2^48`. -/
theorem thirty_three_by_six_theorem :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ, ∃ s : LogState Cols,
      IsThirtyThreeSixCounterexample M v ∧
      (∀ n, runState M r c v (n + 6) = runState M r c v n) ∧
      (∀ d, 0 < d → (∀ n, runState M r c v (n + d) = runState M r c v n) → 6 ≤ d) ∧
      (∀ n, runState M r c v n = (stateMap M r c)^[n] s) ∧
      IsAttractingCycle 6 (7911 / 10000) M r c v s ∧ PhasesInjective 6 M r c s ∧
      cycleRadius 6 M r c s ≤ ENNReal.ofReal (7911 / 10000) ∧
      cycleRadius 6 M r c s < ENNReal.ofReal (792 / 1000) ∧
      (2 : ℝ) ^ 47 < largestCrossRatio M ∧ largestCrossRatio M < 2 ^ 48 := by
  obtain ⟨M, v, s, hreal, hup, hlow, hrun, hcyc, hinj⟩ := thirty_three_by_six_attracting_full
  have hreal' := hreal
  obtain ⟨hM, hv, -, hr, hc, -, -, -, -, hleast, -⟩ := hreal'
  have hrad := hcyc.cycleRadius_le (by norm_num)
  have hper : ∀ n, runState M r c v (n + 6) = runState M r c v n := by
    intro n
    rw [hrun, hrun, Function.iterate_add_apply, hcyc.periodic]
  refine ⟨M, v, s, hreal, hper, ?_, hrun, hcyc, hinj, hrad,
    hrad.trans_lt ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).2 (by norm_num)),
    lt_largestCrossRatio_of hM hlow, largestCrossRatio_lt_of hM hup⟩
  intro d hd hd'
  apply hleast d hd
  intro n
  rw [matrix_eq_phase hM hr hc hv, matrix_eq_phase hM hr hc hv, hd' n]

/-- For every `m ≥ 33` and `n ≥ 6` there is a nonempty relatively open subset
`U ∩ 𝒟_{m,n}` of the data set, of positive Lebesgue measure in the coordinates `probChart`, on
which every cross-ratio of `M` is below `2^48` and the BDRS matrices approach a cycle of 6
pairwise distinct matrices and do not converge. -/
theorem thirty_three_by_six_open_failure {m n : ℕ} (hm : 33 ≤ m) (hn : 6 ≤ n) :
    ∃ U : Set (Data (Fin m) (Fin n)), IsOpen U ∧ (U ∩ probData).Nonempty ∧
      (∀ (i₀ : Fin m) (j₀ : Fin n),
        0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (U ∩ probData))) ∧
      ∃ Y : Fin 6 → Data (Fin m) (Fin n) → Fin m → Fin n → ℝ,
        (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, CrossRatioLT θ.1 (2 ^ 48) ∧ (∀ i a b, 0 < Y i θ a b) ∧
          Function.Injective (fun i => Y i θ) ∧
          (∀ i : Fin 6, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[6 * j + i]
            (θ.1, θ.2.2.2)).1) atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : Fin m → Fin n → ℝ,
            Tendsto (fun k => ((bdrsStep θ.2.1 θ.2.2.1)^[k] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have : NeZero m := ⟨by omega⟩
  have : NeZero n := ⟨by omega⟩
  obtain ⟨M, r', c', v', h, hup, -⟩ := thirty_three_by_six_attracting_every_shape hm hn
  obtain ⟨U, hU, ⟨hθU, hθprob⟩, Y, hY, hall⟩ :=
    attracting_persistence_distinct_prob (θ₀ := ((M, r', c', v') : Data (Fin m) (Fin n))) h
  have hne : ((U ∩ {θ | CrossRatioLT θ.1 (2 ^ 48)}) ∩ probData).Nonempty :=
    ⟨(M, r', c', v'), ⟨hθU, hup⟩, hθprob⟩
  refine ⟨U ∩ {θ | CrossRatioLT θ.1 (2 ^ 48)}, hU.inter (isOpen_crossRatioLT _), hne,
    fun i₀ j₀ => probChart_measure_pos (hU.inter (isOpen_crossRatioLT _)) hne i₀ j₀, Y,
    fun i => (hY i).mono fun θ hθ => ⟨hθ.1.1, hθ.2⟩, ?_⟩
  intro θ hθ
  exact ⟨hθ.1.2, hall θ ⟨hθ.1.1, hθ.2⟩⟩

#print axioms thirty_three_by_six_attracting_every_shape
#print axioms thirty_three_by_six_theorem
#print axioms thirty_three_by_six_open_failure

end
end BDRS.ThirtyThreeSix
