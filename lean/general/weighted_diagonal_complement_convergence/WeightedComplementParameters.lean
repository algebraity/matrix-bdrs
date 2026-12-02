import WeightedResponse

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def minusKernel (c : I → ℝ) (a : ℝ) : I → I → ℝ := kernel c (-a)
/- The ordinary geometry uses unit targets. Common original mass cancels exactly. -/
def ordinary (c : I → ℝ) (a : ℝ) (x : I → ℝ) : I → ℝ :=
  sinkhorn (minusKernel c a) c c x
def den (c : I → ℝ) (a : ℝ) (x : I → ℝ) (i : I) : ℝ := mean c x-a*x i
def recip (c : I → ℝ) (a : ℝ) (x : I → ℝ) : ℝ := mean c (fun i=>1/den c a x i)

lemma minusKernel_pos {c : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (i j : I) : 0<minusKernel c a i j := by
  unfold minusKernel kernel
  split_ifs with h
  · subst j; linarith [ha i]
  · simpa using hc j

lemma den_eq_rowDen (c x : I → ℝ) (a : ℝ) (i : I) :
    den c a x i=rowDen (minusKernel c a) x i := by
  rw [minusKernel,kernel_rowDen]
  unfold den
  ring

lemma den_pos {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (i : I) : 0<den c a x i := by
  rw [den_eq_rowDen]
  exact rowDen_pos (minusKernel_pos hc ha) hx i

lemma colDen_formula (c x : I → ℝ) (a C : ℝ) (j : I) :
    colDen (minusKernel c a) (fun i=>C*c i) x j=C*c j*(recip c a x-a/den c a x j) := by
  rw [minusKernel,kernel_colDen]
  have hW : responseWeight c (-a) x=recip c a x := by
    unfold responseWeight recip rowReciprocal
    exact mean_congr fun i=>by rw [kernel_rowDen]; unfold den; congr 2; ring
  rw [hW]
  rw [rowReciprocal,kernel_rowDen]
  have he : mean c x + -a*x j=den c a x j := by unfold den; ring
  rw [he]
  ring

lemma response_den_pos {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (j : I) :
    0<recip c a x-a/den c a x j := by
  have hh:=colDen_pos (minusKernel_pos hc ha) hc hx j
  have he:=colDen_formula c x a 1 j
  simp only [one_mul] at he
  rw [he] at hh
  exact (mul_pos_iff_of_pos_left (hc j)).1 hh

lemma response_formula {c x : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hC : 0<C) (hx : ∀ i,0<x i) (j : I) :
    sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) x j=
      1/(recip c a x-a/den c a x j) := by
  unfold sinkhorn
  rw [colDen_formula]
  field_simp [ne_of_gt hC,ne_of_gt (hc j),ne_of_gt (response_den_pos hc ha hx j)]

lemma ordinary_formula {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (j : I) :
    ordinary c a x j=1/(recip c a x-a/den c a x j) := by
  simpa only [one_mul,ordinary] using response_formula hc ha (by norm_num : (0:ℝ)<1) hx j

lemma common_target_response {c x : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hC : 0<C) (hx : ∀ i,0<x i) :
    sinkhorn (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) x=ordinary c a x := by
  funext i
  rw [response_formula hc ha hC hx,ordinary_formula hc ha hx]

lemma ordinary_pos {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (j : I) : 0<ordinary c a x j := by
  rw [ordinary_formula hc ha hx]
  exact one_div_pos.2 (response_den_pos hc ha hx j)

lemma weight_le_one {c : I → ℝ} (hc : ∀ i,0<c i) (hcs : ∑ i,c i=1) (i : I) : c i≤1 := by
  rw [←hcs]
  exact Finset.single_le_sum (fun j _=>(hc j).le) (Finset.mem_univ i)

lemma parameter_lt_one {c : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) : a<1 := by
  let i : I:=Classical.choice inferInstance
  exact (ha i).trans_le (weight_le_one hc hcs i)

#print axioms response_formula
#print axioms common_target_response
end
end BDRS.WeightedDiagonalComplement
