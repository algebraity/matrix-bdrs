import ReducedFourThreeSegments0
import ReducedFourThreeSegments1
import ReducedFourThreeSegments2
import ReducedFourThreeSegments3
import ReducedFourThreeSegments4
import ReducedFourThreeSegments5
import ReducedFourThreeTaylorStep

namespace BDRS.ReducedFourThree
open Taylor
open scoped BigOperators Matrix.Norms.Operator
noncomputable section

def segmentNumerator : Fin 23 → Fin 23 → State → State → ℤ :=
  ![segmentNum0, segmentNum1, segmentNum2, segmentNum3, segmentNum4, segmentNum5, segmentNum6, segmentNum7, segmentNum8, segmentNum9, segmentNum10, segmentNum11, segmentNum12, segmentNum13, segmentNum14, segmentNum15, segmentNum16, segmentNum17, segmentNum18, segmentNum19, segmentNum20, segmentNum21, segmentNum22]

theorem segmentNumerator_correct (i : Fin 23) : SegmentData i (segmentNumerator i) := by
  fin_cases i
  · exact segment_data_0
  · exact segment_data_1
  · exact segment_data_2
  · exact segment_data_3
  · exact segment_data_4
  · exact segment_data_5
  · exact segment_data_6
  · exact segment_data_7
  · exact segment_data_8
  · exact segment_data_9
  · exact segment_data_10
  · exact segment_data_11
  · exact segment_data_12
  · exact segment_data_13
  · exact segment_data_14
  · exact segment_data_15
  · exact segment_data_16
  · exact segment_data_17
  · exact segment_data_18
  · exact segment_data_19
  · exact segment_data_20
  · exact segment_data_21
  · exact segment_data_22

/-- An upper integer bound for a matrix row acting on coordinatewise symmetric
intervals, all in units of the Taylor error scale. -/
def coordinateCost (a : IntMatrix) (d : ℤ) (e : State → ℤ) (i : State) : ℤ :=
  up (∑ j, |a i j| * e j) d

lemma coordinateCost_bound {a : IntMatrix} {d : ℤ} {e : State → ℤ} {z : Coordinates}
    {θ : ℝ} (hθ : 0 ≤ θ) (hd : 0 < d) (hz : ∀ j, |z j| ≤ amount (e j)*θ) (i : State) :
    |asLinear (scaled d a) z i| ≤ amount (coordinateCost a d e i)*θ := by
  have hd' : (0 : ℝ) < d := by exact_mod_cast hd
  rw [asLinear_apply]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ((Finset.sum_le_sum (g := fun j => |scaled d a i j| *(amount (e j)*θ))
    fun j _ => ?_).trans ?_)
  · rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (hz j) (abs_nonneg ((scaled d a) i j))
  · simp only [scaled, Matrix.of_apply, abs_div, abs_of_pos hd', ← Int.cast_abs, amount]
    have h := up_scale 1 (∑ j, |a i j| * e j) d hd
    rw [mul_one] at h
    have hh := mul_le_mul_of_nonneg_right h hθ
    simp only [amount, Int.cast_one, Int.cast_sum, Int.cast_mul] at hh
    refine Eq.trans_le ?_ hh
    rw [Finset.sum_div]
    simp only [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    ring

def phaseIndex (n k : ℕ) : Fin (n+1) := ⟨k%(n+1),Nat.mod_lt _ (Nat.succ_pos _)⟩

private def segmentIndex (n : ℕ) : Fin 23 := ⟨n%23,by omega⟩

private lemma segment_append (s k l : ℕ) :
    matrixSegment approxStep s (k+l) =
      matrixSegment approxStep (s+k) l * matrixSegment approxStep s k := by
  induction l with
  | zero => simp [matrixSegment]
  | succ l ih =>
    rw [← Nat.add_assoc, matrixSegment, matrixSegment, ih]
    simp [mul_assoc, Nat.add_assoc]

private lemma segment_same_phase (s s' k : ℕ) (h : s%22=s'%22) :
    matrixSegment approxStep s k = matrixSegment approxStep s' k := by
  induction k with
  | zero => rfl
  | succ j ih =>
    rw [matrixSegment, matrixSegment, ih]
    congr 1
    apply congrArg approxStep
    apply Fin.ext
    change (s+j)%22 = (s'+j)%22
    rw [Nat.add_mod s, Nat.add_mod s', h]

private lemma segment_full_periods (l : ℕ) :
    matrixSegment approxStep 0 (22*l) = (matrixSegment approxStep 0 22)^l := by
  induction l with
  | zero => rfl
  | succ j ih =>
    rw [Nat.mul_succ, segment_append, Nat.zero_add,
      segment_same_phase (22*j) 0 22 (by omega), ih, pow_succ']

private lemma scaled_pow (A : IntMatrix) (d : ℤ) (n : ℕ) :
    scaled (d^n) (A^n) = (scaled d A)^n := by
  induction n with
  | zero => ext i j; simp [scaled, Matrix.one_apply]
  | succ j ih => simp only [pow_succ', scaled_mul, ih]

def baseSegmentNum (s k : ℕ) : IntMatrix :=
  Matrix.of (segmentNumerator (segmentIndex s) (segmentIndex k))

private lemma baseSegment_eq (s k : ℕ) (h : s+k ≤ 22) :
    matrixSegment approxStep s k = scaled (scale^k) (baseSegmentNum s k) := by
  have he := segment_eq (segmentNumerator_correct (segmentIndex s)) (segmentIndex k) (by
    simp only [segmentIndex, Nat.mod_eq_of_lt (by omega : s < 23),
      Nat.mod_eq_of_lt (by omega : k < 23)]
    omega)
  simpa only [baseSegmentNum, segmentIndex, Nat.mod_eq_of_lt (by omega : s < 23),
    Nat.mod_eq_of_lt (by omega : k < 23)] using he

/-- A product beginning at any phase splits into a suffix, whole periods, and a prefix. -/
def longSegmentNum (s k : ℕ) : IntMatrix :=
  let p := s%22
  let l := min k (22-p)
  let b := k-l
  baseSegmentNum 0 (b%22) * (baseSegmentNum 0 22)^(b/22) * baseSegmentNum p l

lemma longSegment_eq (s k : ℕ) :
    matrixSegment approxStep s k = scaled (scale^k) (longSegmentNum s k) := by
  let p := s%22
  let l := min k (22-p)
  let b := k-l
  have hp : p < 22 := Nat.mod_lt _ (by norm_num)
  have hl : p+l ≤ 22 := by dsimp [l]; omega
  have hkb : k=l+b := by dsimp [l,b]; omega
  have hb : b=22*(b/22)+b%22 := by omega
  have hs : matrixSegment approxStep (s+l) b = matrixSegment approxStep 0 b := by
    by_cases h : k ≤ 22-p
    · have he : b=0 := by simp [b,l,Nat.min_eq_left h]
      simp [he,matrixSegment]
    · have he : l=22-p := Nat.min_eq_right (by omega)
      apply segment_same_phase
      rw [Nat.add_mod s l]
      change (p + l%22)%22 = 0%22
      rw [he]
      omega
  have hbase : matrixSegment approxStep s l = scaled (scale^l) (baseSegmentNum p l) := by
    rw [segment_same_phase s p l (by simp [p]), baseSegment_eq p l hl]
  have htail : matrixSegment approxStep 0 b =
      scaled (scale^(b%22 + 22*(b/22)))
        (baseSegmentNum 0 (b%22) * (baseSegmentNum 0 22)^(b/22)) := by
    calc
      _ = matrixSegment approxStep 0 (b%22) * matrixSegment approxStep 0 (22*(b/22)) := by
        conv_lhs => rw [hb]
        rw [segment_append, Nat.zero_add,
          segment_same_phase (22*(b/22)) 0 (b%22) (by omega)]
      _ = _ := by
        rw [baseSegment_eq 0 _ (by omega), segment_full_periods, baseSegment_eq 0 22 (by omega),
          pow_add, pow_mul, scaled_mul, scaled_pow]
  calc
    _ = matrixSegment approxStep (s+l) b * matrixSegment approxStep s l := by
      conv_lhs => rw [hkb]
      exact segment_append _ _ _
    _ = _ := by
      rw [hs, htail, hbase, ← scaled_mul, ← pow_add]
      change scaled (scale^(b%22 + 22*(b/22)+l)) (longSegmentNum s k) = _
      rw [show b%22 + 22*(b/22)+l = k by omega]

def segmentCost (s n : ℕ) (e : State → ℤ) (i : State) : ℤ :=
  coordinateCost (longSegmentNum s (n-s)) (scale^(n-s)) e i

def chartSegmentCost (s n : ℕ) (e : State → ℤ) (i : State) : ℤ :=
  coordinateCost (Matrix.of invChartNum * longSegmentNum s (n-s))
    (invChartDen*scale^(n-s)) e i

lemma segmentCost_bound (s n : ℕ) {e : State → ℤ}
    {z : Coordinates} {θ : ℝ} (hθ : 0 ≤ θ) (hz : ∀ j, |z j| ≤ amount (e j)*θ) (i : State) :
    |asLinear (matrixSegment approxStep s (n-s)) z i| ≤ amount (segmentCost s n e i)*θ := by
  rw [longSegment_eq]
  exact coordinateCost_bound hθ (pow_pos scale_pos _) hz i

lemma chartSegmentCost_bound (s n : ℕ) {e : State → ℤ}
    {z : Coordinates} {θ : ℝ} (hθ : 0 ≤ θ) (hz : ∀ j, |z j| ≤ amount (e j)*θ) (i : State) :
    |asLinear (invChart*matrixSegment approxStep s (n-s)) z i| ≤
      amount (chartSegmentCost s n e i)*θ := by
  rw [longSegment_eq, invChart, ← scaled_mul]
  exact coordinateCost_bound hθ (mul_pos invChartDen_pos (pow_pos scale_pos _)) hz i

/-- Defects of the Taylor approximations obey a linear inhomogeneous recurrence
with the rational phase matrices. -/
def localDefect (f : ℕ → Coordinates) : ℕ → Coordinates
  | 0 => f 0
  | n+1 => f (n+1)-asLinear (approxStep (stepTime n)) (f n)

lemma defect_transport (f : ℕ → Coordinates) (n : ℕ) :
    f n = ∑ s ∈ Finset.range (n+1),
      asLinear (matrixSegment approxStep s (n-s)) (localDefect f s) := by
  induction n with
  | zero => simp [localDefect, matrixSegment, linear_one]
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have hs (s : ℕ) (hs : s ∈ Finset.range (n+1)) :
        asLinear (matrixSegment approxStep s (n+1-s)) (localDefect f s) =
          asLinear (approxStep (stepTime n))
            (asLinear (matrixSegment approxStep s (n-s)) (localDefect f s)) := by
      have h := Finset.mem_range.1 hs
      rw [show n+1-s = (n-s)+1 by omega, matrixSegment,
        show s+(n-s) = n by omega, asLinear_mul, ContinuousLinearMap.comp_apply]
    rw [Finset.sum_congr rfl hs, ← map_sum, ← ih, Nat.sub_self, matrixSegment, linear_one]
    simp [localDefect]

def errorCost (d : ℕ → State → ℤ) (n : ℕ) (i : State) : ℤ :=
  ∑ s ∈ Finset.range (n+1), segmentCost s n (d s) i

def chartErrorCost (d : ℕ → State → ℤ) (n : ℕ) (i : State) : ℤ :=
  ∑ s ∈ Finset.range (n+1), chartSegmentCost s n (d s) i

lemma phase_error_transport (f : ℕ → Coordinates) (d : ℕ → State → ℤ) (n : ℕ)
    {θ : ℝ} (hθ : 0 ≤ θ)
    (h : ∀ s ≤ n, ∀ j, |localDefect f s j| ≤ amount (d s j)*θ) (i : State) :
    |f n i| ≤ amount (errorCost d n i)*θ := by
  have he := congrFun (defect_transport f n) i
  rw [Finset.sum_apply] at he
  rw [he]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  unfold errorCost amount
  rw [Int.cast_sum, Finset.sum_div, Finset.sum_mul]
  exact Finset.sum_le_sum fun s hs =>
    segmentCost_bound s n hθ
      (h s (by simpa only [Finset.mem_range, Nat.lt_succ_iff] using hs)) i

lemma chart_error_transport (f : ℕ → Coordinates) (d : ℕ → State → ℤ) (n : ℕ)
    {θ : ℝ} (hθ : 0 ≤ θ)
    (h : ∀ s ≤ n, ∀ j, |localDefect f s j| ≤ amount (d s j)*θ) (i : State) :
    |asLinear invChart (f n) i| ≤ amount (chartErrorCost d n i)*θ := by
  rw [defect_transport f n, map_sum, Finset.sum_apply]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  unfold chartErrorCost amount
  rw [Int.cast_sum, Finset.sum_div, Finset.sum_mul]
  refine Finset.sum_le_sum fun s hs => ?_
  rw [← ContinuousLinearMap.comp_apply, ← asLinear_mul]
  exact chartSegmentCost_bound s n hθ
    (h s (by simpa only [Finset.mem_range, Nat.lt_succ_iff] using hs)) i

end
end BDRS.ReducedFourThree
