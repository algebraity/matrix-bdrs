import ColumnDominantConvergence

namespace BDRS.HybridOverlap.ColumnDominantComparison
open BDRS.ColumnOverlap BDRS.PosteriorOverlap BDRS.SharpStochastic
open BDRS.HybridOverlap.ColumnDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def uniformRow : Fin 3 → ℝ := fun _ => 1/3
def exactSpread (L : ℝ) : Fin 3 → Fin 3 → ℝ := ![![1,L,L],![L,1,L^2],![L,L^2,1]]
def denRow (L : ℝ) : ℝ := (2*L+1)*(L^2+L+1)
def denColumn (L : ℝ) : ℝ := (5*L-7)*L^4+L+1
def numerator (L : ℝ) : ℝ := denColumn L*(3*L^2+3*L+1)-12*(L-1)*(L+1)^3

lemma denRow_pos {L : ℝ} (hL : 4 ≤ L) : 0 < denRow L := by
  have hp : 0 < L := by linarith
  unfold denRow
  positivity

lemma denColumn_pos {L : ℝ} (hL : 4 ≤ L) : 0 < denColumn L := by
  have hp : 0 < L := by linarith
  have hq : 0 < 5*L-7 := by linarith
  unfold denColumn
  positivity

lemma exact_row_cross {L : ℝ} (hL : 4 ≤ L) :
    ∀ l i j h, K L l j*K L i h ≤ exactSpread L l i*K L i j*K L l h := by
  have h1 : 1 ≤ L := by linarith
  have h2 : 1 ≤ L^2 := by nlinarith
  have h3 : L^2 ≤ L^3 := by nlinarith [mul_le_mul_of_nonneg_left h1 (sq_nonneg L)]
  have h4 : L^2 ≤ L^4 := by nlinarith [mul_le_mul_of_nonneg_left h2 (sq_nonneg L)]
  have habs : |L| = L := abs_of_nonneg (by linarith)
  intro l i j h
  fin_cases l <;> fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [K,exactSpread,habs] <;> nlinarith

lemma exact_row_spread_attained (L : ℝ) (l i : Fin 3) :
    ∃ j h, K L l j*K L i h = exactSpread L l i*K L i j*K L l h := by
  fin_cases l <;> fin_cases i
  · exact ⟨0,0,by norm_num [K,exactSpread]⟩
  · exact ⟨1,0,by norm_num [K,exactSpread]⟩
  · exact ⟨0,1,by norm_num [K,exactSpread]⟩
  · exact ⟨0,1,by norm_num [K,exactSpread]⟩
  · exact ⟨0,0,by norm_num [K,exactSpread]⟩
  · exact ⟨0,1,by norm_num [K,exactSpread]; ring⟩
  · exact ⟨1,0,by norm_num [K,exactSpread]⟩
  · exact ⟨1,0,by norm_num [K,exactSpread]; ring⟩
  · exact ⟨0,0,by norm_num [K,exactSpread]⟩

lemma row_overlap {L : ℝ} (hL : 4 ≤ L) :
    (∑ i, overlapWeight uniformRow (exactSpread L) i) =
      1/(2*L+1)+2/(L^2+L+1) := by
  have h0 : (∑ l, uniformRow l*exactSpread L l 0) = (2*L+1)/3 := by
    norm_num [uniformRow,exactSpread,Fin.sum_univ_succ]
    ring
  have h1 : (∑ l, uniformRow l*exactSpread L l 1) = (L^2+L+1)/3 := by
    norm_num [uniformRow,exactSpread,Fin.sum_univ_succ]
    ring
  have h2 : (∑ l, uniformRow l*exactSpread L l 2) = (L^2+L+1)/3 := by
    norm_num [uniformRow,exactSpread,Fin.sum_univ_succ]
    ring
  have hp : 0 < 2*L+1 := by linarith
  have hq : 0 < L^2+L+1 := by nlinarith
  norm_num only [Fin.sum_univ_succ]
  change uniformRow 0/(∑ l, uniformRow l*exactSpread L l 0)+
    (uniformRow 1/(∑ l, uniformRow l*exactSpread L l 1)+
      (uniformRow 2/(∑ l, uniformRow l*exactSpread L l 2)+0)) = _
  rw [h0,h1,h2]
  norm_num [uniformRow]
  field_simp [ne_of_gt hp,ne_of_gt hq]
  <;> ring

lemma row_complement {L : ℝ} (hL : 4 ≤ L) :
    1-(∑ i, overlapWeight uniformRow (exactSpread L) i) =
      2*(L-1)*(L+1)^2/denRow L := by
  rw [row_overlap hL]
  have hp : 0 < 2*L+1 := by linarith
  have hq : 0 < L^2+L+1 := by nlinarith
  unfold denRow
  field_simp [ne_of_gt hp,ne_of_gt hq]
  <;> ring

lemma column_complement {L : ℝ} (hL : 4 ≤ L) :
    1-(∑ j, columnWeight (c (threshold L)) (lower L) (upper L) j) =
      (L+1)/(3*(L-1))-2*(L+1)/denColumn L := by
  have hLp : 0 < L+1 := by linarith
  have hLm : 0 < L-1 := by linarith
  have hL0 : L ≠ 0 := by linarith
  have hA : 0 < denColumn L := denColumn_pos hL
  have heA : 1+L^4+threshold L*L^2 = denColumn L/(L+1) := by
    unfold threshold denColumn
    field_simp [ne_of_gt hLp]
    <;> ring
  have heB : threshold L+2*L^2 = 6*L^2*(L-1)/(L+1) := by
    unfold threshold
    field_simp [ne_of_gt hLp]
    <;> ring
  rw [ColumnDominant.column_overlap hL (threshold_pos hL),heA,heB]
  unfold threshold
  field_simp [ne_of_gt hLp,ne_of_gt hLm,hL0,ne_of_gt hA]
  <;> ring

lemma older_combined_gap {L : ℝ} (hL : 4 ≤ L) :
    combinedRate uniformRow (c (threshold L)) (exactSpread L) (lower L) (upper L)-1/3 =
      numerator L/(3*denRow L*denColumn L) := by
  unfold combinedRate
  rw [row_complement hL,column_complement hL]
  have hd := denRow_pos hL
  have ha := denColumn_pos hL
  have hm : L-1 ≠ 0 := by linarith
  unfold numerator
  field_simp [ne_of_gt hd,ne_of_gt ha,hm]
  <;> unfold denRow
  <;> ring

lemma numerator_shift (L : ℝ) :
    numerator L = 198813+366940*(L-4)+287210*(L-4)^2+123835*(L-4)^3+
      31821*(L-4)^4+4880*(L-4)^5+414*(L-4)^6+15*(L-4)^7 := by
  unfold numerator denColumn
  ring

lemma numerator_pos {L : ℝ} (hL : 4 ≤ L) : 0 < numerator L := by
  have hx : 0 ≤ L-4 := by linarith
  rw [numerator_shift]
  positivity

/-- The older combined overlap test fails on the entire uniform-row threshold boundary. -/
theorem older_combined_test_fails {L : ℝ} (hL : 4 ≤ L) :
    1/3 < combinedRate uniformRow (c (threshold L)) (exactSpread L) (lower L) (upper L) := by
  have hh := div_pos (numerator_pos hL)
    (mul_pos (mul_pos (by norm_num : (0:ℝ)<3) (denRow_pos hL)) (denColumn_pos hL))
  rw [←older_combined_gap hL] at hh
  linarith

/-- The older squared sharp cross-ratio test fails throughout the same real boundary family. -/
theorem older_uniform_test_fails {L : ℝ} (hL : 4 ≤ L) : 1/3 < (sharpRate L)^2 := by
  have hp : 0 < L+1 := by linarith
  have hlower : (3:ℝ)/5 ≤ sharpRate L := by
    unfold sharpRate
    apply (le_div_iff₀ hp).2
    linarith
  have hh := mul_le_mul hlower hlower (by norm_num : (0:ℝ)≤3/5)
    (sharpRate_nonneg (by linarith : 1≤L))
  nlinarith

/-- The coarse new certificate succeeds while the exact older certificates fail. -/
theorem boundary_strict_improvement {L : ℝ} (hL : 4 ≤ L) :
    hybridRate uniformRow (c (threshold L)) (spread L) (lower L) (upper L) L < 1/3 ∧
      1/3 < combinedRate uniformRow (c (threshold L)) (exactSpread L) (lower L) (upper L) ∧
      1/3 < (sharpRate L)^2 :=
  ⟨hybrid_rate_lt hL le_rfl uniformRow,older_combined_test_fails hL,older_uniform_test_fails hL⟩

#print axioms boundary_strict_improvement

#print axioms older_combined_test_fails
#print axioms older_uniform_test_fails
end
end BDRS.HybridOverlap.ColumnDominantComparison
