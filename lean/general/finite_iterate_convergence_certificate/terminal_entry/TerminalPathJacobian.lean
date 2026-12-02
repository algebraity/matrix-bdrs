import TerminalJacobianSensitivity

namespace BDRS.CalibrationTerminal
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.RankTwoNeighborhood Set Filter
open scoped BigOperators Topology
noncomputable section
set_option maxHeartbeats 350000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma jacobianRows_path_hasDerivAt
    {A alpha : ℝ → I → J → ℝ} {Ad alphad : I → J → ℝ} {t : ℝ}
    (hA : ∀ i h,HasDerivAt (fun u => A u i h) (Ad i h) t)
    (halpha : ∀ i j,HasDerivAt (fun u => alpha u i j) (alphad i j) t)
    (j h : J) :
    HasDerivAt (fun u => jacobianRows (A u) (alpha u) j h)
      (∑ i,(alphad i j*A t i h+alpha t i j*Ad i h)) t := by
  exact HasDerivAt.fun_sum (fun i _ => (halpha i j).mul (hA i h))

/-- Actual all-input logarithmic Jacobian path derivative, with the uniform
row L1 constant4 derived from SAME probabilities/posteriors. -/
theorem logJacobian_input_path_bound {K : I → J → ℝ} {r : I → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (x v : J → ℝ) (t : ℝ) {eta : ℝ} (hv : ∀ h,|v h|≤eta) :
    ∃ D : J → J → ℝ,
      (∀ j h,HasDerivAt (fun u => logJacobian K r (fun k => x k+u*v k) j h) (D j h) t) ∧
      ∀ j,∑ h,|D j h|≤4*eta := by
  let A : I → J → ℝ := rowProb K (expPath x v t)
  let alpha : I → J → ℝ := posterior r A
  let mu : I → ℝ := fun i => ∑ h,A i h*v h
  let Ad : I → J → ℝ := fun i h => A i h*(v h-mu i)
  let alphad : I → J → ℝ := fun i j => alpha i j*((-mu i)-∑ l,alpha l j*(-mu l))
  have hApos : ∀ i h,0<A i h := rowProb_pos hK (fun _ => Real.exp_pos _)
  have hAsum : ∀ i,∑ h,A i h=1 := rowProb_sum hK (fun _ => Real.exp_pos _)
  have halphapos : ∀ i j,0<alpha i j := fun i j =>
    div_pos (mul_pos (hr i) (hApos i j))
      (Finset.sum_pos (fun l _ => mul_pos (hr l) (hApos l j)) Finset.univ_nonempty)
  have halphasum : ∀ j,∑ i,alpha i j=1 := posterior_sum hr hApos
  have hmu : ∀ i,|mu i|≤eta := fun i =>
    probability_mean_abs_le (fun h => (hApos i h).le) (hAsum i) hv
  have hAd : ∀ i,∑ h,|Ad i h|≤2*eta := fun i =>
    centered_probability_l1_bound (fun h => (hApos i h).le) (hAsum i) hv
  have halphad : ∀ j,∑ i,|alphad i j|≤2*eta := by
    intro j
    exact centered_probability_l1_bound (fun i => (halphapos i j).le) (halphasum j)
      (fun i => by simpa only [abs_neg] using hmu i)
  refine ⟨fun j h => ∑ i,(alphad i j*A i h+alpha i j*Ad i h),?_,?_⟩
  · intro j h
    exact jacobianRows_path_hasDerivAt
      (fun i h => rowProb_input_hasDerivAt hK x v t i h)
      (fun i j => posterior_input_hasDerivAt hK hr x v t i j) j h
  · intro j
    have hh := stochastic_composition_l1_bound (fun i h => (hApos i h).le) hAsum
      (fun i => (halphapos i j).le) (halphasum j) hAd (halphad j)
    convert hh using 1 <;> ring

/-- Relative matrix-entry velocity gives the actual row-probability derivative
at any positive point of the SAME kernel path. -/
lemma rowProb_kernel_hasDerivAt {K : ℝ → I → J → ℝ} {vel : I → J → ℝ}
    {t : ℝ} (hK : ∀ i j,0<K t i j) (z : J → ℝ) (hz : ∀ j,0<z j)
    (hder : ∀ i j,HasDerivAt (fun u => K u i j) (K t i j*vel i j) t)
    (i : I) (j : J) :
    HasDerivAt (fun u => rowProb (K u) z i j)
      (rowProb (K t) z i j*(vel i j-∑ h,rowProb (K t) z i h*vel i h)) t := by
  let a : ℝ → J → ℝ := fun u h => K u i h*z h
  have hden : (∑ h,a t h)≠0 := ne_of_gt (rowDen_pos hK hz i)
  have ha : ∀ h,HasDerivAt (fun u => a u h) (a t h*((0:ℝ)+vel i h)) t := by
    intro h
    convert (hder i h).mul_const (z h) using 1 <;> dsimp [a] <;> ring
  exact normalizedWeights_hasDerivAt hden ha j

lemma posterior_kernel_hasDerivAt {K : ℝ → I → J → ℝ} {r : I → ℝ}
    {vel : I → J → ℝ} {t : ℝ} (hK : ∀ i j,0<K t i j) (hr : ∀ i,0<r i)
    (z : J → ℝ) (hz : ∀ j,0<z j)
    (hder : ∀ i j,HasDerivAt (fun u => K u i j) (K t i j*vel i j) t)
    (i : I) (j : J) :
    let A := rowProb (K t) z
    let alpha := posterior r A
    let g : I → ℝ := fun l => vel l j-∑ h,A l h*vel l h
    HasDerivAt (fun u => posterior r (rowProb (K u) z) i j)
      (alpha i j*(g i-∑ l,alpha l j*g l)) t := by
  dsimp only
  let a : ℝ → I → ℝ := fun u l => r l*rowProb (K u) z l j
  let g : I → ℝ := fun l => vel l j-∑ h,rowProb (K t) z l h*vel l h
  have hApos := rowProb_pos hK hz
  have hden : (∑ l,a t l)≠0 := ne_of_gt (Finset.sum_pos
    (fun l _ => mul_pos (hr l) (hApos l j)) Finset.univ_nonempty)
  have ha : ∀ l,HasDerivAt (fun u => a u l) (a t l*((0:ℝ)+g l)) t := by
    intro l
    convert (rowProb_kernel_hasDerivAt hK z hz hder l j).const_mul (r l) using 1 <;>
      dsimp [a,g] <;> ring
  exact normalizedWeights_hasDerivAt hden ha i

/-- Actual kernel-path Jacobian derivative: relative entry speed eta gives
row L1 speed6eta with no parameter/state reference substitution. -/
theorem logJacobian_kernel_path_bound {K : ℝ → I → J → ℝ} {r : I → ℝ}
    {vel : I → J → ℝ} {t eta : ℝ} (hK : ∀ i j,0<K t i j) (hr : ∀ i,0<r i)
    (w : J → ℝ) (hder : ∀ i j,HasDerivAt (fun u => K u i j) (K t i j*vel i j) t)
    (hv : ∀ i h,|vel i h|≤eta) :
    ∃ D : J → J → ℝ,
      (∀ j h,HasDerivAt (fun u => logJacobian (K u) r w j h) (D j h) t) ∧
      ∀ j,∑ h,|D j h|≤6*eta := by
  let z : J → ℝ := fun h => Real.exp (w h)
  have hz : ∀ h,0<z h := fun _ => Real.exp_pos _
  let A := rowProb (K t) z
  let alpha := posterior r A
  let mu : I → ℝ := fun i => ∑ h,A i h*vel i h
  let Ad : I → J → ℝ := fun i h => A i h*(vel i h-mu i)
  let g : I → J → ℝ := fun i j => vel i j-mu i
  let alphad : I → J → ℝ := fun i j => alpha i j*(g i j-∑ l,alpha l j*g l j)
  have hApos : ∀ i h,0<A i h := rowProb_pos hK hz
  have hAsum : ∀ i,∑ h,A i h=1 := rowProb_sum hK hz
  have halphapos : ∀ i j,0<alpha i j := fun i j =>
    div_pos (mul_pos (hr i) (hApos i j))
      (Finset.sum_pos (fun l _ => mul_pos (hr l) (hApos l j)) Finset.univ_nonempty)
  have halphasum : ∀ j,∑ i,alpha i j=1 := posterior_sum hr hApos
  have hmu : ∀ i,|mu i|≤eta := fun i =>
    probability_mean_abs_le (fun h => (hApos i h).le) (hAsum i) (hv i)
  have hg : ∀ i j,|g i j|≤2*eta := by
    intro i j
    exact (abs_sub _ _).trans (by linarith [hv i j,hmu i])
  have hAd : ∀ i,∑ h,|Ad i h|≤2*eta := fun i =>
    centered_probability_l1_bound (fun h => (hApos i h).le) (hAsum i) (hv i)
  have halphad : ∀ j,∑ i,|alphad i j|≤4*eta := by
    intro j
    have hh := centered_probability_l1_bound (fun i => (halphapos i j).le) (halphasum j)
      (fun i => hg i j)
    convert hh using 1 <;> ring
  refine ⟨fun j h => ∑ i,(alphad i j*A i h+alpha i j*Ad i h),?_,?_⟩
  · intro j h
    exact jacobianRows_path_hasDerivAt
      (fun i h => rowProb_kernel_hasDerivAt hK z hz hder i h)
      (fun i j => posterior_kernel_hasDerivAt hK hr z hz hder i j) j h
  · intro j
    have hh := stochastic_composition_l1_bound (fun i h => (hApos i h).le) hAsum
      (fun i => (halphapos i j).le) (halphasum j) hAd (halphad j)
    convert hh using 1 <;> ring

#print axioms logJacobian_input_path_bound
#print axioms logJacobian_kernel_path_bound
#print axioms rowProb_kernel_hasDerivAt
#print axioms posterior_kernel_hasDerivAt
end
end BDRS.CalibrationTerminal
