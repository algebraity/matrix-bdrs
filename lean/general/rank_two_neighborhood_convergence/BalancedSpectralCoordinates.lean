import BalancedMeanZero
import ModalCoordinates
import Mathlib.Analysis.InnerProductSpace.Spectrum

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 250000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- The ACTUAL balanced mean-zero channel supplies a fixed contracting frame for
its inertial pair derivative. The finite maximum includes zero, so no nonempty
projective-spectrum or nonzero-eigenvalue premise is introduced. -/
theorem balanced_mean_pair_has_contraction_frame [DecidableEq J]
    {P : I → J → ℝ} {r : I → ℝ} {c : J → ℝ}
    (hP : ∀ i j,0<P i j) (hr : ∀ i,0<r i) (hc : ∀ j,0<c j)
    (hrow : ∀ i,∑ j,P i j=r i) (hcol : ∀ j,∑ i,P i j=c j) :
    let T := balancedMeanOperator P r c hr hc hrow hcol
    let N := Module.finrank ℝ (columnMeanZero c)
    ∃ C : (columnMeanZero c × columnMeanZero c) ≃L[ℝ]
        EuclideanSpace ℝ (Fin N ⊕ Fin N),
      ∃ q : ℝ,0≤q ∧ q<1 ∧
        ∀ p,‖C ((2:ℝ) • T p.1-T p.2,p.1)‖≤q*‖C p‖ := by
  classical
  dsimp only
  let T := balancedMeanOperator P r c hr hc hrow hcol
  have hpos := balancedMeanOperator_positive P r c hr hc hrow hcol
  let N := Module.finrank ℝ (columnMeanZero c)
  let l : Fin N → ℝ := hpos.isSymmetric.eigenvalues rfl
  let b : OrthonormalBasis (Fin N) ℝ (columnMeanZero c) := hpos.isSymmetric.eigenvectorBasis rfl
  have hl0 : ∀ i,0≤l i := fun i => hpos.nonneg_eigenvalues rfl i
  have hl1 : ∀ i,l i<1 := by
    intro i
    exact balancedMean_eigenvalue_lt_one hP hr hc hrow hcol (b.toBasis.ne_zero i)
      (hpos.isSymmetric.apply_eigenvectorBasis rfl i)
  let S : Finset ℝ := insert 0 (Finset.univ.image l)
  have hS : S.Nonempty := by simp [S]
  let mu : ℝ := S.max' hS
  have hmu0 : 0≤mu := S.le_max' 0 (by simp [S])
  have hlmu : ∀ i,l i≤mu := fun i => S.le_max' (l i) (by simp [S])
  have hmu1 : mu<1 := by
    have hm : mu∈insert 0 (Finset.univ.image l) := S.max'_mem hS
    rcases Finset.mem_insert.1 hm with hz|hm
    · rw [hz]
      norm_num
    · obtain ⟨i,_,hi⟩ := Finset.mem_image.1 hm
      rw [←hi]
      exact hl1 i
  let rho : ℝ := (mu+1)/2
  let d : ℝ := ((rho-mu)*(1-mu))/2
  have hmurho : mu<rho := by dsimp [rho]; linarith
  have hrho1 : rho<1 := by dsimp [rho]; linarith
  have hd : 0<d := by dsimp [d]; positivity
  have hdb : d≤(rho-mu)*(1-mu) := by
    dsimp [d]
    nlinarith [mul_pos (sub_pos.2 hmurho) (sub_pos.2 hmu1)]
  obtain ⟨C0,q,hq0,hq1,hC0⟩ := exists_modal_contraction_frame hl0 hlmu hmu0 hmu1
    hmurho hrho1 hd hdb
  let e : columnMeanZero c ≃L[ℝ] (Fin N → ℝ) := b.toBasis.equivFun.toContinuousLinearEquiv
  have he : ∀ x,e (T x)=(fun i => l i*e x i) := by
    intro x
    funext i
    change b.toBasis.equivFun (T x) i=l i*b.toBasis.equivFun x i
    simp only [OrthonormalBasis.coe_toBasis_repr,LinearEquiv.trans_apply]
    exact hpos.isSymmetric.eigenvectorBasis_apply_self_apply rfl x i
  let E : (columnMeanZero c × columnMeanZero c) ≃L[ℝ] ((Fin N → ℝ) × (Fin N → ℝ)) :=
    e.prodCongr e
  have hE : ∀ p,E ((2:ℝ) • T p.1-T p.2,p.1)=modalPairStep l (E p) := by
    intro p
    apply Prod.ext
    · funext i
      change e ((2:ℝ) • T p.1-T p.2) i=2*l i*e p.1 i-l i*e p.2 i
      rw [map_sub,map_smul,he,he]
      change 2*(l i*e p.1 i)-l i*e p.2 i=_
      ring
    · rfl
  refine ⟨E.trans C0,q,hq0,hq1,?_⟩
  intro p
  change ‖C0 (E ((2:ℝ) • T p.1-T p.2,p.1))‖≤q*‖C0 (E p)‖
  rw [hE]
  exact hC0 (E p)

#print axioms balanced_mean_pair_has_contraction_frame
end
end BDRS.RankTwoNeighborhood
