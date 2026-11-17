import PhysicalLogDerivative

namespace BDRS.RankTwoNeighborhood
open BDRS.Cycle BDRS.PosteriorOverlap
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 200000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

def balancedJacobian (P : I → J → ℝ) (r : I → ℝ) (c : J → ℝ) (j h : J) : ℝ :=
  ∑ i,P i j*P i h/(c j*r i)

theorem balancedJacobian_positive {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hP : ∀ i j,0<P i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (j h : J) :
    0<balancedJacobian P r c j h :=
  Finset.sum_pos (fun i _ => div_pos (mul_pos (hP i j) (hP i h))
    (mul_pos (hc j) (hr i))) Finset.univ_nonempty

theorem balancedJacobian_row_sum {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) (j : J) :
    ∑ h,balancedJacobian P r c j h=1 := by
  have hs : ∀ i,(∑ h,P i j*P i h/(c j*r i))=P i j/c j := by
    intro i
    calc
      (∑ h,P i j*P i h/(c j*r i))=(P i j/(c j*r i))*(∑ h,P i h) := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro h _
        ring
      _ =P i j/c j := by
        rw [hrow]
        field_simp [ne_of_gt (hr i),ne_of_gt (hc j)]
  unfold balancedJacobian
  rw [Finset.sum_comm]
  simp_rw [hs]
  rw [←Finset.sum_div,hcol]
  exact div_self (ne_of_gt (hc j))

theorem balancedJacobian_reversible {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hr : ∀ i,0<r i) (hc : ∀ j,0<c j) (j h : J) :
    c j*balancedJacobian P r c j h=c h*balancedJacobian P r c h j := by
  unfold balancedJacobian
  rw [Finset.mul_sum,Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  field_simp [ne_of_gt (hr i),ne_of_gt (hc j),ne_of_gt (hc h)]
  <;> ring

/-- At a genuine positive balanced scaling, the actual finite posterior Jacobian
is the reversible positive Gram channel. All margins and scaling factors are explicit. -/
theorem logJacobian_at_balanced_scaling {K P : I → J → ℝ} {r a : I → ℝ} {c b : J → ℝ}
    (hK : ∀ i j,0<K i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (ha : ∀ i,0<a i) (hb : ∀ j,0<b j)
    (hrep : ∀ i j,P i j=a i*K i j*b j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    logJacobian K r (fun j => Real.log (b j))=balancedJacobian P r c := by
  have hri : ∀ i,r i=a i*rowDen K b i := by
    intro i
    rw [←hrow i]
    unfold rowDen
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    rw [hrep]
    ring
  have hpi : ∀ i j,rowProb K b i j=P i j/r i := by
    intro i j
    unfold rowProb
    rw [hrep,hri]
    field_simp [ne_of_gt (ha i),ne_of_gt (rowDen_pos hK hb i)]
  have hden : ∀ j,posteriorDen r (rowProb K b) j=c j := by
    intro j
    unfold posteriorDen
    rw [←hcol j]
    apply Finset.sum_congr rfl
    intro i _
    rw [hpi]
    field_simp [ne_of_gt (hr i)]
  have hpost : ∀ i j,posterior r (rowProb K b) i j=P i j/c j := by
    intro i j
    unfold posterior
    rw [hpi,hden]
    field_simp [ne_of_gt (hr i),ne_of_gt (hc j)]
  have he : (fun j => Real.exp (Real.log (b j)))=b := by
    funext j
    exact Real.exp_log (hb j)
  funext j h
  unfold logJacobian
  rw [he]
  unfold jacobianRows balancedJacobian
  apply Finset.sum_congr rfl
  intro i _
  rw [hpost,hpi]
  field_simp [ne_of_gt (hr i),ne_of_gt (hc j)]

#print axioms balancedJacobian_row_sum
#print axioms balancedJacobian_reversible
#print axioms logJacobian_at_balanced_scaling
end
end BDRS.RankTwoNeighborhood
