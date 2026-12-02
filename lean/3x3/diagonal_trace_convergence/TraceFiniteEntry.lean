import TraceDetection

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

lemma finite_payment_sum {gamma entropy : ℕ → ℝ} {e : ℝ}
    (hpay : ∀ k,entropy k-e≤gamma k-gamma (k+1)) (s n : ℕ) :
    (∑ j∈Finset.range n,entropy (s+j))-(n:ℝ)*e≤gamma s-gamma (s+n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Finset.sum_range_succ]
    have ht := hpay (s+n)
    have he : ((n+1:ℕ):ℝ)*e=(n:ℝ)*e+e := by push_cast; ring
    rw [he,show s+(n+1)=s+n+1 by omega]
    linarith

/-- A permanently avoided terminal set would pay the SAME delayed trace a
fixed positive amount every N actual steps, contradicting its lower bound. -/
theorem actual_finite_terminal_entry {K : Index → Index → ℝ} {Q : ℕ → Index → ℝ}
    (hK : ∀ i j,0<K i j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K)
    (hQ : ∀ k j,0<Q k j) (hrec : ∀ k j,ordinary K (extrap Q k) j=Q (k+2) j) :
    ∃ k,actualEnergy K hK hdiag hcrit (tailPair Q k)≤tau := by
  by_contra hnot
  push_neg at hnot
  have hN : (0:ℝ)<(detectionN K:ℝ) := Nat.cast_pos.2 (detectionN_pos K)
  have herror : (detectionN K:ℝ)*(4*chi K)≤detectionD K^2/288 := by
    have hh := mul_le_mul_of_nonneg_right hcrit.2.2 hN.le
    have he : (detectionD K^2/(288*(detectionN K:ℝ)))*(detectionN K:ℝ)=
        detectionD K^2/288 := by field_simp
    rw [he] at hh
    linarith
  let c := detectionD K^2/288
  have hc : 0<c := div_pos (sq_pos_of_pos (detectionD_pos K)) (by norm_num)
  have hblock (s : ℕ) : c≤tailGamma K Q s-tailGamma K Q (s+detectionN K) := by
    have hloss := actual_avoiding_block_entropy hK hdiag hcrit hQ hrec hnot s
    have hpay := finite_payment_sum (tailGamma_payment hK hdiag hcrit hQ hrec)
      s (detectionN K)
    dsimp [c]
    nlinarith [sq_nonneg (detectionD K)]
  have hmany (m : ℕ) : tailGamma K Q (m*detectionN K)≤tailGamma K Q 0-(m:ℝ)*c := by
    induction m with
    | zero => simp
    | succ m ih =>
      have hb := hblock (m*detectionN K)
      rw [Nat.succ_mul]
      push_cast
      linarith
  obtain ⟨m,hm⟩ := exists_nat_gt ((tailGamma K Q 0-Real.log 3)/c)
  have hstrict := (div_lt_iff₀ hc).1 hm
  have hlower := tailGamma_lower hK hdiag hQ (m*detectionN K)
  have hupper := hmany m
  nlinarith

#print axioms finite_payment_sum
#print axioms actual_finite_terminal_entry
end
end BDRS.DiagonalTrace
