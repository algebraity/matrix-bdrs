import ProducedKineticBounds
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 300000

abbrev Index := Fin 3
abbrev Vec := EuclideanSpace ℝ Index
abbrev OffIndex := {p : Index × Index // p.1 ≠ p.2}
instance : Nonempty OffIndex := ⟨⟨(0,1),by decide⟩⟩

def alpha (K : Index → Index → ℝ) : ℝ :=
  Finset.univ.inf' Finset.univ_nonempty (fun p : OffIndex => K p.1.1 p.1.2)
def beta (K : Index → Index → ℝ) : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (fun p : OffIndex => K p.1.1 p.1.2)
def chi (K : Index → Index → ℝ) : ℝ := beta K ^ 2 / alpha K
def tau : ℝ := 1/65536
def positionWidth (K : Index → Index → ℝ) : ℝ := Real.log (1/alpha K)
def detectionN (K : Index → Index → ℝ) : ℕ :=
  ⌈2048*Real.sqrt 3*positionWidth K⌉₊+1
def detectionD (K : Index → Index → ℝ) : ℝ :=
  min (1/(4096*((detectionN K:ℝ)+1))) (min (tau/1536) (1/16))
def EntryCriterion (K : Index → Index → ℝ) : Prop :=
  chi K < 1/82944 ∧ beta K ≤ tau/1152 ∧
    4*chi K ≤ detectionD K ^ 2 / (288*(detectionN K:ℝ))

lemma alpha_le {K : Index → Index → ℝ} {i j : Index} (hij : i≠j) : alpha K≤K i j := by
  unfold alpha
  exact Finset.inf'_le (fun p : OffIndex => K p.1.1 p.1.2)
    (Finset.mem_univ (⟨(i,j),hij⟩ : OffIndex))
lemma le_beta {K : Index → Index → ℝ} {i j : Index} (hij : i≠j) : K i j≤beta K := by
  unfold beta
  exact Finset.le_sup' (fun p : OffIndex => K p.1.1 p.1.2)
    (Finset.mem_univ (⟨(i,j),hij⟩ : OffIndex))
lemma alpha_pos {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) : 0<alpha K := by
  unfold alpha
  apply (Finset.lt_inf'_iff Finset.univ_nonempty).2
  intro p _
  exact hK p.1.1 p.1.2
lemma beta_pos {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) : 0<beta K :=
  (hK 0 1).trans_le (le_beta (by decide : (0:Index)≠1))
lemma alpha_le_beta (K : Index → Index → ℝ) : alpha K≤beta K :=
  (alpha_le (by decide : (0:Index)≠1)).trans (le_beta (by decide : (0:Index)≠1))
lemma chi_pos {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) : 0<chi K :=
  div_pos (sq_pos_of_pos (beta_pos hK)) (alpha_pos hK)
lemma beta_le_chi {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) : beta K≤chi K := by
  apply (le_div_iff₀ (alpha_pos hK)).2
  nlinarith [mul_le_mul_of_nonneg_left (alpha_le_beta K) (beta_pos hK).le]
lemma criterion_beta_lt_one {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hcrit : EntryCriterion K) : beta K<1 := by
  have hh := (beta_le_chi hK).trans_lt hcrit.1
  linarith
lemma criterion_alpha_lt_one {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hcrit : EntryCriterion K) : alpha K<1 :=
  (alpha_le_beta K).trans_lt (criterion_beta_lt_one hK hcrit)
lemma criterion_entry_bounds {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (i j : Index) :
    alpha K≤K i j ∧ K i j≤1 := by
  by_cases hij : i=j
  · subst j
    rw [hdiag]
    exact ⟨(criterion_alpha_lt_one hK hcrit).le,le_rfl⟩
  · exact ⟨alpha_le hij,(le_beta hij).trans (criterion_beta_lt_one hK hcrit).le⟩
lemma tau_pos : 0<tau := by norm_num [tau]
lemma positionWidth_pos {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hcrit : EntryCriterion K) : 0<positionWidth K := by
  apply Real.log_pos
  exact (one_lt_div (alpha_pos hK)).2 (criterion_alpha_lt_one hK hcrit)
lemma detectionN_pos (K : Index → Index → ℝ) : 0<detectionN K := by
  exact Nat.succ_pos _
lemma detectionN_bound (K : Index → Index → ℝ) :
    2048*Real.sqrt 3*positionWidth K≤(detectionN K:ℝ) := by
  have hh := Nat.le_ceil (2048*Real.sqrt 3*positionWidth K)
  dsimp [detectionN]
  exact hh.trans (by norm_num)
lemma detectionD_pos (K : Index → Index → ℝ) : 0<detectionD K := by
  apply lt_min
  · positivity
  · exact lt_min (div_pos tau_pos (by norm_num)) (by norm_num)
lemma detectionD_le_recip (K : Index → Index → ℝ) :
    detectionD K≤1/(4096*((detectionN K:ℝ)+1)) := min_le_left _ _
lemma detectionD_le_tau (K : Index → Index → ℝ) : detectionD K≤tau/1536 :=
  (min_le_right _ _).trans (min_le_left _ _)
lemma detectionD_le_small (K : Index → Index → ℝ) : detectionD K≤1/16 :=
  (min_le_right _ _).trans (min_le_right _ _)

def rowNormalized (H : Index → Index → ℝ) (i j : Index) : ℝ := H i j/H i i
lemma rowNormalized_pos {H : Index → Index → ℝ} (hH : ∀ i j,0<H i j) :
    ∀ i j,0<rowNormalized H i j := fun i j => div_pos (hH i j) (hH i i)
lemma rowNormalized_diag {H : Index → Index → ℝ} (hH : ∀ i j,0<H i j) (i : Index) :
    rowNormalized H i i=1 := div_self (ne_of_gt (hH i i))
lemma rowDen_rowNormalized (H : Index → Index → ℝ) (z : Index → ℝ) (i : Index) :
    rowDen (rowNormalized H) z i=rowDen H z i/H i i := by
  unfold rowDen
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  dsimp [rowNormalized]
  ring
lemma rowProb_rowNormalized {H : Index → Index → ℝ} {z : Index → ℝ}
    (hH : ∀ i j,0<H i j) (hz : ∀ j,0<z j) (i j : Index) :
    rowProb (rowNormalized H) z i j=rowProb H z i j := by
  unfold rowProb
  rw [rowDen_rowNormalized]
  dsimp [rowNormalized]
  field_simp [ne_of_gt (hH i i),ne_of_gt (rowDen_pos hH hz i)]
lemma mass_rowNormalized {H : Index → Index → ℝ} {z : Index → ℝ}
    (hH : ∀ i j,0<H i j) (hz : ∀ j,0<z j) (j : Index) :
    mass (rowNormalized H) z j=mass H z j := by
  unfold mass
  apply Finset.sum_congr rfl
  intro i _
  exact rowProb_rowNormalized hH hz i j
lemma ordinary_rowNormalized {H : Index → Index → ℝ} {z : Index → ℝ}
    (hH : ∀ i j,0<H i j) (hz : ∀ j,0<z j) :
    ordinary (rowNormalized H) z=ordinary H z := by
  funext j
  rw [ordinary_eq_div_mass (rowNormalized_pos hH) hz,
    ordinary_eq_div_mass hH hz,mass_rowNormalized hH hz]

#print axioms criterion_entry_bounds
#print axioms ordinary_rowNormalized
end
end BDRS.DiagonalTrace
