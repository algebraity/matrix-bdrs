import MixedArcResponse
import ChordKernelWork

namespace BDRS.RankTwoArc
open BDRS.GlobalArc BDRS.GlobalArc.Model Set
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [DecidableEq J]
namespace Response
variable (R : Response) (P : GlobalArc.Model J)

/-- Both TP2 order orientations transport the actual lag loss to the actual output tangent. -/
theorem actual_kernel_weighted_slope (q r z : ℝ)
    (horder : (z≤P.reflection q r ∧ r≤R.arcDiagonal P (P.reflection q r)) ∨
      (P.reflection q r≤z ∧ R.arcDiagonal P (P.reflection q r)≤r)) :
    R.arcSlope P (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.tangentKernel z (R.arcDiagonal P (P.reflection q r))≤
      R.correlationRate*P.tangentKernel z r :=by
  let U:=P.reflection q r
  let s:=R.arcDiagonal P U
  let d:=R.arcSlope P U
  let a:=-deriv (P.reflection q) r
  have hd : 0<d :=R.arcSlope_pos P U
  have ha : 0<a :=neg_pos.2 (P.reflection_lag_bounds q r).2
  have hlag : a≤P.tangentKernel U r :=P.actual_lag_kernel_bound q r
  have hdiag : d*P.tangentKernel U s≤R.correlationRate :=R.actual_diagonal_kernel_bound P U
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

/-- Actual TP2 integrates over the full chord, including inward output beyond the matched input. -/
lemma actual_projected_kernel_bound_right (q r : ℝ) (hU : q≤P.reflection q r)
    (hs : r≤R.arcDiagonal P (P.reflection q r)) :
    R.arcSlope P (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection q (P.reflection q r) (R.arcDiagonal P (P.reflection q r))≤
      R.correlationRate*P.chordProjection q (P.reflection q r) r :=by
  let U:=P.reflection q r
  let s:=R.arcDiagonal P U
  let d:=R.arcSlope P U*(-deriv (P.reflection q) r)
  have hleft : IntervalIntegrable (fun z=>d*P.tangentKernel z s) MeasureTheory.volume q U :=
    (continuous_const.mul (P.tangentKernel_right_continuous s)).intervalIntegrable q U
  have hright : IntervalIntegrable (fun z=>R.correlationRate*P.tangentKernel z r) MeasureTheory.volume q U :=
    (continuous_const.mul (P.tangentKernel_right_continuous r)).intervalIntegrable q U
  have hh:=intervalIntegral.integral_mono_on hU hleft hright (by
    intro z hz
    exact R.actual_kernel_weighted_slope P q r z (Or.inl ⟨hz.2,hs⟩))
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    ←P.chordProjection_integral,←P.chordProjection_integral] at hh
  exact hh

lemma actual_projected_kernel_bound_left (q r : ℝ) (hU : P.reflection q r≤q)
    (hs : R.arcDiagonal P (P.reflection q r)≤r) :
    R.arcSlope P (P.reflection q r)*(-deriv (P.reflection q) r)*
        P.chordProjection (P.reflection q r) q (R.arcDiagonal P (P.reflection q r))≤
      R.correlationRate*P.chordProjection (P.reflection q r) q r :=by
  let U:=P.reflection q r
  let s:=R.arcDiagonal P U
  let d:=R.arcSlope P U*(-deriv (P.reflection q) r)
  have hleft : IntervalIntegrable (fun z=>d*P.tangentKernel z s) MeasureTheory.volume U q :=
    (continuous_const.mul (P.tangentKernel_right_continuous s)).intervalIntegrable U q
  have hright : IntervalIntegrable (fun z=>R.correlationRate*P.tangentKernel z r) MeasureTheory.volume U q :=
    (continuous_const.mul (P.tangentKernel_right_continuous r)).intervalIntegrable U q
  have hh:=intervalIntegral.integral_mono_on hU hleft hright (by
    intro z hz
    exact R.actual_kernel_weighted_slope P q r z (Or.inr ⟨hz.1,hs⟩))
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    ←P.chordProjection_integral,←P.chordProjection_integral] at hh
  exact hh

#print axioms actual_kernel_weighted_slope
#print axioms chordProjection_length_comparison_right
#print axioms chordProjection_length_comparison_left
#print axioms actual_projected_kernel_bound_right
#print axioms actual_projected_kernel_bound_left
end Response
end
end BDRS.RankTwoArc
