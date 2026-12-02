import ProducedHarmonic
import AuxiliaryLogGain
import Mathlib.Analysis.SpecialFunctions.Pow.Real

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.AuxiliaryLogDrift
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

def uniformKL (nu : Index → ℝ) : ℝ :=
  relativeEntropy (fun _ => (1:ℝ)/3) (fun j => nu j/3)
def kineticLog (R : Index → ℝ) : ℝ :=
  Real.log (velocityTrace R)-(1:ℝ)/3*∑ j,Real.log (R j)
def kineticJ0 (R : Index → ℝ) : ℝ :=
  velocityTrace R/(∏ j,R j)^((1:ℝ)/3)

lemma uniformKL_formula {nu : Index → ℝ} (hnu : ∀ j,0<nu j) :
    uniformKL nu=-(1:ℝ)/3*∑ j,Real.log (nu j) := by
  have hratio (j : Index) : ((1:ℝ)/3)/(nu j/3)=1/nu j := by field_simp
  unfold uniformKL relativeEntropy
  simp_rw [hratio,one_div,Real.log_inv]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

lemma uniformKL_nonneg {nu : Index → ℝ} (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) :
    0≤uniformKL nu := by
  apply relativeEntropy_nonneg (fun _ => by norm_num) (fun j => div_pos (hnu j) (by norm_num))
  calc
    (∑ _ : Index,(1:ℝ)/3)=1 := by norm_num
    _ = ∑ j,nu j/3 := by rw [←Finset.sum_div,hs]; norm_num

lemma kineticJ0_pos {R : Index → ℝ} (hR : ∀ j,0<R j) : 0<kineticJ0 R :=
  div_pos (velocityTrace_pos hR) (Real.rpow_pos_of_pos (Finset.prod_pos (fun j _ => hR j)) _)
lemma kineticLog_eq_logJ0 {R : Index → ℝ} (hR : ∀ j,0<R j) :
    kineticLog R=Real.log (kineticJ0 R) := by
  unfold kineticLog kineticJ0
  rw [Real.log_div (ne_of_gt (velocityTrace_pos hR))
    (ne_of_gt (Real.rpow_pos_of_pos (Finset.prod_pos (fun j _ => hR j)) _)),
    Real.log_rpow (Finset.prod_pos (fun j _ => hR j)),Real.log_prod (fun j _ => ne_of_gt (hR j))]

lemma kineticLog_lower {R : Index → ℝ} (hR : ∀ j,0<R j) : Real.log 3≤kineticLog R := by
  have hT := velocityTrace_pos hR
  have hmass : (∑ _ : Index,(1:ℝ)/3)=∑ j,R j/velocityTrace R := by
    have hr : (∑ j,R j/velocityTrace R)=1 := by
      rw [←Finset.sum_div]
      exact div_self (ne_of_gt hT)
    rw [hr]
    norm_num
  have hprob : ∀ _ : Index,0<(1:ℝ)/3 := fun _ => by norm_num
  have he := relativeEntropy_nonneg hprob
    (fun j => div_pos (hR j) hT) hmass
  have hlog (j : Index) : Real.log (((1:ℝ)/3)/(R j/velocityTrace R))=
      Real.log (velocityTrace R)-Real.log 3-Real.log (R j) := by
    have hf : ((1:ℝ)/3)/(R j/velocityTrace R)=velocityTrace R/(3*R j) := by field_simp
    rw [hf,Real.log_div (ne_of_gt hT) (ne_of_gt (mul_pos (by norm_num) (hR j))),
      Real.log_mul (by norm_num : (3:ℝ)≠0) (ne_of_gt (hR j))]
    ring
  have hid : relativeEntropy (fun _ : Index => (1:ℝ)/3) (fun j => R j/velocityTrace R)=
      kineticLog R-Real.log 3 := by
    unfold relativeEntropy
    simp_rw [hlog]
    simp only [Fin.sum_univ_succ]
    unfold kineticLog
    simp only [Fin.sum_univ_succ]
    ring
  rw [hid] at he
  linarith

lemma kineticLog_scaled {R : Index → ℝ} {s : ℝ} (hR : ∀ j,0<R j) (hs : 0<s) :
    kineticLog (fun j => s*R j)=kineticLog R := by
  have ht : velocityTrace (fun j => s*R j)=s*velocityTrace R := by
    unfold velocityTrace
    rw [Finset.mul_sum]
  unfold kineticLog
  rw [ht,Real.log_mul (ne_of_gt hs) (ne_of_gt (velocityTrace_pos hR))]
  simp_rw [Real.log_mul (ne_of_gt hs) (ne_of_gt (hR _))]
  simp only [Fin.sum_univ_succ]
  ring

lemma actual_velocity_ratio {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    nextVelocity K current previous j/velocity current previous j=1/mass K (bare current previous) j := by
  unfold nextVelocity
  rw [ordinary_eq_div_mass hK (bare_pos hc hp)]
  unfold velocity bare
  field_simp [ne_of_gt (hc j),ne_of_gt (hp j),ne_of_gt (mass_pos hK (bare_pos hc hp) j)]
  <;> ring

lemma actual_mean_log_velocity_gain {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) :
    (1:ℝ)/3*(∑ j,Real.log (nextVelocity K current previous j))-
      (1:ℝ)/3*(∑ j,Real.log (velocity current previous j))=
        uniformKL (mass K (bare current previous)) := by
  have hl (j : Index) : Real.log (nextVelocity K current previous j)-Real.log (velocity current previous j)=
      -Real.log (mass K (bare current previous) j) := by
    rw [←Real.log_div (ne_of_gt (nextVelocity_pos hK hc hp j)) (ne_of_gt (velocity_pos hc hp j)),
      actual_velocity_ratio hK hc hp,one_div,Real.log_inv]
  rw [uniformKL_formula (mass_pos hK (bare_pos hc hp))]
  rw [←mul_sub,←Finset.sum_sub_distrib]
  simp_rw [hl]
  rw [Finset.sum_neg_distrib]
  ring

lemma actual_product_KL_gain {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) :
    (∏ j,nextVelocity K current previous j)/(∏ j,velocity current previous j)=
      Real.exp (3*uniformKL (mass K (bare current previous))) := by
  have hn := nextVelocity_pos hK hc hp
  have hr := velocity_pos hc hp
  have hpn : 0<∏ j,nextVelocity K current previous j := Finset.prod_pos (fun j _ => hn j)
  have hpr : 0<∏ j,velocity current previous j := Finset.prod_pos (fun j _ => hr j)
  have hg := actual_mean_log_velocity_gain hK hc hp
  have hl : Real.log ((∏ j,nextVelocity K current previous j)/(∏ j,velocity current previous j))=
      3*uniformKL (mass K (bare current previous)) := by
    rw [Real.log_div (ne_of_gt hpn) (ne_of_gt hpr),
      Real.log_prod (fun j _ => ne_of_gt (hn j)),Real.log_prod (fun j _ => ne_of_gt (hr j))]
    linarith
  rw [←hl,Real.exp_log (div_pos hpn hpr)]

lemma actual_kinetic_work_identity {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) :
    kineticLog (velocity current previous)-kineticLog (nextVelocity K current previous)=
      uniformKL (mass K (bare current previous))-
        Real.log (velocityTrace (nextVelocity K current previous)/velocityTrace (velocity current previous)) := by
  have hg := actual_mean_log_velocity_gain hK hc hp
  rw [Real.log_div (ne_of_gt (velocityTrace_pos (nextVelocity_pos hK hc hp)))
    (ne_of_gt (velocityTrace_pos (velocity_pos hc hp)))]
  unfold kineticLog
  linarith

/-- Universal actual kinetic payment from a produced current. It does NOT
assert a nonnegative loss at every step. -/
theorem actual_produced_kinetic_payment {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    uniformKL (mass K (bare (ordinary K z) previous))-Real.log 7≤
      kineticLog (velocity (ordinary K z) previous)-kineticLog (nextVelocity K (ordinary K z) previous) := by
  have hc := ordinary_pos hK hz
  have ht := actual_produced_trace_bound hK hz hp
  have hT := velocityTrace_pos (velocity_pos hc hp)
  have hN := velocityTrace_pos (nextVelocity_pos hK hc hp)
  have hratio : velocityTrace (nextVelocity K (ordinary K z) previous)/
      velocityTrace (velocity (ordinary K z) previous)≤7 := (div_le_iff₀ hT).2 ht
  have hl := Real.log_le_log (div_pos hN hT) hratio
  rw [actual_kinetic_work_identity hK hc hp]
  linarith

#print axioms kineticLog_eq_logJ0
#print axioms kineticLog_lower
#print axioms actual_product_KL_gain
#print axioms actual_produced_kinetic_payment
end
end BDRS.ProducedPosterior
