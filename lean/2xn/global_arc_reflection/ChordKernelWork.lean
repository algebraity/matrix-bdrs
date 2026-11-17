import ChordFiniteCalculus

namespace BDRS.GlobalArc
open Set
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Model
variable (P : Model J) (R : RowParameters)

/-- Both TP2 order orientations transport the actual lag loss to the actual output tangent. -/
theorem actual_kernel_weighted_slope (q r z : ℝ)
    (horder : (z≤P.reflection q r ∧ r≤P.arcDiagonal R (P.reflection q r)) ∨
      (P.reflection q r≤z ∧ P.arcDiagonal R (P.reflection q r)≤r)) :
    P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.tangentKernel z (P.arcDiagonal R (P.reflection q r))≤
      R.correlationRate*P.tangentKernel z r :=by
  let U:=P.reflection q r
  let s:=P.arcDiagonal R U
  let d:=P.arcSlope R U
  let a:=-deriv (P.reflection q) r
  have hd : 0<d :=P.arcSlope_pos R U
  have ha : 0<a :=neg_pos.2 (P.reflection_lag_bounds q r).2
  have hlag : a≤P.tangentKernel U r :=P.actual_lag_kernel_bound q r
  have hdiag : d*P.tangentKernel U s≤R.correlationRate :=P.actual_diagonal_kernel_bound R U
  have htp : P.tangentKernel U r*P.tangentKernel z s≤P.tangentKernel U s*P.tangentKernel z r :=by
    rcases horder with h|h
    · have hh:=P.tangentKernel_tp2 h.1 h.2
      dsimp [U,s] at *
      nlinarith
    · have hh:=P.tangentKernel_tp2 h.1 h.2
      dsimp [U,s] at *
      nlinarith
  change d*a*P.tangentKernel z s≤R.correlationRate*P.tangentKernel z r
  calc
    d*a*P.tangentKernel z s≤d*(P.tangentKernel U r*P.tangentKernel z s) :=by
      have hh:=mul_le_mul_of_nonneg_right hlag (P.tangentKernel_pos z s).le
      have hh':=mul_le_mul_of_nonneg_left hh hd.le
      nlinarith
    _≤d*(P.tangentKernel U s*P.tangentKernel z r) :=mul_le_mul_of_nonneg_left htp hd.le
    _=(d*P.tangentKernel U s)*P.tangentKernel z r :=by ring
    _≤R.correlationRate*P.tangentKernel z r :=
      mul_le_mul_of_nonneg_right hdiag (P.tangentKernel_pos z r).le

lemma chordProjection_le_linear (a b t M : ℝ) (hab : a≤b)
    (hbound : ∀ z∈Icc a b,P.tangentKernel z t≤M) :
    P.chordProjection a b t≤(b-a)*M :=by
  rw [P.chordProjection_integral]
  have hh:=intervalIntegral.integral_mono_on hab
    ((P.tangentKernel_right_continuous t).intervalIntegrable a b)
    (intervalIntegrable_const : IntervalIntegrable (fun _ : ℝ=>M) MeasureTheory.volume a b) hbound
  simpa only [intervalIntegral.integral_const,smul_eq_mul] using hh

lemma chordProjection_ge_linear (a b t M : ℝ) (hab : a≤b)
    (hbound : ∀ z∈Icc a b,M≤P.tangentKernel z t) :
    (b-a)*M≤P.chordProjection a b t :=by
  rw [P.chordProjection_integral]
  have hh:=intervalIntegral.integral_mono_on hab
    (intervalIntegrable_const : IntervalIntegrable (fun _ : ℝ=>M) MeasureTheory.volume a b)
    ((P.tangentKernel_right_continuous t).intervalIntegrable a b) hbound
  simpa only [intervalIntegral.integral_const,smul_eq_mul] using hh

lemma chordProjection_length_comparison_right {r q U : ℝ} (hrq : r≤q) (hqU : q≤U)
    (hlen : U-q≤q-r) : P.chordProjection q U r≤P.chordProjection r q r :=by
  have hupper:=P.chordProjection_le_linear q U r (P.tangentKernel q r) hqU (by
    intro z hz
    rw [P.tangentKernel_symm z r,P.tangentKernel_symm q r]
    exact P.tangentKernel_between r z q (mem_uIcc.mpr (Or.inl ⟨hrq,hz.1⟩)))
  have hlower:=P.chordProjection_ge_linear r q r (P.tangentKernel q r) hrq (by
    intro z hz
    rw [P.tangentKernel_symm q r,P.tangentKernel_symm z r]
    exact P.tangentKernel_between r q z (mem_uIcc.mpr (Or.inl hz)))
  have hh:=mul_le_mul_of_nonneg_right hlen (P.tangentKernel_pos q r).le
  linarith

lemma chordProjection_length_comparison_left {U q r : ℝ} (hUq : U≤q) (hqr : q≤r)
    (hlen : q-U≤r-q) : P.chordProjection U q r≤P.chordProjection q r r :=by
  have hupper:=P.chordProjection_le_linear U q r (P.tangentKernel q r) hUq (by
    intro z hz
    rw [P.tangentKernel_symm z r,P.tangentKernel_symm q r]
    exact P.tangentKernel_between r z q (mem_uIcc.mpr (Or.inr ⟨hz.2,hqr⟩)))
  have hlower:=P.chordProjection_ge_linear q r r (P.tangentKernel q r) hqr (by
    intro z hz
    rw [P.tangentKernel_symm q r,P.tangentKernel_symm z r]
    exact P.tangentKernel_between r q z (mem_uIcc.mpr (Or.inr hz)))
  have hh:=mul_le_mul_of_nonneg_right hlen (P.tangentKernel_pos q r).le
  linarith

/-- Actual TP2 integrates over the full chord, including inward output beyond the matched input. -/
lemma actual_projected_kernel_bound_right (q r : ℝ) (hU : q≤P.reflection q r)
    (hs : r≤P.arcDiagonal R (P.reflection q r)) :
    P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection q (P.reflection q r) (P.arcDiagonal R (P.reflection q r))≤
      R.correlationRate*P.chordProjection q (P.reflection q r) r :=by
  let U:=P.reflection q r
  let s:=P.arcDiagonal R U
  let d:=P.arcSlope R U*(-deriv (P.reflection q) r)
  have hleft : IntervalIntegrable (fun z=>d*P.tangentKernel z s) MeasureTheory.volume q U :=
    (continuous_const.mul (P.tangentKernel_right_continuous s)).intervalIntegrable q U
  have hright : IntervalIntegrable (fun z=>R.correlationRate*P.tangentKernel z r) MeasureTheory.volume q U :=
    (continuous_const.mul (P.tangentKernel_right_continuous r)).intervalIntegrable q U
  have hh:=intervalIntegral.integral_mono_on hU hleft hright (by
    intro z hz
    exact P.actual_kernel_weighted_slope R q r z (Or.inl ⟨hz.2,hs⟩))
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    ←P.chordProjection_integral,←P.chordProjection_integral] at hh
  exact hh

lemma actual_projected_kernel_bound_left (q r : ℝ) (hU : P.reflection q r≤q)
    (hs : P.arcDiagonal R (P.reflection q r)≤r) :
    P.arcSlope R (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection (P.reflection q r) q (P.arcDiagonal R (P.reflection q r))≤
      R.correlationRate*P.chordProjection (P.reflection q r) q r :=by
  let U:=P.reflection q r
  let s:=P.arcDiagonal R U
  let d:=P.arcSlope R U*(-deriv (P.reflection q) r)
  have hleft : IntervalIntegrable (fun z=>d*P.tangentKernel z s) MeasureTheory.volume U q :=
    (continuous_const.mul (P.tangentKernel_right_continuous s)).intervalIntegrable U q
  have hright : IntervalIntegrable (fun z=>R.correlationRate*P.tangentKernel z r) MeasureTheory.volume U q :=
    (continuous_const.mul (P.tangentKernel_right_continuous r)).intervalIntegrable U q
  have hh:=intervalIntegral.integral_mono_on hU hleft hright (by
    intro z hz
    exact P.actual_kernel_weighted_slope R q r z (Or.inr ⟨hz.1,hs⟩))
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    ←P.chordProjection_integral,←P.chordProjection_integral] at hh
  exact hh

#print axioms actual_kernel_weighted_slope
#print axioms chordProjection_length_comparison_right
#print axioms chordProjection_length_comparison_left
#print axioms actual_projected_kernel_bound_right
#print axioms actual_projected_kernel_bound_left
end Model
end
end BDRS.GlobalArc
