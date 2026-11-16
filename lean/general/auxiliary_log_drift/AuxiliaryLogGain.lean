import OutputLogEquality

namespace BDRS.AuxiliaryLogDrift
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodThree
open BDRS.OutputLogConvexity BDRS.OutputLogEquality
open scoped BigOperators
noncomputable section

variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Equal-mass relative entropy, without an implicit probability normalization. -/
def relativeEntropy (a b : J → ℝ) : ℝ := ∑ j, a j*Real.log (a j/b j)

/-- Weighted log mean of the LITERAL original auxiliary vector. -/
def logMean (c v : J → ℝ) : ℝ := (∑ j, c j*Real.log (v j))/(∑ j, c j)

/-- The mass vector whose entropy is the exact original auxiliary gain. -/
def auxiliaryMass (X : I → J → ℝ) (r : I → ℝ) (v : J → ℝ) (j : J) : ℝ :=
  v j*colDen X r v j

lemma relativeEntropy_nonneg {a b : J → ℝ}
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j)
    (hmass : ∑ j, a j = ∑ j, b j) : 0 ≤ relativeEntropy a b :=
  relative_log_ratio_nonneg ha hb hmass

lemma relativeEntropy_eq_zero_iff {a b : J → ℝ}
    (ha : ∀ j, 0 < a j) (hb : ∀ j, 0 < b j)
    (hmass : ∑ j, a j = ∑ j, b j) : relativeEntropy a b = 0 ↔ a = b := by
  constructor
  · intro he
    let gap : J → ℝ := fun j => b j-a j+a j*Real.log (a j/b j)
    have hgap : ∀ j, 0 ≤ gap j := by
      intro j
      have h := mul_le_mul_of_nonneg_left (log_tangent (ha j) (hb j)) (ha j).le
      have hid : a j*((b j-a j)/a j) = b j-a j := by
        field_simp [ne_of_gt (ha j)]
      rw [hid] at h
      dsimp [gap]
      rw [Real.log_div (ne_of_gt (ha j)) (ne_of_gt (hb j))]
      nlinarith
    have htotal : ∑ j, gap j = 0 := by
      dsimp [gap]
      rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,hmass,sub_self,zero_add]
      exact he
    funext j
    have hj : gap j = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => hgap k)).1 htotal j (Finset.mem_univ _)
    by_contra hne
    have hstrict := mul_lt_mul_of_pos_left
      (log_tangent_strict (ha j) (hb j) (Ne.symm hne)) (ha j)
    have hid : a j*((b j-a j)/a j) = b j-a j := by
      field_simp [ne_of_gt (ha j)]
    rw [hid] at hstrict
    dsimp [gap] at hj
    rw [Real.log_div (ne_of_gt (ha j)) (ne_of_gt (hb j))] at hj
    nlinarith
  · rintro rfl
    simp [relativeEntropy,div_self (ne_of_gt (ha _))]

lemma auxiliaryMass_pos {X : I → J → ℝ} {r : I → ℝ} {v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i) (hv : ∀ j, 0 < v j) (j : J) :
    0 < auxiliaryMass X r v j := mul_pos (hv j) (colDen_pos hX hr hv j)

lemma auxiliaryMass_sum {X : I → J → ℝ} {r : I → ℝ} {v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hv : ∀ j, 0 < v j) :
    (∑ j, auxiliaryMass X r v j) = ∑ i, r i :=
  marginal_mass_identity (fun i => ne_of_gt (rowDen_pos hX hv i))

lemma colUpdate_eq_sinkhorn (X : I → J → ℝ) (r : I → ℝ) (c v : J → ℝ) :
    colUpdate X r c v = sinkhorn X r c v := rfl

lemma colUpdate_pos {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) (j : J) :
    0 < colUpdate X r c v j := div_pos (hc j) (colDen_pos hX hr hv j)

/-- This binds the entropy mass to the ACTUAL unrenormalized column update. -/
lemma auxiliaryMass_original_ratio {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) (j : J) :
    auxiliaryMass X r v j = c j*v j/colUpdate X r c v j := by
  change v j*colDen X r v j = c j*v j/(c j/colDen X r v j)
  field_simp [ne_of_gt (hc j),ne_of_gt (colDen_pos hX hr hv j)]
  <;> ring

/-- Exact KL identity for one original BDRS auxiliary update, with its scalar retained. -/
theorem original_step_log_gain {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j) :
    logMean c (colUpdate X r c v)-logMean c v =
      relativeEntropy c (auxiliaryMass X r v)/(∑ j, c j) := by
  unfold logMean relativeEntropy
  rw [←sub_div,←Finset.sum_sub_distrib]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  have hratio : colUpdate X r c v j/v j = c j/auxiliaryMass X r v j := by
    change (c j/colDen X r v j)/v j = c j/(v j*colDen X r v j)
    ring
  rw [←mul_sub,←Real.log_div (ne_of_gt (colUpdate_pos hX hr hc hv j)) (ne_of_gt (hv j)),hratio]

/-- The literal weighted log mean cannot decrease at any positive original step. -/
theorem original_step_log_mean_nondec {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j)
    (hmass : ∑ i, r i = ∑ j, c j) :
    logMean c v ≤ logMean c (colUpdate X r c v) := by
  have hm : (∑ j, c j) = ∑ j, auxiliaryMass X r v j := by
    rw [auxiliaryMass_sum hX hv,hmass]
  have h : 0 ≤ relativeEntropy c (auxiliaryMass X r v)/(∑ j, c j) := div_nonneg
    (relativeEntropy_nonneg hc (auxiliaryMass_pos hX hr hv) hm)
    (Finset.sum_nonneg (s := Finset.univ) (fun j _ => (hc j).le))
  rw [←original_step_log_gain hX hr hc hv] at h
  linarith

/-- Strict equality occurs exactly when the literal auxiliary itself is unchanged. -/
theorem original_step_log_mean_eq_iff {X : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ}
    (hX : ∀ i j, 0 < X i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hv : ∀ j, 0 < v j)
    (hmass : ∑ i, r i = ∑ j, c j) :
    logMean c (colUpdate X r c v) = logMean c v ↔ colUpdate X r c v = v := by
  constructor
  · intro he
    have hm : (∑ j, c j) = ∑ j, auxiliaryMass X r v j := by
      rw [auxiliaryMass_sum hX hv,hmass]
    have hid := original_step_log_gain hX hr hc hv
    rw [he,sub_self] at hid
    have hR : (∑ j, c j) ≠ 0 := ne_of_gt
      (Finset.sum_pos (fun j _ => hc j) Finset.univ_nonempty)
    have hE : relativeEntropy c (auxiliaryMass X r v) = 0 := by
      have h := (div_eq_zero_iff).1 hid.symm
      exact h.resolve_right hR
    have hh := (relativeEntropy_eq_zero_iff hc (auxiliaryMass_pos hX hr hv) hm).1 hE
    funext j
    have hj := congrFun hh j
    change c j = v j*colDen X r v j at hj
    change c j/colDen X r v j = v j
    apply (div_eq_iff (ne_of_gt (colDen_pos hX hr hv j))).2
    exact hj
  · intro he
    rw [he]

#print axioms original_step_log_gain
#print axioms original_step_log_mean_nondec
#print axioms original_step_log_mean_eq_iff
end
end BDRS.AuxiliaryLogDrift
