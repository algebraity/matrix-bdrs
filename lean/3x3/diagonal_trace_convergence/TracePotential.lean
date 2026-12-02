import TraceCovariance
import LogPath
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Gradient.Basic

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 500000

def coordinateLinear (j : Index) : Vec →ₗ[ℝ] ℝ where
  toFun x := x j
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
def coordinateCLM (j : Index) : Vec →L[ℝ] ℝ := (coordinateLinear j).toContinuousLinearMap
def vectorCLM : (Index → ℝ) →L[ℝ] Vec :=
  (WithLp.linearEquiv 2 ℝ (Index → ℝ)).symm.toLinearMap.toContinuousLinearMap
def profile (x : Vec) (j : Index) : ℝ := Real.exp (x j)
def potential (K : Index → Index → ℝ) (x : Vec) : ℝ :=
  (∑ i,Real.log (rowDen K (profile x) i))-(∑ j,x j)
def physicalGradient (K : Index → Index → ℝ) (x : Vec) : Vec :=
  vec (fun j => mass K (profile x) j-1)
def physicalHessian (K : Index → Index → ℝ) (x : Vec) : Vec →L[ℝ] Vec :=
  ∑ i,covarianceCLM (rowProb K (profile x) i)

lemma profile_pos (x : Vec) (j : Index) : 0<profile x j := Real.exp_pos _
lemma coordinate_contDiff (j : Index) : ContDiff ℝ 1 (fun x : Vec => x j) := (coordinateCLM j).contDiff
lemma physicalRow_contDiff (K : Index → Index → ℝ) (i : Index) :
    ContDiff ℝ 1 (fun x : Vec => rowDen K (profile x) i) := by
  unfold rowDen profile
  apply ContDiff.sum
  intro j _
  exact contDiff_const.mul ((coordinate_contDiff j).exp)
lemma physicalPosterior_contDiff {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (i j : Index) :
    ContDiff ℝ 1 (fun x : Vec => rowProb K (profile x) i j) := by
  unfold rowProb
  exact (contDiff_const.mul ((coordinate_contDiff j).exp)).div (physicalRow_contDiff K i)
    (fun x => ne_of_gt (rowDen_pos hK (profile_pos x) i))
lemma potential_contDiff {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) :
    ContDiff ℝ 1 (potential K) := by
  unfold potential
  apply ContDiff.sub
  · apply ContDiff.sum
    intro i _
    exact (physicalRow_contDiff K i).log (fun x => ne_of_gt (rowDen_pos hK (profile_pos x) i))
  · exact ContDiff.sum (fun j _ => coordinate_contDiff j)
lemma physicalGradient_contDiff {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) :
    ContDiff ℝ 1 (physicalGradient K) := by
  have hp : ContDiff ℝ 1 (fun x : Vec => fun j : Index => mass K (profile x) j-1) := by
    apply contDiff_pi.2
    intro j
    exact (ContDiff.sum (fun i _ => physicalPosterior_contDiff hK i j)).sub contDiff_const
  exact vectorCLM.contDiff.comp hp

lemma full_derivative_of_lines {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : Vec → F} {x : Vec} {A : Vec →L[ℝ] F}
    (hf : DifferentiableAt ℝ f x)
    (hl : ∀ h : Vec,HasDerivAt (fun t : ℝ => f (x+t • h)) (A h) 0) : HasFDerivAt f A x := by
  have he : fderiv ℝ f x=A := by
    ext h
    have hline : HasDerivAt (fun t : ℝ => x+t • h) h 0 := by
      convert! ((hasDerivAt_id (0:ℝ)).smul_const h).const_add x using 1 <;> simp
    have hh := hf.hasFDerivAt.comp_hasDerivAt_of_eq (0:ℝ) hline (by simp)
    exact hh.unique (hl h)
  rw [←he]
  exact hf.hasFDerivAt

lemma probabilityMean_row (K : Index → Index → ℝ) (z : Index → ℝ) (h : Vec) (i : Index) :
    probabilityMean (rowProb K z i) h=rowChange K z (fun j => h j) i/rowDen K z i := by
  unfold probabilityMean rowChange
  rw [Finset.sum_div]
  apply Finset.sum_congr rfl
  intro j _
  unfold rowProb
  ring
lemma gradient_inner_identity (K : Index → Index → ℝ) (x h : Vec) :
    inner ℝ (physicalGradient K x) h=
      (∑ i,rowChange K (profile x) (fun j => h j) i/rowDen K (profile x) i)-(∑ j,h j) := by
  rw [inner_formula]
  change (∑ j,(mass K (profile x) j-1)*h j)=_
  simp_rw [sub_mul,one_mul]
  rw [Finset.sum_sub_distrib]
  congr 1
  unfold mass
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  exact probabilityMean_row K (profile x) h i

lemma potential_line_derivative {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (x h : Vec) :
    HasDerivAt (fun t : ℝ => potential K (x+t • h)) (inner ℝ (physicalGradient K x) h) 0 := by
  have hexp : expPath (fun j => x j) (fun j => h j) 0=profile x := by
    funext j
    simp [expPath,profile]
  have hlogs (i : Index) := (rowPath_derivative K (fun j => x j) (fun j => h j) 0 i).log
    (ne_of_gt (rowDen_pos hK (fun j => Real.exp_pos _) i))
  have hcoords (j : Index) : HasDerivAt (fun t : ℝ => x j+t*h j) (h j) 0 := by
    simpa using ((hasDerivAt_id (0:ℝ)).mul_const (h j)).const_add (x j)
  have hh := (HasDerivAt.fun_sum (u:=Finset.univ) (fun i _ => hlogs i)).sub
    (HasDerivAt.fun_sum (u:=Finset.univ) (fun j _ => hcoords j))
  rw [hexp] at hh
  rw [←gradient_inner_identity] at hh
  exact hh

theorem actual_potential_hasGradientAt {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x : Vec) : HasGradientAt (potential K) (physicalGradient K x) x := by
  apply full_derivative_of_lines ((potential_contDiff hK).differentiable (by norm_num) x)
  intro h
  exact potential_line_derivative hK x h

lemma posterior_line_derivative {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (x h : Vec) (i j : Index) :
    HasDerivAt (fun t : ℝ => rowProb K (expPath (fun j => x j) (fun j => h j) t) i j)
      (rowProb K (profile x) i j*(h j-probabilityMean (rowProb K (profile x) i) h)) 0 := by
  have hexp : expPath (fun j => x j) (fun j => h j) 0=profile x := by
    funext j
    simp [expPath,profile]
  have hh := ((expPath_derivative (fun j => x j) (fun j => h j) 0 j).const_mul (K i j)).div
    (rowPath_derivative K (fun j => x j) (fun j => h j) 0 i)
    (ne_of_gt (rowDen_pos hK (fun j => Real.exp_pos _) i))
  rw [hexp] at hh
  convert hh using 1
  · rfl
  · rw [probabilityMean_row]
    unfold rowProb
    field_simp [ne_of_gt (rowDen_pos hK (profile_pos x) i)]
    <;> ring

lemma physicalGradient_line_derivative {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x h : Vec) :
    HasDerivAt (fun t : ℝ => physicalGradient K (x+t • h)) (physicalHessian K x h) 0 := by
  have hp : HasDerivAt
      (fun t : ℝ => fun j : Index => mass K (expPath (fun j => x j) (fun j => h j) t) j-1)
      (fun j => ∑ i,rowProb K (profile x) i j*(h j-probabilityMean (rowProb K (profile x) i) h)) 0 := by
    apply hasDerivAt_pi.2
    intro j
    exact (HasDerivAt.fun_sum (fun i _ => posterior_line_derivative hK x h i j)).sub_const 1
  have hv := vectorCLM.hasFDerivAt.comp_hasDerivAt (0:ℝ) hp
  convert hv using 1
  · funext t
    rfl
  · ext j
    change (∑ i,covarianceCLM (rowProb K (profile x) i)) h j=
      ∑ i,rowProb K (profile x) i j*(h j-probabilityMean (rowProb K (profile x) i) h)
    simp only [ContinuousLinearMap.sum_apply]
    rfl

theorem actual_gradient_hasFDerivAt {K : Index → Index → ℝ}
    (hK : ∀ i j,0<K i j) (x : Vec) :
    HasFDerivAt (physicalGradient K) (physicalHessian K x) x :=
  full_derivative_of_lines ((physicalGradient_contDiff hK).differentiable (by norm_num) x)
    (physicalGradient_line_derivative hK x)

lemma hessian_inner (K : Index → Index → ℝ) (x h v : Vec) :
    inner ℝ h (physicalHessian K x v)=∑ i,probabilityCov (rowProb K (profile x) i) h v := by
  unfold physicalHessian
  rw [ContinuousLinearMap.sum_apply,inner_sum]
  simp_rw [covariance_inner]
lemma hessian_quadratic (K : Index → Index → ℝ) (x h : Vec) :
    inner ℝ h (physicalHessian K x h)=∑ i,probabilityVariance (rowProb K (profile x) i) h :=
  hessian_inner K x h h
lemma physicalGradient_mean_zero {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j) (x : Vec) :
    MeanZero (physicalGradient K x) := by
  change (∑ j,(mass K (profile x) j-1))=0
  rw [Finset.sum_sub_distrib,mass_sum hK (profile_pos x)]
  norm_num
lemma potential_nonneg {K : Index → Index → ℝ} (hK : ∀ i j,0<K i j)
    (hdiag : ∀ i,K i i=1) (x : Vec) : 0≤potential K x := by
  unfold potential
  rw [←Finset.sum_sub_distrib]
  apply Finset.sum_nonneg
  intro i _
  have hh : profile x i≤rowDen K (profile x) i := by
    change profile x i≤∑ j,K i j*profile x j
    have hh := Finset.single_le_sum (fun j _ => (mul_pos (hK i j) (profile_pos x j)).le) (Finset.mem_univ i)
    simpa only [hdiag,one_mul] using hh
  have hl := Real.log_le_log (profile_pos x i) hh
  change Real.log (Real.exp (x i))≤_ at hl
  rw [Real.log_exp] at hl
  linarith

#print axioms actual_potential_hasGradientAt
#print axioms actual_gradient_hasFDerivAt
#print axioms potential_nonneg
end
end BDRS.DiagonalTrace
