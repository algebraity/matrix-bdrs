import QueryOverlaps

namespace BDRS.FiniteQuery
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

/-- The two inequalities emitted for each unordered row/column pair imply
all ordered cross inequalities, including equal indices. -/
theorem triangular_cross_bounds {I J : Type*} [LinearOrder I] [LinearOrder J]
    {K : I → J → ℝ} {B : I → I → ℝ}
    (hK : ∀ i j, 0 < K i j) (hB : ∀ i k, 1 ≤ B i k)
    (hsymm : ∀ i k, B i k = B k i)
    (htri : ∀ i k, i < k → ∀ j h, j < h →
      K i j*K k h ≤ B i k*K i h*K k j ∧
      K i h*K k j ≤ B i k*K i j*K k h) :
    ∀ i k j h, K i j*K k h ≤ B i k*K i h*K k j := by
  have hord : ∀ i k, i < k → ∀ j h, K i j*K k h ≤ B i k*K i h*K k j := by
    intro i k hik j h
    rcases lt_trichotomy j h with hjh | hjh | hhj
    · exact (htri i k hik j h hjh).1
    · subst h
      simpa only [mul_assoc,one_mul] using mul_le_mul_of_nonneg_right (hB i k)
        (mul_nonneg (hK i j).le (hK k j).le)
    · exact (htri i k hik h j hhj).2
  intro i k j h
  rcases lt_trichotomy i k with hik | hik | hki
  · exact hord i k hik j h
  · subst k
    simpa only [mul_assoc,one_mul,mul_comm (K i h) (K i j)] using
      mul_le_mul_of_nonneg_right (hB i i) (mul_nonneg (hK i j).le (hK i h).le)
  · simpa only [hsymm k i,mul_comm,mul_left_comm,mul_assoc] using hord k i hki h j

def pairBounds (b : Fin 3 → ℝ) : Fin 3 → Fin 3 → ℝ :=
  ![![1,b 0,b 1],![b 0,1,b 2],![b 1,b 2,1]]

lemma pairBounds_symm (b : Fin 3 → ℝ) : ∀ i k, pairBounds b i k = pairBounds b k i := by
  intro i k
  fin_cases i <;> fin_cases k <;> rfl

lemma pairBounds_ge_one {b : Fin 3 → ℝ} (hb : ∀ k, 1 ≤ b k) :
    ∀ i k, 1 ≤ pairBounds b i k := by
  intro i k
  fin_cases i <;> fin_cases k <;> norm_num [pairBounds] <;> exact hb _

lemma pairBounds_pos {b : Fin 3 → ℝ} (hb : ∀ k, 1 ≤ b k) :
    ∀ i k, 0 < pairBounds b i k := by
  intro i k
  linarith [pairBounds_ge_one hb i k]

lemma pairBounds_global {b : Fin 3 → ℝ} {g : ℝ} (hg : 1 ≤ g)
    (hb : ∀ k, b k ≤ g^2) : ∀ i k, pairBounds b i k ≤ g^2 := by
  have hg2 : 1 ≤ g^2 := by nlinarith
  intro i k
  fin_cases i <;> fin_cases k <;> dsimp [pairBounds] <;> first | exact hg2 | exact hb _

#print axioms triangular_cross_bounds
#print axioms pairBounds_global
end
end BDRS.FiniteQuery
