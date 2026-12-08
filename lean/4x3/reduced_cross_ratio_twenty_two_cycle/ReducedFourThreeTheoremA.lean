import ReducedFourThreeAttracting
import AttractingSpectral

/-!
# Theorem A: an open set of data that fail to converge, at every shape with at least four rows
and three columns

* `four_by_three_attracting_every_shape` (Lemmas 4.5–4.7 applied to the 4×3 example): for
  every `m ≥ 4` and `n ≥ 3` there are data of shape `m × n` that form an attracting
  counterexample of period 22 with rate `8901/10000` and 22 pairwise distinct phases, with every cross-ratio below `2^158` and
  some cross-ratio above `2^157`.
* `four_by_three_theorem` (Theorem 4.1): the 4×3 data, with least period 22 for both the BDRS
  matrices and the normalized log states, 22 distinct phases, largest cross-ratio in
  `(2^157, 2^158)`, and every multiplier of the cycle of modulus at most `8901/10000 < 0.891`.
* `theorem_A` (Theorem A, through Corollary 4.8): for every `m ≥ 4` and `n ≥ 3` there is an open
  set `U` of data, meeting the data set `𝒟_{m,n}` in a set of positive Lebesgue measure, such that
  for every `θ ∈ U ∩ 𝒟_{m,n}` every cross-ratio of `M` is below `2^158`, the actual BDRS matrices
  satisfy `X^{22j+i} → Y_i(θ)` for 22 pairwise distinct positive matrices `Y_i(θ)` depending
  continuously on `θ`, and the BDRS matrices do not converge.

Lemma numbers follow the paper: Lemma 4.5 (lifting), Lemma 4.6 (cross-ratios), Lemma 4.7
(attraction), Corollary 4.8 (persistence).
-/

namespace BDRS.ReducedFourThree
open BDRS.Cycle BDRS.Attracting Filter Set
open scoped Topology BigOperators
noncomputable section

/-- **Lemmas 4.5–4.7 for the 4×3 example.** -/
theorem four_by_three_attracting_every_shape {m n : ℕ} (hm : 4 ≤ m) (hn : 3 ≤ n) :
    ∃ M : Fin m → Fin n → ℝ, ∃ r' : Fin m → ℝ, ∃ c' v' : Fin n → ℝ,
      IsDistinctAttractingCounterexample 22 (8901 / 10000) M r' c' v' ∧
      CrossRatioLT M (2 ^ 158) ∧ HasCrossRatioAbove M (2 ^ 157) := by
  obtain ⟨M, v, h, hup, hlow⟩ := four_by_three_attracting
  exact distinct_attracting_counterexample_lift hm hn h hup hlow

lemma isOpen_crossRatioLT {I J : Type*} [Fintype I] [Fintype J] (R : ℝ) :
    IsOpen {θ : Data I J | CrossRatioLT θ.1 R} := by
  simp only [CrossRatioLT, setOf_forall]
  exact isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun l =>
    isOpen_iInter_of_finite fun j => isOpen_iInter_of_finite fun h =>
      isOpen_lt (by fun_prop) (by fun_prop)

/-- **Theorem 4.1.** The 4×3 data `(M, r, c, v)`: positive, with marginals summing to one; the
BDRS matrices are periodic from the first update with least period 22, their 22 phases are
pairwise distinct, and they do not converge; the normalized log states `s^k` of the run are
periodic with least period 22 from the start and lie on a cycle `s` that is attracting with rate
`8901/10000`; every multiplier of the cycle has modulus at most `8901/10000`, hence below
`0.891`; and the largest cross-ratio of `M` lies strictly between `2^157` and `2^158`. -/
theorem four_by_three_theorem :
    ∃ M : Rows → Cols → ℝ, ∃ v : Cols → ℝ, ∃ s : LogState Cols,
      IsFourThreeCounterexample M v ∧
      (∀ n, runState M r c v (n + 22) = runState M r c v n) ∧
      (∀ d, 0 < d → (∀ n, runState M r c v (n + d) = runState M r c v n) → 22 ≤ d) ∧
      (∀ n, runState M r c v n = (stateMap M r c)^[n] s) ∧
      IsAttractingCycle 22 (8901 / 10000) M r c v s ∧ PhasesInjective 22 M r c s ∧
      cycleRadius 22 M r c s ≤ ENNReal.ofReal (8901 / 10000) ∧
      cycleRadius 22 M r c s < ENNReal.ofReal (891 / 1000) ∧
      (2 : ℝ) ^ 157 < largestCrossRatio M ∧ largestCrossRatio M < 2 ^ 158 := by
  obtain ⟨M, v, s, hreal, hup, hlow, hrun, hcyc, hinj⟩ := four_by_three_attracting_full
  have hreal' := hreal
  obtain ⟨hM, hv, -, hr, hc, -, -, -, -, hleast, -⟩ := hreal'
  have hrad := hcyc.cycleRadius_le (by norm_num)
  have hper : ∀ n, runState M r c v (n + 22) = runState M r c v n := by
    intro n
    rw [hrun, hrun, Function.iterate_add_apply, hcyc.periodic]
  refine ⟨M, v, s, hreal, hper, ?_, hrun, hcyc, hinj, hrad,
    hrad.trans_lt ((ENNReal.ofReal_lt_ofReal_iff (by norm_num)).2 (by norm_num)),
    lt_largestCrossRatio_of hM hlow, largestCrossRatio_lt_of hM hup⟩
  intro d hd hd'
  apply hleast d hd
  intro n
  rw [matrix_eq_phase hM hr hc hv, matrix_eq_phase hM hr hc hv, hd' n]

/-- **Theorem A.** For every `m ≥ 4` and `n ≥ 3` there is a nonempty relatively open subset
`U ∩ 𝒟_{m,n}` of the data set, of positive Lebesgue measure in the coordinates `probChart`, on
which every cross-ratio of `M` is below `2^158` and the BDRS matrices approach a cycle of 22
pairwise distinct matrices and do not converge. -/
theorem theorem_A {m n : ℕ} (hm : 4 ≤ m) (hn : 3 ≤ n) :
    ∃ U : Set (Data (Fin m) (Fin n)), IsOpen U ∧ (U ∩ probData).Nonempty ∧
      (∀ (i₀ : Fin m) (j₀ : Fin n),
        0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (U ∩ probData))) ∧
      ∃ Y : Fin 22 → Data (Fin m) (Fin n) → Fin m → Fin n → ℝ,
        (∀ i, ContinuousOn (Y i) (U ∩ probData)) ∧
        ∀ θ ∈ U ∩ probData, CrossRatioLT θ.1 (2 ^ 158) ∧ (∀ i a b, 0 < Y i θ a b) ∧
          Function.Injective (fun i => Y i θ) ∧
          (∀ i : Fin 22, Tendsto (fun j : ℕ => ((bdrsStep θ.2.1 θ.2.2.1)^[22 * j + i]
            (θ.1, θ.2.2.2)).1) atTop (𝓝 (Y i θ))) ∧
          ¬ ∃ X : Fin m → Fin n → ℝ,
            Tendsto (fun k => ((bdrsStep θ.2.1 θ.2.2.1)^[k] (θ.1, θ.2.2.2)).1) atTop (𝓝 X) := by
  have : NeZero m := ⟨by omega⟩
  have : NeZero n := ⟨by omega⟩
  obtain ⟨M, r', c', v', h, hup, -⟩ := four_by_three_attracting_every_shape hm hn
  obtain ⟨U, hU, ⟨hθU, hθprob⟩, Y, hY, hall⟩ :=
    attracting_persistence_distinct_prob (θ₀ := ((M, r', c', v') : Data (Fin m) (Fin n))) h
  have hne : ((U ∩ {θ | CrossRatioLT θ.1 (2 ^ 158)}) ∩ probData).Nonempty :=
    ⟨(M, r', c', v'), ⟨hθU, hup⟩, hθprob⟩
  refine ⟨U ∩ {θ | CrossRatioLT θ.1 (2 ^ 158)}, hU.inter (isOpen_crossRatioLT _), hne,
    fun i₀ j₀ => probChart_measure_pos (hU.inter (isOpen_crossRatioLT _)) hne i₀ j₀, Y,
    fun i => (hY i).mono fun θ hθ => ⟨hθ.1.1, hθ.2⟩, ?_⟩
  intro θ hθ
  exact ⟨hθ.1.2, hall θ ⟨hθ.1.1, hθ.2⟩⟩

#print axioms four_by_three_attracting_every_shape
#print axioms four_by_three_theorem
#print axioms theorem_A

end
end BDRS.ReducedFourThree
