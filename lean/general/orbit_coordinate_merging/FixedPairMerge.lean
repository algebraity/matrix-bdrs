import C4RowMixture

namespace BDRS.FixedPairMerge
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
abbrev C5 := Fin 5
abbrev C6 := Fin 6

def lift (v : C5 → ℝ) : C6 → ℝ := ![v 0,v 1,v 2,v 3,v 4,v 4]
def mergeKernel {I : Type*} (M : I → C6 → ℝ) (i : I) : C5 → ℝ :=
  ![M i 0,M i 1,M i 2,M i 3,M i 4+M i 5]
def mergeMarginal (c : C6 → ℝ) : C5 → ℝ := ![c 0,c 1,c 2,c 3,c 4+c 5]

lemma lift_pos {v : C5 → ℝ} (hv : ∀ j, 0 < v j) (j : C6) : 0 < lift v j := by
  fin_cases j <;> exact hv _
lemma mergeKernel_pos {I : Type*} {M : I → C6 → ℝ} (hM : ∀ i j, 0 < M i j) :
    ∀ i j, 0 < mergeKernel M i j := by
  intro i j
  fin_cases j
  · exact hM i 0
  · exact hM i 1
  · exact hM i 2
  · exact hM i 3
  · exact add_pos (hM i 4) (hM i 5)
lemma mergeMarginal_pos {c : C6 → ℝ} (hc : ∀ j, 0 < c j) (j : C5) :
    0 < mergeMarginal c j := by
  fin_cases j
  · exact hc 0
  · exact hc 1
  · exact hc 2
  · exact hc 3
  · exact add_pos (hc 4) (hc 5)

variable {I : Type*} [Fintype I] [Nonempty I]

lemma rowDen_merge (M : I → C6 → ℝ) (x : C5 → ℝ) (i : I) :
    rowDen (mergeKernel M) x i=rowDen M (lift x) i := by
  norm_num [rowDen,mergeKernel,lift,Fin.sum_univ_succ]
  ring
lemma colDen_merge (M : I → C6 → ℝ) (r : I → ℝ) (x : C5 → ℝ) (j : C5) :
    colDen (mergeKernel M) r x j=
      (![colDen M r (lift x) 0,colDen M r (lift x) 1,colDen M r (lift x) 2,
        colDen M r (lift x) 3,colDen M r (lift x) 4+colDen M r (lift x) 5] j) := by
  unfold colDen
  simp_rw [rowDen_merge]
  fin_cases j <;> norm_num [mergeKernel,Finset.sum_add_distrib,add_mul]

/-- Equal direction entries merge by adding their kernel columns and
marginal masses. The old columns need not be proportional. -/
theorem sinkhorn_merge {M : I → C6 → ℝ} {r : I → ℝ} {c : C6 → ℝ}
    {x q : C5 → ℝ} {lam : ℝ} (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hx : ∀ j, 0 < x j) (hq : ∀ j, 0 < q j) (hlam : 0 < lam)
    (hS : ∀ j, sinkhorn M r c (lift x) j=lam*lift q j) :
    ∀ j, sinkhorn (mergeKernel M) r (mergeMarginal c) x j=lam*q j := by
  have hD := colDen_of_sinkhorn hM hr (lift_pos hx) (lift_pos hq) hlam hS
  intro j
  have hmerge : colDen (mergeKernel M) r x j=mergeMarginal c j/(lam*q j) := by
    rw [colDen_merge]
    simp_rw [hD]
    fin_cases j <;> norm_num [mergeMarginal,lift] <;> ring
  unfold sinkhorn
  rw [hmerge]
  field_simp [ne_of_gt (mergeMarginal_pos hc j),ne_of_gt hlam,ne_of_gt (hq j)]

lemma lift_square_div (a b : C5 → ℝ) (j : C6) :
    lift (fun h => (a h)^2/b h) j=(lift a j)^2/lift b j := by
  fin_cases j <;> rfl

#print axioms sinkhorn_merge
end
end BDRS.FixedPairMerge
