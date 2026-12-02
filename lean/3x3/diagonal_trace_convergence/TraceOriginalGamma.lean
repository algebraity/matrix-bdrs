import TraceGamma
import ProducedOriginalPayment

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

def originalTrace (H : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) : ℝ :=
  (C/3)*∑ j,originalAux H C v n j/(originalState H C v n).1 j j
def originalGamma (H : Index → Index → ℝ) (C : ℝ) (v : Index → ℝ) (n : ℕ) : ℝ :=
  Real.log (originalTrace H C v n)-(1:ℝ)/3*∑ j,Real.log (originalAux H C v n j)

lemma original_trace_from_history {H : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    {Q : ℕ → Index → ℝ} (hH : ∀ i j,0<H i j) (hC : 0<C)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn H (targets C) (targets C) (extrap Q n) j=Q (n+2) j)
    (hseed : seed H Q=(H,v)) (k : ℕ) :
    originalTrace H C v (k+1)=
      priorTrace (rowNormalized H) (physicalPrior (rowNormalized H) (extrap Q k)) (Q (k+1)) := by
  have hz : ∀ j,0<extrap Q k j := bare_pos (hQ (k+1)) (hQ k)
  have hstate := R3_orbit hH (targets_pos hC) hQ hrec k
  rw [hseed] at hstate
  have haux := original_aux_from_history hH hC hQ hrec hseed (k+1)
  have hX (j : Index) : (originalState H C v (k+1)).1 j j=
      (C/3)*H j j*Q (k+2) j/rowDen H (extrap Q k) j := by
    change (((bdrsStep (targets C) (targets C))^[k+1] (H,v)).1) j j=_
    rw [hstate]
    change scaledOutput H (targets C) (targets C) (extrap Q k) j j=_
    unfold scaledOutput
    rw [hrec]
    rfl
  unfold originalTrace
  rw [Finset.mul_sum,priorTrace_physical (rowNormalized_pos hH) hz (hQ (k+1))]
  apply Finset.sum_congr rfl
  intro j _
  rw [haux,hX,rowDen_rowNormalized]
  change (C/3)*(Q (k+2) j/Q (k+1) j/
      ((C/3)*H j j*Q (k+2) j/rowDen H (extrap Q k) j))=
    (rowDen H (extrap Q k) j/H j j)/Q (k+1) j
  field_simp [ne_of_gt hC,ne_of_gt (hH j j),ne_of_gt (hQ (k+2) j),
    ne_of_gt (hQ (k+1) j),ne_of_gt (rowDen_pos hH hz j)]
  <;> ring

lemma original_gamma_from_history {H : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    {Q : ℕ → Index → ℝ} (hH : ∀ i j,0<H i j) (hC : 0<C)
    (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,sinkhorn H (targets C) (targets C) (extrap Q n) j=Q (n+2) j)
    (hseed : seed H Q=(H,v)) (k : ℕ) :
    originalGamma H C v (k+1)=historyGamma (rowNormalized H) Q k := by
  have hraw := raw_recurrence_of_uniform hC hrec
  have hR : velocity (ordinary (rowNormalized H) (extrap Q k)) (Q (k+1))=
      originalAux H C v (k+1) := by
    rw [ordinary_rowNormalized (z:=extrap Q k) hH (bare_pos (hQ (k+1)) (hQ k)),
      original_aux_from_history hH hC hQ hrec hseed (k+1)]
    funext j
    change ordinary H (extrap Q k) j/Q (k+1) j=Q (k+2) j/Q (k+1) j
    rw [hraw]
  unfold originalGamma historyGamma gammaFromInput traceStorage
  rw [original_trace_from_history hH hC hQ hrec hseed k,hR]

/-- Literal ORIGINAL matrix/auxiliary delayed trace law, after the honest first
matrix-output prefix. No hypothetical past or independent channel is used. -/
theorem actual_original_delayed_trace_payment {H : Index → Index → ℝ} {C : ℝ} {v : Index → ℝ}
    (hH : ∀ i j,0<H i j) (hC : 0<C) (hv : ∀ j,0<v j)
    (hcrit : EntryCriterion (rowNormalized H)) (k : ℕ) :
    Real.log 3≤originalGamma H C v (k+1) ∧
      originalKL H C v (k+1)-4*chi (rowNormalized H)≤
        originalGamma H C v (k+1)-originalGamma H C v (k+2) := by
  obtain ⟨Q,hQ,hrec,hseed⟩ := original_has_recurrence hH (targets_pos hC) (targets_pos hC) hv
  have hraw := raw_recurrence_of_uniform hC hrec
  have hnormrec (n : ℕ) (j : Index) : ordinary (rowNormalized H) (extrap Q n) j=Q (n+2) j := by
    rw [ordinary_rowNormalized (z:=extrap Q n) hH (bare_pos (hQ (n+1)) (hQ n))]
    exact hraw n j
  have hpos := rowNormalized_pos hH
  have hdiag := rowNormalized_diag hH
  constructor
  · rw [original_gamma_from_history hH hC hQ hrec hseed k]
    exact actual_history_gamma_lower hpos hdiag hQ k
  · rw [originalKL_from_history hH hC hv hQ hrec hseed (k+1),
      original_gamma_from_history hH hC hQ hrec hseed k,
      show k+2=(k+1)+1 by omega,
      original_gamma_from_history hH hC hQ hrec hseed (k+1)]
    have hp := actual_history_gamma_payment hpos hdiag hcrit hQ hnormrec k
    have hm : mass H (extrap Q (k+1))=mass (rowNormalized H) (extrap Q (k+1)) :=
      (funext (mass_rowNormalized hH (bare_pos (hQ (k+2)) (hQ (k+1))))).symm
    rw [hm]
    exact hp

#print axioms original_trace_from_history
#print axioms original_gamma_from_history
#print axioms actual_original_delayed_trace_payment
end
end BDRS.DiagonalTrace
