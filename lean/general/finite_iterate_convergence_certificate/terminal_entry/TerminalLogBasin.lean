import TerminalLocalBounds
import FixedPowerConvergence

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood Set Filter Function
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 350000

def contraction : NNReal := ⟨15/16,by norm_num⟩
def topUpdate (d : Col → ℝ) (p : LogPair) : anchorSpace (2:Col) :=
  ordinary d ((2:ℝ) • p.1-p.2)
def topDerivative (d : Col → ℝ) (p : LogPair) : LogPair →L[ℝ] anchorSpace (2:Col) :=
  (anchorCLM 2).comp ((logDerivative (kernel d) (fun _ => 1) (extrapolateCLM 2 p)).comp
    (extrapolateCLM 2))

lemma extrapolate_norm_bound (p : LogPair) : ‖extrapolateCLM (2:Col) p‖≤3*‖p‖ := by
  have h1 : ‖p.1‖≤‖p‖ := by rw [Prod.norm_def]; exact le_max_left _ _
  have h2 : ‖p.2‖≤‖p‖ := by rw [Prod.norm_def]; exact le_max_right _ _
  change ‖(2:ℝ) • (p.1:Col → ℝ)-(p.2:Col → ℝ)‖≤_
  have hh := norm_sub_le ((2:ℝ) • (p.1:Col → ℝ)) (p.2:Col → ℝ)
  rw [norm_smul] at hh
  norm_num at hh
  change ‖(p.1:Col → ℝ)‖≤‖p‖ at h1
  change ‖(p.2:Col → ℝ)‖≤‖p‖ at h2
  linarith

lemma topUpdate_hasFDerivAt {d : Col → ℝ} (hd : admissible d) (p : LogPair) :
    HasFDerivAt (topUpdate d) (topDerivative d p) p := by
  have hK := kernel_pos (fun i => (hd i).1)
  have hh := (logVector_hasFDerivAt (r:=fun _ : Col => 1) (c:=fun _ : Col => 1)
    hK (fun _ => by norm_num) (fun _ => by norm_num)
    (extrapolateCLM 2 p)).comp p (extrapolateCLM (2:Col)).hasFDerivAt
  exact (anchorCLM (2:Col)).hasFDerivAt.comp p hh

lemma topDerivative_apply_free (d : Col → ℝ) (p v : LogPair) (j : Fin 2) :
    ((topDerivative d p v : anchorSpace (2:Col)):Col → ℝ) j.castSucc=
      ∑ h : Fin 2,coefficient (kernel d) (extrapolateCLM 2 p) j h*
        (extrapolateCLM 2 v) h.castSucc := by
  have he0 : (extrapolateCLM (2:Col) v) 2=0 := by
    change 2*(v.1:Col → ℝ) 2-(v.2:Col → ℝ) 2=0
    rw [v.1.property,v.2.property]
    ring
  change (∑ h,logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) j.castSucc h*
      (extrapolateCLM 2 v) h)-
    (∑ h,logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) 2 h*
      (extrapolateCLM 2 v) h)=_
  rw [←Finset.sum_sub_distrib]
  have heq : (∑ h,(logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) j.castSucc h*
      (extrapolateCLM 2 v) h-logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) 2 h*
      (extrapolateCLM 2 v) h))=
    ∑ h,(logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) j.castSucc h-
      logJacobian (kernel d) (fun _ => 1) (extrapolateCLM 2 p) 2 h)*(extrapolateCLM 2 v) h := by
    apply Finset.sum_congr rfl
    intro h _
    ring
  rw [heq,Fin.sum_univ_castSucc]
  have hlast : (Fin.last 2:Col)=2 := by decide
  rw [hlast,he0,mul_zero,add_zero]
  rfl

lemma topDerivative_apply_bound {d : Col → ℝ} (hd : admissible d)
    {p : LogPair} (hp : p∈logBasin) (v : LogPair) :
    ‖topDerivative d p v‖≤(15:ℝ)/16*‖v‖ := by
  have hpn : ‖p‖≤radius := by
    simpa only [logBasin,Metric.mem_closedBall,dist_eq_norm,sub_zero] using hp
  have hw : ‖extrapolateCLM (2:Col) p‖≤3*radius :=
    (extrapolate_norm_bound p).trans (by linarith)
  have hv : ∀ h : Col,|(extrapolateCLM (2:Col) v) h|≤3*‖v‖ := fun h =>
    (show |(extrapolateCLM (2:Col) v) h|≤‖extrapolateCLM (2:Col) v‖ from by
      simpa only [Real.norm_eq_abs] using norm_le_pi_norm (extrapolateCLM (2:Col) v) h).trans
        (extrapolate_norm_bound v)
  have hfree : ∀ j : Fin 2,
      |((topDerivative d p v : anchorSpace (2:Col)):Col → ℝ) j.castSucc|≤(15:ℝ)/16*‖v‖ := by
    intro j
    rw [topDerivative_apply_free]
    calc
      |∑ h,coefficient (kernel d) (extrapolateCLM 2 p) j h*(extrapolateCLM 2 v) h.castSucc|
          ≤∑ h,|coefficient (kernel d) (extrapolateCLM 2 p) j h*(extrapolateCLM 2 v) h.castSucc| :=
        Finset.abs_sum_le_sum_abs _ _
      _ ≤∑ h,|coefficient (kernel d) (extrapolateCLM 2 p) j h| *(3*‖v‖) := by
        apply Finset.sum_le_sum
        intro h _
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left (hv h.castSucc) (abs_nonneg _)
      _ = (∑ h,|coefficient (kernel d) (extrapolateCLM 2 p) j h|)*(3*‖v‖) :=
        (Finset.sum_mul _ _ _).symm
      _ ≤ ((5:ℝ)/16)*(3*‖v‖) := mul_le_mul_of_nonneg_right
        (coefficient_local_bound hd hw j).le (by positivity)
      _ = (15:ℝ)/16*‖v‖ := by ring
  change ‖((topDerivative d p v : anchorSpace (2:Col)):Col → ℝ)‖≤_
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro j
  fin_cases j
  · exact hfree 0
  · exact hfree 1
  · have hh := (topDerivative d p v).property
    change |((topDerivative d p v : anchorSpace (2:Col)):Col → ℝ) 2|≤_
    rw [hh,abs_zero]
    positivity

lemma actual_top_lipschitz {d : Col → ℝ} (hd : admissible d) :
    LipschitzOnWith contraction (topUpdate d) logBasin := by
  apply Convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun p hp => (topUpdate_hasFDerivAt hd p).hasFDerivWithinAt)
  · intro p hp
    apply NNReal.coe_le_coe.1
    exact ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
      (topDerivative_apply_bound hd hp)
  · exact convex_closedBall _ _

lemma actual_local_invariance {d : Col → ℝ} (hd : admissible d) :
    MapsTo (dynamics d) logBasin logBasin := by
  intro p hp
  have h0 : (0:LogPair)∈logBasin := by simp [logBasin,radius_pos.le]
  have hL := (actual_top_lipschitz hd).dist_le_mul p hp 0 h0
  have hpn : ‖p‖≤radius := by
    simpa only [logBasin,Metric.mem_closedBall,dist_eq_norm,sub_zero] using hp
  have ht0 : topUpdate d 0=ordinary d 0 := by simp [topUpdate]
  have htri := norm_add_le (topUpdate d p-topUpdate d 0) (topUpdate d 0)
  rw [sub_add_cancel,ht0] at htri
  rw [ht0] at hL
  simp only [dist_eq_norm,sub_zero] at hL
  change ‖topUpdate d p-ordinary d 0‖≤((15:ℝ)/16)*‖p‖ at hL
  have htop : ‖topUpdate d p‖≤radius := by
    have hh := actual_center_drift hd
    nlinarith
  have hfirst : ‖p.1‖≤radius := by
    rw [Prod.norm_def] at hpn
    exact (le_max_left _ _).trans hpn
  change dynamics d p∈Metric.closedBall 0 radius
  rw [Metric.mem_closedBall,dist_eq_norm,sub_zero,Prod.norm_def]
  exact max_le htop hfirst

lemma actual_pair_lipschitz_one {d : Col → ℝ} (hd : admissible d) :
    LipschitzOnWith 1 (dynamics d) logBasin := by
  apply LipschitzOnWith.of_dist_le_mul
  intro p hp v hv
  have htop := (actual_top_lipschitz hd).dist_le_mul p hp v hv
  have hc : (contraction:ℝ)≤1 := by change (15:ℝ)/16≤1; norm_num
  have hproj : dist p.1 v.1≤dist p v := by
    rw [Prod.dist_eq]
    exact le_max_left _ _
  change max (dist (topUpdate d p) (topUpdate d v)) (dist p.1 v.1)≤(1:ℝ)*dist p v
  rw [one_mul]
  exact max_le (htop.trans (mul_le_of_le_one_left (dist_nonneg) hc)) hproj

lemma actual_two_step_lipschitz {d : Col → ℝ} (hd : admissible d) :
    LipschitzOnWith contraction ((dynamics d)^[2]) logBasin := by
  apply LipschitzOnWith.of_dist_le_mul
  intro p hp v hv
  have hmap := actual_local_invariance hd
  have h1 := (actual_pair_lipschitz_one hd).dist_le_mul p hp v hv
  have h2 := (actual_top_lipschitz hd).dist_le_mul (dynamics d p) (hmap hp)
    (dynamics d v) (hmap hv)
  have hbottom := (actual_top_lipschitz hd).dist_le_mul p hp v hv
  change max (dist (topUpdate d (dynamics d p)) (topUpdate d (dynamics d v)))
    (dist (topUpdate d p) (topUpdate d v))≤(contraction:ℝ)*dist p v
  refine max_le ?_ hbottom
  exact h2.trans (mul_le_mul_of_nonneg_left (by simpa using h1) contraction.coe_nonneg)

/-- Explicit actual LOCAL theorem: every local stability premise is derived
from the literal independent diagonal cap. No global entry cover is assumed. -/
theorem actual_local_basin {d : Col → ℝ} (hd : admissible d) :
    MapsTo (dynamics d) logBasin logBasin ∧
    LipschitzOnWith contraction ((dynamics d)^[2]) logBasin ∧
    ∃ z∈logBasin,IsFixedPt (dynamics d) z ∧
      (∀ p∈logBasin,Tendsto (fun n => (dynamics d)^[n] p) atTop (𝓝 z)) ∧
      (∀ w∈logBasin,IsFixedPt (dynamics d) w → w=z) := by
  refine ⟨actual_local_invariance hd,actual_two_step_lipschitz hd,?_⟩
  exact BDRS.FiniteIterateCertificate.converges_on_closed_invariant_set
    Metric.isClosed_closedBall ⟨0,by simp [logBasin,radius_pos.le]⟩
    (actual_local_invariance hd) (actual_pair_lipschitz_one hd).continuousOn
    (by norm_num) (by change (15:ℝ)/16<1; norm_num) (actual_two_step_lipschitz hd)

#print axioms actual_local_basin
end
end BDRS.CalibrationTerminal
