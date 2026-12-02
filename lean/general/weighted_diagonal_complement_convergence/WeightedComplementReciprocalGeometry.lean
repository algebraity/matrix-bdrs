import WeightedComplementResponse
import WeightedComplementRatioAlgebra

namespace BDRS.WeightedDiagonalComplement
open BDRS.WeightedDiagonalDominant BDRS.SymmetricComplement
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma third_exists (hcard : 3≤Fintype.card I) (i j : I) : ∃ k : I,k≠i ∧ k≠j := by
  by_contra hn
  have hcover : ∀ k : I,k=i ∨ k=j := by
    intro k
    by_cases hi : k=i
    · exact Or.inl hi
    by_cases hj : k=j
    · exact Or.inr hj
    exact False.elim (hn ⟨k,hi,hj⟩)
  have hsub : (Finset.univ : Finset I)⊆{i,j} := by
    intro k _
    simpa only [Finset.mem_insert,Finset.mem_singleton] using hcover k
  have hn : Fintype.card I≤2 := by
    simpa only [Finset.card_univ] using (Finset.card_le_card hsub).trans Finset.card_le_two
  omega

lemma sum_sub_pos (hcard : 3≤Fintype.card I) {w : I → ℝ} (hw : ∀ i,0<w i) (i : I) :
    0<(∑ h,w h)-w i := by
  obtain ⟨k,hki,_⟩:=third_exists hcard i i
  have hk : w k≤∑ h∈Finset.univ.erase i,w h :=
    Finset.single_le_sum (fun h _=>(hw h).le) (by simp [hki])
  have he : (∑ h∈Finset.univ.erase i,w h)+w i=∑ h,w h :=
    Finset.sum_erase_add _ _ (Finset.mem_univ i)
  linarith [hw k]

lemma reciprocal_geometry_envelope (hcard : 3≤Fintype.card I)
    {w : I → ℝ} {W : ℝ} (hw : ∀ i,0<w i)
    (hW : (∑ h,1/((∑ k,w k)-w h))≤W) {i j : I} (hij : i≠j) (hji : w j≤w i) :
    (W-1/((∑ k,w k)-w j))/(W-1/((∑ k,w k)-w i))≤envelope (w i/w j) := by
  let T : ℝ:=∑ k,w k
  let E : Finset I:=(Finset.univ.erase i).erase j
  let Z : ℝ:=∑ h∈E,w h
  let U : ℝ:=∑ h∈E,1/(T-w h)
  have hd (h : I) : 0<T-w h:=sum_sub_pos hcard hw h
  have hT : 0<T:=Finset.sum_pos (fun h _=>hw h) Finset.univ_nonempty
  obtain ⟨k,hki,hkj⟩:=third_exists hcard i j
  have hkE : k∈E:=by simp [E,hki,hkj]
  have hZ : 0<Z := by
    have hk:=Finset.single_le_sum (fun h _=>(hw h).le) hkE
    change w k≤Z at hk
    linarith [hw k]
  have he : T=w i+w j+Z:=sum_split_two w hij
  have hi : T-w i=w j+Z:=by linarith
  have hj : T-w j=w i+Z:=by linarith
  have hU : 1/T≤U := by
    have hk : 1/(T-w k)≤U:=Finset.single_le_sum
      (fun h _=>(one_div_pos.2 (hd h)).le) hkE
    exact (one_div_le_one_div_of_le (hd k) (by linarith [hw k])).trans hk
  have hsplit : (∑ h,1/(T-w h))=1/(T-w i)+1/(T-w j)+U :=
    sum_split_two (fun h=>1/(T-w h)) hij
  have hUA : 1/(T-w i)<∑ h,1/(T-w h) := by
    rw [hsplit]
    have hu0 : 0≤U:=(one_div_pos.2 hT).le.trans hU
    linarith [one_div_pos.2 (hd j)]
  have hAi : 1/(T-w j)≤1/(T-w i) :=
    one_div_le_one_div_of_le (hd i) (by linarith)
  have hc := quotient_decreasing hW hAi hUA
  have hq : ((∑ h,1/(T-w h))-1/(T-w j))/
      ((∑ h,1/(T-w h))-1/(T-w i))=
      (1/(w j+Z)+U)/(1/(w i+Z)+U) := by
    rw [hsplit,hi,hj]
    congr 1 <;> ring
  change (W-1/(T-w j))/(W-1/(T-w i))≤_ at hc ⊢
  rw [hq] at hc
  have hwi : 0<w i:=hw i
  have hwj : 0<w j:=hw j
  have hbase : 0<1/(w i+Z)+1/T:=by positivity
  have hAB : 1/(w i+Z)≤1/(w j+Z) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  have hq2 := quotient_add_decreasing hU hAB hbase
  rw [he] at hq2
  have hgeom := geometry_quotient (hw i) (hw j) hZ.le
  have hh : (1/(w j+Z)+U)/(1/(w i+Z)+U)≤
      (w i+Z)*(w i+2*w j+2*Z)/((w j+Z)*(2*w i+w j+2*Z)) := by
    convert hq2.trans_eq hgeom using 1
  exact hc.trans (hh.trans (geometry_envelope (hw j) hji hZ.le))

#print axioms reciprocal_geometry_envelope
end
end BDRS.WeightedDiagonalComplement
