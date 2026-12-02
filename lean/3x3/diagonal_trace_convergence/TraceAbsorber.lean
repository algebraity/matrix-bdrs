import TraceProjectiveMap
import TraceEntropyFloor
import Mathlib.Topology.MetricSpace.ProperSpace

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior Set
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 400000

lemma actual_column_den_compare {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hq : ∀ j,0<q j) (j l : Index) : alpha K*colDen K ones q l≤colDen K ones q j := by
  have hb := criterion_entry_bounds hK hdiag hcrit
  change alpha K*(∑ i,K i l*(1/rowDen K q i))≤∑ i,K i j*(1/rowDen K q i)
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have hh : alpha K*K i l≤K i j := by
    have hu := mul_le_mul_of_nonneg_left (hb i l).2 (alpha_pos hK).le
    nlinarith [(hb i j).1]
  have hm := mul_le_mul_of_nonneg_right hh (one_div_pos.2 (rowDen_pos hK hq i)).le
  nlinarith

lemma actual_output_loggap {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hq : ∀ j,0<q j) (j l : Index) :
    Real.log (ordinary K q j)-Real.log (ordinary K q l)≤positionWidth K := by
  have hh := one_div_le_one_div_of_le
    (mul_pos (alpha_pos hK) (colDen_pos hK ones_pos hq l))
    (actual_column_den_compare hK hdiag hcrit hq j l)
  have hc : ordinary K q j≤ordinary K q l/alpha K := by
    simpa only [ordinary,sinkhorn,ones,div_div,mul_comm] using hh
  have hl := Real.log_le_log (ordinary_pos hK hq j) hc
  rw [Real.log_div (ne_of_gt (ordinary_pos hK hq l)) (ne_of_gt (alpha_pos hK))] at hl
  have hB : positionWidth K=-Real.log (alpha K) := by
    unfold positionWidth
    rw [one_div,Real.log_inv]
  rw [hB]
  linarith

theorem actual_output_centered_norm {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (hq : ∀ j,0<q j) :
    ‖centeredLog (ordinary K q)‖≤Real.sqrt 3*positionWidth K :=
  centered_norm_of_gaps (rawLog (ordinary K q)) (positionWidth_pos hK hcrit).le
    (actual_output_loggap hK hdiag hcrit hq)

def positionSet (K : Index → Index → ℝ) : Set Vec :=
  Metric.closedBall 0 (Real.sqrt 3*positionWidth K) ∩ {x | MeanZero x}
def pairPositionSet (K : Index → Index → ℝ) : Set (Vec × Vec) := positionSet K ×ˢ positionSet K

lemma meanZero_isClosed : IsClosed {x : Vec | MeanZero x} := by
  have hc : Continuous (fun x : Vec => ∑ j,x j) :=
    continuous_finset_sum _ (fun j _ => (coordinateCLM j).continuous)
  exact isClosed_eq hc continuous_const
lemma positionSet_isCompact (K : Index → Index → ℝ) : IsCompact (positionSet K) :=
  (isCompact_closedBall (0:Vec) _).inter_right meanZero_isClosed
lemma pairPositionSet_isCompact (K : Index → Index → ℝ) : IsCompact (pairPositionSet K) :=
  (positionSet_isCompact K).prod (positionSet_isCompact K)
lemma actual_output_in_positionSet {K : Index → Index → ℝ} {q : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (hq : ∀ j,0<q j) :
    centeredLog (ordinary K q)∈positionSet K := by
  refine ⟨?_,centeredLog_mean_zero _⟩
  simpa only [Metric.mem_closedBall,dist_zero_right] using actual_output_centered_norm hK hdiag hcrit hq
lemma centeredLog_profile (x : Vec) : centeredLog (profile x)=centered x := by
  unfold centeredLog
  congr 1
  ext j
  exact Real.log_exp (x j)
lemma actualOutput_in_positionSet {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    {x : Vec} (hx : MeanZero x) : actualOutput K x∈positionSet K := by
  have he := actualOutput_centeredLog hK (profile_pos x)
  rw [centeredLog_profile,centered_eq_self hx] at he
  rw [he]
  exact actual_output_in_positionSet hK hdiag hcrit (profile_pos x)
lemma actualPairMap_preserves_positions {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    {p : Vec × Vec} (hp : p∈pairPositionSet K) : actualPairMap K p∈pairPositionSet K := by
  exact ⟨actualOutput_in_positionSet hK hdiag hcrit
    (meanZero_sub (meanZero_smul 2 hp.1.2) hp.2.2),hp.1⟩

theorem actual_history_in_positions {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    (centeredLog (Q (k+3)),centeredLog (Q (k+2)))∈pairPositionSet K := by
  have hout (n : ℕ) : centeredLog (Q (n+2))∈positionSet K := by
    rw [←show ordinary K (extrap Q n)=Q (n+2) from funext (hrec n)]
    exact actual_output_in_positionSet hK hdiag hcrit (bare_pos (hQ (n+1)) (hQ n))
  exact ⟨hout (k+1),hout k⟩

#print axioms actual_output_centered_norm
#print axioms actual_history_in_positions
end
end BDRS.DiagonalTrace
