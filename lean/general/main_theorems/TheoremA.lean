import ReducedFourThreeTheoremA
import A34Lift

/-!
# Theorem A

The paper's Theorem A, as one statement.

> Let `m ≥ 3` and `n ≥ 3` with `(m, n) ≠ (3, 3)`. There is a nonempty open subset
> `U ⊆ 𝒟_{m,n}` such that, for every element of `U`, the BDRS iterates `X^k` do not converge.
> In particular, the data for which BDRS fails to converge form a set of positive measure in
> `𝒟_{m,n}`.

Here (see `lean/mxn/attracting_lifts/VERIFICATION.md` for the definitions):

* `Data (Fin m) (Fin n)` holds `θ = (M, r, c, v)`, where `v` is the paper's starting vector
  `v⁻¹`, and `probData` is `𝒟_{m,n}`: positive `M`, `r`, `c`, `v` with `Σ r = Σ c = 1`.
* The BDRS iterates are `X^k = ((bdrsStep r c)^[k] (M, v)).1`.
* "Open subset of `𝒟_{m,n}`" is openness in the subspace topology: `U = V ∩ 𝒟_{m,n}` for an open
  set `V` of data.
* Measure on `𝒟_{m,n}` is Lebesgue measure in the coordinates `probChart i₀ j₀`, which forget
  `r i₀` and `c j₀` (each is one minus the sum of the other entries). The statement holds for
  every choice of `i₀` and `j₀`, and both for `U` itself and for the whole set of data in
  `𝒟_{m,n}` on which BDRS fails to converge.

The proof combines `BDRS.ReducedFourThree.theorem_A` (`m ≥ 4`, `n ≥ 3`, from the 4×3 example) and
`BDRS.A34.three_by_four_theorem_A` (`m ≥ 3`, `n ≥ 4`, from the 3×4 example), as in the paper.
-/

namespace BDRS.Main
open BDRS.Cycle BDRS.Attracting Filter Set
open scoped Topology BigOperators
noncomputable section

/-- BDRS fails to converge on the data `θ = (M, r, c, v)`: the iterates
`X^k = ((bdrsStep r c)^[k] (M, v)).1` have no limit. -/
def Fails {m n : ℕ} (θ : Data (Fin m) (Fin n)) : Prop :=
  ¬ ∃ X : Fin m → Fin n → ℝ,
    Tendsto (fun k => ((bdrsStep θ.2.1 θ.2.2.1)^[k] (θ.1, θ.2.2.2)).1) atTop (𝓝 X)

/-- **Theorem A.** For `m, n ≥ 3` with `(m, n) ≠ (3, 3)` there is a nonempty open subset `U` of
`𝒟_{m,n}` on which the BDRS iterates do not converge; `U`, and hence the set of data in
`𝒟_{m,n}` on which BDRS fails to converge, has positive Lebesgue measure. -/
theorem theorem_A {m n : ℕ} (hm : 3 ≤ m) (hn : 3 ≤ n) (hmn : (m, n) ≠ (3, 3)) :
    ∃ U : Set (Data (Fin m) (Fin n)),
      U ⊆ probData ∧ (∃ V : Set (Data (Fin m) (Fin n)), IsOpen V ∧ U = V ∩ probData) ∧
      U.Nonempty ∧ (∀ θ ∈ U, Fails θ) ∧
      ∀ (i₀ : Fin m) (j₀ : Fin n),
        0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' U) ∧
        0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' {θ | θ ∈ probData ∧ Fails θ}) := by
  -- Either `m ≥ 4`, or `m = 3` and `n ≥ 4`.
  have hcases : 4 ≤ m ∨ 4 ≤ n := by
    by_contra h
    push Not at h
    exact hmn (by rw [show m = 3 by omega, show n = 3 by omega])
  -- From an open `V` with nonempty `V ∩ 𝒟`, positive measure, and failure on `V ∩ 𝒟`.
  have key : ∀ V : Set (Data (Fin m) (Fin n)), IsOpen V → (V ∩ probData).Nonempty →
      (∀ (i₀ : Fin m) (j₀ : Fin n),
        0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' (V ∩ probData))) →
      (∀ θ ∈ V ∩ probData, Fails θ) →
      ∃ U : Set (Data (Fin m) (Fin n)),
        U ⊆ probData ∧ (∃ V : Set (Data (Fin m) (Fin n)), IsOpen V ∧ U = V ∩ probData) ∧
        U.Nonempty ∧ (∀ θ ∈ U, Fails θ) ∧
        ∀ (i₀ : Fin m) (j₀ : Fin n),
          0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' U) ∧
          0 < MeasureTheory.volume (probChart i₀ j₀ ⁻¹' {θ | θ ∈ probData ∧ Fails θ}) := by
    intro V hV hne hmeas hfail
    refine ⟨V ∩ probData, inter_subset_right, ⟨V, hV, rfl⟩, hne, hfail, fun i₀ j₀ =>
      ⟨hmeas i₀ j₀, (hmeas i₀ j₀).trans_le (MeasureTheory.measure_mono ?_)⟩⟩
    intro x hx
    exact ⟨hx.2, hfail _ hx⟩
  rcases hcases with h4 | h4
  · obtain ⟨V, hV, hne, hmeas, Y, -, hall⟩ := BDRS.ReducedFourThree.theorem_A h4 hn
    exact key V hV hne hmeas fun θ hθ => (hall θ hθ).2.2.2.2
  · obtain ⟨V, hV, hne, hmeas, Y, -, hall⟩ := BDRS.A34.three_by_four_theorem_A hm h4
    exact key V hV hne hmeas fun θ hθ => (hall θ hθ).2.2.2

#print axioms theorem_A

end
end BDRS.Main
