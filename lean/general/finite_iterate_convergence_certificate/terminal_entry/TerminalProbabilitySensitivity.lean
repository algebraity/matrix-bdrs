import TerminalCalibration
import Mathlib.Analysis.Calculus.MeanValue

namespace BDRS.CalibrationTerminal
open Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 250000
variable {J : Type*} [Fintype J]

/-- An L1 path bound uses ONE scalar endpoint-sign test, without any
coordinate-count factor and without differentiating absolute value. -/
lemma l1_endpoint_bound {f f' : ℝ → J → ℝ} {L : ℝ}
    (hf : ∀ t∈Icc (0:ℝ) 1,∀ j,HasDerivAt (fun s => f s j) (f' t j) t)
    (hbound : ∀ t∈Icc (0:ℝ) 1,∑ j,|f' t j|≤L) :
    ∑ j,|f 1 j-f 0 j|≤L := by
  classical
  let s : J → ℝ := fun j => if 0≤f 1 j-f 0 j then 1 else -1
  have hs : ∀ j,|s j|=1 := by intro j; dsimp [s]; split_ifs <;> norm_num
  have hsign : ∀ j,s j*(f 1 j-f 0 j)=|f 1 j-f 0 j| := by
    intro j
    dsimp [s]
    split_ifs with h
    · rw [one_mul,abs_of_nonneg h]
    · rw [neg_one_mul,abs_of_neg (lt_of_not_ge h)]
  let g : ℝ → ℝ := fun t => ∑ j,s j*f t j
  have hg : ∀ t∈Icc (0:ℝ) 1,HasDerivAt g (∑ j,s j*f' t j) t := by
    intro t ht
    exact HasDerivAt.fun_sum (fun j _ => (hf t ht j).const_mul (s j))
  have hc : ContinuousOn g (Icc (0:ℝ) 1) := fun t ht => (hg t ht).continuousAt.continuousWithinAt
  have hd : DifferentiableOn ℝ g (interior (Icc (0:ℝ) 1)) := fun t ht =>
    (hg t (interior_subset ht)).differentiableAt.differentiableWithinAt
  have hb : ∀ t∈interior (Icc (0:ℝ) 1),deriv g t≤L := by
    intro t ht
    rw [(hg t (interior_subset ht)).deriv]
    calc
      (∑ j,s j*f' t j) ≤ ∑ j,|f' t j| := by
        apply Finset.sum_le_sum
        intro j _
        calc
          s j*f' t j ≤ |s j*f' t j| := le_abs_self _
          _ = |f' t j| := by rw [abs_mul,hs,one_mul]
      _ ≤ L := hbound t (interior_subset ht)
  have hh := (convex_Icc (0:ℝ) 1).image_sub_le_mul_sub_of_deriv_le hc hd hb
    0 (by simp) 1 (by simp) (by norm_num)
  have heq : g 1-g 0=∑ j,|f 1 j-f 0 j| := by
    dsimp [g]
    rw [←Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro j _
    rw [←mul_sub,hsign]
  rw [heq] at hh
  simpa using hh

lemma probability_mean_abs_le {p v : J → ℝ} {eta : ℝ}
    (hp : ∀ j,0≤p j) (hsum : ∑ j,p j=1) (hv : ∀ j,|v j|≤eta) :
    |∑ j,p j*v j|≤eta := by
  calc
    |∑ j,p j*v j| ≤ ∑ j,|p j*v j| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ j,p j*eta := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul,abs_of_nonneg (hp j)]
      exact mul_le_mul_of_nonneg_left (hv j) (hp j)
    _ = eta := by rw [←Finset.sum_mul,hsum,one_mul]

lemma centered_probability_l1_bound {p v : J → ℝ} {eta : ℝ}
    (hp : ∀ j,0≤p j) (hsum : ∑ j,p j=1) (hv : ∀ j,|v j|≤eta) :
    ∑ j,|p j*(v j-∑ h,p h*v h)|≤2*eta := by
  have hm := probability_mean_abs_le hp hsum hv
  calc
    (∑ j,|p j*(v j-∑ h,p h*v h)|) ≤ ∑ j,p j*(2*eta) := by
      apply Finset.sum_le_sum
      intro j _
      rw [abs_mul,abs_of_nonneg (hp j)]
      apply mul_le_mul_of_nonneg_left _ (hp j)
      calc
        |v j-∑ h,p h*v h| ≤ |v j|+|∑ h,p h*v h| := abs_sub _ _
        _ ≤ 2*eta := by linarith [hv j]
    _ = 2*eta := by rw [←Finset.sum_mul,hsum,one_mul]

def normalizedWeights (a : J → ℝ) (j : J) : ℝ := a j/(∑ h,a h)

lemma normalizedWeights_sum {a : J → ℝ} (hden : (∑ j,a j)≠0) :
    ∑ j,normalizedWeights a j=1 := by
  unfold normalizedWeights
  rw [←Finset.sum_div]
  exact div_self hden

/-- A common logarithmic velocity b cancels EXACTLY in normalization.
This is what preserves the state constant2 in the row posterior. -/
lemma normalizedWeights_hasDerivAt {a : ℝ → J → ℝ} {v : J → ℝ} {b t : ℝ}
    (hden : (∑ j,a t j)≠0)
    (ha : ∀ j,HasDerivAt (fun u => a u j) (a t j*(b+v j)) t) (j : J) :
    HasDerivAt (fun u => normalizedWeights (a u) j)
      (normalizedWeights (a t) j*(v j-∑ h,normalizedWeights (a t) h*v h)) t := by
  have hd := (ha j).div (HasDerivAt.fun_sum (fun h _ => ha h)) hden
  have hsum : (∑ h,a t h*(b+v h))=b*(∑ h,a t h)+(∑ h,a t h*v h) := by
    rw [Finset.mul_sum,←Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro h _
    ring
  have hm : (∑ h,normalizedWeights (a t) h*v h)=(∑ h,a t h*v h)/(∑ h,a t h) := by
    rw [Finset.sum_div]
    apply Finset.sum_congr rfl
    intro h _
    unfold normalizedWeights
    ring
  convert hd using 1
  · rfl
  · rw [hm,hsum]
    unfold normalizedWeights
    field_simp [hden]
    ring

#print axioms l1_endpoint_bound
#print axioms centered_probability_l1_bound
#print axioms normalizedWeights_hasDerivAt
end
end BDRS.CalibrationTerminal
