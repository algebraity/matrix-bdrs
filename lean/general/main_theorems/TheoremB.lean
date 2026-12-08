import AttractingSpectral
import MatrixBridge
import OriginalTwoRowConvergence
import CR43Certificate

/-!
# Theorem B

The paper's Theorem B, as one statement.

> Let `(M, r, c, v⁻¹) ∈ 𝒟_{m,n}`. If `m ≤ 2`, if `n ≤ 2`, or if the largest cross-ratio of `M`
> is at most `43`, then the BDRS iterates `X^k` converge to `diag(a) M diag(b)` for some vectors
> `a` and `b` with positive entries, and this limit has row sums `r` and column sums `c`.

Here `m` and `n` are positive integers (`NeZero`), as in the paper's definition of `𝒟_{m,n}`;
`(M, r, c, v) ∈ 𝒟_{m,n}` means that `M`, `r`, `c` and `v` are positive and `Σ r = Σ c = 1`, where
`v` is the paper's starting vector `v⁻¹`; the BDRS iterates are
`X^k = ((bdrsStep r c)^[k] (M, v)).1`; and `largestCrossRatio M` is the maximum of
`M i j M l h / (M i h M l j)` over all rows `i, l` and columns `j, h`.

The proof is the paper's: `m = 2` is `BDRS.GlobalArc.original_two_row_converges`, `n = 2` is
`BDRS.TwoColumn.two_column_bdrs_converges`, and the remaining cases (largest cross-ratio at most
`43`, or `m = 1`, or `n = 1`, where every cross-ratio is `1`) are
`BDRS.CR43.cross_ratio_43_bdrs_converges`.
-/

namespace BDRS.Main
open BDRS.Cycle BDRS.Attracting Filter
open scoped Topology BigOperators
noncomputable section

/-- The conclusion of Theorem B for the data `(M, r, c, v)`. -/
def ConvergesToScaling {m n : ℕ} (M : Fin m → Fin n → ℝ) (r : Fin m → ℝ) (c v : Fin n → ℝ) :
    Prop :=
  ∃ a : Fin m → ℝ, ∃ b : Fin n → ℝ, (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
    Tendsto (fun k => ((bdrsStep r c)^[k] (M, v)).1) atTop
      (𝓝 (fun i j => a i * M i j * b j)) ∧
    (∀ i, ∑ j, a i * M i j * b j = r i) ∧ (∀ j, ∑ i, a i * M i j * b j = c j)

/-- **Theorem B.** For data in `𝒟_{m,n}`, if `m ≤ 2`, `n ≤ 2`, or the largest cross-ratio of `M`
is at most `43`, the BDRS iterates converge to `diag(a) M diag(b)` with `a, b > 0`, and the limit
has row sums `r` and column sums `c`. -/
theorem theorem_B {m n : ℕ} [NeZero m] [NeZero n] {M : Fin m → Fin n → ℝ} {r : Fin m → ℝ}
    {c v : Fin n → ℝ} (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hrs : ∑ i, r i = 1) (hcs : ∑ j, c j = 1) (hv : ∀ j, 0 < v j)
    (hcase : m ≤ 2 ∨ n ≤ 2 ∨ largestCrossRatio M ≤ 43) :
    ConvergesToScaling M r c v := by
  have hmass : ∑ i, r i = ∑ j, c j := by rw [hrs, hcs]
  -- The cross-ratio case, in the form of the CR43 theorem.
  have hcr : (∀ i l j h, M i j * M l h ≤ 43 * (M i h * M l j)) → ConvergesToScaling M r c v :=
    fun h => BDRS.CR43.cross_ratio_43_bdrs_converges hM hr hc hmass hv h
  -- With one row or one column every cross-ratio is `1`.
  have hone : ∀ i l j h, (i = l ∨ j = h) → M i j * M l h ≤ 43 * (M i h * M l j) := by
    intro i l j h hil
    rcases hil with rfl | rfl
    · nlinarith [mul_pos (hM i j) (hM i h)]
    · nlinarith [mul_pos (hM i j) (hM l j)]
  have hm1 : 1 ≤ m := Nat.one_le_iff_ne_zero.2 (NeZero.ne m)
  have hn1 : 1 ≤ n := Nat.one_le_iff_ne_zero.2 (NeZero.ne n)
  rcases hcase with hm | hn | hlarge
  · interval_cases m
    · exact hcr fun i l j h => hone i l j h (Or.inl (Subsingleton.elim i l))
    · exact BDRS.GlobalArc.original_two_row_converges hM hr hc hmass hv
  · interval_cases n
    · exact hcr fun i l j h => hone i l j h (Or.inr (Subsingleton.elim j h))
    · exact BDRS.TwoColumn.two_column_bdrs_converges hM hr hc hmass hv
  · refine hcr fun i l j h => ?_
    have h1 := (crossRatio_le_largest M i l j h).trans hlarge
    rwa [crossRatio, div_le_iff₀ (mul_pos (hM i h) (hM l j))] at h1

#print axioms theorem_B

end
end BDRS.Main
