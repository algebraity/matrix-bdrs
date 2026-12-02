import TraceActualEnergy
import TraceRowRatios
import TraceFlow

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

def posteriorOffRow (K : Index → Index → ℝ) (z : Vec) (i : Index) : ℝ :=
  ∑ j,offPosterior K (profile z) i j
def posteriorOffTotal (K : Index → Index → ℝ) (z : Vec) : ℝ :=
  ∑ i,posteriorOffRow K z i

lemma posteriorOffRow_nonneg {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) (i : Index) : 0≤posteriorOffRow K z i :=
  Finset.sum_nonneg (fun j _ => offPosterior_nonneg hK (profile_pos z) i j)
lemma posteriorOffTotal_nonneg {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) : 0≤posteriorOffTotal K z :=
  Finset.sum_nonneg (fun i _ => posteriorOffRow_nonneg hK z i)
lemma posteriorOffRow_le_total {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) (i : Index) : posteriorOffRow K z i≤posteriorOffTotal K z :=
  Finset.single_le_sum (fun k _ => posteriorOffRow_nonneg hK z k) (Finset.mem_univ i)

lemma small_force_gradient_norm {K : Index → Index → ℝ} {d : ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) (hd : 0≤d) (hd1 : d≤1/16)
    (hforce : ‖actualForce K z‖≤d) : ‖physicalGradient K z‖≤2*d := by
  let g := actualForce K z
  have hr := centeredSoftmax_remainder (actualForce_mean_zero K z)
  rw [←actualForce_gradient_relation hK z] at hr
  have hsq : ‖g‖^2≤‖g‖/16 := by
    have hu : ‖g‖≤1/16 := hforce.trans hd1
    nlinarith [mul_nonneg (norm_nonneg g) (show 0≤1/16-‖g‖ by linarith)]
  have ht : ‖physicalGradient K z‖≤‖physicalGradient K z-g‖+‖g‖ := by
    calc
      _ =‖(physicalGradient K z-g)+g‖ := by congr 1; abel
      _ ≤_ := norm_add_le _ _
  change ‖physicalGradient K z-g‖≤(9:ℝ)/4*‖g‖^2 at hr
  change ‖g‖≤d at hforce
  nlinarith

lemma small_force_mass_l1 {K : Index → Index → ℝ} {d : ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) (hd : 0≤d) (hd1 : d≤1/16)
    (hforce : ‖actualForce K z‖≤d) : (∑ j,|mass K (profile z) j-1|)≤12*d := by
  have hG := small_force_gradient_norm hK z hd hd1 hforce
  have hc (j : Index) : |mass K (profile z) j-1|≤2*d :=
    (abs_coordinate_le_norm (physicalGradient K z) j).trans hG
  calc
    _ ≤∑ _ : Index,2*d := Finset.sum_le_sum (fun j _ => hc j)
    _ =6*d := by norm_num; ring
    _ ≤12*d := by linarith

lemma posteriorOffRow_decompose {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (z : Vec) (i : Index) :
    rowProb K (profile z) i i+posteriorOffRow K z i=1 := by
  have ht (j : Index) : rowProb K (profile z) i j=
      (if j=i then rowProb K (profile z) i i else 0)+offPosterior K (profile z) i j := by
    by_cases hij : i=j
    · subst j
      simp [offPosterior]
    · simp [offPosterior,hij,Ne.symm hij]
  have hs : (∑ j,rowProb K (profile z) i j)=
      rowProb K (profile z) i i+posteriorOffRow K z i := by
    calc
      _ =∑ j,((if j=i then rowProb K (profile z) i i else 0)+offPosterior K (profile z) i j) :=
        Finset.sum_congr rfl (fun j _ => ht j)
      _ =_ := by rw [Finset.sum_add_distrib]; simp [posteriorOffRow]
  exact hs.symm.trans (rowProb_sum hK (profile_pos z) i)

lemma row_ratio_le_twice_off {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (z : Vec)
    (hsmall : posteriorOffTotal K z≤(1:ℝ)/2) (i : Index) :
    rowOffRatio K z i≤2*posteriorOffRow K z i := by
  let R := rowOffRatio K z i
  let e := posteriorOffRow K z i
  let A := rowProb K (profile z) i i
  have hR : 0≤R := rowOffRatio_nonneg hK z i
  have he : e≤(1:ℝ)/2 := (posteriorOffRow_le_total hK z i).trans hsmall
  have hsum : A+e=1 := posteriorOffRow_decompose hK z i
  have hproduct : A*(1+R)=1 := by
    dsimp [A,R]
    rw [actual_diagonal_posterior hdiag]
    field_simp [ne_of_gt (show 0<1+rowOffRatio K z i by linarith [rowOffRatio_nonneg hK z i])]
  have hrelation : e*(1+R)=R := by
    calc
      _ =(1-A)*(1+R) := by rw [show e=1-A by linarith]
      _ =(1+R)-A*(1+R) := by ring
      _ =R := by rw [hproduct]; ring
  have hm := mul_le_mul_of_nonneg_right he hR
  change R≤2*e
  nlinarith

lemma row_ratio_total_le_twice_off {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (z : Vec)
    (hsmall : posteriorOffTotal K z≤(1:ℝ)/2) :
    (∑ i,rowOffRatio K z i)≤2*posteriorOffTotal K z := by
  calc
    _ ≤∑ i,2*posteriorOffRow K z i :=
      Finset.sum_le_sum (fun i _ => row_ratio_le_twice_off hK hdiag z hsmall i)
    _ =_ := by rw [←Finset.mul_sum]; rfl

lemma potential_le_total_row_ratio {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (z : Vec) :
    potential K z≤∑ i,rowOffRatio K z i := by
  rw [potential_row_logs hK hdiag]
  apply Finset.sum_le_sum
  intro i _
  have hh := Real.log_le_sub_one_of_pos
    (show 0<1+rowOffRatio K z i by linarith [rowOffRatio_nonneg hK z i])
  linarith

/-- ONE small actual force derives a small output storage with no history,
position, velocity, terminal-entry or supplied energy premise. -/
theorem actual_small_force_storage {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (z : Vec) (hforce : ‖actualForce K z‖≤detectionD K) :
    actualStorage K hK hdiag hcrit (actualOutput K z)≤tau/2 := by
  have hd := detectionD_pos K
  have hd1 := detectionD_le_small K
  have hmass := small_force_mass_l1 hK z hd.le hd1 hforce
  have hoff := actual_off_flow_bound hK (profile_pos z) hdiag
  change posteriorOffTotal K z≤_ at hoff
  have hwork : posteriorOffTotal K z≤12*detectionD K+9*beta K := by linarith
  have hsmall : posteriorOffTotal K z≤tau/64 := by
    have hdt := detectionD_le_tau K
    have hbt := hcrit.2.1
    linarith
  have hhalf : posteriorOffTotal K z≤(1:ℝ)/2 := hsmall.trans (by norm_num [tau])
  have hbare := row_ratio_total_le_twice_off hK hdiag z hhalf
  have hv : ‖-actualForce K z‖≤(1:ℝ)/4 := by rw [norm_neg]; linarith
  have hout (i : Index) : rowOffRatio K (actualOutput K z) i≤2*rowOffRatio K z i := by
    have hh := rowOffRatio_add_bound hK z (-actualForce K z) hv i
    simpa only [actualOutput,sub_eq_add_neg] using hh
  have houtSum : (∑ i,rowOffRatio K (actualOutput K z) i)≤4*posteriorOffTotal K z := by
    have hh := Finset.sum_le_sum (s:=Finset.univ) (fun i _ => hout i)
    rw [←Finset.mul_sum] at hh
    linarith
  have hV := potential_le_total_row_ratio hK hdiag (actualOutput K z)
  have hW := (actualStorage_bounds hK hdiag hcrit (actualOutput K z)).2
  linarith

#print axioms small_force_mass_l1
#print axioms row_ratio_total_le_twice_off
#print axioms actual_small_force_storage
end
end BDRS.DiagonalTrace
