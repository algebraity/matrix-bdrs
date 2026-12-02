import WeightedComplementParameters

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.WeightedDiagonalDominant
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma ordinary_eq_of_eq {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) {i j : I} (h : x i=x j) :
    ordinary c a x i=ordinary c a x j := by
  rw [ordinary_formula hc ha hx,ordinary_formula hc ha hx]
  simp only [den,h]

lemma ordinary_lt_of_lt {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hx : ∀ i,0<x i) {i j : I} (h : x i<x j) :
    ordinary c a x i<ordinary c a x j := by
  have hd : den c a x j<den c a x i := by unfold den; nlinarith
  have hi := den_pos hc ha hx i
  have hj := den_pos hc ha hx j
  have hw : a/den c a x i<a/den c a x j := div_lt_div_of_pos_left ha0 hj hd
  rw [ordinary_formula hc ha hx,ordinary_formula hc ha hx]
  exact one_div_lt_one_div_of_lt (response_den_pos hc ha hx j) (by linarith)

lemma ordinary_le_iff {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hx : ∀ i,0<x i) (i j : I) :
    ordinary c a x i≤ordinary c a x j ↔ x i≤x j := by
  constructor
  · intro h
    by_contra hn
    have hh:=ordinary_lt_of_lt hc ha ha0 hx (lt_of_not_ge hn)
    linarith
  · intro h
    rcases lt_or_eq_of_le h with h|h
    · exact (ordinary_lt_of_lt hc ha ha0 hx h).le
    · exact (ordinary_eq_of_eq hc ha hx h).le

lemma ordinary_lt_iff {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hx : ∀ i,0<x i) (i j : I) :
    ordinary c a x i<ordinary c a x j ↔ x i<x j := by
  constructor
  · intro h
    by_contra hn
    have hh:=(ordinary_le_iff hc ha ha0 hx j i).2 (le_of_not_gt hn)
    linarith
  · exact ordinary_lt_of_lt hc ha ha0 hx

lemma ordinary_homogeneous {c x : I → ℝ} {a s : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (hs : 0<s) (j : I) :
    ordinary c a (fun i=>s*x i) j=s*ordinary c a x j := by
  exact sinkhorn_homogeneous (c:=c) (ne_of_gt hs)
    (fun i=>ne_of_gt (rowDen_pos (minusKernel_pos hc ha) hx i))
    (fun i=>ne_of_gt (colDen_pos (minusKernel_pos hc ha) hc hx i)) j

lemma ordinary_density_ratio {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) (i j : I) :
    ordinary c a (density c x) i/ordinary c a (density c x) j=
      ordinary c a x i/ordinary c a x j := by
  have he : (fun i=>mean c x*density c x i)=x := by
    funext i
    unfold density
    field_simp [ne_of_gt (mean_pos hc hx)]
  have hi:=ordinary_homogeneous hc ha (density_pos hc hx) (mean_pos hc hx) i
  have hj:=ordinary_homogeneous hc ha (density_pos hc hx) (mean_pos hc hx) j
  rw [he] at hi hj
  rw [hi,hj]
  field_simp [ne_of_gt (mean_pos hc hx),ne_of_gt (ordinary_pos hc ha (density_pos hc hx) j)]

lemma den_normalized {c z : I → ℝ} {a : ℝ} (hs : mean c z=1) (i : I) :
    den c a z i=1-a*z i := by simp [den,hs]

lemma den_normalized_upper {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hz : ∀ i,0<z i) (hs : mean c z=1) (i : I) : den c a z i<1 := by
  rw [den_normalized hs]
  nlinarith [hz i]

lemma sum_split_two (f : I → ℝ) {i j : I} (hij : i≠j) :
    (∑ h,f h)=f i+f j+∑ h∈((Finset.univ.erase i).erase j),f h := by
  have hi:=Finset.sum_erase_add Finset.univ f (Finset.mem_univ i)
  have hj : (∑ h∈((Finset.univ.erase i).erase j),f h)+f j=
      ∑ h∈Finset.univ.erase i,f h :=
    Finset.sum_erase_add (Finset.univ.erase i) f (by simp [hij.symm])
  linarith

lemma den_pair_lower {c z : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (_ha0 : 0≤a) (hz : ∀ i,0<z i) (hs : mean c z=1)
    {i j : I} (hij : i≠j) : 1≤den c a z i+den c a z j := by
  have hsum : a*z i+a*z j≤1 := by
    have h0 : ∀ k,0≤c k*z k:=fun k=>(mul_pos (hc k) (hz k)).le
    have hr : 0≤∑ h∈((Finset.univ.erase i).erase j),c h*z h :=
      Finset.sum_nonneg fun h _=>h0 h
    have he:=sum_split_two (fun k=>c k*z k) hij
    change mean c z=_ at he
    rw [hs] at he
    have hi:=mul_le_mul_of_nonneg_right (ha i).le (hz i).le
    have hj:=mul_le_mul_of_nonneg_right (ha j).le (hz j).le
    linarith
  rw [den_normalized hs,den_normalized hs]
  linarith

lemma recip_lower {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (hx : ∀ i,0<x i) :
    a*(∑ i,1/den c a x i)≤recip c a x := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun i _=>
    mul_le_mul_of_nonneg_right (ha i).le (one_div_pos.2 (den_pos hc ha hx i)).le

lemma ordinary_one {c : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (hcs : ∑ i,c i=1) (ha : ∀ i,a<c i) : ordinary c a (fun _=>1)=(fun _=>1) := by
  have hS : 0<1-a:=by linarith [parameter_lt_one hc hcs ha]
  have hd (i : I) : den c a (fun _=>1) i=1-a := by simp [den,mean_one hcs]
  have hr : recip c a (fun _=>1)=1/(1-a) := by
    unfold recip
    simp only [hd]
    exact mean_const hcs _
  funext i
  rw [ordinary_formula hc ha (fun _=>by norm_num),hr,hd]
  field_simp [ne_of_gt hS]

#print axioms ordinary_le_iff
#print axioms ordinary_density_ratio
#print axioms ordinary_one
end
end BDRS.WeightedDiagonalComplement
