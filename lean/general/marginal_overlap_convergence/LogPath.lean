import PosteriorOverlap
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue

namespace BDRS.PosteriorOverlap
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def logMap (K : I → J → ℝ) (r : I → ℝ) (c x : J → ℝ) (j : J) : ℝ :=
  Real.log (c j)-Real.log (colDen K r (fun h => Real.exp (x h)) j)
def expPath (x v : J → ℝ) (t : ℝ) (j : J) : ℝ := Real.exp (x j+t*v j)
def rowChange (K : I → J → ℝ) (z v : J → ℝ) (i : I) : ℝ := ∑ h, K i h*(z h*v h)

lemma posteriorDen_rowProb {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ} (j : J) :
    posteriorDen r (rowProb K z) j = z j*colDen K r z j := by
  unfold posteriorDen rowProb colDen
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

lemma posterior_rowProb {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (i : I) (j : J) :
    posterior r (rowProb K z) i j = r i*K i j/(rowDen K z i*colDen K r z j) := by
  unfold posterior
  rw [posteriorDen_rowProb]
  unfold rowProb
  field_simp [ne_of_gt (hz j),ne_of_gt (rowDen_pos hK hz i),ne_of_gt (colDen_pos hK hr hz j)]
  <;> ring

lemma jacobian_dot_identity {K : I → J → ℝ} {r : I → ℝ} {z v : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (j : J) :
    (∑ h, jacobianRows (rowProb K z) (posterior r (rowProb K z)) j h*v h) =
      (∑ i, K i j*(r i*rowChange K z v i/(rowDen K z i)^2))/colDen K r z j := by
  unfold jacobianRows
  simp_rw [Finset.sum_mul]
  rw [Finset.sum_comm,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  simp only [posterior_rowProb hK hr hz]
  unfold rowChange
  rw [Finset.mul_sum,Finset.sum_div,Finset.mul_sum,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro h _
  unfold rowProb
  field_simp [ne_of_gt (rowDen_pos hK hz i),ne_of_gt (colDen_pos hK hr hz j)]
  <;> ring

lemma expPath_derivative (x v : J → ℝ) (t : ℝ) (j : J) :
    HasDerivAt (fun u => expPath x v u j) (expPath x v t j*v j) t := by
  have h := (Real.hasDerivAt_exp (x j+t*v j)).comp t
    ((hasDerivAt_const t (x j)).add ((hasDerivAt_id t).mul_const (v j)))
  convert h using 1
  · ext u
    rfl
  · simp [expPath]

lemma rowPath_derivative (K : I → J → ℝ) (x v : J → ℝ) (t : ℝ) (i : I) :
    HasDerivAt (fun u => rowDen K (expPath x v u) i) (rowChange K (expPath x v t) v i) t := by
  exact HasDerivAt.fun_sum (fun h _ => (expPath_derivative x v t h).const_mul (K i h))

lemma colPath_derivative {K : I → J → ℝ} {r : I → ℝ} (x v : J → ℝ) (t : ℝ)
    (hK : ∀ i j, 0 < K i j) (j : J) :
    HasDerivAt (fun u => colDen K r (expPath x v u) j)
      (∑ i, K i j*(-r i*rowChange K (expPath x v t) v i/(rowDen K (expPath x v t) i)^2)) t := by
  apply HasDerivAt.fun_sum
  intro i _
  have hd : rowDen K (expPath x v t) i ≠ 0 := ne_of_gt
    (rowDen_pos hK (fun h => Real.exp_pos _) i)
  have h := ((hasDerivAt_const t (r i)).div (rowPath_derivative K x v t i) hd).const_mul (K i j)
  convert h using 1 <;> simp <;> ring

lemma logMap_path_derivative {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (x v : J → ℝ) (t : ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (j : J) :
    HasDerivAt (fun u => logMap K r c (fun h => x h+u*v h) j)
      (∑ h, jacobianRows (rowProb K (expPath x v t))
        (posterior r (rowProb K (expPath x v t))) j h*v h) t := by
  have hz : ∀ h, 0 < expPath x v t h := fun h => Real.exp_pos _
  have hcden := ne_of_gt (colDen_pos hK hr hz j)
  have hd := (hasDerivAt_const t (Real.log (c j))).sub
    ((colPath_derivative x v t hK j).log hcden)
  convert hd using 1
  · rfl
  · rw [jacobian_dot_identity hK hr hz]
    have hneg : (∑ i, K i j*(-r i*rowChange K (expPath x v t) v i/
        (rowDen K (expPath x v t) i)^2)) =
      -(∑ i, K i j*(r i*rowChange K (expPath x v t) v i/
        (rowDen K (expPath x v t) i)^2)) := by
      rw [←Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro i _
      ring
    rw [hneg]
    ring

/-- Global coordinate-difference Lipschitz bound for the actual logarithmic Sinkhorn map. -/
theorem logMap_difference_bound {K : I → J → ℝ} {r : I → ℝ} {c x y : J → ℝ}
    {spread : I → I → ℝ} {lo hi : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hs : ∀ l i, 0 < spread l i)
    (hcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hv : ∀ j, lo ≤ x j-y j ∧ x j-y j ≤ hi) (j l : J) :
    (logMap K r c x j-logMap K r c y j)-(logMap K r c x l-logMap K r c y l) ≤
      (1-∑ i, overlapWeight r spread i)*(hi-lo) := by
  let v : J → ℝ := fun j => x j-y j
  let f : ℝ → ℝ := fun t => logMap K r c (fun h => y h+t*v h) j-
    logMap K r c (fun h => y h+t*v h) l
  have hd : ∀ t, HasDerivAt f
      ((∑ h, jacobianRows (rowProb K (expPath y v t))
          (posterior r (rowProb K (expPath y v t))) j h*v h)-
        (∑ h, jacobianRows (rowProb K (expPath y v t))
          (posterior r (rowProb K (expPath y v t))) l h*v h)) t := by
    intro t
    exact (logMap_path_derivative y v t hK hr j).sub (logMap_path_derivative y v t hK hr l)
  have hbound : ∀ t, deriv f t ≤ (1-∑ i, overlapWeight r spread i)*(hi-lo) := by
    intro t
    rw [(hd t).deriv]
    exact posterior_jacobian_difference_bound hK (fun h => Real.exp_pos _) hr hs hcross hv j l
  have hf : Differentiable ℝ f := fun t => (hd t).differentiableAt
  have h := image_sub_le_mul_sub_of_deriv_le hf hbound (show (0:ℝ) ≤ 1 by norm_num)
  have hzero : (fun h => y h+0*v h) = y := by ext h; ring
  have hone : (fun h => y h+1*v h) = x := by ext h; dsimp [v]; ring
  dsimp [f] at h
  rw [hzero,hone] at h
  norm_num at h
  linarith

#print axioms logMap_difference_bound
end
end BDRS.PosteriorOverlap
