import ProducedHistoryPayment
import OriginalAuxiliaryGain

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.AuxiliaryLogDrift
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

def targets (C : ℝ) : Index → ℝ := fun _ => C/3
def originalState (K : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) :=
  (bdrsStep (targets C) (targets C))^[n] (K,v)
def originalAux (K : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) : Index → ℝ :=
  (originalState K C v n).2
def originalMass (K : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) : Index → ℝ :=
  auxiliaryMass (originalState K C v n).1 (targets C) (originalAux K C v n)
def originalKL (K : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) : ℝ :=
  relativeEntropy (targets C) (originalMass K C v n)/C

lemma targets_pos {C : ℝ} (hC : 0<C) (j : Index) : 0<targets C j := div_pos hC (by norm_num)
lemma uniform_response (K : Index → Index → ℝ) {C : ℝ} (hC : 0<C) (z : Index → ℝ) :
    sinkhorn K (targets C) (targets C) z=ordinary K z := by
  have hn : C/3≠0 := ne_of_gt (div_pos hC (by norm_num))
  have hD (j : Index) : colDen K (targets C) z j=(C/3)*colDen K ones z j := by
    unfold colDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    dsimp [targets,ones]
    ring
  funext j
  change (C/3)/colDen K (targets C) z j=1/colDen K ones z j
  rw [hD]
  field_simp

lemma originalAux_succ (K : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) :
    originalAux K C v (n+1)=
      colUpdate (originalState K C v n).1 (targets C) (targets C) (originalAux K C v n) := by
  unfold originalAux originalState
  rw [Function.iterate_succ_apply']
  rfl

lemma original_aux_from_history {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    {Q : ℕ → Index → ℝ} (hK : ∀ i j,0<K i j) (hC : 0<C)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K (targets C) (targets C) (extrap Q n) j=Q (n+2) j)
    (hseed : seed K Q=(K,v)) (n : ℕ) : originalAux K C v n=historyVelocity Q n := by
  cases n with
  | zero =>
    have hh := congrArg Prod.snd hseed
    exact hh.symm
  | succ n =>
    have hh := R3_orbit hK (targets_pos hC) hQ hrec n
    rw [hseed] at hh
    exact congrArg Prod.snd hh

lemma raw_recurrence_of_uniform {K : Index → Index → ℝ} {C : ℝ} {Q : ℕ → Index → ℝ}
    (hC : 0<C)
    (hrec : ∀ n j,sinkhorn K (targets C) (targets C) (extrap Q n) j=Q (n+2) j) :
    ∀ n j,ordinary K (extrap Q n) j=Q (n+2) j := by
  intro n j
  rw [←uniform_response K hC]
  exact hrec n j

/-- The entropy mass is the literal original mass at the SAME original time,
not merely an abstract posterior chosen to have the same total. -/
lemma original_mass_from_history {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    {Q : ℕ → Index → ℝ} (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K (targets C) (targets C) (extrap Q n) j=Q (n+2) j)
    (hseed : seed K Q=(K,v)) (n : ℕ) (j : Index) :
    originalMass K C v n j=(C/3)*mass K (extrap Q n) j := by
  have hp := original_orbit_positive hK (targets_pos hC) (targets_pos hC) hv n
  have hr := auxiliaryMass_original_ratio hp.1 (targets_pos hC) (targets_pos hC) hp.2 j
  change originalMass K C v n j=targets C j*originalAux K C v n j/
    colUpdate (originalState K C v n).1 (targets C) (targets C) (originalAux K C v n) j at hr
  rw [←originalAux_succ] at hr
  have haux := original_aux_from_history hK hC hQ hrec hseed
  rw [haux n,haux (n+1)] at hr
  have hraw := raw_recurrence_of_uniform hC hrec
  have hratio := actual_velocity_ratio hK (hQ (n+1)) (hQ n) j
  rw [history_next_velocity hraw n] at hratio
  have hV : 0<historyVelocity Q n j := velocity_pos (hQ (n+1)) (hQ n) j
  have hN : 0<historyVelocity Q (n+1) j := velocity_pos (hQ (n+1+1)) (hQ (n+1)) j
  have hM : 0<mass K (extrap Q n) j := mass_pos hK (bare_pos (hQ (n+1)) (hQ n)) j
  have hinverse : historyVelocity Q n j/historyVelocity Q (n+1) j=mass K (extrap Q n) j := by
    apply (div_eq_iff (ne_of_gt hN)).2
    have hh := (div_eq_div_iff (ne_of_gt hV) (ne_of_gt hM)).1 hratio
    nlinarith
  calc
    originalMass K C v n j=(C/3)*(historyVelocity Q n j/historyVelocity Q (n+1) j) := by
      rw [hr]
      dsimp [targets]
      ring
    _ = _ := by rw [hinverse]

lemma uniform_entropy_scale {C : ℝ} {nu : Index → ℝ} (hC : 0<C) (hnu : ∀ j,0<nu j) :
    relativeEntropy (targets C) (fun j => (C/3)*nu j)/C=uniformKL nu := by
  have hr (j : Index) : (C/3)/((C/3)*nu j)=1/nu j := by field_simp
  unfold relativeEntropy targets
  simp_rw [hr,one_div,Real.log_inv]
  rw [uniformKL_formula hnu,←Finset.mul_sum,Finset.sum_neg_distrib]
  field_simp
  <;> ring

lemma originalKL_from_history {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    {Q : ℕ → Index → ℝ} (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn K (targets C) (targets C) (extrap Q n) j=Q (n+2) j)
    (hseed : seed K Q=(K,v)) (n : ℕ) :
    originalKL K C v n=uniformKL (mass K (extrap Q n)) := by
  unfold originalKL
  have hm : originalMass K C v n=fun j => (C/3)*mass K (extrap Q n) j :=
    funext (original_mass_from_history hK hC hv hQ hrec hseed n)
  rw [hm]
  exact uniform_entropy_scale hC (mass_pos hK (bare_pos (hQ (n+1)) (hQ n)))

/-- Actual original starts construct their positive history and produced-window
prefix; no cumulative profile is supplied as a final dynamical hypothesis. -/
theorem actual_original_has_produced_history {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j) :
    ∃ Q : ℕ → Index → ℝ,(∀ n j,0<Q n j) ∧
      (∀ n j,ordinary K (extrap Q n) j=Q (n+2) j) ∧ seed K Q=(K,v) ∧
      (∀ n,originalAux K C v n=historyVelocity Q n) ∧
      (∀ n j,(3:ℝ)/7≤mass K (Q (n+2)) j ∧ mass K (Q (n+2)) j≤(15:ℝ)/7) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK (targets_pos hC) (targets_pos hC) hv
  have hraw := raw_recurrence_of_uniform hC hrec
  exact ⟨Q,hQ,hraw,hseed,original_aux_from_history hK hC hQ hrec hseed,
    actual_cumulative_window hK hQ hraw⟩

/-- EVERY positive3x3 original model with uniform original targets obeys
this actual step inequality, beginning at original time1. No convergence,
near-diagonal, rank, contrast, channel or work-budget premise is supplied. -/
theorem actual_original_uniform_kinetic_payment {K : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j) (n : ℕ) :
    originalKL K C v (n+1)-Real.log 7≤
      kineticLog (originalAux K C v (n+1))-kineticLog (originalAux K C v (n+2)) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hK (targets_pos hC) (targets_pos hC) hv
  have hraw := raw_recurrence_of_uniform hC hrec
  have hh := actual_cumulative_payment hK hQ hraw n
  rw [←originalKL_from_history hK hC hv hQ hrec hseed (n+1),
    ←original_aux_from_history hK hC hQ hrec hseed (n+1),
    ←original_aux_from_history hK hC hQ hrec hseed (n+2)] at hh
  exact hh

theorem actual_original_fast_loss {K : Index → Index → ℝ} {C eta : ℝ} {v : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hC : 0<C) (hv : ∀ j,0<v j) (n : ℕ)
    (hfast : Real.log 7+eta≤originalKL K C v (n+1)) :
    eta≤kineticLog (originalAux K C v (n+1))-kineticLog (originalAux K C v (n+2)) := by
  linarith [actual_original_uniform_kinetic_payment hK hC hv n]

#print axioms original_mass_from_history
#print axioms originalKL_from_history
#print axioms actual_original_has_produced_history
#print axioms actual_original_uniform_kinetic_payment
#print axioms actual_original_fast_loss
end
end BDRS.ProducedPosterior
