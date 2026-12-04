import ReducedFourThreeTaylor

namespace BDRS.ReducedFourThree.Taylor
open scoped BigOperators

abbrev Orthant := State → Bool

def sign (o : Orthant) (i : State) : ℤ := if o i then -1 else 1

def signedCoeff (o : Orthant) (t : Term) : ℤ :=
  t.2 * (sign o 0)^t.1.a * (sign o 1)^t.1.b * (sign o 2)^t.1.c * (sign o 3)^t.1.d

def positiveMass (p : Poly) (o : Orthant) : ℤ :=
  (p.map fun t => max 0 (signedCoeff o t)).sum
def negativeMass (p : Poly) (o : Orthant) : ℤ :=
  (p.map fun t => max 0 (-signedCoeff o t)).sum

lemma eval_orthants {p : Poly} (hp : Valid p) {m : ℤ}
    (hm : ∀ o : Orthant, positiveMass p o ≤ m ∧ negativeMass p o ≤ m) (b : Domain) :
    |eval p b.x| ≤ amount m*b.size := by
  let o : Orthant := fun i => decide (b.x i < 0)
  let y : Coordinates := fun i => |b.x i|
  have hxy (i : State) : b.x i = (sign o i : ℝ)*y i := by
    by_cases h : b.x i < 0
    · simp [sign, o, y, h, abs_of_neg]
    · simp [sign, o, y, h, abs_of_nonneg, le_of_not_gt h]
  have heta (t : Term) : evalTerm b.x t = (signedCoeff o t : ℝ)*t.1.eval y := by
    simp only [evalTerm, Powers.eval, signedCoeff, Int.cast_mul, Int.cast_pow]
    rw [hxy 0, hxy 1, hxy 2, hxy 3]
    simp only [mul_pow]
    ring
  have hcap (t : Term) (ht : t ∈ p) : 0 ≤ t.1.eval y ∧ t.1.eval y ≤ b.size := by
    have h0 : 0 ≤ t.1.eval y := by unfold Powers.eval y; positivity
    have h1 := Powers.eval_bound b.nonneg b.le_one (x := y)
      (fun i => by simp [y, b.bound i]) (hp _ ht)
    exact ⟨h0, by simpa only [abs_of_nonneg h0] using h1⟩
  have h (t : Term) (ht : t ∈ p) :
      -(max 0 (-(signedCoeff o t : ℝ)))*b.size ≤ evalTerm b.x t ∧
        evalTerm b.x t ≤ max 0 (signedCoeff o t : ℝ)*b.size := by
    obtain ⟨h0,h1⟩ := hcap t ht
    rw [heta]
    by_cases hs : (0 : ℝ) ≤ signedCoeff o t
    · simp only [max_eq_left (neg_nonpos.mpr hs), neg_zero, zero_mul, max_eq_right hs]
      exact ⟨mul_nonneg hs h0, mul_le_mul_of_nonneg_left h1 hs⟩
    · have hn : (signedCoeff o t : ℝ) ≤ 0 := le_of_not_ge hs
      simp only [max_eq_right (neg_nonneg.mpr hn), neg_neg, max_eq_left hn, zero_mul]
      exact ⟨mul_le_mul_of_nonpos_left h1 hn, mul_nonpos_of_nonpos_of_nonneg hn h0⟩
  have total (l : Poly) (hl : ∀ t ∈ l, t ∈ p) :
      -(negativeMass l o : ℝ)*b.size ≤ rawEval l b.x ∧
        rawEval l b.x ≤ (positiveMass l o : ℝ)*b.size := by
    induction l with
    | nil => simp [negativeMass, positiveMass, rawEval]
    | cons t l ih =>
      obtain ⟨hh₀,hh₁⟩ := h t (hl t (by simp))
      obtain ⟨hi₀,hi₁⟩ := ih (fun t ht => hl t (List.mem_cons_of_mem _ ht))
      simp only [negativeMass, positiveMass, rawEval, List.map_cons, List.sum_cons,
        Int.cast_add, Int.cast_max, Int.cast_zero, Int.cast_neg, add_mul, neg_add] at *
      constructor <;> linarith
  obtain ⟨hl,hr⟩ := total p (fun _ h => h)
  have hbound := hm o
  have ha : (negativeMass p o : ℝ) ≤ m := by exact_mod_cast hbound.2
  have hb : (positiveMass p o : ℝ) ≤ m := by exact_mod_cast hbound.1
  unfold eval amount
  rw [abs_div, abs_of_pos unit_pos, div_mul_eq_mul_div]
  apply (div_le_div_iff_of_pos_right unit_pos).2
  exact abs_le.2 ⟨by simpa only [neg_mul] using
    (mul_le_mul_of_nonneg_right (neg_le_neg ha) b.nonneg).trans hl,
    hr.trans (mul_le_mul_of_nonneg_right hb b.nonneg)⟩

end BDRS.ReducedFourThree.Taylor
