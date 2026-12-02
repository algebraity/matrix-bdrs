import TraceCovariancePerturbation
import TraceTruncation
import TraceSupportVariance

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 400000

/-- The literal coefficient criterion bounds the ACTUAL all-input quadratic
curvature. Every truncation/support/approximation premise is discharged. -/
theorem actual_probability_curvature {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hdiag : ∀ i,K i i=1)
    (hcrit : EntryCriterion K) (x : Vec) :
    (∑ i,probabilityVariance (rowProb K z i) x)≤(7:ℝ)/8*‖x‖^2 := by
  let eta : ℝ := 1/288
  have heta : 0≤eta := by norm_num [eta]
  have hret := star_support_variance_bound
    (fun i j => retainedProb_nonneg hK hz eta i j)
    (fun i => retainedProb_sum hK hz eta i)
    (criterion_retained_support hK hz hdiag hcrit) x
  have hpiece (i : Index) : probabilityVariance (rowProb K z i) x≤
      probabilityVariance (retainedProb K z eta i) x+12*eta*‖x‖^2 := by
    have hv := variance_perturbation_upper
      (fun j => (rowProb_pos hK hz i j).le)
      (fun j => retainedProb_nonneg hK hz eta i j)
      (rowProb_sum hK hz i) (retainedProb_sum hK hz eta i) x
    have hd : probabilityL1 (rowProb K z i) (retainedProb K z eta i)≤4*eta :=
      actual_retained_row_l1 hK hz heta i
    have hh := mul_le_mul_of_nonneg_right hd (mul_nonneg (by norm_num : (0:ℝ)≤3) (sq_nonneg ‖x‖))
    nlinarith
  have hs : (∑ i,probabilityVariance (rowProb K z i) x)≤
      (∑ i,probabilityVariance (retainedProb K z eta i) x)+36*eta*‖x‖^2 := by
    calc
      _ ≤∑ i,(probabilityVariance (retainedProb K z eta i) x+12*eta*‖x‖^2) :=
        Finset.sum_le_sum (fun i _ => hpiece i)
      _ =_ := by rw [Finset.sum_add_distrib]; norm_num; ring
  dsimp [eta] at hs hret
  linarith

lemma actual_probability_curvature_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (x : Vec) :
    0≤∑ i,probabilityVariance (rowProb K z i) x :=
  Finset.sum_nonneg (fun i _ => variance_nonneg (fun j => (rowProb_pos hK hz i j).le) (rowProb_sum hK hz i) x)

lemma actual_probability_curvature_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) {x : Vec} (hx : MeanZero x) (hne : x≠0) :
    0<∑ i,probabilityVariance (rowProb K z i) x :=
  Finset.sum_pos (fun i _ => variance_pos_mean_zero (rowProb_pos hK hz i)
    (rowProb_sum hK hz i) hx hne) Finset.univ_nonempty

#print axioms actual_probability_curvature
#print axioms actual_probability_curvature_pos
end
end BDRS.DiagonalTrace
