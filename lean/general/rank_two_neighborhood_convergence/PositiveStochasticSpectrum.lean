import Mathlib.Tactic

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

/-- Strict positive stochastic averaging excludes eigenvalue one (and larger)
for every nonconstant real eigenvector. No invertibility or rank condition is used. -/
theorem positive_stochastic_nonconstant_eigenvalue_lt_one {A : J → J → ℝ}
    (hA : ∀ j h,0<A j h) (hrow : ∀ j,∑ h,A j h=1)
    {v : J → ℝ} {l : ℝ} (hne : ∃ j h,v j≠v h)
    (heig : ∀ j,∑ h,A j h*v h=l*v j) : l<1 := by
  classical
  obtain ⟨jmin,_,hmin⟩ := Finset.exists_min_image Finset.univ v Finset.univ_nonempty
  obtain ⟨jmax,_,hmax⟩ := Finset.exists_max_image Finset.univ v Finset.univ_nonempty
  have hlo : ∀ j,v jmin≤v j := fun j => hmin j (Finset.mem_univ _)
  have hhi : ∀ j,v j≤v jmax := fun j => hmax j (Finset.mem_univ _)
  have hstrict : v jmin<v jmax := by
    by_contra hh
    have hrev : v jmax≤v jmin := le_of_not_gt hh
    have hc : ∀ j,v j=v jmin := fun j => le_antisymm ((hhi j).trans hrev) (hlo j)
    obtain ⟨j,h,hjh⟩ := hne
    exact hjh (by rw [hc j,hc h])
  have htop : ∀ j,(∑ h,A j h*v h)<v jmax := by
    intro j
    calc
      (∑ h,A j h*v h)<∑ h,A j h*v jmax := Finset.sum_lt_sum
        (fun h _ => mul_le_mul_of_nonneg_left (hhi h) (hA j h).le)
        ⟨jmin,Finset.mem_univ _,mul_lt_mul_of_pos_left hstrict (hA j jmin)⟩
      _ =v jmax := by rw [←Finset.sum_mul,hrow,one_mul]
  have hbottom : ∀ j,v jmin<(∑ h,A j h*v h) := by
    intro j
    calc
      v jmin=∑ h,A j h*v jmin := by rw [←Finset.sum_mul,hrow,one_mul]
      _ <∑ h,A j h*v h := Finset.sum_lt_sum
        (fun h _ => mul_le_mul_of_nonneg_left (hlo h) (hA j h).le)
        ⟨jmax,Finset.mem_univ _,mul_lt_mul_of_pos_left hstrict (hA j jmax)⟩
  have h1 := htop jmax
  have h2 := hbottom jmin
  rw [heig] at h1 h2
  by_contra hh
  have hl : 1≤l := le_of_not_gt hh
  have hm := mul_nonneg (sub_nonneg.2 hl) (sub_nonneg.2 hstrict.le)
  nlinarith

theorem nonconstant_of_positive_weighted_mean_zero {c v : J → ℝ}
    (hc : ∀ j,0<c j) (hmean : ∑ j,c j*v j=0) (hv : v≠0) :
    ∃ j h,v j≠v h := by
  classical
  by_contra hh
  push_neg at hh
  let j0 : J := Classical.arbitrary J
  have hall : ∀ j,v j=v j0 := fun j => hh j j0
  have hm : (∑ j,c j)*v j0=0 := by
    rw [Finset.sum_mul]
    simpa only [hall] using hmean
  have hsum : 0<∑ j,c j := Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty
  have hz : v j0=0 := (mul_eq_zero.1 hm).resolve_left (ne_of_gt hsum)
  apply hv
  funext j
  exact (hall j).trans hz

#print axioms positive_stochastic_nonconstant_eigenvalue_lt_one
#print axioms nonconstant_of_positive_weighted_mean_zero
end
end BDRS.RankTwoNeighborhood
