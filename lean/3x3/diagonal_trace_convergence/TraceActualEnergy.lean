import TraceProjectiveMap
import TraceSoftmaxTaylor
import TraceSmoothBounds

namespace BDRS.DiagonalTrace
open scoped Topology
noncomputable section
set_option maxHeartbeats 450000

def actualStorage (K : Index → Index → ℝ) (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) : Vec → ℝ :=
  inverseStorage (potential K) (physicalGradient K) (actual_gradient_lipschitz hK hdiag hcrit)
def actualInverseForce (K : Index → Index → ℝ) (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) : Vec → Vec :=
  inverseForce (physicalGradient K) (actual_gradient_lipschitz hK hdiag hcrit)
def actualEnergy (K : Index → Index → ℝ) (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec) : ℝ :=
  actualStorage K hK hdiag hcrit p.1+(1:ℝ)/2*‖p.1-p.2‖^2

lemma actualStorage_bounds {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (x : Vec) :
    potential K x≤actualStorage K hK hdiag hcrit x ∧ actualStorage K hK hdiag hcrit x≤8*potential K x :=
  inverseStorage_bounds (actual_inverse_storage_data hK hdiag hcrit) x
lemma actualStorage_nonneg {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (x : Vec) : 0≤actualStorage K hK hdiag hcrit x :=
  (potential_nonneg hK hdiag x).trans (actualStorage_bounds hK hdiag hcrit x).1
lemma actualEnergy_nonneg {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec) : 0≤actualEnergy K hK hdiag hcrit p :=
  add_nonneg (actualStorage_nonneg hK hdiag hcrit p.1) (mul_nonneg (by norm_num) (sq_nonneg _))
lemma actualEnergy_continuous {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) : Continuous (actualEnergy K hK hdiag hcrit) := by
  have hW : Continuous (actualStorage K hK hdiag hcrit) :=
    inverseStorage_continuous (actual_inverse_storage_data hK hdiag hcrit)
  unfold actualEnergy
  fun_prop

theorem actual_inverse_force_error {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (z : Vec) :
    ‖actualInverseForce K hK hdiag hcrit (actualOutput K z)-actualForce K z‖≤18*‖actualForce K z‖^2 := by
  let L := actual_gradient_lipschitz hK hdiag hcrit
  have hh := (inversePoint_lipschitz L).dist_le_mul (actualOutput K z) (z-physicalGradient K z)
  rw [inversePoint_right_inverse L] at hh
  have he : actualOutput K z-(z-physicalGradient K z)=physicalGradient K z-actualForce K z := by
    unfold actualOutput
    abel
  simp only [dist_eq_norm,NNReal.coe_ofNat] at hh
  rw [he] at hh
  have hrem := centeredSoftmax_remainder (actualForce_mean_zero K z)
  rw [←actualForce_gradient_relation hK z] at hrem
  have hmul := mul_le_mul_of_nonneg_left hrem (by norm_num : (0:ℝ)≤8)
  have hnorm : ‖inversePoint (physicalGradient K) L (actualOutput K z)-z‖≤18*‖actualForce K z‖^2 := by
    linarith
  have heq : actualInverseForce K hK hdiag hcrit (actualOutput K z)-actualForce K z=
      inversePoint (physicalGradient K) L (actualOutput K z)-z := by
    unfold actualInverseForce
    rw [inverseForce_eq_sub]
    unfold actualOutput
    abel
  rw [heq]
  exact hnorm

theorem actual_energy_step_bound {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec) :
    actualEnergy K hK hdiag hcrit (actualPairMap K p)-actualEnergy K hK hdiag hcrit p≤
      -((1:ℝ)/2-18*‖(actualPairMap K p).1-p.1‖)*‖actualForce K ((2:ℝ) • p.1-p.2)‖^2 := by
  let next := actualPairMap K p
  let g := actualForce K ((2:ℝ) • p.1-p.2)
  let v := p.1-p.2
  let vn := next.1-p.1
  have hv : v=vn+g := by dsimp [v,vn,next,actualPairMap,actualOutput,g]; module
  have hnorm : ‖v‖^2=‖vn‖^2+2*inner ℝ g vn+‖g‖^2 := by
    rw [hv,norm_add_sq_real,real_inner_comm vn g]
  have hW := inverseStorage_upper_support (actual_inverse_storage_data hK hdiag hcrit) p.1 next.1
  change actualStorage K hK hdiag hcrit next.1-actualStorage K hK hdiag hcrit p.1≤
    inner ℝ (actualInverseForce K hK hdiag hcrit next.1) vn at hW
  have hpair : actualEnergy K hK hdiag hcrit next-actualEnergy K hK hdiag hcrit p≤
      inner ℝ (actualInverseForce K hK hdiag hcrit next.1-g) vn-(1:ℝ)/2*‖g‖^2 := by
    unfold actualEnergy
    change actualStorage K hK hdiag hcrit next.1+(1:ℝ)/2*‖vn‖^2-
      (actualStorage K hK hdiag hcrit p.1+(1:ℝ)/2*‖v‖^2)≤_
    rw [inner_sub_left]
    linarith
  have he := actual_inverse_force_error hK hdiag hcrit ((2:ℝ) • p.1-p.2)
  change ‖actualInverseForce K hK hdiag hcrit next.1-g‖≤18*‖g‖^2 at he
  have hip := real_inner_le_norm (actualInverseForce K hK hdiag hcrit next.1-g) vn
  have hm := mul_le_mul_of_nonneg_right he (norm_nonneg vn)
  change actualEnergy K hK hdiag hcrit next-actualEnergy K hK hdiag hcrit p≤
    -((1:ℝ)/2-18*‖vn‖)*‖g‖^2
  nlinarith

theorem actual_slow_step_payment {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) (p : Vec × Vec)
    (hslow : ‖(actualPairMap K p).1-p.1‖≤(1:ℝ)/72) :
    actualEnergy K hK hdiag hcrit (actualPairMap K p)≤actualEnergy K hK hdiag hcrit p-
      (1:ℝ)/4*‖actualForce K ((2:ℝ) • p.1-p.2)‖^2 := by
  have hb := actual_energy_step_bound hK hdiag hcrit p
  have hm := mul_le_mul_of_nonneg_right hslow (sq_nonneg ‖actualForce K ((2:ℝ) • p.1-p.2)‖)
  nlinarith

#print axioms actual_inverse_force_error
#print axioms actual_energy_step_bound
#print axioms actual_slow_step_payment
end
end BDRS.DiagonalTrace
