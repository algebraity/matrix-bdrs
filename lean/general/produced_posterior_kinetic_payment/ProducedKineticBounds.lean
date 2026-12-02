import ProducedOriginalPayment
import Oscillation

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.AuxiliaryLogDrift BDRS.Oscillation
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

lemma actual_bare_KL_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) : 0≤uniformKL (mass K z) :=
  uniformKL_nonneg (mass_pos hK hz) (mass_sum hK hz)

lemma actual_original_KL_nonneg {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j) (n : ℕ) : 0≤originalKL K C v n := by
  have hp := original_orbit_positive hK (targets_pos hC) (targets_pos hC) hv n
  have hm : (∑ j,targets C j)=∑ j,originalMass K C v n j := by
    unfold originalMass originalAux originalState
    rw [auxiliaryMass_sum hp.1 hp.2]
  exact div_nonneg (relativeEntropy_nonneg (targets_pos hC)
    (auxiliaryMass_pos hp.1 (targets_pos hC) hp.2) hm) hC.le

lemma actual_output_mass_log_osc {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) :
    osc (fun j => Real.log (mass K (ordinary K z) j))≤Real.log 5 := by
  apply osc_le
  intro j k
  rw [←Real.log_div (ne_of_gt (mass_pos hK (ordinary_pos hK hz) j))
    (ne_of_gt (mass_pos hK (ordinary_pos hK hz) k))]
  exact Real.log_le_log (div_pos (mass_pos hK (ordinary_pos hK hz) j)
    (mass_pos hK (ordinary_pos hK hz) k)) (actual_output_mass_ratio hK hz j k)

lemma rowMean_lower {K : Index → Index → ℝ} {current previous : Index → ℝ} {lo : ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j)
    (hR : ∀ j,lo≤velocity current previous j) (i : Index) : lo≤rowMean K current previous i := by
  calc
    lo=(∑ j,rowProb K current i j)*lo := by rw [rowProb_sum hK hc,one_mul]
    _ = ∑ j,rowProb K current i j*lo := Finset.sum_mul _ _ _
    _ ≤_ := Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hR j) (rowProb_pos hK hc i j).le)

lemma harmonic_velocity_lower {K : Index → Index → ℝ} {current previous : Index → ℝ} {lo : ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j)
    (hlo : 0<lo) (hR : ∀ j,lo≤velocity current previous j) (j : Index) :
    lo/mass K current j≤nextVelocity K current previous j := by
  have hden : harmonicDen K current previous j≤mass K current j/lo := by
    unfold harmonicDen mass
    rw [Finset.sum_div]
    exact Finset.sum_le_sum (fun i _ => div_le_div_of_nonneg_left (rowProb_pos hK hc i j).le
      hlo (rowMean_lower hK hc hR i))
  rw [actual_harmonic_velocity hK hc hp]
  have hh := one_div_le_one_div_of_le (harmonicDen_pos hK hc hp j) hden
  simpa only [one_div_div] using hh

lemma positive_three_component_upper {nu : Index → ℝ} (hnu : ∀ j,0<nu j)
    (hs : ∑ j,nu j=3) (j : Index) : nu j≤3 := by
  have hh : nu j≤∑ k,nu k :=
    Finset.single_le_sum (fun k _ => (hnu k).le) (Finset.mem_univ j)
  simpa only [hs] using hh

lemma uniformKL_coordinate_lower {nu : Index → ℝ} (hnu : ∀ j,0<nu j)
    (hs : ∑ j,nu j=3) (j : Index) :
    -Real.log (nu j)/3-(2:ℝ)/3*Real.log 3≤uniformKL nu := by
  have hl (k : Index) : Real.log (nu k)≤Real.log 3 :=
    Real.log_le_log (hnu k) (positive_three_component_upper hnu hs k)
  have h0 := hl 0
  have h1 := hl 1
  have h2 := hl 2
  rw [uniformKL_formula hnu]
  fin_cases j <;> norm_num [Fin.sum_univ_succ] <;> linarith

lemma uniformKL_log_gap {nu : Index → ℝ} (hnu : ∀ j,0<nu j)
    (hs : ∑ j,nu j=3) (j k : Index) :
    Real.log (nu j)-Real.log (nu k)≤3*uniformKL nu+3*Real.log 3 := by
  have hk := uniformKL_coordinate_lower hnu hs k
  have hj := Real.log_le_log (hnu j) (positive_three_component_upper hnu hs j)
  linarith

def logVelocityChange (K : Index → Index → ℝ) (current previous : Index → ℝ) (j : Index) : ℝ :=
  Real.log (nextVelocity K current previous j)-Real.log (velocity current previous j)

lemma actual_velocity_log_change {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) (j : Index) :
    logVelocityChange K current previous j=-Real.log (mass K (bare current previous) j) := by
  unfold logVelocityChange
  rw [←Real.log_div (ne_of_gt (nextVelocity_pos hK hc hp j)) (ne_of_gt (velocity_pos hc hp j)),
    actual_velocity_ratio hK hc hp,one_div,Real.log_inv]

lemma actual_force_change_osc_bound {K : Index → Index → ℝ} {current previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hc : ∀ j,0<current j) (hp : ∀ j,0<previous j) :
    osc (logVelocityChange K current previous)≤
      3*uniformKL (mass K (bare current previous))+3*Real.log 3 := by
  apply osc_le
  intro j k
  rw [actual_velocity_log_change hK hc hp,actual_velocity_log_change hK hc hp]
  have hh := uniformKL_log_gap (mass_pos hK (bare_pos hc hp)) (mass_sum hK (bare_pos hc hp)) k j
  linarith

/-- Force/velocity-CHANGE payment. The incoming velocity amplitude itself
is not substituted for the actual next change. -/
theorem actual_produced_force_payment {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    osc (logVelocityChange K (ordinary K z) previous)/3-Real.log 21≤
      kineticLog (velocity (ordinary K z) previous)-kineticLog (nextVelocity K (ordinary K z) previous) := by
  have hf := actual_force_change_osc_bound hK (ordinary_pos hK hz) hp
  have he := actual_produced_kinetic_payment hK hz hp
  have h21 : Real.log (21:ℝ)=Real.log 3+Real.log 7 := by
    rw [show (21:ℝ)=3*7 by norm_num,Real.log_mul (by norm_num : (3:ℝ)≠0) (by norm_num : (7:ℝ)≠0)]
  linarith

lemma uniformKL_rare_coordinate {nu : Index → ℝ} {eta : ℝ}
    (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) (j : Index)
    (hsmall : nu j≤Real.exp (-3*eta)/3087) : Real.log 7+eta≤uniformKL nu := by
  have hl := Real.log_le_log (hnu j) hsmall
  rw [Real.log_div (ne_of_gt (Real.exp_pos _)) (by norm_num : (3087:ℝ)≠0),Real.log_exp] at hl
  have h3087 : Real.log (3087:ℝ)=2*Real.log 3+3*Real.log 7 := by
    calc
      Real.log (3087:ℝ)=Real.log ((3:ℝ)^2*7^3) := by norm_num
      _ = _ := by
        rw [Real.log_mul (by norm_num : (3:ℝ)^2≠0) (by norm_num : (7:ℝ)^3≠0),Real.log_pow,Real.log_pow]
        norm_num
  have hc := uniformKL_coordinate_lower hnu hs j
  linarith

theorem actual_produced_rare_column_payment {K : Index → Index → ℝ} {z previous : Index → ℝ} {eta : ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) (j : Index)
    (hsmall : mass K (bare (ordinary K z) previous) j≤Real.exp (-3*eta)/3087) :
    eta≤kineticLog (velocity (ordinary K z) previous)-kineticLog (nextVelocity K (ordinary K z) previous) := by
  have hc := ordinary_pos hK hz
  have he := uniformKL_rare_coordinate (mass_pos hK (bare_pos hc hp)) (mass_sum hK (bare_pos hc hp)) j hsmall
  linarith [actual_produced_kinetic_payment hK hz hp]

lemma scalar_finite_signed_ledger (ell entropy : ℕ → ℝ)
    (hlower : ∀ n,Real.log 3≤ell n)
    (hpay : ∀ n,entropy n-Real.log 7≤ell n-ell (n+1)) (s N : ℕ) :
    (∑ t∈Finset.range N,if Real.log 7<entropy (s+t) then entropy (s+t)-Real.log 7 else 0)≤
      ell s-Real.log 3+
        ∑ t∈Finset.range N,if Real.log 7<entropy (s+t) then 0 else max 0 (ell (s+t+1)-ell (s+t)) := by
  have htelescope : ∀ N : ℕ,(∑ t∈Finset.range N,(ell (s+t)-ell (s+t+1)))=ell s-ell (s+N) := by
    intro n
    induction n with
    | zero => simp
    | succ n ih => rw [Finset.sum_range_succ,ih]; simp only [Nat.add_assoc]; ring
  have hpoint (t : ℕ) :
      (if Real.log 7<entropy (s+t) then entropy (s+t)-Real.log 7 else 0)≤
        (ell (s+t)-ell (s+t+1))+
          (if Real.log 7<entropy (s+t) then 0 else max 0 (ell (s+t+1)-ell (s+t))) := by
    by_cases hh : Real.log 7<entropy (s+t)
    · simp only [hh,ite_true,add_zero]
      exact hpay (s+t)
    · simp only [hh,ite_false]
      linarith [le_max_right (0:ℝ) (ell (s+t+1)-ell (s+t))]
  have hsum : (∑ t∈Finset.range N,if Real.log 7<entropy (s+t) then entropy (s+t)-Real.log 7 else 0)≤
      ∑ t∈Finset.range N,((ell (s+t)-ell (s+t+1))+
        (if Real.log 7<entropy (s+t) then 0 else max 0 (ell (s+t+1)-ell (s+t)))) :=
    Finset.sum_le_sum (fun t _ => hpoint t)
  rw [Finset.sum_add_distrib,htelescope] at hsum
  linarith [hlower (s+N)]

/-- Finite actual ORIGINAL ledger. EVERY possible nonfast increase is
charged explicitly; no infinite summability or global decrease is inferred. -/
theorem actual_original_finite_ledger {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j) (s N : ℕ) :
    (∑ t∈Finset.range N,if Real.log 7<originalKL K C v (s+t+1)
      then originalKL K C v (s+t+1)-Real.log 7 else 0)≤
      kineticLog (originalAux K C v (s+1))-Real.log 3+
        ∑ t∈Finset.range N,if Real.log 7<originalKL K C v (s+t+1) then 0
          else max 0 (kineticLog (originalAux K C v (s+t+2))-kineticLog (originalAux K C v (s+t+1))) := by
  apply scalar_finite_signed_ledger (fun n => kineticLog (originalAux K C v (n+1)))
    (fun n => originalKL K C v (n+1))
  · intro n
    have hp := original_orbit_positive hK (targets_pos hC) (targets_pos hC) hv (n+1)
    exact kineticLog_lower hp.2
  · exact fun n => actual_original_uniform_kinetic_payment hK hC hv n

#print axioms actual_original_KL_nonneg
#print axioms actual_output_mass_log_osc
#print axioms harmonic_velocity_lower
#print axioms actual_produced_force_payment
#print axioms actual_produced_rare_column_payment
#print axioms actual_original_finite_ledger
end
end BDRS.ProducedPosterior
