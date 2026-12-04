import ReducedFourThreeSegments0
import ReducedFourThreeSegments1
import ReducedFourThreeSegments2
import ReducedFourThreeSegments3
import ReducedFourThreeSegments4
import ReducedFourThreeSegments5

namespace BDRS.ReducedFourThree
open scoped BigOperators Matrix.Norms.Operator
noncomputable section

private theorem all_segment_bounds (s : Fin 23) :
    (∀ k : ℕ, s.val+k ≤ 22 → ‖matrixSegment approxStep s.val k‖ ≤ 85) ∧
      ‖invChart * matrixSegment approxStep s.val (22-s.val)‖ ≤ 90 := by
  fin_cases s
  · exact segment_bounds_0
  · exact segment_bounds_1
  · exact segment_bounds_2
  · exact segment_bounds_3
  · exact segment_bounds_4
  · exact segment_bounds_5
  · exact segment_bounds_6
  · exact segment_bounds_7
  · exact segment_bounds_8
  · exact segment_bounds_9
  · exact segment_bounds_10
  · exact segment_bounds_11
  · exact segment_bounds_12
  · exact segment_bounds_13
  · exact segment_bounds_14
  · exact segment_bounds_15
  · exact segment_bounds_16
  · exact segment_bounds_17
  · exact segment_bounds_18
  · exact segment_bounds_19
  · exact segment_bounds_20
  · exact segment_bounds_21
  · exact segment_bounds_22

private theorem segment_norm (s k : ℕ) (h : s+k ≤ 22) :
    ‖matrixSegment approxStep s k‖ ≤ 85 :=
  (all_segment_bounds ⟨s, by omega⟩).1 k h

private theorem chart_tail_norm (s : ℕ) (hs : s ≤ 22) :
    ‖invChart * matrixSegment approxStep s (22-s)‖ ≤ 90 :=
  (all_segment_bounds ⟨s, by omega⟩).2

private theorem prefix_approx (t : Fin 23) :
    matrixPrefix approxStep t.val = approxPrefix t := by
  induction t using Fin.induction with
  | zero => exact approxPrefix_zero.symm
  | succ k ih =>
    rw [approxPrefix_succ]
    change approxStep ⟨k.val%22, by omega⟩ * matrixPrefix approxStep k.val = _
    have hi : matrixPrefix approxStep k.val = approxPrefix k.castSucc := ih
    rw [show (⟨k.val%22, by omega⟩ : Times) = k from Fin.ext (Nat.mod_eq_of_lt k.isLt), hi]

set_option maxHeartbeats 0 in
private theorem prefix_chart_int : ∀ (t : Fin 23) (i : State),
    (∑ j, |(Matrix.of (prefixNum t) * Matrix.of chartNum : IntMatrix) i j|) ≤
      4*(scale^t.val*chartDen) := by
  decide +kernel

private theorem prefix_chart_norm (n : ℕ) (hn : n ≤ 22) :
    ‖matrixPrefix approxStep n * chart‖ ≤ 4 := by
  let t : Fin 23 := ⟨n, by omega⟩
  have he : matrixPrefix approxStep n = approxPrefix t := prefix_approx t
  rw [he, approxPrefix, chart, ← scaled_mul]
  exact (scaled_norm_le (mul_pos (pow_pos scale_pos _) chartDen_pos)
    (by norm_num : (0 : ℤ) < 1) (by norm_num : (0 : ℤ) ≤ 4)
    (by simpa using prefix_chart_int t)).trans_eq (by norm_num)

private def mixedProduct (m : Times → RealMatrix) (L : RealMatrix) (n k : ℕ) : RealMatrix :=
  (L * matrixSegment approxStep k (n-k)) * (matrixPrefix m k * chart)

private theorem mixed_difference {m : Times → RealMatrix} {L : RealMatrix} {n k : ℕ}
    (hk : k < n) :
    mixedProduct m L n (k+1)-mixedProduct m L n k =
      (L * matrixSegment approxStep (k+1) (n-(k+1))) *
        ((m (stepTime k)-approxStep (stepTime k)) * (matrixPrefix m k * chart)) := by
  have hn : n-k = (n-(k+1))+1 := by omega
  unfold mixedProduct
  conv_lhs => rhs; rw [hn, matrixSegment_succ_start]
  change (L * matrixSegment approxStep (k+1) (n-(k+1))) *
      ((m (stepTime k) * matrixPrefix m k) * chart) -
      (L * (matrixSegment approxStep (k+1) (n-(k+1)) * approxStep (stepTime k))) *
      (matrixPrefix m k * chart) = _
  noncomm_ring

private theorem telescope_bound (m : Times → RealMatrix) (L : RealMatrix) (n : ℕ)
    {S : ℝ} (hS : 0 ≤ S)
    (htail : ∀ k ≤ n, ‖L*matrixSegment approxStep k (n-k)‖ ≤ S)
    (k : ℕ) (hk : k ≤ n)
    (hm : ∀ j < k, ‖m (stepTime j)-approxStep (stepTime j)‖ ≤ 133/10^7)
    (hp : ∀ j < k, ‖matrixPrefix m j * chart‖ ≤ 411/100) :
    ‖mixedProduct m L n k-mixedProduct m L n 0‖ ≤ (k : ℝ)*(S*(133/10^7)*(411/100)) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have hsmall := ih (by omega) (fun j hj => hm j (by omega)) (fun j hj => hp j (by omega))
    have hdiff : ‖mixedProduct m L n (k+1)-mixedProduct m L n k‖ ≤ S*(133/10^7)*(411/100) := by
      rw [mixed_difference (by omega : k < n)]
      calc
        _ ≤ ‖L*matrixSegment approxStep (k+1) (n-(k+1))‖ *
            (‖m (stepTime k)-approxStep (stepTime k)‖ * ‖matrixPrefix m k * chart‖) :=
          (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_left (norm_mul_le _ _) (norm_nonneg _))
        _ ≤ _ := by
          have ha := htail (k+1) hk
          have hb := hm k (by omega)
          have hc := hp k (by omega)
          calc
            _ ≤ S*((133/10^7)*(411/100)) := mul_le_mul ha
              (mul_le_mul hb hc (norm_nonneg _) (by norm_num))
              (by positivity) hS
            _ = S*(133/10^7)*(411/100) := by ring
    have htri : ‖mixedProduct m L n (k+1)-mixedProduct m L n 0‖ ≤
        ‖mixedProduct m L n (k+1)-mixedProduct m L n k‖ +
          ‖mixedProduct m L n k-mixedProduct m L n 0‖ := by
      simpa only [dist_eq_norm] using dist_triangle
        (mixedProduct m L n (k+1)) (mixedProduct m L n k) (mixedProduct m L n 0)
    exact htri.trans
      ((add_le_add hdiff hsmall).trans_eq (by push_cast; ring))

private lemma mixed_product_end (m : Times → RealMatrix) (L : RealMatrix) (n : ℕ) :
    mixedProduct m L n n = L * (matrixPrefix m n * chart) := by
  simp [mixedProduct, matrixSegment]

private lemma mixed_product_zero (m : Times → RealMatrix) (L : RealMatrix) (n : ℕ) :
    mixedProduct m L n 0 = L * (matrixPrefix approxStep n * chart) := by
  simp [mixedProduct, matrixSegment_zero_start, matrixPrefix, mul_assoc]

/-- A bounded perturbation of the phase derivatives has controlled chart-to-phase prefixes. -/
theorem wide_prefix_chart_norm (m : Times → RealMatrix) (n : ℕ) (hn : n ≤ 22)
    (hm : ∀ j < n, ‖m (stepTime j)-approxStep (stepTime j)‖ ≤ 133/10^7) :
    ‖matrixPrefix m n * chart‖ ≤ 411/100 := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    have htail (k : ℕ) (hk : k ≤ n) :
        ‖(1 : RealMatrix)*matrixSegment approxStep k (n-k)‖ ≤ (85 : ℝ) := by
      rw [one_mul]
      exact segment_norm k (n-k) (by omega)
    have h := telescope_bound m 1 n (by norm_num : (0 : ℝ) ≤ 85) htail n le_rfl hm
      (fun k hk => ih k hk (by omega) (fun j hj => hm j (by omega)))
    rw [mixed_product_end, mixed_product_zero, one_mul, one_mul] at h
    have hc := prefix_chart_norm n hn
    have hnr : (n : ℝ) ≤ 22 := by exact_mod_cast hn
    calc
      ‖matrixPrefix m n * chart‖ =
        ‖matrixPrefix m n * chart - matrixPrefix approxStep n * chart +
          matrixPrefix approxStep n * chart‖ := by rw [sub_add_cancel]
      _ ≤ _ := (norm_add_le _ _).trans ((add_le_add h hc).trans (by nlinarith))

/-- The twenty-two-step derivative contracts on the wider phase tube. -/
theorem wide_return_chart_bound {m : Times → RealMatrix}
    (hm : ∀ t, ‖m t-approxStep t‖ ≤ 133/10^7) :
    ‖invChart * matrixPrefix m 22 * chart‖ ≤ 999/1000 := by
  have h := telescope_bound m invChart 22 (by norm_num : (0 : ℝ) ≤ 90)
    chart_tail_norm 22 le_rfl (fun j _ => hm (stepTime j))
    (fun j hj => wide_prefix_chart_norm m j (by omega) (fun k _ => hm (stepTime k)))
  rw [mixed_product_end, mixed_product_zero, ← mul_assoc, ← mul_assoc] at h
  have ha : matrixPrefix approxStep 22 = approxPrefix 22 := prefix_approx 22
  rw [ha, approx_conjugate_actual] at h
  calc
    ‖invChart * matrixPrefix m 22 * chart‖ =
      ‖invChart * matrixPrefix m 22 * chart - approxConjugate + approxConjugate‖ := by
        rw [sub_add_cancel]
    _ ≤ _ := (norm_add_le _ _).trans ((add_le_add h conjugate_norm).trans (by norm_num))

#print axioms wide_prefix_chart_norm
#print axioms wide_return_chart_bound
end
end BDRS.ReducedFourThree
