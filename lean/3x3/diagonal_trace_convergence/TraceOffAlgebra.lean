import TraceParameters

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000

def off (K : Index → Index → ℝ) (i j : Index) : ℝ := if i=j then 0 else K i j
def dualSum (K : Index → Index → ℝ) (w : Index → ℝ) (j : Index) : ℝ := ∑ i,K i j*w i
def offSum (K : Index → Index → ℝ) (w : Index → ℝ) (j : Index) : ℝ := ∑ i,off K i j*w i
def offSquared (K : Index → Index → ℝ) (w : Index → ℝ) : Index → ℝ := offSum K (offSum K w)
def currentFromPrior (K : Index → Index → ℝ) (w : Index → ℝ) (j : Index) : ℝ := 1/dualSum K w j
def priorTrace (_K : Index → Index → ℝ) (w previous : Index → ℝ) : ℝ :=
  ∑ j,1/(previous j*w j)
def nextTrace (K : Index → Index → ℝ) (current previous : Index → ℝ) : ℝ :=
  ∑ i,rowDen K (bare current previous) i/current i

lemma off_nonneg {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (i j : Index) : 0≤off K i j := by
  unfold off
  split_ifs
  · exact le_rfl
  · exact (hK i j).le
lemma off_le_beta {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (i j : Index) : off K i j≤beta K := by
  unfold off
  split_ifs with hij
  · exact (beta_pos hK).le
  · exact le_beta hij
lemma dualSum_pos {K : Index → Index → ℝ} {w : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0<w i) (j : Index) : 0<dualSum K w j :=
  Finset.sum_pos (fun i _ => mul_pos (hK i j) (hw i)) Finset.univ_nonempty
lemma currentFromPrior_pos {K : Index → Index → ℝ} {w : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0<w i) (j : Index) : 0<currentFromPrior K w j :=
  one_div_pos.2 (dualSum_pos hK hw j)
lemma dualSum_decompose {K : Index → Index → ℝ} (hdiag : ∀ i,K i i=1)
    (w : Index → ℝ) (j : Index) : dualSum K w j=w j+offSum K w j := by
  have hterm (i : Index) : K i j*w i=(if i=j then w j else 0)+off K i j*w i := by
    by_cases hij : i=j
    · subst i
      simp [off,hdiag]
    · simp [off,hij]
  unfold dualSum offSum
  simp_rw [hterm]
  rw [Finset.sum_add_distrib]
  simp
lemma offSum_nonneg {K : Index → Index → ℝ} {w : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0≤w i) (j : Index) : 0≤offSum K w j :=
  Finset.sum_nonneg (fun i _ => mul_nonneg (off_nonneg hK i j) (hw i))
lemma dualSum_ge_prior {K : Index → Index → ℝ} {w : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hw : ∀ i,0<w i) (j : Index) :
    w j≤dualSum K w j := by
  rw [dualSum_decompose hdiag]
  exact le_add_of_nonneg_right (offSum_nonneg hK (fun i => (hw i).le) j)
lemma offSum_dualSum {K : Index → Index → ℝ} (hdiag : ∀ i,K i i=1)
    (w : Index → ℝ) (j : Index) :
    offSum K (dualSum K w) j=offSum K w j+offSquared K w j := by
  unfold offSquared offSum
  simp_rw [dualSum_decompose hdiag,mul_add]
  rw [Finset.sum_add_distrib]
  rfl

lemma priorTrace_velocity {K : Index → Index → ℝ} {w previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0<w i) (hp : ∀ i,0<previous i) :
    priorTrace K w previous=
      ∑ j,velocity (currentFromPrior K w) previous j*dualSum K w j/w j := by
  unfold priorTrace
  apply Finset.sum_congr rfl
  intro j _
  dsimp [velocity,currentFromPrior]
  field_simp [ne_of_gt (hw j),ne_of_gt (hp j),ne_of_gt (dualSum_pos hK hw j)]
lemma priorTrace_ge_velocity {K : Index → Index → ℝ} {w previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1)
    (hw : ∀ i,0<w i) (hp : ∀ i,0<previous i) :
    velocityTrace (velocity (currentFromPrior K w) previous)≤priorTrace K w previous := by
  rw [priorTrace_velocity hK hw hp]
  apply Finset.sum_le_sum
  intro j _
  have hR := velocity_pos (currentFromPrior_pos hK hw) hp j
  apply (le_div_iff₀ (hw j)).2
  exact mul_le_mul_of_nonneg_left (dualSum_ge_prior hK hdiag hw j) hR.le

lemma nextTrace_dual {K : Index → Index → ℝ} {w previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0<w i) (hp : ∀ i,0<previous i) :
    nextTrace K (currentFromPrior K w) previous=
      ∑ j,velocity (currentFromPrior K w) previous j*
        dualSum K (dualSum K w) j/dualSum K w j := by
  unfold nextTrace rowDen
  simp_rw [Finset.sum_div]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  change (∑ i,K i j*bare (currentFromPrior K w) previous j/currentFromPrior K w i)=
    velocity (currentFromPrior K w) previous j*(∑ i,K i j*dualSum K w i)/dualSum K w j
  rw [Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  dsimp only [bare,velocity,currentFromPrior]
  field_simp [ne_of_gt (dualSum_pos hK hw i),ne_of_gt (dualSum_pos hK hw j),ne_of_gt (hp j)]
  <;> ring

/-- Exact signed circulation identity, retaining the negative square. -/
theorem exact_signed_trace_identity {K : Index → Index → ℝ} {w previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1)
    (hw : ∀ i,0<w i) (hp : ∀ i,0<previous i) :
    nextTrace K (currentFromPrior K w) previous-priorTrace K w previous=
      ∑ j,velocity (currentFromPrior K w) previous j/(w j*dualSum K w j)*
        (w j*offSquared K w j-offSum K w j^2) := by
  rw [nextTrace_dual hK hw hp,priorTrace_velocity hK hw hp,←Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro j _
  rw [dualSum_decompose hdiag (dualSum K w),offSum_dualSum hdiag]
  have hd := dualSum_decompose hdiag w j
  have hdn := ne_of_gt (dualSum_pos hK hw j)
  field_simp [ne_of_gt (hw j),hdn]
  rw [hd]
  ring

lemma off_column_sum_le {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (j : Index) :
    (∑ i,off K i j)≤2*beta K := by
  have h0 := off_le_beta hK 0 j
  have h1 := off_le_beta hK 1 j
  have h2 := off_le_beta hK 2 j
  fin_cases j <;> norm_num [Fin.sum_univ_succ,off] at * <;> linarith
lemma offSum_le_upper {K : Index → Index → ℝ} {w : Index → ℝ} {H : ℝ}
    (hK : ∀ i j,0<K i j) (hH : 0≤H) (hw : ∀ i,w i≤H) (j : Index) :
    offSum K w j≤2*beta K*H := by
  calc
    offSum K w j≤∑ i,off K i j*H :=
      Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hw i) (off_nonneg hK i j))
    _ = (∑ i,off K i j)*H := by rw [Finset.sum_mul]
    _ ≤_ := mul_le_mul_of_nonneg_right (off_column_sum_le hK j) hH
lemma offSquared_coarse_bound {K : Index → Index → ℝ} {w : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hw : ∀ i,0<w i)
    (hratio : ∀ i j,w i≤w j/alpha K) (j : Index) : offSquared K w j≤4*chi K*w j := by
  have hH : 0≤w j/alpha K := (div_pos (hw j) (alpha_pos hK)).le
  have hf (i : Index) : offSum K w i≤2*beta K*(w j/alpha K) :=
    offSum_le_upper hK hH (fun k => hratio k j) i
  have hh := offSum_le_upper hK (mul_nonneg (mul_nonneg (by norm_num) (beta_pos hK).le) hH) hf j
  change offSquared K w j≤_ at hh
  calc
    offSquared K w j≤2*beta K*(2*beta K*(w j/alpha K)) := hh
    _ =4*chi K*w j := by unfold chi; ring

#print axioms exact_signed_trace_identity
#print axioms offSquared_coarse_bound
end
end BDRS.DiagonalTrace
