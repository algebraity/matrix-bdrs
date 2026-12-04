import ReducedFourThreeReturnBounds

namespace BDRS.ReducedFourThree
open scoped BigOperators Matrix.Norms.Operator
noncomputable section

def stepTime (n : ℕ) : Times := ⟨n % 22, by omega⟩

/-- A product of consecutive phase derivatives starting at phase `s`. -/
def matrixSegment (m : Times → RealMatrix) (s : ℕ) : ℕ → RealMatrix
  | 0 => 1
  | k+1 => m (stepTime (s+k)) * matrixSegment m s k

lemma matrixSegment_zero_start (m : Times → RealMatrix) (n : ℕ) :
    matrixSegment m 0 n = matrixPrefix m n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [matrixSegment, matrixPrefix, Nat.zero_add, stepTime, ih]

lemma matrixSegment_succ_start (m : Times → RealMatrix) (s k : ℕ) :
    matrixSegment m s (k+1) = matrixSegment m (s+1) k * m (stepTime s) := by
  induction k with
  | zero => simp [matrixSegment]
  | succ k ih =>
    change m (stepTime (s+(k+1))) * matrixSegment m s (k+1) =
      (m (stepTime ((s+1)+k)) * matrixSegment m (s+1) k) * m (stepTime s)
    rw [ih, mul_assoc, show s+(k+1) = (s+1)+k by omega]

structure SegmentData (s : Fin 23) (a : Fin 23 → State → State → ℤ) : Prop where
  base : ∀ i j, a 0 i j = if i=j then 1 else 0
  recurrence : ∀ (k : Fin 22), s.val+k.val < 22 → ∀ i j,
    a k.succ i j = ∑ h, stepNum (stepTime (s.val+k.val)) i h * a k.castSucc h j
  cap : ∀ (k : Fin 23), s.val+k.val ≤ 22 → ∀ i,
    (∑ j, |a k i j|) ≤ 85 * scale^k.val
  chartCap : ∀ i : State,
    (∑ j, |(Matrix.of invChartNum *
      Matrix.of (a ⟨22-s.val, by omega⟩) : IntMatrix) i j|) ≤
      90 * (invChartDen * scale^(22-s.val))

theorem segment_eq {s : Fin 23} {a : Fin 23 → State → State → ℤ}
    (data : SegmentData s a) (k : Fin 23) (hk : s.val+k.val ≤ 22) :
    matrixSegment approxStep s.val k.val = scaled (scale^k.val) (Matrix.of (a k)) := by
  induction k using Fin.induction with
  | zero =>
    ext i j
    simp [matrixSegment, scaled, Matrix.one_apply, data.base]
  | succ k ih =>
    have hk' : s.val+k.val < 22 := by
      change s.val+(k.val+1) ≤ 22 at hk
      omega
    have hp : s.val+k.castSucc.val ≤ 22 := by
      change s.val+k.val ≤ 22
      exact hk'.le
    have hi := ih hp
    change matrixSegment approxStep s.val k.val =
      scaled (scale^k.val) (Matrix.of (a k.castSucc)) at hi
    change approxStep (stepTime (s.val+k.val)) * matrixSegment approxStep s.val k.val =
      scaled (scale^(k.val+1)) (Matrix.of (a k.succ))
    rw [hi, approxStep, ← scaled_mul, pow_succ']
    congr 1
    exact (Matrix.ext (data.recurrence k hk')).symm

theorem segment_bounds {s : Fin 23} {a : Fin 23 → State → State → ℤ}
    (data : SegmentData s a) :
    (∀ k : ℕ, s.val+k ≤ 22 → ‖matrixSegment approxStep s.val k‖ ≤ 85) ∧
      ‖invChart * matrixSegment approxStep s.val (22-s.val)‖ ≤ 90 := by
  constructor
  · intro k hk
    let kk : Fin 23 := ⟨k, by omega⟩
    have hh := segment_eq data kk hk
    change matrixSegment approxStep s.val k = _ at hh
    rw [hh]
    exact (scaled_norm_le (a := Matrix.of (a kk)) (pow_pos scale_pos kk.val)
      (by norm_num : (0 : ℤ) < 1) (by norm_num : (0 : ℤ) ≤ 85)
      (by simpa using data.cap kk hk)).trans_eq (by norm_num)
  · let k : Fin 23 := ⟨22-s.val, by omega⟩
    have hh := segment_eq data k (by dsimp [k]; omega)
    change matrixSegment approxStep s.val (22-s.val) = _ at hh
    rw [hh, invChart, ← scaled_mul]
    have hp := mul_pos invChartDen_pos (pow_pos scale_pos k.val)
    exact (scaled_norm_le hp (by norm_num : (0 : ℤ) < 1) (by norm_num : (0 : ℤ) ≤ 90)
      (by simpa [k] using data.chartCap)).trans_eq (by norm_num)

end
end BDRS.ReducedFourThree
