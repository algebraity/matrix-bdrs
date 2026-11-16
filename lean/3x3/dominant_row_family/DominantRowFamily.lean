import GlobalConvergence
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

namespace BDRS.DominantRowFamily
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap
open Filter
open scoped BigOperators Topology
noncomputable section
abbrev C3 := Fin 3

def M (L : ℝ) : Matrix C3 C3 ℝ := ![![1,1,1],![L,1,1],![1,L,1]]
def rowMass (L : ℝ) : C3 → ℝ := ![(L^2-2)/L^2,1/L^2,1/L^2]
def spread (L : ℝ) : C3 → C3 → ℝ := ![![1,L,L],![L,1,L^2],![L,L^2,1]]

lemma M_pos {L : ℝ} (hL : 5 ≤ L) : ∀ i j, 0 < M L i j := by
  intro i j
  fin_cases i <;> fin_cases j <;> norm_num [M] <;> linarith
lemma rowMass_pos {L : ℝ} (hL : 5 ≤ L) : ∀ i, 0 < rowMass L i := by
  have hp : 0 < L^2 := by nlinarith
  have hn : 0 < L^2-2 := by nlinarith
  intro i
  fin_cases i <;> norm_num [rowMass] <;> positivity
lemma rowMass_sum {L : ℝ} (hL : 5 ≤ L) : ∑ i, rowMass L i = 1 := by
  have hn : L ≠ 0 := by linarith
  norm_num [rowMass,Fin.sum_univ_succ]
  field_simp [hn]
  <;> ring
lemma spread_pos {L : ℝ} (hL : 5 ≤ L) : ∀ i l, 0 < spread L i l := by
  have hp : 0 < L := by linarith
  intro i l
  fin_cases i <;> fin_cases l <;> norm_num [spread] <;> positivity
lemma spread_cross {L : ℝ} (hL : 5 ≤ L) :
    ∀ l i j h, M L l j*M L i h ≤ spread L l i*M L i j*M L l h := by
  have hp : 0 < L := by linarith
  have h1 : 1 ≤ L := by linarith
  have h2 : L ≤ L^2 := by nlinarith
  have h3 : L^2 ≤ L^3 := by nlinarith [mul_le_mul_of_nonneg_left h2 hp.le]
  have h4 : L^3 ≤ L^4 := by nlinarith [mul_le_mul_of_nonneg_left h3 hp.le]
  intro l i j h
  fin_cases l <;> fin_cases i <;> fin_cases j <;> fin_cases h <;>
    norm_num [M,spread,abs_of_pos hp] <;> nlinarith

lemma overlap_first {L : ℝ} (hL : 5 ≤ L) :
    overlapWeight (rowMass L) (spread L) 0 = (L^2-2)/(L^2+2*L-2) := by
  have hn : L ≠ 0 := by linarith
  have hd : L^2+2*L-2 ≠ 0 := by nlinarith
  norm_num [overlapWeight,rowMass,spread,Fin.sum_univ_succ]
  field_simp [hn,hd]
  <;> ring
lemma overlap_above_two_thirds {L : ℝ} (hL : 5 ≤ L) :
    (2/3:ℝ) < ∑ i, overlapWeight (rowMass L) (spread L) i := by
  have hd : 0 < L^2+2*L-2 := by nlinarith
  have hfirst : (2/3:ℝ) < overlapWeight (rowMass L) (spread L) 0 := by
    rw [overlap_first hL]
    apply (lt_div_iff₀ hd).2
    have hh : 0 ≤ (L-5)*(L+1) := mul_nonneg (by linarith) (by linarith)
    nlinarith
  have hweights : ∀ i, 0 ≤ overlapWeight (rowMass L) (spread L) i := by
    intro i
    unfold overlapWeight
    have hp := Finset.sum_pos (fun l _ => mul_pos (rowMass_pos hL l) (spread_pos hL l i)) Finset.univ_nonempty
    exact (div_pos (rowMass_pos hL i) hp).le
  exact hfirst.trans_le (Finset.single_le_sum (fun i _ => hweights i) (Finset.mem_univ 0))

/-- Full-rank 3x3 family, unbounded cross-ratios, every positive initialization and column marginal. -/
theorem family_converges {L : ℝ} (hL : 5 ≤ L) (c v : C3 → ℝ)
    (hc : ∀ j, 0 < c j) (hcmass : ∑ j, c j = 1) (hv : ∀ j, 0 < v j) :
    ∃ a b : C3 → ℝ,
      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧
      Tendsto (fun n => ((bdrsStep (rowMass L) c)^[n] (M L,v)).1)
        atTop (𝓝 (fun i j => a i*M L i j*b j)) ∧
      (∀ i, ∑ j, a i*M L i j*b j = rowMass L i) ∧
      (∀ j, ∑ i, a i*M L i j*b j = c j) := by
  exact marginal_overlap_bdrs_converges 0 (M_pos hL) (rowMass_pos hL) hc
    ((rowMass_sum hL).trans hcmass.symm) hv (spread_pos hL) (spread_cross hL)
    (overlap_above_two_thirds hL)

lemma determinant (L : ℝ) : Matrix.det (M L) = (L-1)^2 := by
  rw [Matrix.det_fin_three]
  simp [M]
  ring
lemma crossratio_witness {L : ℝ} (hL : 5 ≤ L) :
    M L 1 0*M L 2 1/(M L 1 1*M L 2 0) = L^2 := by norm_num [M]; ring

#print axioms family_converges
end
end BDRS.DominantRowFamily
