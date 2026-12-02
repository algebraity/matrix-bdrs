import WeightedComplementReciprocalGeometry

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.WeightedDiagonalDominant BDRS.SymmetricComplement
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

/-- The shifted-coordinate proof is written before normalization: it is exactly
the normalized route multiplied by the positive common mean. -/
lemma ordinary_ratio_envelope {c x : I → ℝ} {a : ℝ} (hc : ∀ i,0<c i)
    (ha : ∀ i,a<c i) (ha0 : 0<a) (hcard : 3≤Fintype.card I)
    (hx : ∀ i,0<x i) (i j : I) (hji : x j≤x i) :
    ordinary c a x i/ordinary c a x j≤envelope (x i/x j) := by
  by_cases hij : i=j
  · subst j
    norm_num [ne_of_gt (hx i),ne_of_gt (ordinary_pos hc ha hx i),envelope]
  let N : ℝ:=(Fintype.card I:ℝ)
  have hN3 : (3:ℝ)≤N:=by dsimp [N]; exact_mod_cast hcard
  have hN : 0<N-1 := by linarith
  have hsum : a*(∑ k,x k)≤mean c x := by
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun k _=>mul_le_mul_of_nonneg_right (ha k).le (hx k).le
  let q : ℝ:=(mean c x-a*(∑ k,x k))/(a*(N-1))
  have hq : 0≤q:=div_nonneg (sub_nonneg.2 hsum) (mul_pos ha0 hN).le
  let w : I → ℝ:=fun k=>x k+q
  have hw : ∀ k,0<w k:=fun k=>by dsimp [w]; linarith [hx k]
  have hT : (∑ k,w k)=(∑ k,x k)+N*q := by
    simp [w,Finset.sum_add_distrib,N]
  have hd (k : I) : den c a x k=a*((∑ h,w h)-w k) := by
    rw [hT]
    dsimp [w,q,den]
    field_simp [ne_of_gt ha0,ne_of_gt hN]
    <;> ring
  have hrec (k : I) : a/den c a x k=1/((∑ h,w h)-w k) := by
    rw [hd]
    field_simp [ne_of_gt ha0,ne_of_gt (sum_sub_pos hcard hw k)]
  have hW : (∑ k,1/((∑ h,w h)-w k))≤recip c a x := by
    calc
      _ =a*(∑ k,1/den c a x k) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun k _=>by rw [←hrec]; ring
      _ ≤_:=recip_lower hc ha hx
  have hwji : w j≤w i:=by dsimp [w]; linarith
  have hh:=reciprocal_geometry_envelope hcard hw hW hij hwji
  have hr : ordinary c a x i/ordinary c a x j=
      (recip c a x-a/den c a x j)/(recip c a x-a/den c a x i) := by
    rw [ordinary_formula hc ha hx,ordinary_formula hc ha hx]
    field_simp [ne_of_gt (response_den_pos hc ha hx i),ne_of_gt (response_den_pos hc ha hx j)]
  rw [hr,hrec,hrec]
  apply hh.trans
  apply envelope_mono
  · exact (le_div_iff₀ (hw j)).2 (by simpa using hwji)
  · exact shifted_ratio_le (hx j) hji hq

#print axioms ordinary_ratio_envelope
end
end BDRS.WeightedDiagonalComplement
