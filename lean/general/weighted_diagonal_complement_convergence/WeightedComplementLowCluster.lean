import WeightedComplementEnvelope

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma recip_three_lower {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0≤a) (hx : ∀ i,0<x i) {t i j : I}
    (hti : t≠i) (htj : t≠j) (hij : i≠j) :
    a*(1/den c a x t+1/den c a x i+1/den c a x j)≤recip c a x := by
  have hj : 1/den c a x j≤∑ h∈((Finset.univ.erase t).erase i),1/den c a x h :=
    Finset.single_le_sum (fun h _=>(one_div_pos.2 (den_pos hc ha hx h)).le)
      (by simp [htj.symm,hij.symm])
  have he:=sum_split_two (fun h=>1/den c a x h) hti
  have hh:=mul_le_mul_of_nonneg_left (show
      1/den c a x t+1/den c a x i+1/den c a x j≤∑ h,1/den c a x h by linarith) ha0
  exact hh.trans (recip_lower hc ha hx)

lemma ordinary_low_ratio_normalized {c z : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hz : ∀ i,0<z i) (hs : mean c z=1)
    {t i j : I} (hti : t≠i) (htj : t≠j) (hij : i≠j)
    (hmax : z i≤z t) (horder : z j≤z i) :
    ordinary c a z i/ordinary c a z j≤(4:ℝ)/3 := by
  let d0:=den c a z t
  let di:=den c a z i
  let dj:=den c a z j
  have hd0 : 0<d0:=den_pos hc ha hz t
  have hdi : 0<di:=den_pos hc ha hz i
  have hdj : 0<dj:=den_pos hc ha hz j
  have h0i : d0≤di:=by dsimp [d0,di,den]; nlinarith
  have hij' : di≤dj:=by dsimp [di,dj,den]; nlinarith
  have hj1 : dj≤1:=(den_normalized_upper ha0 hz hs j).le
  have hpair : 1≤d0+di:=den_pair_lower hc ha ha0.le hz hs hti
  let V0 : ℝ:=a*(1/d0+1/di+1/dj)
  have hV : V0≤recip c a z:=recip_three_lower hc ha ha0.le hz hti htj hij
  have hA : a/dj≤a/di:=div_le_div_of_nonneg_left ha0.le hdi hij'
  have hV0 : a/di<V0 := by
    have hh : 0<a/d0+a/dj:=add_pos (div_pos ha0 hd0) (div_pos ha0 hdj)
    dsimp [V0]
    simp only [mul_add,mul_one_div]
    linarith
  have hh:=quotient_decreasing hV hA hV0
  have hratio : ordinary c a z i/ordinary c a z j=
      (recip c a z-a/dj)/(recip c a z-a/di) := by
    rw [ordinary_formula hc ha hz,ordinary_formula hc ha hz]
    change (1/(recip c a z-a/di))/(1/(recip c a z-a/dj))=_
    simp only [div_eq_mul_inv,one_mul,inv_inv]
    ring
  have hvalue : (V0-a/dj)/(V0-a/di)=dj*(d0+di)/(di*(d0+dj)) := by
    have hn : V0-a/dj=a*(d0+di)/(d0*di) := by
      dsimp [V0]
      field_simp [ne_of_gt hd0,ne_of_gt hdi,ne_of_gt hdj]
      <;> ring
    have hd : V0-a/di=a*(d0+dj)/(d0*dj) := by
      dsimp [V0]
      field_simp [ne_of_gt hd0,ne_of_gt hdi,ne_of_gt hdj]
      <;> ring
    rw [hn,hd]
    field_simp [ne_of_gt ha0,ne_of_gt hd0,ne_of_gt hdi,ne_of_gt hdj,
      ne_of_gt (show 0<d0+dj by positivity)]
    <;> ring
  rw [hratio]
  exact hh.trans (hvalue.le.trans (low_triple_bound hd0 hdi hdj h0i hij' hj1 hpair))

lemma ordinary_low_ratio {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hx : ∀ i,0<x i)
    {t i j : I} (hti : t≠i) (htj : t≠j) (hij : i≠j)
    (hmax : x i≤x t) (horder : x j≤x i) :
    ordinary c a x i/ordinary c a x j≤(4:ℝ)/3 := by
  rw [←ordinary_density_ratio hc ha hx]
  apply ordinary_low_ratio_normalized hc ha ha0 (density_pos hc hx) (density_mean hc hx) hti htj hij
  · exact div_le_div_of_nonneg_right hmax (mean_pos hc hx).le
  · exact div_le_div_of_nonneg_right horder (mean_pos hc hx).le

#print axioms ordinary_low_ratio
end
end BDRS.WeightedDiagonalComplement
