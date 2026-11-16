import NoPeriodTwo

namespace BDRS.SixColumnNecessity
open BDRS.Cycle BDRS.NoPeriodTwo
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- Mixed fixed-input coordinates and swapped inertial two-coordinate pairs cannot coexist
with two actual transitions unless all swapped output coordinates agree.
The two positive phase gauges may differ. No kernel covariance is assumed. -/
theorem mixed_involution_constant {K : I → J → ℝ} {r : I → ℝ}
    {c a b z w : J → ℝ} {lam mu : ℝ} (T : J ≃ J)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j)
    (ha : ∀ j, 0<a j) (hb : ∀ j, 0<b j) (hz : ∀ j, 0<z j) (hw : ∀ j, 0<w j)
    (hlam : 0<lam) (hmu : 0<mu)
    (hTc : ∀ j, c (T j)=c j) (hTa : ∀ j, a (T j)=b j) (hTb : ∀ j, b (T j)=a j)
    (hTz : ∀ j, z (T j)=w j) (hTw : ∀ j, w (T j)=z j)
    (hcase : ∀ j, (a j=b j ∧ z j=w j) ∨ (z j=(a j)^2/b j ∧ w j=(b j)^2/a j))
    (hSz : ∀ j, sinkhorn K r c z j=lam*b j) (hSw : ∀ j, sinkhorn K r c w j=mu*a j) : a=b := by
  have hanti := colDen_antimonotone hK hr hz hw
  have hDz := colDen_of_sinkhorn hK hr hz hb hlam hSz
  have hDw := colDen_of_sinkhorn hK hr hw ha hmu hSw
  simp only [hDz,hDw] at hanti
  let f : J → ℝ := fun j => (z j-w j)*(c j/(lam*b j)-c j/(mu*a j))
  let score : J → ℝ := fun j =>
    c j*(lam+mu)*(a j-b j)^2*((a j)^2+a j*b j+(b j)^2)/(lam*mu*(a j)^2*(b j)^2)
  change (∑ j, f j)≤0 at hanti
  have hpair : ∀ j, f j+f (T j)=score j := by
    intro j
    dsimp [f,score]
    rw [hTc j,hTa j,hTb j,hTz j,hTw j]
    rcases hcase j with ⟨hab,hzw⟩|⟨hza,hwb⟩
    · rw [hab,hzw]
      simp
    · rw [hza,hwb]
      field_simp [ne_of_gt (ha j),ne_of_gt (hb j),ne_of_gt hlam,ne_of_gt hmu]
      <;> ring
  have hsum : (∑ j, score j)=2*(∑ j, f j) := by
    simp_rw [←hpair]
    rw [Finset.sum_add_distrib,Equiv.sum_comp T f]
    ring
  by_contra hab
  obtain ⟨j,hj⟩ := Function.ne_iff.1 hab
  have hpos : 0<∑ k, score k := by
    apply Finset.sum_pos'
    · intro k _
      dsimp [score]
      have hka := ha k
      have hkb := hb k
      have hkc := hc k
      positivity
    · refine ⟨j,Finset.mem_univ _,?_⟩
      dsimp [score]
      have hja := ha j
      have hjb := hb j
      have hjc := hc j
      have hsq := sq_pos_of_ne_zero (sub_ne_zero.mpr hj)
      positivity
  linarith

#print axioms mixed_involution_constant
end
end BDRS.SixColumnNecessity
