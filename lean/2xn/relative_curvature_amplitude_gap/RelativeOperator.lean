import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.DotProduct

namespace BDRS.RelativeAmplitude
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
variable {J : Type*} [Fintype J]

def normSq (a : J → ℝ) : ℝ := a ⬝ᵥ a
def lagVector (u : ℝ) (a b c : J → ℝ) : J → ℝ := b-(2*u) • a+u • c
def squareVector (u : ℝ) (a b c : J → ℝ) : J → ℝ :=
  (4*u) • (a-(1/2:ℝ) • (b+c))-(u*(1-u)*(2+u*(1-u))) • a

lemma normSq_nonneg (a : J → ℝ) : 0≤normSq a :=
  Finset.sum_nonneg (fun j hj => mul_self_nonneg (a j))

/-- The exact real square identity uses only three finite dot-product relations. -/
theorem relative_operator_square (u : ℝ) (a b c : J → ℝ)
    (hb : normSq b=normSq a) (hc : normSq c=normSq a)
    (hcross : a ⬝ᵥ b=a ⬝ᵥ c) :
    4*u*(normSq (lagVector u a b c)-(u*(1-u))^2*normSq (b-a))=
      normSq (squareVector u a b c)+
        u*(1-u)^4*(4*(1+u)-u^3)*normSq a := by
  unfold normSq at hb hc ⊢
  unfold lagVector squareVector
  simp only [dotProduct_sub,sub_dotProduct,dotProduct_add,add_dotProduct,
    smul_dotProduct,dotProduct_smul,smul_eq_mul]
  rw [dotProduct_comm b a,dotProduct_comm c a,dotProduct_comm c b,hb,hc,← hcross]
  ring

theorem relative_triple_coercivity {u : ℝ} (hu : 0≤u) (hu1 : u≤1)
    (a b c : J → ℝ) (hb : normSq b=normSq a) (hc : normSq c=normSq a)
    (hcross : a ⬝ᵥ b=a ⬝ᵥ c) :
    (u*(1-u))^2*normSq (b-a)≤normSq (lagVector u a b c) := by
  by_cases hz : u=0
  · subst u
    simpa [lagVector] using normSq_nonneg b
  have hup : 0<u := lt_of_le_of_ne hu (Ne.symm hz)
  have hv : 0≤1-u := sub_nonneg.mpr hu1
  have hbr : 0≤4*(1+u)-u^3 := by
    have hh := mul_nonneg (mul_nonneg hu hv) (by linarith : 0≤1+u)
    nlinarith
  have hcoef : 0≤u*(1-u)^4*(4*(1+u)-u^3) := by positivity
  have htotal : 0≤4*u*(normSq (lagVector u a b c)-(u*(1-u))^2*normSq (b-a)) := by
    rw [relative_operator_square u a b c hb hc hcross]
    exact add_nonneg (normSq_nonneg _) (mul_nonneg hcoef (normSq_nonneg a))
  exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_left (by positivity : 0<4*u)).mp htotal)

lemma normSq_perm (sigma : Equiv.Perm J) (z : J → ℝ) :
    normSq (fun i => z (sigma i))=normSq z := by
  unfold normSq dotProduct
  exact Equiv.sum_comp sigma (fun i => z i*z i)

lemma inverse_cross (sigma : Equiv.Perm J) (z : J → ℝ) :
    z ⬝ᵥ (fun i => z (sigma i))=z ⬝ᵥ (fun i => z (sigma.symm i)) := by
  unfold dotProduct
  calc
    (∑ i,z i*z (sigma i))=∑ i,z (sigma i)*z i := by
      apply Finset.sum_congr rfl
      intro i hi
      ring
    _ =∑ i,z i*z (sigma.symm i) := by
      simpa only [Equiv.symm_apply_apply] using
        Equiv.sum_comp sigma (fun i => z i*z (sigma.symm i))

/-- Every finite permutation, including every cyclic length, satisfies the coercivity. -/
theorem permutation_relative_coercivity (sigma : Equiv.Perm J) {u : ℝ}
    (hu : 0≤u) (hu1 : u≤1) (z : J → ℝ) :
    (u*(1-u))^2*normSq ((fun i => z (sigma i))-z)≤
      normSq (lagVector u z (fun i => z (sigma i)) (fun i => z (sigma.symm i))) :=
  relative_triple_coercivity hu hu1 z _ _ (normSq_perm sigma z)
    (normSq_perm sigma.symm z) (inverse_cross sigma z)

#print axioms relative_operator_square
#print axioms permutation_relative_coercivity
end
end BDRS.RelativeAmplitude
