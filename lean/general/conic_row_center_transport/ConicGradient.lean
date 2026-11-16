import Cycle

namespace BDRS.ConicCenter
open BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

variable {I J L : Type*} [Fintype I] [Fintype J] [Fintype L]
  [Nonempty I] [Nonempty J]

def coneRows (K : I → J → ℝ) (i₀ i₁ : I) (t : L → ℝ) (a : L) (j : J) : ℝ :=
  (K i₀ j+t a*K i₁ j)/(1+t a)

def rowGradient (K : I → J → ℝ) (z : J → ℝ) (i : I) (j : J) : ℝ :=
  K i j/rowDen K z i

lemma coneRows_pos {K : I → J → ℝ} (hK : ∀ i j, 0 < K i j)
    (i₀ i₁ : I) {t : L → ℝ} (ht : ∀ a, 0 ≤ t a) :
    ∀ a j, 0 < coneRows K i₀ i₁ t a j := by
  intro a j
  unfold coneRows
  apply div_pos
  · exact add_pos_of_pos_of_nonneg (hK i₀ j) (mul_nonneg (ht a) (le_of_lt (hK i₁ j)))
  · linarith [ht a]

lemma coneRows_rowDen (K : I → J → ℝ) (i₀ i₁ : I) (t : L → ℝ)
    (z : J → ℝ) (a : L) :
    rowDen (coneRows K i₀ i₁ t) z a =
      (rowDen K z i₀+t a*rowDen K z i₁)/(1+t a) := by
  unfold rowDen coneRows
  calc
    (∑ j, ((K i₀ j+t a*K i₁ j)/(1+t a))*z j) =
        (∑ j, (K i₀ j*z j+t a*(K i₁ j*z j)))/(1+t a) := by
      rw [Finset.sum_div]
      apply Finset.sum_congr rfl
      intro j _
      ring
    _ = _ := by rw [Finset.sum_add_distrib,←Finset.mul_sum]

lemma rowGradient_pos {K : I → J → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i : I) (j : J) :
    0 < rowGradient K z i j := div_pos (hK i j) (rowDen_pos hK hz i)

lemma single_gradient_le {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j)
    (i : I) (j : J) :
    r i*rowGradient K z i j ≤ colDen K r z j := by
  have hs : K i j*(r i/rowDen K z i) ≤ colDen K r z j := by
    unfold colDen
    exact Finset.single_le_sum (fun a _ => by
      exact le_of_lt (mul_pos (hK a j) (div_pos (hr a) (rowDen_pos hK hz a))))
      (Finset.mem_univ i)
  calc
    r i*rowGradient K z i j = K i j*(r i/rowDen K z i) := by unfold rowGradient; ring
    _ ≤ colDen K r z j := hs

lemma rowGradient_bound {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ} {B : ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j)
    (hB : 0 ≤ B) (i : I) (hBr : 1 ≤ B*r i) (j : J) :
    rowGradient K z i j ≤ B*colDen K r z j := by
  have hg := le_of_lt (rowGradient_pos hK hz i j)
  calc
    rowGradient K z i j = 1*rowGradient K z i j := by ring
    _ ≤ (B*r i)*rowGradient K z i j := mul_le_mul_of_nonneg_right hBr hg
    _ = B*(r i*rowGradient K z i j) := by ring
    _ ≤ B*colDen K r z j := mul_le_mul_of_nonneg_left (single_gradient_le hK hr hz i j) hB

/-- A conic row's gradient is bounded by the same source-column bound as its two generators. -/
theorem coneRows_gradient_bound {K : I → J → ℝ} {r : I → ℝ} {z : J → ℝ}
    {B : ℝ} (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i)
    (hz : ∀ j, 0 < z j) (hB : 0 ≤ B) (i₀ i₁ : I)
    (hBr₀ : 1 ≤ B*r i₀) (hBr₁ : 1 ≤ B*r i₁)
    {t : L → ℝ} (ht : ∀ a, 0 ≤ t a) (a : L) (j : J) :
    coneRows K i₀ i₁ t a j/rowDen (coneRows K i₀ i₁ t) z a ≤ B*colDen K r z j := by
  have h₀ := rowGradient_bound hK hr hz hB i₀ hBr₀ j
  have h₁ := rowGradient_bound hK hr hz hB i₁ hBr₁ j
  have hd₀ := rowDen_pos hK hz i₀
  have hd₁ := rowDen_pos hK hz i₁
  have ht₀ := ht a
  have hdt : 0 < 1+t a := by linarith
  have hds : 0 < rowDen K z i₀+t a*rowDen K z i₁ :=
    add_pos_of_pos_of_nonneg hd₀ (mul_nonneg ht₀ (le_of_lt hd₁))
  unfold rowGradient at h₀ h₁
  have hn₀ : K i₀ j ≤ (B*colDen K r z j)*rowDen K z i₀ :=
    (div_le_iff₀ hd₀).1 h₀
  have hn₁ : K i₁ j ≤ (B*colDen K r z j)*rowDen K z i₁ :=
    (div_le_iff₀ hd₁).1 h₁
  have hid : coneRows K i₀ i₁ t a j/rowDen (coneRows K i₀ i₁ t) z a =
      (K i₀ j+t a*K i₁ j)/(rowDen K z i₀+t a*rowDen K z i₁) := by
    rw [coneRows_rowDen]
    unfold coneRows
    field_simp [ne_of_gt hdt,ne_of_gt hds]
  rw [hid]
  apply (div_le_iff₀ hds).2
  nlinarith [mul_le_mul_of_nonneg_left hn₁ ht₀]

#print axioms coneRows_gradient_bound
end
end BDRS.ConicCenter
