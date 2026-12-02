import SectorParameters
import Mathlib.Analysis.Normed.Module.FiniteDimension

namespace BDRS.PairedColumnSynchronization
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.RankTwoNeighborhood BDRS.MarginalOverlap
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 500000

def groupKernel {I : Type*} (K : I → Col → ℝ) (i : I) : SmallCol → ℝ :=
  ![K i 0+K i 1,K i 2]

def groupTargets (c : Col → ℝ) : SmallCol → ℝ := ![c 0+c 1,c 2]

def profileLift (q : SmallCol → ℝ) : Col → ℝ := ![q 0,q 0,q 1]

lemma groupKernel_pos {I : Type*} {K : I → Col → ℝ}
    (hK : ∀ i j,0<K i j) : ∀ i j,0<groupKernel K i j := by
  intro i j
  fin_cases j
  · exact add_pos (hK i 0) (hK i 1)
  · exact hK i 2

lemma groupTargets_pos {c : Col → ℝ} (hc : ∀ j,0<c j) :
    ∀ j,0<groupTargets c j := by
  intro j
  fin_cases j
  · exact add_pos (hc 0) (hc 1)
  · exact hc 2

lemma sum_groupTargets (c : Col → ℝ) :
    (∑ j,groupTargets c j)=∑ j,c j := by
  norm_num [groupTargets,Fin.sum_univ_succ]
  ring

lemma profileLift_pos {q : SmallCol → ℝ} (hq : ∀ j,0<q j) :
    ∀ j,0<profileLift q j := by
  intro j
  fin_cases j <;> exact hq _

section PhysicalMerge
variable {I : Type*} [Fintype I] [Nonempty I]

omit [Fintype I] [Nonempty I] in
lemma rowDen_profileLift (K : I → Col → ℝ) (q : SmallCol → ℝ) (i : I) :
    rowDen K (profileLift q) i=rowDen (groupKernel K) q i := by
  norm_num [rowDen,groupKernel,profileLift,Fin.sum_univ_succ]
  ring

omit [Nonempty I] in
lemma colDen_groupKernel (K : I → Col → ℝ) (r : I → ℝ)
    (q : SmallCol → ℝ) (j : SmallCol) :
    colDen (groupKernel K) r q j=
      ![colDen K r (profileLift q) 0+colDen K r (profileLift q) 1,
        colDen K r (profileLift q) 2] j := by
  unfold colDen
  simp_rw [←rowDen_profileLift]
  fin_cases j <;> norm_num [groupKernel,Finset.sum_add_distrib,add_mul]

/-- The output tie is essential: the original two columns need not be
proportional, and their individual target masses need not be equal. -/
theorem sinkhorn_profileLift {K : I → Col → ℝ} {r : I → ℝ}
    {c : Col → ℝ} {q : SmallCol → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (_hc : ∀ j,0<c j)
    (hTie : AxisOutputTie K r c) (hq : ∀ j,0<q j) :
    sinkhorn K r c (profileLift q)=
      profileLift (sinkhorn (groupKernel K) r (groupTargets c) q) := by
  have hz := profileLift_pos hq
  have hD0 := colDen_pos hK hr hz (0 : Col)
  have hD1 := colDen_pos hK hr hz (1 : Col)
  have heq : c 0/colDen K r (profileLift q) 0=
      c 1/colDen K r (profileLift q) 1 := hTie (profileLift q) hz rfl
  have hcross : c 0*colDen K r (profileLift q) 1=
      c 1*colDen K r (profileLift q) 0 :=
    (div_eq_div_iff (ne_of_gt hD0) (ne_of_gt hD1)).1 heq
  have hfirst : (c 0+c 1)/
      (colDen K r (profileLift q) 0+colDen K r (profileLift q) 1)=
      c 0/colDen K r (profileLift q) 0 := by
    apply (div_eq_div_iff (ne_of_gt (add_pos hD0 hD1)) (ne_of_gt hD0)).2
    nlinarith
  have hd0 := colDen_groupKernel K r q (0 : SmallCol)
  have hd1 := colDen_groupKernel K r q (1 : SmallCol)
  change colDen (groupKernel K) r q 0=
    colDen K r (profileLift q) 0+colDen K r (profileLift q) 1 at hd0
  change colDen (groupKernel K) r q 1=colDen K r (profileLift q) 2 at hd1
  funext j
  fin_cases j
  · change c 0/colDen K r (profileLift q) 0=
      (c 0+c 1)/colDen (groupKernel K) r q 0
    rw [hd0]
    exact hfirst.symm
  · change c 1/colDen K r (profileLift q) 1=
      (c 0+c 1)/colDen (groupKernel K) r q 0
    rw [hd0,←heq]
    exact hfirst.symm
  · change c 2/colDen K r (profileLift q) 2=
      c 2/colDen (groupKernel K) r q 1
    rw [hd1]

end PhysicalMerge

lemma profileLift_extrap (Q : ℕ → SmallCol → ℝ) (n : ℕ) :
    profileLift (extrap Q n)=extrap (fun k=>profileLift (Q k)) n := by
  funext j
  fin_cases j <;> rfl

def axisLogLiftLinear : anchorSpace (1 : SmallCol) →ₗ[ℝ] anchorSpace (2 : Col) where
  toFun x := ⟨profileLift (x : SmallCol → ℝ),by
    change (x : SmallCol → ℝ) 1=0
    exact x.property⟩
  map_add' := by
    intro x y
    apply Subtype.ext
    funext j
    fin_cases j <;> rfl
  map_smul' := by
    intro a x
    apply Subtype.ext
    funext j
    fin_cases j <;> rfl

def axisLogLift : anchorSpace (1 : SmallCol) →L[ℝ] anchorSpace (2 : Col) :=
  axisLogLiftLinear.toContinuousLinearMap

def axisPairLift : TwoPair →L[ℝ] ThreePair :=
  (axisLogLift.comp (ContinuousLinearMap.fst ℝ (anchorSpace (1 : SmallCol))
    (anchorSpace (1 : SmallCol)))).prod
  (axisLogLift.comp (ContinuousLinearMap.snd ℝ (anchorSpace (1 : SmallCol))
    (anchorSpace (1 : SmallCol))))

@[simp] lemma axisLogLift_apply (x : anchorSpace (1 : SmallCol)) (j : Col) :
    (axisLogLift x : Col → ℝ) j=profileLift (x : SmallCol → ℝ) j := rfl

@[simp] lemma axisPairLift_apply (p : TwoPair) :
    axisPairLift p=(axisLogLift p.1,axisLogLift p.2) := rfl

lemma continuous_axisLogLift : Continuous axisLogLift := axisLogLift.continuous

lemma continuous_axisPairLift : Continuous axisPairLift := axisPairLift.continuous

lemma axisLogLift_inertia (x y : anchorSpace (1 : SmallCol)) :
    axisLogLift ((2 : ℝ) • x-y)=(2 : ℝ) • axisLogLift x-axisLogLift y := by
  simp

/-- Matching physical anchors make the log identity exact, even before
positivity is imposed at subsequent response uses. -/
lemma anchoredLog_profileLift (q : SmallCol → ℝ) :
    anchoredLog (2 : Col) (profileLift q)=axisLogLift (anchoredLog (1 : SmallCol) q) := by
  apply Subtype.ext
  funext j
  fin_cases j <;> rfl

lemma exp_axisLogLift (x : anchorSpace (1 : SmallCol)) :
    (fun j=>Real.exp ((axisLogLift x : Col → ℝ) j))=
      profileLift (fun j=>Real.exp ((x : SmallCol → ℝ) j)) := by
  funext j
  fin_cases j <;> rfl

section LogMerge
variable {I : Type*} [Fintype I] [Nonempty I]
variable {K : I → Col → ℝ} {r : I → ℝ} {c : Col → ℝ}

theorem logColumnMap_axisLift (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (hc : ∀ j,0<c j) (hTie : AxisOutputTie K r c)
    (x : anchorSpace (1 : SmallCol)) :
    logColumnMap K r c (2 : Col) (axisLogLift x)=
      axisLogLift (logColumnMap (groupKernel K) r (groupTargets c) (1 : SmallCol) x) := by
  have hs : sinkhorn K r c (fun j=>Real.exp ((axisLogLift x : Col → ℝ) j))=
      profileLift (sinkhorn (groupKernel K) r (groupTargets c)
        (fun j=>Real.exp ((x : SmallCol → ℝ) j))) := by
    rw [exp_axisLogLift]
    exact sinkhorn_profileLift hK hr hc hTie (fun _=>Real.exp_pos _)
  apply Subtype.ext
  change normalizedLogMap K r c (2 : Col) (axisLogLift x)=
    profileLift (normalizedLogMap (groupKernel K) r (groupTargets c) (1 : SmallCol) x)
  funext j
  simp only [normalizedLogMap,logMap_eq_log_sinkhorn hK hr hc]
  rw [hs]
  fin_cases j <;>
    simp [profileLift,normalizedLogMap,
      logMap_eq_log_sinkhorn (groupKernel_pos hK) hr (groupTargets_pos hc)]

theorem logPairMap_axisLift (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (hc : ∀ j,0<c j) (hTie : AxisOutputTie K r c) (p : TwoPair) :
    logPairMap K r c (2 : Col) (axisPairLift p)=
      axisPairLift (logPairMap (groupKernel K) r (groupTargets c) (1 : SmallCol) p) := by
  apply Prod.ext
  · change logColumnMap K r c (2 : Col)
      ((2 : ℝ) • axisLogLift p.1-axisLogLift p.2)=
      axisLogLift (logColumnMap (groupKernel K) r (groupTargets c) (1 : SmallCol)
        ((2 : ℝ) • p.1-p.2))
    rw [←axisLogLift_inertia,logColumnMap_axisLift hK hr hc hTie]
  · rfl

theorem logPairMap_axisLift_iterate (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i)
    (hc : ∀ j,0<c j) (hTie : AxisOutputTie K r c) (p : TwoPair) (n : ℕ) :
    (logPairMap K r c (2 : Col))^[n] (axisPairLift p)=
      axisPairLift ((logPairMap (groupKernel K) r (groupTargets c) (1 : SmallCol))^[n] p) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [Function.iterate_succ_apply',ih,logPairMap_axisLift hK hr hc hTie]

end LogMerge

/-- Only a pair on the equality axis receives a grouped predecessor. -/
theorem axisPairLift_preimage (p : ThreePair)
    (hcur : (p.1 : Col → ℝ) 0=(p.1 : Col → ℝ) 1)
    (hprev : (p.2 : Col → ℝ) 0=(p.2 : Col → ℝ) 1) :
    ∃ q : TwoPair,axisPairLift q=p := by
  let restrict (x : anchorSpace (2 : Col)) : anchorSpace (1 : SmallCol) :=
    ⟨![(x : Col → ℝ) 0,(x : Col → ℝ) 2],by
      change (x : Col → ℝ) 2=0
      exact x.property⟩
  refine ⟨(restrict p.1,restrict p.2),?_⟩
  apply Prod.ext
  · apply Subtype.ext
    funext j
    fin_cases j
    · rfl
    · exact hcur
    · rfl
  · apply Subtype.ext
    funext j
    fin_cases j
    · rfl
    · exact hprev
    · rfl

#print axioms sum_groupTargets
#print axioms sinkhorn_profileLift
#print axioms continuous_axisLogLift
#print axioms continuous_axisPairLift
#print axioms anchoredLog_profileLift
#print axioms logColumnMap_axisLift
#print axioms logPairMap_axisLift
#print axioms logPairMap_axisLift_iterate
#print axioms axisPairLift_preimage
end
end BDRS.PairedColumnSynchronization
