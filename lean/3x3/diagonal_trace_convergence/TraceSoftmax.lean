import TraceCovarianceOperator

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 400000

def flatKernel : Index → Index → ℝ := fun _ _ => 1
def softmaxRow (x : Vec) : Index → ℝ := rowProb flatKernel (profile x) 0
def softmaxVector (x : Vec) : Vec := vec (softmaxRow x)
def centeredSoftmax (x : Vec) : Vec := (3:ℝ) • softmaxVector x-vec ones
def softmaxDerivative (x : Vec) : Vec →L[ℝ] Vec := covarianceCLM (softmaxRow x)

lemma flatKernel_pos (i j : Index) : 0<flatKernel i j := by norm_num [flatKernel]
lemma softmaxRow_pos (x : Vec) (j : Index) : 0<softmaxRow x j := rowProb_pos flatKernel_pos (profile_pos x) 0 j
lemma softmaxRow_sum (x : Vec) : ∑ j,softmaxRow x j=1 := rowProb_sum flatKernel_pos (profile_pos x) 0
lemma softmax_contDiff : ContDiff ℝ 1 softmaxVector := by
  exact vectorCLM.contDiff.comp (contDiff_pi.2 (fun j => physicalPosterior_contDiff flatKernel_pos 0 j))
lemma softmax_line_derivative (x h : Vec) :
    HasDerivAt (fun t : ℝ => softmaxVector (x+t • h)) (softmaxDerivative x h) 0 := by
  have hp : HasDerivAt
      (fun t : ℝ => fun j : Index => rowProb flatKernel (expPath (fun j => x j) (fun j => h j) t) 0 j)
      (fun j => softmaxRow x j*(h j-probabilityMean (softmaxRow x) h)) 0 := by
    exact hasDerivAt_pi.2 (fun j => posterior_line_derivative flatKernel_pos x h 0 j)
  have hv := vectorCLM.hasFDerivAt.comp_hasDerivAt (0:ℝ) hp
  convert hv using 1
  · funext t
    rfl
  · rfl
lemma softmax_hasFDerivAt (x : Vec) : HasFDerivAt softmaxVector (softmaxDerivative x) x :=
  full_derivative_of_lines (softmax_contDiff.differentiable (by norm_num) x) (softmax_line_derivative x)
theorem softmax_lipschitz : LipschitzWith (1/2) softmaxVector := by
  apply lipschitzWith_of_nnnorm_fderiv_le (softmax_contDiff.differentiable (by norm_num))
  intro x
  rw [(softmax_hasFDerivAt x).fderiv]
  exact_mod_cast covariance_operator_norm_half (fun j => (softmaxRow_pos x j).le) (softmaxRow_sum x)
theorem softmaxDerivative_lipschitz : LipschitzWith (3/2) softmaxDerivative := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  have hc := covariance_difference_operator_norm (fun j => (softmaxRow_pos x j).le)
    (fun j => (softmaxRow_pos y j).le) (softmaxRow_sum x) (softmaxRow_sum y)
  have hs := softmax_lipschitz.dist_le_mul x y
  simp only [dist_eq_norm,NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat] at hs ⊢
  change ‖softmaxDerivative x-softmaxDerivative y‖≤(3:ℝ)/2*‖x-y‖
  change ‖softmaxDerivative x-softmaxDerivative y‖≤3*‖softmaxVector x-softmaxVector y‖ at hc
  linarith

lemma softmaxRow_zero (j : Index) : softmaxRow 0 j=(1:ℝ)/3 := by
  norm_num [softmaxRow,rowProb,flatKernel,profile,rowDen,Fin.sum_univ_three]
lemma centeredSoftmax_zero : centeredSoftmax 0=0 := by
  ext j
  change 3*softmaxRow 0 j-1=0
  rw [softmaxRow_zero]
  ring
lemma softmaxDerivative_zero (h : Vec) : (3:ℝ) • softmaxDerivative 0 h=centered h := by
  ext j
  change 3*(softmaxRow 0 j*(h j-probabilityMean (softmaxRow 0) h))=h j-mean h
  simp_rw [softmaxRow_zero]
  unfold probabilityMean mean
  simp_rw [softmaxRow_zero]
  rw [←Finset.mul_sum]
  ring

lemma softmax_centeredLog {nu : Index → ℝ} (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) (j : Index) :
    softmaxRow (centeredLog nu) j=nu j/3 := by
  have hprofile (k : Index) : profile (centeredLog nu) k=nu k/Real.exp (mean (rawLog nu)) := by
    change Real.exp (Real.log (nu k)-mean (rawLog nu))=_
    rw [Real.exp_sub,Real.exp_log (hnu k)]
  have hden : rowDen flatKernel (profile (centeredLog nu)) 0=3/Real.exp (mean (rawLog nu)) := by
    unfold rowDen flatKernel
    simp_rw [one_mul,hprofile]
    rw [←Finset.sum_div,hs]
  unfold softmaxRow rowProb
  rw [hprofile,hden]
  dsimp [flatKernel]
  field_simp [ne_of_gt (Real.exp_pos (mean (rawLog nu)))]
lemma centeredSoftmax_centeredLog {nu : Index → ℝ} (hnu : ∀ j,0<nu j) (hs : ∑ j,nu j=3) :
    centeredSoftmax (centeredLog nu)=vec (fun j => nu j-1) := by
  ext j
  change 3*softmaxRow (centeredLog nu) j-1=nu j-1
  rw [softmax_centeredLog hnu hs]
  ring

#print axioms softmax_lipschitz
#print axioms softmaxDerivative_lipschitz
#print axioms centeredSoftmax_centeredLog
end
end BDRS.DiagonalTrace
