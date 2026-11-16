import CompactElevenFiveCounterexample
import Mathlib.LinearAlgebra.Matrix.Rank

namespace BDRS.CompactElevenFive
open scoped BigOperators Matrix
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def leadingRow (i : Cols) : Rows := ⟨i.val, by omega⟩
def intMinor : Matrix Cols Cols ℤ := Matrix.of (fun i j => (kernelNum (leadingRow i) j : ℤ))
def realMinor : Matrix Cols Cols ℝ := Matrix.of (fun i j => K (leadingRow i) j)

theorem intMinor_det_ne_zero : Matrix.det intMinor ≠ 0 := by decide +kernel
theorem kernel_cross_numerators : ∀ i k : Rows, i ≠ k →
    kernelNum i 0*kernelNum k 1 ≠ kernelNum i 1*kernelNum k 0 := by decide +kernel

lemma realMinor_det_ne_zero : Matrix.det realMinor ≠ 0 := by
  let N : Matrix Cols Cols ℝ := Matrix.of (fun i j => (kernelNum (leadingRow i) j : ℝ))
  have hN : Matrix.det N ≠ 0 := by
    have hm : N = (intMinor.map (Int.castRingHom ℝ)) := by ext i j; rfl
    rw [hm]
    change Matrix.det (intMinor.map (fun x => (x : ℝ))) ≠ 0
    rw [← Int.cast_det]
    exact_mod_cast intMinor_det_ne_zero
  have he : Matrix.diagonal (fun i : Cols => (kernelDen (leadingRow i) : ℝ))*realMinor = N := by
    ext i j
    rw [Matrix.diagonal_mul]
    change (kernelDen (leadingRow i) : ℝ)*((kernelNum (leadingRow i) j : ℝ)/(kernelDen (leadingRow i) : ℝ)) =
      (kernelNum (leadingRow i) j : ℝ)
    field_simp [ne_of_gt (show (0:ℝ) < kernelDen (leadingRow i) by exact_mod_cast kernelDen_pos (leadingRow i))]
  intro hn
  apply hN
  rw [← he, Matrix.det_mul, hn, mul_zero]

theorem kernel_rank_five : Matrix.rank (Matrix.of K) = 5 := by
  have hm : Matrix.rank realMinor = 5 := by
    simpa only [Fintype.card_fin] using Matrix.rank_of_det_ne_zero realMinor_det_ne_zero
  have hle := Matrix.rank_submatrix_le (Matrix.of K) leadingRow id
  change Matrix.rank realMinor ≤ Matrix.rank (Matrix.of K) at hle
  rw [hm] at hle
  exact le_antisymm (by simpa only [Fintype.card_fin] using Matrix.rank_le_card_width (Matrix.of K)) hle

lemma kernel_cross_nonzero {i k : Rows} (hne : i ≠ k) :
    K i 0*K k 1 ≠ K i 1*K k 0 := by
  intro hh
  have hn : (kernelNum i 0 : ℝ)*(kernelNum k 1 : ℝ) ≠
      (kernelNum i 1 : ℝ)*(kernelNum k 0 : ℝ) := by exact_mod_cast kernel_cross_numerators i k hne
  apply hn
  unfold K at hh
  field_simp [ne_of_gt (show (0:ℝ) < kernelDen i by exact_mod_cast kernelDen_pos i),
    ne_of_gt (show (0:ℝ) < kernelDen k by exact_mod_cast kernelDen_pos k)] at hh
  exact hh

theorem column_scaled_rows_nonproportional {q : Cols → ℝ} (hq : ∀ j, 0 < q j)
    {i k : Rows} (hne : i ≠ k) :
    ¬ ∃ a : ℝ, ∀ j, K i j*q j = a*(K k j*q j) := by
  rintro ⟨a, ha⟩
  have hh : (K i 0*q 0)*(K k 1*q 1) = (K i 1*q 1)*(K k 0*q 0) := by
    rw [ha 0, ha 1]
    ring
  have hb : (q 0*q 1)*(K i 0*K k 1) = (q 0*q 1)*(K i 1*K k 0) := by nlinarith [hh]
  exact kernel_cross_nonzero hne (mul_left_cancel₀ (ne_of_gt (mul_pos (hq 0) (hq 1))) hb)

theorem column_scaled_rank_five {q : Cols → ℝ} (hq : ∀ j, 0 < q j) :
    Matrix.rank (Matrix.of (fun i j => K i j*q j)) = 5 := by
  let M : Matrix Rows Cols ℝ := Matrix.of (fun i j => K i j*q j)
  have he : M*Matrix.diagonal (fun j => 1/q j) = Matrix.of K := by
    ext i j
    rw [Matrix.mul_diagonal]
    change (K i j*q j)*(1/q j) = K i j
    field_simp [ne_of_gt (hq j)]
  have hrank : 5 ≤ Matrix.rank M := by
    calc
      5 = Matrix.rank (Matrix.of K) := kernel_rank_five.symm
      _ = Matrix.rank (M*Matrix.diagonal (fun j => 1/q j)) := congrArg Matrix.rank he.symm
      _ ≤ Matrix.rank M := Matrix.rank_mul_le_left _ _
  exact le_antisymm (by simpa only [Fintype.card_fin] using Matrix.rank_le_card_width M) hrank

#print axioms kernel_rank_five
#print axioms column_scaled_rank_five
#print axioms column_scaled_rows_nonproportional
end
end BDRS.CompactElevenFive
