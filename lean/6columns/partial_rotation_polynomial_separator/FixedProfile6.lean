import FixedProfileExclusion5

namespace BDRS.PartialRotation6
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 6
abbrev T := BDRS.PartialRotation5.T

def lift (a : BDRS.PartialRotation5.C → ℝ) : C → ℝ := ![a 0,a 1,a 2,a 3,a 4,a 4]
def mergeKernel {I : Type*} (K : I → C → ℝ) (i : I) : BDRS.PartialRotation5.C → ℝ :=
  ![K i 0,K i 1,K i 2,K i 3,K i 4+K i 5]
def c (_ : C) : ℝ := 1/6
def phaseQ (t : T) : C → ℝ := lift (BDRS.PartialRotation5.phaseQ t)
def phaseInput (t : T) : C → ℝ := lift (BDRS.PartialRotation5.phaseInput t)

lemma lift_pos {a : BDRS.PartialRotation5.C → ℝ} (ha : ∀ j, 0 < a j) :
    ∀ j, 0 < lift a j := by intro j; fin_cases j <;> exact ha _

variable {I : Type*} [Fintype I] [Nonempty I]

lemma mergeKernel_pos {K : I → C → ℝ} (hK : ∀ i j, 0 < K i j) :
    ∀ i j, 0 < mergeKernel K i j := by
  intro i j
  fin_cases j
  · exact hK i 0
  · exact hK i 1
  · exact hK i 2
  · exact hK i 3
  · exact add_pos (hK i 4) (hK i 5)

lemma rowDen_merge (K : I → C → ℝ) (a : BDRS.PartialRotation5.C → ℝ) (i : I) :
    rowDen (mergeKernel K) a i=rowDen K (lift a) i := by
  norm_num [rowDen,mergeKernel,lift,Fin.sum_univ_succ]
  ring

lemma colDen_merge (K : I → C → ℝ) (r : I → ℝ) (a : BDRS.PartialRotation5.C → ℝ)
    (j : BDRS.PartialRotation5.C) :
    colDen (mergeKernel K) r a j=
      (![colDen K r (lift a) 0,colDen K r (lift a) 1,colDen K r (lift a) 2,
        colDen K r (lift a) 3,colDen K r (lift a) 4+colDen K r (lift a) 5] j) := by
  unfold colDen
  simp_rw [rowDen_merge]
  fin_cases j <;> norm_num [mergeKernel,Finset.sum_add_distrib,add_mul]

/-- Two fixed directions merge even when their old kernel columns are not proportional. -/
theorem no_projective_four_moving_two_fixed_profile {K : I → C → ℝ} {r : I → ℝ}
    (lam : T → ℝ) (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hlam : ∀ t, 0 < lam t) :
    ¬ (∀ t j, sinkhorn K r c (phaseInput t) j=lam t*phaseQ t j) := by
  intro hS
  apply BDRS.PartialRotation5.no_projective_rotating_four_profile lam (mergeKernel_pos hK) hr hlam
  intro t j
  have hD := colDen_of_sinkhorn hK hr
    (lift_pos (fun j => BDRS.PartialRotation5.z_pos (BDRS.PartialRotation5.back t j)))
    (lift_pos (fun j => BDRS.PartialRotation5.q_pos (BDRS.PartialRotation5.back t j)))
    (hlam t) (hS t)
  change (∀ h, colDen K r (phaseInput t) h=c h/(lam t*phaseQ t h)) at hD
  unfold sinkhorn
  rw [colDen_merge]
  change BDRS.PartialRotation5.c j /
    (![colDen K r (phaseInput t) 0,colDen K r (phaseInput t) 1,
       colDen K r (phaseInput t) 2,colDen K r (phaseInput t) 3,
       colDen K r (phaseInput t) 4+colDen K r (phaseInput t) 5] j)=
    lam t*BDRS.PartialRotation5.phaseQ t j
  simp_rw [hD]
  have hne := ne_of_gt (hlam t)
  fin_cases t <;> fin_cases j <;>
    norm_num [c,phaseQ,lift,BDRS.PartialRotation5.c,BDRS.PartialRotation5.phaseQ,
      BDRS.PartialRotation5.q,BDRS.PartialRotation5.back] <;>
    field_simp [hne] <;> ring

#print axioms no_projective_four_moving_two_fixed_profile
end
end BDRS.PartialRotation6
