import TracePhysicalPrior

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 350000

def traceStorage (A : ℝ) (R : Index → ℝ) : ℝ := Real.log A-(1:ℝ)/3*∑ j,Real.log (R j)
def gammaFromInput (K : Index → Index → ℝ) (z previous : Index → ℝ) : ℝ :=
  traceStorage (priorTrace K (physicalPrior K z) previous) (velocity (ordinary K z) previous)

lemma traceStorage_lower {A : ℝ} {R : Index → ℝ} (hR : ∀ j,0<R j)
    (hA : velocityTrace R≤A) : Real.log 3≤traceStorage A R := by
  have hh := Real.log_le_log (velocityTrace_pos hR) hA
  have hl := kineticLog_lower hR
  unfold traceStorage kineticLog at *
  linarith
lemma actual_gamma_lower {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1)
    (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) : Real.log 3≤gammaFromInput K z previous := by
  apply traceStorage_lower (velocity_pos (ordinary_pos hK hz) hp)
  exact priorTrace_ge_velocity hK hdiag (physicalPrior_pos hK hz) hp

/-- The FULL actual entropy, not half of it, enters the exact delayed work law. -/
lemma actual_gamma_work {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    gammaFromInput K z previous-
        gammaFromInput K (bare (ordinary K z) previous) (ordinary K z)=
      uniformKL (mass K (bare (ordinary K z) previous))-
        Real.log (priorTrace K (physicalPrior K (bare (ordinary K z) previous)) (ordinary K z)/
          priorTrace K (physicalPrior K z) previous) := by
  have hc := ordinary_pos hK hz
  have ha := priorTrace_pos (K:=K) (physicalPrior_pos hK hz) hp
  have hb := priorTrace_pos (K:=K) (physicalPrior_pos hK (bare_pos hc hp)) hc
  have hh := actual_mean_log_velocity_gain hK hc hp
  rw [Real.log_div (ne_of_gt hb) (ne_of_gt ha)]
  unfold gammaFromInput traceStorage
  dsimp only [nextVelocity] at hh
  dsimp only [velocity]
  dsimp only [velocity] at hh
  linarith

theorem actual_gamma_payment {K : Index → Index → ℝ} {z previous : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hz : ∀ j,0<z j) (hp : ∀ j,0<previous j) :
    uniformKL (mass K (bare (ordinary K z) previous))-4*chi K≤
      gammaFromInput K z previous-
        gammaFromInput K (bare (ordinary K z) previous) (ordinary K z) := by
  have hc := ordinary_pos hK hz
  have ha := priorTrace_pos (K:=K) (physicalPrior_pos hK hz) hp
  have hb := priorTrace_pos (K:=K) (physicalPrior_pos hK (bare_pos hc hp)) hc
  have hg := actual_trace_growth hK hdiag hcrit hz hp
  rw [nextTrace_as_physical hK hc hp] at hg
  have hratio : priorTrace K (physicalPrior K (bare (ordinary K z) previous)) (ordinary K z)/
      priorTrace K (physicalPrior K z) previous≤1+4*chi K := (div_le_iff₀ ha).2 hg
  have hlog := Real.log_le_log (div_pos hb ha) hratio
  have hsmall : Real.log (1+4*chi K)≤4*chi K := by
    have hh := Real.log_le_sub_one_of_pos (by linarith [chi_pos hK] : 0<1+4*chi K)
    linarith
  rw [actual_gamma_work hK hz hp]
  linarith

def historyGamma (K : Index → Index → ℝ) (Q : ℕ → Index → ℝ) (k : ℕ) : ℝ :=
  gammaFromInput K (extrap Q k) (Q (k+1))

lemma actual_history_gamma_lower {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hQ : ∀ k j,0<Q k j) (k : ℕ) :
    Real.log 3≤historyGamma K Q k :=
  actual_gamma_lower hK hdiag (bare_pos (hQ (k+1)) (hQ k)) (hQ (k+1))

/-- Trace index k is paper-current k+2 and original time k+1. -/
theorem actual_history_gamma_payment {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j)
    (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) (k : ℕ) :
    uniformKL (mass K (extrap Q (k+1)))-4*chi K≤historyGamma K Q k-historyGamma K Q (k+1) := by
  have hz : ∀ j,0<extrap Q k j := bare_pos (hQ (k+1)) (hQ k)
  have hh := actual_gamma_payment (z:=extrap Q k) hK hdiag hcrit hz (hQ (k+1))
  have he : ordinary K (extrap Q k)=Q (k+2) := funext (hrec k)
  rw [he] at hh
  exact hh

#print axioms actual_gamma_lower
#print axioms actual_gamma_work
#print axioms actual_gamma_payment
#print axioms actual_history_gamma_payment
end
end BDRS.DiagonalTrace
