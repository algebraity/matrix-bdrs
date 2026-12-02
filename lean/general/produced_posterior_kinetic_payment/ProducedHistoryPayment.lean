import ProducedKineticEntropy
import ProjectiveReduction

namespace BDRS.ProducedPosterior
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 250000

def history (K : Index → Index → ℝ) (a b : Index → ℝ) : ℕ → Index → ℝ :=
  recurrence K ones ones a b
def historyVelocity (Q : ℕ → Index → ℝ) (n : ℕ) : Index → ℝ := velocity (Q (n+1)) (Q n)

lemma history_pos {K : Index → Index → ℝ} {a b : Index → ℝ}
    (hK : ∀ i j,0<K i j) (ha : ∀ j,0<a j) (hb : ∀ j,0<b j) :
    ∀ n j,0<history K a b n j := recurrence_positive hK ones_pos ones_pos ha hb
lemma history_recurrence (K : Index → Index → ℝ) (a b : Index → ℝ) (n : ℕ) (j : Index) :
    ordinary K (extrap (history K a b) n) j=history K a b (n+2) j :=
  recurrence_relation K ones ones a b n j

lemma history_next_velocity {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hrec : ∀ n j,ordinary K (extrap Q n) j=Q (n+2) j) (n : ℕ) :
    nextVelocity K (Q (n+1)) (Q n)=historyVelocity Q (n+1) := by
  funext j
  change ordinary K (extrap Q n) j/Q (n+1) j=Q (n+1+1) j/Q (n+1) j
  rw [hrec]

lemma actual_cumulative_window {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary K (extrap Q n) j=Q (n+2) j) (n : ℕ) (j : Index) :
    (3:ℝ)/7≤mass K (Q (n+2)) j ∧ mass K (Q (n+2)) j≤(15:ℝ)/7 := by
  have hz : ∀ j,0<extrap Q n j := bare_pos (hQ (n+1)) (hQ n)
  have he : ordinary K (extrap Q n)=Q (n+2) := funext (hrec n)
  rw [←he]
  exact actual_output_mass_window hK hz j

lemma actual_cumulative_payment {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary K (extrap Q n) j=Q (n+2) j) (n : ℕ) :
    uniformKL (mass K (extrap Q (n+1)))-Real.log 7≤
      kineticLog (historyVelocity Q (n+1))-kineticLog (historyVelocity Q (n+2)) := by
  have hz : ∀ j,0<extrap Q n j := bare_pos (hQ (n+1)) (hQ n)
  have he : ordinary K (extrap Q n)=Q (n+2) := funext (hrec n)
  have hp := actual_produced_kinetic_payment hK hz (hQ (n+1))
  rw [he] at hp
  have hn := history_next_velocity hrec (n+1)
  rw [hn] at hp
  exact hp

/-- EVERY positive initial pair is constructed by the actual SAME-kernel
recurrence. Current Q(n+2) is produced; this does not assume it at Q1. -/
theorem actual_constructed_history_window {K : Index → Index → ℝ} {a b : Index → ℝ}
    (hK : ∀ i j,0<K i j) (ha : ∀ j,0<a j) (hb : ∀ j,0<b j) (n : ℕ) (j : Index) :
    (3:ℝ)/7≤mass K (history K a b (n+2)) j ∧
      mass K (history K a b (n+2)) j≤(15:ℝ)/7 :=
  actual_cumulative_window hK (history_pos hK ha hb) (history_recurrence K a b) n j

/-- Actual kinetic law from arbitrary positive pair starts. Internal n+1
means paper-current index n+2: the produced prefix is explicit. -/
theorem actual_constructed_history_payment {K : Index → Index → ℝ} {a b : Index → ℝ}
    (hK : ∀ i j,0<K i j) (ha : ∀ j,0<a j) (hb : ∀ j,0<b j) (n : ℕ) :
    uniformKL (mass K (extrap (history K a b) (n+1)))-Real.log 7≤
      kineticLog (historyVelocity (history K a b) (n+1))-
        kineticLog (historyVelocity (history K a b) (n+2)) :=
  actual_cumulative_payment hK (history_pos hK ha hb) (history_recurrence K a b) n

#print axioms actual_constructed_history_window
#print axioms actual_constructed_history_payment
end
end BDRS.ProducedPosterior
