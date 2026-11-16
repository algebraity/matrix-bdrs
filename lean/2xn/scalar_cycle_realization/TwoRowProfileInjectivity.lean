import TwoRowCycles

namespace BDRS.TwoRow
open BDRS.Cycle BDRS.ProjectiveReduction
open scoped BigOperators
noncomputable section
variable {J : Type*} [Fintype J] [Nonempty J]

lemma normalized_profile_formula {k d c : J → ℝ} {x : ℝ}
    (hk : ∀ j, 0<k j) (hd : ∀ j, 0<d j) (hc : ∀ j, 0<c j) (hx : 0<x) (j0 j : J) :
    ProjectiveReduction.normalize j0 (profile k d c x) j =
      (c j*d j0/(d j*c j0))*((1+k j0*x)/(1+k j*x)) := by
  unfold ProjectiveReduction.normalize profile
  have h0 : 1+k j0*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j0) hx])
  have hj : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  field_simp [ne_of_gt (hd j),ne_of_gt (hd j0),ne_of_gt (hc j0),h0,hj]
  <;> ring

/-- The positive profile curve is projectively injective whenever the two matrix rows are independent. -/
theorem normalized_profile_injective {k d c : J → ℝ} {x y : ℝ} (j0 : J)
    (hk : ∀ j, 0<k j) (hd : ∀ j, 0<d j) (hc : ∀ j, 0<c j) (hx : 0<x) (hy : 0<y)
    (hne : ∃ j l, k j≠k l)
    (heq : ProjectiveReduction.normalize j0 (profile k d c x)=ProjectiveReduction.normalize j0 (profile k d c y)) : x=y := by
  have hex : ∃ j, k j≠k j0 := by
    obtain ⟨j,l,hjl⟩ := hne
    by_cases h : k j=k j0
    · exact ⟨l,fun hl => hjl (h.trans hl.symm)⟩
    · exact ⟨j,h⟩
  obtain ⟨j,hj⟩ := hex
  have h := congrFun heq j
  rw [normalized_profile_formula hk hd hc hx,normalized_profile_formula hk hd hc hy] at h
  have hcoef : c j*d j0/(d j*c j0)≠0 := ne_of_gt
    (div_pos (mul_pos (hc j) (hd j0)) (mul_pos (hd j) (hc j0)))
  have hrat := mul_left_cancel₀ hcoef h
  have hdx : 1+k j*x ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hx])
  have hdy : 1+k j*y ≠ 0 := ne_of_gt (by nlinarith [mul_pos (hk j) hy])
  have hcross := (div_eq_div_iff hdx hdy).1 hrat
  have hprod : (k j-k j0)*(x-y)=0 := by nlinarith
  exact sub_eq_zero.1 ((mul_eq_zero.1 hprod).resolve_left (sub_ne_zero.2 hj))

/-- The next actual column direction for a profile pair is the profile at the rational scalar update. -/
theorem sinkhorn_profile_pair {k d c : J → ℝ} {r : Fin 2 → ℝ} {x y : ℝ}
    (hk : ∀ j, 0<k j) (hd : ∀ j, 0<d j) (hc : ∀ j, 0<c j)
    (hr : ∀ i, 0<r i) (hx : 0<x) (hy : 0<y) :
    ∃ a : ℝ, 0<a ∧ ∀ j,
      sinkhorn (matrix k d) r c (fun j => (profile k d c x j)^2/profile k d c y j) j =
        a*profile k d c (scalarMap k c (r 0/r 1) x y) j := by
  let z : J → ℝ := fun j => (profile k d c x j)^2/profile k d c y j
  have hz : ∀ j, 0<z j := fun j => div_pos (sq_pos_of_pos (profile_pos hk hd hc hx j))
    (profile_pos hk hd hc hy j)
  refine ⟨rowDen (matrix k d) z 1/r 1,div_pos (rowDen_pos (matrix_pos hk hd) hz 1) (hr 1),?_⟩
  intro j
  rw [sinkhorn_profile hk hd hr hz,rowRatio_profile_extrap hk hd hc hr hx hy]

#print axioms normalized_profile_injective
#print axioms sinkhorn_profile_pair
end
end BDRS.TwoRow
