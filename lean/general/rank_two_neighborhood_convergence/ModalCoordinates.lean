import ModalEnergy
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Topology.Algebra.Module.FiniteDimension

namespace BDRS.RankTwoNeighborhood
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 150000

def modalShearScale {N : Type*} (l s : N → ℝ) (hs : ∀ i,s i≠0) :
    ((N → ℝ) × (N → ℝ)) ≃ₗ[ℝ] ((N → ℝ) × (N → ℝ)) where
  toFun p := (fun i => p.1 i-l i*p.2 i,fun i => s i*p.2 i)
  invFun p := (fun i => p.1 i+l i*(p.2 i/s i),fun i => p.2 i/s i)
  left_inv p := by
    apply Prod.ext <;> funext i <;> dsimp <;> field_simp [hs i] <;> ring
  right_inv p := by
    apply Prod.ext <;> funext i <;> dsimp <;> field_simp [hs i] <;> ring
  map_add' p q := by
    apply Prod.ext
    · funext i
      change (p.1 i+q.1 i)-l i*(p.2 i+q.2 i)=
        (p.1 i-l i*p.2 i)+(q.1 i-l i*q.2 i)
      ring
    · funext i
      change s i*(p.2 i+q.2 i)=s i*p.2 i+s i*q.2 i
      ring
  map_smul' a p := by
    apply Prod.ext
    · funext i
      change a*p.1 i-l i*(a*p.2 i)=a*(p.1 i-l i*p.2 i)
      ring
    · funext i
      change s i*(a*p.2 i)=a*(s i*p.2 i)
      ring

def modalFrame {N : Type*} [Fintype N] (l s : N → ℝ) (hs : ∀ i,s i≠0) :
    ((N → ℝ) × (N → ℝ)) ≃L[ℝ] EuclideanSpace ℝ (N ⊕ N) :=
  ((modalShearScale l s hs).trans
    ((LinearEquiv.sumArrowLequivProdArrow N N ℝ ℝ).symm.trans
      (WithLp.linearEquiv 2 ℝ ((N ⊕ N) → ℝ)).symm)).toContinuousLinearEquiv

@[simp] lemma modalFrame_inl {N : Type*} [Fintype N] (l s : N → ℝ) (hs : ∀ i,s i≠0)
    (p : (N → ℝ) × (N → ℝ)) (i : N) :
    modalFrame l s hs p (Sum.inl i)=p.1 i-l i*p.2 i := rfl

@[simp] lemma modalFrame_inr {N : Type*} [Fintype N] (l s : N → ℝ) (hs : ∀ i,s i≠0)
    (p : (N → ℝ) × (N → ℝ)) (i : N) :
    modalFrame l s hs p (Sum.inr i)=s i*p.2 i := rfl

theorem modalFrame_norm_sq {N : Type*} [Fintype N] (l s : N → ℝ) (hs : ∀ i,s i≠0)
    (d : ℝ) (hsq : ∀ i,(s i)^2=l i*(1-l i)+d) (p : (N → ℝ) × (N → ℝ)) :
    ‖modalFrame l s hs p‖^2=modalEnergy l d p := by
  rw [EuclideanSpace.real_norm_sq_eq,Fintype.sum_sum_type]
  simp only [modalFrame_inl,modalFrame_inr]
  rw [←Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [modeEnergy_coordinate_square,mul_pow,hsq i]

/-- A fixed invertible Euclidean coordinate frame makes the actual modal pair
operator contractive. Strictly positive d retains every ZERO eigenmode. -/
theorem exists_modal_contraction_frame {N : Type*} [Fintype N] {l : N → ℝ}
    {mu rho d : ℝ} (hl : ∀ i,0≤l i) (hlmu : ∀ i,l i≤mu)
    (hmu : 0≤mu) (hmu1 : mu<1) (hmurho : mu<rho) (hrho1 : rho<1)
    (hd : 0<d) (hdb : d≤(rho-mu)*(1-mu)) :
    ∃ C : ((N → ℝ) × (N → ℝ)) ≃L[ℝ] EuclideanSpace ℝ (N ⊕ N),
      ∃ q : ℝ,0≤q ∧ q<1 ∧
        ∀ p,‖C (modalPairStep l p)‖≤q*‖C p‖ := by
  let s : N → ℝ := fun i => Real.sqrt (l i*(1-l i)+d)
  have hw : ∀ i,0<l i*(1-l i)+d := by
    intro i
    have hi : 0≤l i*(1-l i) := mul_nonneg (hl i) (sub_nonneg.2 ((hlmu i).trans hmu1.le))
    linarith
  have hs : ∀ i,s i≠0 := fun i => ne_of_gt (Real.sqrt_pos.2 (hw i))
  have hsq : ∀ i,(s i)^2=l i*(1-l i)+d := fun i => Real.sq_sqrt (hw i).le
  let C := modalFrame l s hs
  have hrho : 0≤rho := hmu.trans hmurho.le
  refine ⟨C,Real.sqrt rho,Real.sqrt_nonneg _,?_,?_⟩
  · exact (Real.sqrt_lt hrho (by norm_num : (0:ℝ)≤1)).2 (by simpa using hrho1)
  · intro p
    have hh := modalEnergy_contract hl hlmu hmu1 hmurho hd.le hdb p
    have hn : ∀ p,‖C p‖^2=modalEnergy l d p := modalFrame_norm_sq l s hs d hsq
    rw [←hn (modalPairStep l p),←hn p] at hh
    have hsqbound : ‖C (modalPairStep l p)‖^2≤(Real.sqrt rho*‖C p‖)^2 := by
      simpa only [mul_pow,Real.sq_sqrt hrho] using hh
    exact (sq_le_sq₀ (norm_nonneg _) (mul_nonneg (Real.sqrt_nonneg _) (norm_nonneg _))).1 hsqbound

#print axioms modalFrame_norm_sq
#print axioms exists_modal_contraction_frame
end
end BDRS.RankTwoNeighborhood
