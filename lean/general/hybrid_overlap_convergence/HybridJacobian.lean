import SharpFactors
import CombinedLogPath
import GlobalConvergence

namespace BDRS.HybridOverlap
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.MarginalOverlap BDRS.ColumnOverlap BDRS.Oscillation
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def hybridRate (r : I → ℝ) (c : J → ℝ) (spread : I → I → ℝ)
    (lower upper : J → J → ℝ) (g : ℝ) : ℝ :=
  factorRate g (overlapWeight r spread)*factorRate g (columnWeight c lower upper)

lemma rowProb_cross {K : I → J → ℝ} {z : J → ℝ} {g : ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hcross : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (i l : I) (j h : J) :
    rowProb K z i j*rowProb K z l h ≤ g^2*rowProb K z l j*rowProb K z i h := by
  have hdᵢ := rowDen_pos hK hz i
  have hdₗ := rowDen_pos hK hz l
  have hf : 0 ≤ z j*z h/(rowDen K z i*rowDen K z l) :=
    div_nonneg (mul_nonneg (hz j).le (hz h).le) (mul_nonneg hdᵢ.le hdₗ.le)
  have hh := mul_le_mul_of_nonneg_right (hcross i l j h) hf
  convert hh using 1 <;> unfold rowProb <;>
    field_simp [ne_of_gt hdᵢ,ne_of_gt hdₗ] <;> ring

lemma posterior_cross {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ} {g : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j)
    (hcross : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (j l : J) (i k : I) :
    posterior r (rowProb K z) i j*posterior r (rowProb K z) k l ≤
      g^2*posterior r (rowProb K z) k j*posterior r (rowProb K z) i l := by
  have hdᵢ := rowDen_pos hK hz i
  have hdₖ := rowDen_pos hK hz k
  have hdⱼ := colDen_pos hK hr hz j
  have hdₗ := colDen_pos hK hr hz l
  have hf : 0 ≤ r i*r k/(rowDen K z i*rowDen K z k*colDen K r z j*colDen K r z l) :=
    div_nonneg (mul_nonneg (hr i).le (hr k).le)
      (mul_nonneg (mul_nonneg (mul_nonneg hdᵢ.le hdₖ.le) hdⱼ.le) hdₗ.le)
  have hh := mul_le_mul_of_nonneg_right (hcross i k j l) hf
  simp only [posterior_rowProb hK hr hz]
  convert hh using 1 <;>
    field_simp [ne_of_gt hdᵢ,ne_of_gt hdₖ,ne_of_gt hdⱼ,ne_of_gt hdₗ] <;> ring

/-- The sharp/common minima apply separately to the actual two Sinkhorn derivative factors. -/
theorem hybrid_jacobian_osc {K : I → J → ℝ} {r : I → ℝ} {c w v : J → ℝ}
    {spread : I → I → ℝ} {lower upper : J → J → ℝ} {g : ℝ} (j0 : J)
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hs : ∀ l i, 0 < spread l i)
    (hrowcross : ∀ l i j h, K l j*K i h ≤ spread l i*K i j*K l h)
    (hlopos : ∀ j h, 0 < lower j h) (hhipos : ∀ j h, 0 < upper j h)
    (hhi : ∀ i j h, K i j ≤ upper j h*K i h)
    (hg : 1 ≤ g) (hcross : ∀ i l j h, K i j*K l h ≤ g^2*K l j*K i h)
    (hw : w ∈ inputBox j0 (imageLo c upper) (imageHi c lower)) :
    osc (fun j => ∑ h, jacobianRows (rowProb K (fun j => Real.exp (w j)))
      (posterior r (rowProb K (fun j => Real.exp (w j)))) j h*v h) ≤
      hybridRate r c spread lower upper g*osc v := by
  have hz : ∀ j, 0 < Real.exp (w j) := fun j => Real.exp_pos _
  have hA := rowProb_pos hK hz
  have hpi : ∀ i j, 0 < posterior r (rowProb K (fun j => Real.exp (w j))) i j := by
    intro i j
    unfold posterior
    exact div_pos (mul_pos (hr i) (hA i j))
      (Finset.sum_pos (fun k _ => mul_pos (hr k) (hA k j)) Finset.univ_nonempty)
  apply factored_hybrid_osc (fun i j => (hA i j).le) (rowProb_sum hK hz)
    (fun i j => (hpi i j).le) (posterior_sum hr hA) hg
    (rowProb_cross hK hz hcross) (posterior_cross hK hr hz hcross)
    (fun i h => rowProb_column_lower j0 hK hc hlopos hhipos hhi hw i h)
    (posterior_lower hr hA hs (rowProb_spread hK hz hrowcross))
    (overlap_sum_le_one hK hr hs hrowcross)

#print axioms rowProb_cross
#print axioms posterior_cross
#print axioms hybrid_jacobian_osc
end
end BDRS.HybridOverlap
