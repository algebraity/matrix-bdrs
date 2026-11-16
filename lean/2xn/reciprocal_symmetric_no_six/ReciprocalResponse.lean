import TwoRowProperties

namespace BDRS.TwoRow.Reciprocal
open BDRS.TwoRow
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Equality of the finite physical measure and its reciprocal pushforward. -/
def SymmetricMeasure (k c : J → ℝ) : Prop :=
  ∀ f : ℝ → ℝ,(∑ j,c j*f (k j))=∑ j,c j*f (1/k j)

lemma symmetricMeasure_of_perm {k c : J → ℝ} (s : Equiv.Perm J)
    (hk : ∀ j,k (s j)=1/k j) (hc : ∀ j,c (s j)=c j) : SymmetricMeasure k c := by
  intro f
  calc
    (∑ j,c j*f (k j))=∑ j,c (s j)*f (k (s j)) :=
      (Equiv.sum_comp s (fun j => c j*f (k j))).symm
    _ =∑ j,c j*f (1/k j) := by simp_rw [hk,hc]

lemma symmetric_pair_sum {k c : J → ℝ} (hs : SymmetricMeasure k c) (f : ℝ → ℝ) :
    2*(∑ j,c j*f (k j))=∑ j,c j*(f (k j)+f (1/k j)) := by
  simp_rw [mul_add,Finset.sum_add_distrib]
  rw [← hs f]
  ring

lemma paired_response_identity {k x : ℝ} (hk : 0<k) (hx : 0<x) :
    response 1 (x^2) x 1 k+response 1 (x^2) x 1 (1/k)=
      k*(k-1)^2*(1-x)^3*(1+x)/((1+k*x)^2*(k+x)^2) := by
  have hd1 : 0<1+k*x := by positivity
  have hd2 : 0<k+x := by positivity
  have hden : 1+(1/k)*x=(k+x)/k := by field_simp [ne_of_gt hk]
  unfold response
  rw [hden]
  field_simp [ne_of_gt hk,ne_of_gt hd1,ne_of_gt hd2]
  <;> ring

lemma paired_response_nonneg {k x : ℝ} (hk : 0<k) (hx : 0<x) (hx1 : x<1) :
    0≤response 1 (x^2) x 1 k+response 1 (x^2) x 1 (1/k) := by
  rw [paired_response_identity hk hx]
  positivity

lemma paired_response_pos {k x : ℝ} (hk : 0<k) (hx : 0<x) (hx1 : x<1) (hk1 : k≠1) :
    0<response 1 (x^2) x 1 k+response 1 (x^2) x 1 (1/k) := by
  rw [paired_response_identity hk hx]
  have hh : 0<(k-1)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr hk1)
  positivity

/-- Strict physical bare extrapolation for every nontrivial symmetric measure. -/
theorem scalarMap_square_below_one {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    (hn : ∃ j,k j≠1) {x : ℝ} (hx : 0<x) (hx1 : x<1) :
    scalarMap k c 1 x (x^2)<1 := by
  have hpair : 0<∑ j,c j*(response 1 (x^2) x 1 (k j)+response 1 (x^2) x 1 (1/k j)) := by
    apply Finset.sum_pos'
    · intro j hj
      exact mul_nonneg (hc j).le (paired_response_nonneg (hk j) hx hx1)
    · obtain ⟨j,hj⟩ := hn
      exact ⟨j,Finset.mem_univ _,mul_pos (hc j) (paired_response_pos (hk j) hx hx1 hj)⟩
  rw [← symmetric_pair_sum hs (fun z => response 1 (x^2) x 1 z)] at hpair
  have hresp : 0<∑ j,c j*response 1 (x^2) x 1 (k j) := by linarith
  rw [weighted_response_identity] at hresp
  simp only [one_mul] at hresp
  unfold scalarMap
  apply (div_lt_one (denominator_pos hk hc hx (sq_pos_of_pos hx))).mpr
  linarith

lemma reciprocal_response_identity {k x y z : ℝ}
    (hk : 0<k) (hx : 0<x) (hy : 0<y) (hz : 0<z) :
    response 1 (1/y) (1/x) (1/z) (1/k)=
      (-x^2/(y*z))*response 1 y x z k := by
  have hd : 0<1+k*x := by positivity
  have hden : 1+(1/k)*(1/x)=(1+k*x)/(k*x) := by
    field_simp [ne_of_gt hk,ne_of_gt hx]
    <;> ring
  unfold response
  rw [hden]
  field_simp [ne_of_gt hk,ne_of_gt hx,ne_of_gt hy,ne_of_gt hz,ne_of_gt hd]
  <;> ring

theorem reciprocal_update {k c : J → ℝ}
    (hk : ∀ j,0<k j) (hc : ∀ j,0<c j) (hs : SymmetricMeasure k c)
    {x y z : ℝ} (hx : 0<x) (hy : 0<y) (hz : 0<z)
    (hF : scalarMap k c 1 x y=z) : scalarMap k c 1 (1/x) (1/y)=1/z := by
  apply (scalarMap_eq_iff_column_equation hk hc (one_div_pos.mpr hx) (one_div_pos.mpr hy)).mpr
  rw [hs (fun l => response 1 (1/y) (1/x) (1/z) l)]
  simp_rw [reciprocal_response_identity (hk _) hx hy hz]
  have hid : (∑ j,c j*((-x^2/(y*z))*response 1 y x z (k j)))=
      (-x^2/(y*z))*(∑ j,c j*response 1 y x z (k j)) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    ring
  rw [hid,(scalarMap_eq_iff_column_equation hk hc hx hy).mp hF,mul_zero]

#print axioms scalarMap_square_below_one
#print axioms reciprocal_update
end
end BDRS.TwoRow.Reciprocal
