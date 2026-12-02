import WeightedComplementParameters
import UniformAbsorber
import AnchoredPairDerivative

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open BDRS.RankTwoNeighborhood Set Filter
open scoped Topology BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def harmonicMinimum (f : I → ℝ) : ℝ:=1/(∑ i,1/f i)
lemma harmonicMinimum_pos {f : I → ℝ} (hf : ∀ i,0<f i) : 0<harmonicMinimum f :=
  one_div_pos.2 (Finset.sum_pos (fun i _=>one_div_pos.2 (hf i)) Finset.univ_nonempty)
lemma harmonicMinimum_le {f : I → ℝ} (hf : ∀ i,0<f i) (i : I) : harmonicMinimum f≤f i := by
  have hh : 1/f i≤∑ j,1/f j:=Finset.single_le_sum
    (fun j _=>(one_div_pos.2 (hf j)).le) (Finset.mem_univ i)
  have h:=one_div_le_one_div_of_le (one_div_pos.2 (hf i)) hh
  simpa only [harmonicMinimum,one_div_one_div] using h

lemma actual_pairMap_continuous {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hC : 0<C) (j0 : I) :
    Continuous (logPairMap (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) j0) :=
  continuous_iff_continuousAt.2 fun p=>
    (logPairMap_hasFDerivAt j0 (minusKernel_pos hc ha)
      (fun i=>mul_pos hC (hc i)) (fun i=>mul_pos hC (hc i)) p).continuousAt

lemma actual_compact_absorption {c : I → ℝ} {a C : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) (ha0 : 0≤a) (hC : 0<C) (j0 : I) :
    ∃ B : Set (anchorSpace j0×anchorSpace j0),IsCompact B ∧
      ∀ p,(logPairMap (minusKernel c a) (fun i=>C*c i) (fun i=>C*c i) j0)^[2] p∈B := by
  let eta:=harmonicMinimum (fun i=>c i-a)
  let gamma:=harmonicMinimum c
  have hd : ∀ i,0<c i-a:=fun i=>sub_pos.2 (ha i)
  have he : 0<eta:=harmonicMinimum_pos hd
  have hg : 0<gamma:=harmonicMinimum_pos hc
  have helo (i : I) : eta≤c i-a:=harmonicMinimum_le hd i
  have hglo (i : I) : gamma≤c i:=harmonicMinimum_le hc i
  have hhi (i : I) : c i≤1:=weight_le_one hc hcs i
  let j : I:=Classical.choice inferInstance
  have he1 : eta≤1:=by linarith [helo j,hhi j]
  have hg1 : C*gamma≤C:=by nlinarith [hglo j,hhi j]
  have hlo : ∀ i j,eta≤minusKernel c a i j := by
    intro i j
    unfold minusKernel kernel
    split_ifs with h
    · subst j; linarith [helo i]
    · linarith [helo j]
  have hupper : ∀ i j,minusKernel c a i j≤1 := by
    intro i j
    unfold minusKernel kernel
    split_ifs <;> linarith [hhi j]
  obtain ⟨hB,_,_,_,habs⟩:=common_compact_absorber
    (a:=eta) (b:=1) (g:=C*gamma) (d:=C) j0 (minusKernel_pos hc ha)
    (fun i=>mul_pos hC (hc i)) (fun i=>mul_pos hC (hc i)) he (by norm_num)
    (mul_pos hC hg) hC he1 hg1 hlo hupper
    (fun i=>mul_le_mul_of_nonneg_left (hglo i) hC.le)
    (fun i=>by nlinarith [hhi i])
  exact ⟨_,hB,habs⟩

#print axioms actual_compact_absorption
#print axioms actual_pairMap_continuous
end
end BDRS.WeightedDiagonalComplement
