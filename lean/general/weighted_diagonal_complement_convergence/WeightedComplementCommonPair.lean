import ComplementFiveLabels
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Data.Finset.Card

namespace BDRS.WeightedDiagonalComplement
noncomputable section
set_option maxHeartbeats 500000
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

omit [Nonempty I] in
private lemma label_outside_three (hcard : 4 ≤ Fintype.card I) (a b c : I) :
    ∃ d : I, d ≠ a ∧ d ≠ b ∧ d ≠ c := by
  classical
  have hsmall : ({a, b, c} : Finset I).card ≤ 3 := Finset.card_le_three
  have hlt : ({a, b, c} : Finset I).card < (Finset.univ : Finset I).card := by
    rw [Finset.card_univ]
    omega
  obtain ⟨d, _, hd⟩ := Finset.exists_mem_notMem_of_card_lt_card hlt
  refine ⟨d, ?_, ?_, ?_⟩ <;> intro he <;> apply hd <;> simp [he]

/-- A pure observation theorem. Only the card-three branch uses the frozen
Fin3 word argument; larger types use two labels outside the two maxima. -/
theorem finite_labels_small_pair (x : ℕ → I → ℝ) (hcard : 3 ≤ Fintype.card I)
    {c : ℝ} (hc : 0 ≤ c)
    (hlow : ∀ n : ℕ, n ≤ 4 → ∀ top : I, (∀ k, x n k ≤ x n top) →
      ∀ i j : I, i ≠ top → j ≠ top → i ≠ j → |x n i - x n j| ≤ c)
    (hneg : ∀ n : ℕ, n ≤ 2 → ∀ i j : I, i ≠ j →
      2 * (x (n+1) i - x (n+1) j) - (x n i - x n j) < 0 →
        x (n+2) i - x (n+2) j < 0)
    (hpos : ∀ n : ℕ, n ≤ 2 → ∀ i j : I, i ≠ j →
      0 < 2 * (x (n+1) i - x (n+1) j) - (x n i - x n j) →
        0 < x (n+2) i - x (n+2) j) :
    ∃ n : ℕ, n ≤ 3 ∧ ∃ i j : I, i ≠ j ∧
      |x n i - x n j| ≤ c ∧ |x (n+1) i - x (n+1) j| ≤ c := by
  classical
  by_cases hthree : Fintype.card I = 3
  · let e : I ≃ Fin 3 := Fintype.equivFinOfCardEq hthree
    let y : ℕ → BDRS.SymmetricComplement.Index → ℝ := fun n k => x n (e.symm k)
    have hlow' : ∀ n : ℕ, n ≤ 4 → ∀ top : BDRS.SymmetricComplement.Index,
        (∀ k, y n k ≤ y n top) → ∀ i j : BDRS.SymmetricComplement.Index,
          i ≠ top → j ≠ top → i ≠ j → |y n i - y n j| ≤ c := by
      intro n hn top htop i j hi hj hij
      have hmax : ∀ k : I, x n k ≤ x n (e.symm top) := by
        intro k
        simpa only [y, e.symm_apply_apply] using htop (e k)
      exact hlow n hn (e.symm top) hmax (e.symm i) (e.symm j)
        (fun h => hi (e.symm.injective h)) (fun h => hj (e.symm.injective h))
        (fun h => hij (e.symm.injective h))
    have hneg' : ∀ n : ℕ, n ≤ 2 → ∀ i j : BDRS.SymmetricComplement.Index, i ≠ j →
        2 * (y (n+1) i - y (n+1) j) - (y n i - y n j) < 0 →
          y (n+2) i - y (n+2) j < 0 := by
      intro n hn i j hij h
      exact hneg n hn (e.symm i) (e.symm j) (fun he => hij (e.symm.injective he)) h
    have hpos' : ∀ n : ℕ, n ≤ 2 → ∀ i j : BDRS.SymmetricComplement.Index, i ≠ j →
        0 < 2 * (y (n+1) i - y (n+1) j) - (y n i - y n j) →
          0 < y (n+2) i - y (n+2) j := by
      intro n hn i j hij h
      exact hpos n hn (e.symm i) (e.symm j) (fun he => hij (e.symm.injective he)) h
    obtain ⟨n, hn, i, j, hij, h0, h1⟩ :=
      BDRS.SymmetricComplement.five_labels_small_pair y hc hlow' hneg' hpos'
    exact ⟨n, hn, e.symm i, e.symm j, (fun h => hij (e.symm.injective h)), h0, h1⟩
  · have hfour : 4 ≤ Fintype.card I := by omega
    obtain ⟨top0, _, hmax0⟩ :=
      Finset.exists_max_image Finset.univ (x 0) Finset.univ_nonempty
    obtain ⟨top1, _, hmax1⟩ :=
      Finset.exists_max_image Finset.univ (x 1) Finset.univ_nonempty
    obtain ⟨i, hi0, hi1, _⟩ := label_outside_three hfour top0 top1 top1
    obtain ⟨j, hj0, hj1, hji⟩ := label_outside_three hfour top0 top1 i
    have hij : i ≠ j := Ne.symm hji
    refine ⟨0, by omega, i, j, hij, ?_, ?_⟩
    · exact hlow 0 (by omega) top0 (fun k => hmax0 k (Finset.mem_univ k)) i j hi0 hj0 hij
    · exact hlow 1 (by omega) top1 (fun k => hmax1 k (Finset.mem_univ k)) i j hi1 hj1 hij

#print axioms finite_labels_small_pair
end
end BDRS.WeightedDiagonalComplement
