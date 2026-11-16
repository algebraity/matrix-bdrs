import NoPeriodTwo

namespace BDRS.GradientEquality
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Equality in gradient antimonotonicity forces equal row denominators,
even for a rank-deficient positive kernel. -/
theorem rowDen_eq_of_pairing_nonnegative {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hpair : 0 ≤ ∑ j, (z j-w j)*(colDen K r z j-colDen K r w j)) : rowDen K z=rowDen K w := by
  let term (i : I) : ℝ := r i*(rowDen K z i-rowDen K w i)^2/(rowDen K z i*rowDen K w i)
  have ht (i : I) : 0 ≤ term i := div_nonneg
    (mul_nonneg (hr i).le (sq_nonneg _))
    (mul_pos (rowDen_pos hK hz i) (rowDen_pos hK hw i)).le
  rw [antimonotone_identity (fun i => ne_of_gt (rowDen_pos hK hz i))
    (fun i => ne_of_gt (rowDen_pos hK hw i))] at hpair
  change 0 ≤ -(∑ i, term i) at hpair
  have hsum : (∑ i, term i)=0 := le_antisymm (by linarith) (Finset.sum_nonneg (fun i _ => ht i))
  funext i
  have hle : term i≤∑ a, term a := Finset.single_le_sum (fun a _ => ht a) (Finset.mem_univ i)
  have hterm : term i=0 := le_antisymm (by rwa [hsum] at hle) (ht i)
  have hden : rowDen K z i*rowDen K w i≠0 := ne_of_gt (mul_pos (rowDen_pos hK hz i) (rowDen_pos hK hw i))
  have hnum : r i*(rowDen K z i-rowDen K w i)^2=0 := by
    have hh := (div_eq_iff hden).mp hterm
    simpa only [zero_mul] using hh
  have hsq : (rowDen K z i-rowDen K w i)^2=0 :=
    (mul_eq_zero.mp hnum).resolve_left (ne_of_gt (hr i))
  exact sub_eq_zero.mp (sq_eq_zero_iff.mp hsq)

theorem colDen_eq_of_pairing_nonnegative {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hpair : 0 ≤ ∑ j, (z j-w j)*(colDen K r z j-colDen K r w j)) : colDen K r z=colDen K r w := by
  have hrow := rowDen_eq_of_pairing_nonnegative hK hr hz hw hpair
  funext j
  unfold colDen
  rw [hrow]

theorem strict_pairing_of_gradients_ne {K : I → J → ℝ} {r : I → ℝ} {z w : J → ℝ}
    (hK : ∀ i j, 0 < K i j) (hr : ∀ i, 0 < r i) (hz : ∀ j, 0 < z j) (hw : ∀ j, 0 < w j)
    (hne : colDen K r z≠colDen K r w) :
    (∑ j, (z j-w j)*(colDen K r z j-colDen K r w j)) < 0 := by
  apply lt_of_not_ge
  intro hnn
  exact hne (colDen_eq_of_pairing_nonnegative hK hr hz hw hnn)

#print axioms rowDen_eq_of_pairing_nonnegative
#print axioms colDen_eq_of_pairing_nonnegative
#print axioms strict_pairing_of_gradients_ne
end
end BDRS.GradientEquality
