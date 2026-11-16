import OutputLogEquality

namespace BDRS.TranspositionFour
open BDRS.Cycle BDRS.ProjectiveReduction BDRS.NoPeriodThree
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq J]

lemma rowDen_swap {K : I → J → ℝ} {p q : J} (e : I ≃ I)
    (hKsym : ∀ i j, K i (Equiv.swap p q j) = K (e i) j) (z : J → ℝ) (i : I) :
    rowDen K (fun j => z (Equiv.swap p q j)) i = rowDen K z (e i) := by
  unfold rowDen
  calc
    (∑ j, K i j*z (Equiv.swap p q j)) = ∑ j, K i (Equiv.swap p q j)*z j := by
      simpa using (Equiv.sum_comp (Equiv.swap p q) (fun j => K i j*z (Equiv.swap p q j))).symm
    _ = ∑ j, K (e i) j*z j := by simp_rw [hKsym]

lemma potential_swap {K : I → J → ℝ} {r : I → ℝ} {p q : J} (e : I ≃ I)
    (hKsym : ∀ i j, K i (Equiv.swap p q j) = K (e i) j)
    (hrsym : ∀ i, r (e i) = r i) (z : J → ℝ) :
    potential K r (fun j => z (Equiv.swap p q j)) = potential K r z := by
  unfold potential
  simp_rw [rowDen_swap e hKsym]
  calc
    (∑ i, r i*Real.log (rowDen K z (e i))) = ∑ i, r (e i)*Real.log (rowDen K z (e i)) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [hrsym]
    _ = ∑ i, r i*Real.log (rowDen K z i) := Equiv.sum_comp e (fun i => r i*Real.log (rowDen K z i))

lemma colDen_swap {K : I → J → ℝ} {r : I → ℝ} {p q : J} (e : I ≃ I)
    (hKsym : ∀ i j, K i (Equiv.swap p q j) = K (e i) j)
    (hrsym : ∀ i, r (e i) = r i) (z : J → ℝ) (j : J) :
    colDen K r (fun j => z (Equiv.swap p q j)) j = colDen K r z (Equiv.swap p q j) := by
  unfold colDen
  simp_rw [rowDen_swap e hKsym]
  calc
    (∑ i, K i j*(r i/rowDen K z (e i))) =
        ∑ i, K (e i) (Equiv.swap p q j)*(r (e i)/rowDen K z (e i)) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [hrsym]
      have hk := hKsym i (Equiv.swap p q j)
      simpa using congrArg (fun a : ℝ => a*(r i/rowDen K z (e i))) hk
    _ = ∑ i, K i (Equiv.swap p q j)*(r i/rowDen K z i) :=
      Equiv.sum_comp e (fun i => K i (Equiv.swap p q j)*(r i/rowDen K z i))

lemma sinkhorn_swap {K : I → J → ℝ} {r : I → ℝ} {c : J → ℝ} {p q : J} (e : I ≃ I)
    (hKsym : ∀ i j, K i (Equiv.swap p q j) = K (e i) j)
    (hrsym : ∀ i, r (e i) = r i) (hcsym : ∀ j, c (Equiv.swap p q j) = c j)
    (z : J → ℝ) (j : J) :
    sinkhorn K r c (fun j => z (Equiv.swap p q j)) j = sinkhorn K r c z (Equiv.swap p q j) := by
  unfold sinkhorn
  rw [colDen_swap e hKsym hrsym,hcsym]

lemma swap_log_support (p q : J) (hpq : p ≠ q) (h v : J → ℝ) :
    (∑ j, h j*(Real.log (v (Equiv.swap p q j))-Real.log (v j))) =
      (h p-h q)*(Real.log (v q)-Real.log (v p)) := by
  have he : ∀ j, h j*(Real.log (v (Equiv.swap p q j))-Real.log (v j)) =
      (if j=p then h p*(Real.log (v q)-Real.log (v p)) else 0)+
      (if j=q then h q*(Real.log (v p)-Real.log (v q)) else 0) := by
    intro j
    by_cases hjp : j=p
    · subst j
      simp [hpq]
    · by_cases hjq : j=q
      · subst j
        simp [hpq,hpq.symm]
      · simp [Equiv.swap_apply_def,hjp,hjq]
  simp_rw [he,Finset.sum_add_distrib]
  simp
  ring

lemma square_log_positive {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hne : a ≠ b) :
    0 < (a^2-b^2)*(Real.log a-Real.log b) := by
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hs : a^2-b^2 < 0 := by nlinarith
    have hl : Real.log a-Real.log b < 0 := sub_neg.2 (Real.log_lt_log ha hlt)
    exact mul_pos_of_neg_of_neg hs hl
  · have hs : 0 < a^2-b^2 := by nlinarith
    have hl : 0 < Real.log a-Real.log b := sub_pos.2 (Real.log_lt_log hb hgt)
    exact mul_pos hs hl

end
end BDRS.TranspositionFour
