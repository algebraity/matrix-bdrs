import TraceSoftmax
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

namespace BDRS.DiagonalTrace
open Filter Set MeasureTheory
open scoped Topology
noncomputable section
set_option maxHeartbeats 500000

lemma centeredSoftmax_contDiff : ContDiff ℝ 1 centeredSoftmax := by
  have h3 : ContDiff ℝ 1 (fun x : Vec => (3:ℝ) • softmaxVector x) :=
    (contDiff_const : ContDiff ℝ 1 (fun _ : Vec => (3:ℝ))).smul softmax_contDiff
  exact h3.sub (contDiff_const : ContDiff ℝ 1 (fun _ : Vec => vec BDRS.ProducedPosterior.ones))

/-- Global finite-dimensional Taylor bound. No small-force premise. -/
theorem centeredSoftmax_remainder {g : Vec} (hg : MeanZero g) :
    ‖centeredSoftmax g-g‖≤(9:ℝ)/4*‖g‖^2 := by
  let f : ℝ → Vec := fun t => centeredSoftmax (t • g)-t • g
  have hlineCD : ContDiff ℝ 1 (fun t : ℝ => t • g) := contDiff_id.smul contDiff_const
  have hf : ContDiff ℝ 1 f := (centeredSoftmax_contDiff.comp hlineCD).sub hlineCD
  have hd (t : ℝ) : HasDerivAt f ((3:ℝ) • softmaxDerivative (t • g) g-g) t := by
    have hline : HasDerivAt (fun u : ℝ => u • g) g t := by
      simpa using (hasDerivAt_id t).smul_const g
    have hs := (softmax_hasFDerivAt (t • g)).comp_hasDerivAt t hline
    exact ((HasDerivAt.const_smul (3:ℝ) hs).sub_const (vec BDRS.ProducedPosterior.ones)).sub hline
  have hbase : (3:ℝ) • softmaxDerivative 0 g=g :=
    (softmaxDerivative_zero g).trans (centered_eq_self hg)
  have hbound (t : ℝ) (ht : t∈Icc (0:ℝ) 1) : ‖deriv f t‖≤(9:ℝ)/2*t*‖g‖^2 := by
    have hop : ‖softmaxDerivative (t • g)-softmaxDerivative 0‖≤(3:ℝ)/2*t*‖g‖ := by
      have hh := softmaxDerivative_lipschitz.dist_le_mul (t • g) 0
      simpa [dist_eq_norm,norm_smul,abs_of_nonneg ht.1,mul_assoc] using hh
    have he : (3:ℝ) • softmaxDerivative (t • g) g-g=
        (3:ℝ) • ((softmaxDerivative (t • g)-softmaxDerivative 0) g) := by
      rw [ContinuousLinearMap.sub_apply,smul_sub,hbase]
    rw [(hd t).deriv,he,norm_smul]
    norm_num only [Real.norm_eq_abs]
    have happ : ‖(softmaxDerivative (t • g)-softmaxDerivative 0) g‖≤
        ((3:ℝ)/2*t*‖g‖)*‖g‖ :=
      (ContinuousLinearMap.le_opNorm _ g).trans (mul_le_mul_of_nonneg_right hop (norm_nonneg g))
    calc
      _ ≤3*(((3:ℝ)/2*t*‖g‖)*‖g‖) := mul_le_mul_of_nonneg_left happ (by norm_num)
      _ =_ := by ring
  have hderivCont : Continuous (deriv f) := hf.continuous_deriv (by norm_num)
  have hFTC : (∫ t in (0:ℝ)..1,deriv f t)=f 1-f 0 :=
    intervalIntegral.integral_deriv_eq_sub (fun t _ => (hd t).differentiableAt)
      (hderivCont.intervalIntegrable 0 1)
  have hnormI : ‖∫ t in (0:ℝ)..1,deriv f t‖≤∫ t in (0:ℝ)..1,(9:ℝ)/2*t*‖g‖^2 := by
    apply intervalIntegral.norm_integral_le_of_norm_le (μ:=volume) (by norm_num : (0:ℝ)≤1)
    · exact Filter.Eventually.of_forall (fun t ht => hbound t ⟨ht.1.le,ht.2⟩)
    · exact (by fun_prop : Continuous (fun t : ℝ => (9:ℝ)/2*t*‖g‖^2)).intervalIntegrable 0 1
  have heval : (∫ t in (0:ℝ)..1,(9:ℝ)/2*t*‖g‖^2)=(9:ℝ)/4*‖g‖^2 := by
    rw [intervalIntegral.integral_mul_const,intervalIntegral.integral_const_mul,integral_id]
    norm_num
    <;> ring
  have hf0 : f 0=0 := by simp [f,centeredSoftmax_zero]
  have hf1 : f 1=centeredSoftmax g-g := by simp [f]
  rw [hFTC,hf0,hf1,sub_zero,heval] at hnormI
  exact hnormI

#print axioms centeredSoftmax_remainder
end
end BDRS.DiagonalTrace
