import MultiplicativeCycle

namespace BDRS.GradientOrder
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma rowDen_mono {K : I → J → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hle : ∀ j, z j ≤ w j) (i : I) : rowDen K z i ≤ rowDen K w i :=
  Finset.sum_le_sum (fun j _ => mul_le_mul_of_nonneg_left (hle j) (hK i j).le)

lemma colDen_reverse_order {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (hle : ∀ j, z j ≤ w j) (j : J) :
    colDen K r w j ≤ colDen K r z j := by
  apply Finset.sum_le_sum
  intro i _
  have hh := div_le_div_of_nonneg_left (hr i).le (rowDen_pos hK hz i) (rowDen_mono hK hle i)
  exact mul_le_mul_of_nonneg_left hh (hK i j).le

lemma gradient_scaled_bounds {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ} {a b : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (ha : 0 < a) (hb : 0 < b)
    (hlo : ∀ j, a*z j ≤ w j) (hhi : ∀ j, w j ≤ b*z j) (j : J) :
    colDen K r z j/b ≤ colDen K r w j ∧ colDen K r w j ≤ colDen K r z j/a := by
  have h1 := colDen_reverse_order hK hr hw (fun j => mul_pos hb (hz j)) hhi j
  have h2 := colDen_reverse_order hK hr (fun j => mul_pos ha (hz j)) hw hlo j
  rw [colDen_homogeneous (ne_of_gt hb) (fun i => ne_of_gt (rowDen_pos hK hz i))] at h1
  rw [colDen_homogeneous (ne_of_gt ha) (fun i => ne_of_gt (rowDen_pos hK hz i))] at h2
  exact ⟨h1,h2⟩

/-- Component-order constraints on every pair of positive matrix gradient inputs. -/
theorem gradient_pair_signs {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j) (j : J) :
    (∃ h, 0 ≤ colDen K r z j*z h-colDen K r w j*w h) ∧
    (∃ h, colDen K r z j*z h-colDen K r w j*w h ≤ 0) := by
  obtain ⟨imin,_,hmin⟩ := Finset.exists_min_image Finset.univ (fun h => w h/z h) Finset.univ_nonempty
  obtain ⟨imax,_,hmax⟩ := Finset.exists_max_image Finset.univ (fun h => w h/z h) Finset.univ_nonempty
  let a := w imin/z imin
  let b := w imax/z imax
  have ha : 0 < a := div_pos (hw imin) (hz imin)
  have hb : 0 < b := div_pos (hw imax) (hz imax)
  have hlo : ∀ h, a*z h ≤ w h := fun h => (le_div_iff₀ (hz h)).1 (hmin h (Finset.mem_univ _))
  have hhi : ∀ h, w h ≤ b*z h := fun h => (div_le_iff₀ (hz h)).1 (hmax h (Finset.mem_univ _))
  have hbounds := gradient_scaled_bounds hK hr hz hw ha hb hlo hhi j
  have haeq : a*z imin = w imin := by dsimp [a]; field_simp [ne_of_gt (hz imin)]
  have hbeq : b*z imax = w imax := by dsimp [b]; field_simp [ne_of_gt (hz imax)]
  constructor
  · refine ⟨imin,?_⟩
    have hh := mul_le_mul_of_nonneg_right ((le_div_iff₀ ha).1 hbounds.2) (hz imin).le
    have hmul : colDen K r w j*a*z imin = colDen K r w j*w imin := by rw [mul_assoc,haeq]
    rw [hmul] at hh
    linarith
  · refine ⟨imax,?_⟩
    have hh := mul_le_mul_of_nonneg_right ((div_le_iff₀ hb).1 hbounds.1) (hz imax).le
    have hmul : colDen K r w j*b*z imax = colDen K r w j*w imax := by rw [mul_assoc,hbeq]
    rw [hmul] at hh
    linarith

lemma normalized_gradient_target {K : I → J → ℝ} {r : I → ℝ} {c z q : J → ℝ} {lam : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j)
    (hz : ∀ j, 0 < z j) (hq : ∀ j, 0 < q j) (hlam : 0 < lam)
    (hS : ∀ j, sinkhorn K r c z j = lam*q j) (j : J) :
    colDen K r z j/(∑ i, r i) = (c j/q j)/(∑ h, c h*z h/q h) := by
  have hD := colDen_of_sinkhorn hK hr hz hq hlam hS
  have heuler := marginal_mass_identity (r := r) (fun i => ne_of_gt (rowDen_pos hK hz i))
  have hcross : (∑ h, c h*z h/q h)/lam = ∑ i, r i := by
    rw [Finset.sum_div]
    convert heuler using 1
    apply Finset.sum_congr rfl
    intro h _
    rw [hD]
    field_simp [ne_of_gt (hq h),ne_of_gt hlam]
    <;> ring
  have hR : (∑ i, r i) ≠ 0 := ne_of_gt (Finset.sum_pos (fun i _ => hr i) Finset.univ_nonempty)
  have hcrosspos : 0 < ∑ h, c h*z h/q h := Finset.sum_pos
    (fun h _ => div_pos (mul_pos (hc h) (hz h)) (hq h)) Finset.univ_nonempty
  have heq := (div_eq_iff (ne_of_gt hlam)).1 hcross
  rw [hD]
  field_simp [ne_of_gt hlam,ne_of_gt (hq j),hR,ne_of_gt hcrosspos]
  rw [heq]
  ring

lemma rowDen_strict_mono {K : I → J → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hle : ∀ h, z h ≤ w h) (hstrict : ∃ h, z h < w h) (i : I) :
    rowDen K z i < rowDen K w i := by
  apply Finset.sum_lt_sum
  · intro h _
    exact mul_le_mul_of_nonneg_left (hle h) (hK i h).le
  · obtain ⟨h,hh⟩ := hstrict
    exact ⟨h,Finset.mem_univ _,mul_lt_mul_of_pos_left hh (hK i h)⟩

lemma colDen_strict_reverse_order {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hle : ∀ h, z h ≤ w h) (hstrict : ∃ h, z h < w h) (j : J) :
    colDen K r w j < colDen K r z j := by
  have hterms : ∀ i, K i j*(r i/rowDen K w i) < K i j*(r i/rowDen K z i) := by
    intro i
    have hh := div_lt_div_of_pos_left (hr i) (rowDen_pos hK hz i) (rowDen_strict_mono hK hle hstrict i)
    exact mul_lt_mul_of_pos_left hh (hK i j)
  exact Finset.sum_lt_sum (fun i _ => (hterms i).le)
    ⟨Classical.arbitrary I,Finset.mem_univ _,hterms _⟩

lemma strict_sandwich_witnesses {z w : J → ℝ} {a b : ℝ}
    (hlo : ∀ h, a*z h ≤ w h) (hhi : ∀ h, w h ≤ b*z h)
    (hne : ∃ h l, w h*z l ≠ w l*z h) :
    (∃ h, a*z h < w h) ∧ (∃ h, w h < b*z h) := by
  constructor
  · by_contra hh
    push_neg at hh
    have heq : ∀ h, w h = a*z h := fun h => le_antisymm (hh h) (hlo h)
    obtain ⟨h,l,hhl⟩ := hne
    apply hhl
    rw [heq h,heq l]
    ring
  · by_contra hh
    push_neg at hh
    have heq : ∀ h, w h = b*z h := fun h => le_antisymm (hhi h) (hh h)
    obtain ⟨h,l,hhl⟩ := hne
    apply hhl
    rw [heq h,heq l]
    ring

/-- Strict order cuts are valid whenever the positive inputs are not projectively identical. -/
theorem gradient_pair_strict_signs {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hne : ∃ h l, w h*z l ≠ w l*z h) (j : J) :
    (∃ h, 0 < colDen K r z j*z h-colDen K r w j*w h) ∧
    (∃ h, colDen K r z j*z h-colDen K r w j*w h < 0) := by
  obtain ⟨imin,_,hmin⟩ := Finset.exists_min_image Finset.univ (fun h => w h/z h) Finset.univ_nonempty
  obtain ⟨imax,_,hmax⟩ := Finset.exists_max_image Finset.univ (fun h => w h/z h) Finset.univ_nonempty
  let a := w imin/z imin
  let b := w imax/z imax
  have ha : 0 < a := div_pos (hw imin) (hz imin)
  have hb : 0 < b := div_pos (hw imax) (hz imax)
  have hlo : ∀ h, a*z h ≤ w h := fun h => (le_div_iff₀ (hz h)).1 (hmin h (Finset.mem_univ _))
  have hhi : ∀ h, w h ≤ b*z h := fun h => (div_le_iff₀ (hz h)).1 (hmax h (Finset.mem_univ _))
  have hstrict := strict_sandwich_witnesses hlo hhi hne
  have h1 := colDen_strict_reverse_order hK hr hw (fun h => mul_pos hb (hz h)) hhi hstrict.2 j
  have h2 := colDen_strict_reverse_order hK hr (fun h => mul_pos ha (hz h)) hw hlo hstrict.1 j
  rw [colDen_homogeneous (ne_of_gt hb) (fun i => ne_of_gt (rowDen_pos hK hz i))] at h1
  rw [colDen_homogeneous (ne_of_gt ha) (fun i => ne_of_gt (rowDen_pos hK hz i))] at h2
  have haeq : a*z imin = w imin := by dsimp [a]; field_simp [ne_of_gt (hz imin)]
  have hbeq : b*z imax = w imax := by dsimp [b]; field_simp [ne_of_gt (hz imax)]
  constructor
  · refine ⟨imin,?_⟩
    have hh := mul_lt_mul_of_pos_right ((lt_div_iff₀ ha).1 h2) (hz imin)
    have hmul : colDen K r w j*a*z imin = colDen K r w j*w imin := by rw [mul_assoc,haeq]
    rw [hmul] at hh
    linarith
  · refine ⟨imax,?_⟩
    have hh := mul_lt_mul_of_pos_right ((div_lt_iff₀ hb).1 h1) (hz imax)
    have hmul : colDen K r w j*b*z imax = colDen K r w j*w imax := by rw [mul_assoc,hbeq]
    rw [hmul] at hh
    linarith

#print axioms gradient_pair_strict_signs
#print axioms gradient_pair_signs
#print axioms normalized_gradient_target
end
end BDRS.GradientOrder
