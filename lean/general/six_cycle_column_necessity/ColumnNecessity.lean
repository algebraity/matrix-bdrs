import PermutationProfile
import FiniteOrbit
import Mathlib.Data.Fintype.EquivFin

namespace BDRS.SixColumnNecessity
open BDRS.Cycle
open scoped BigOperators
noncomputable section
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

/-- A nonconstant actual permutation-generated six-phase profile needs a six-point column orbit.
No covariance, rank, equal-total or equal-phase-gauge premise is used. -/
theorem six_column_orbit_necessary {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (P : Equiv.Perm J) (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k) (h6 : P^6=1)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput P q k) j=lam k*direction P q (k+1) j)
    (hnot : ¬∀ j, q (P j)=q j) :
    ∃ j : J, Function.Injective (fun k : Fin 6 => (P^k.val) j) := by
  classical
  have hex : ∃ j, (P^2) j≠j ∧ (P^3) j≠j := by
    by_contra hn
    have hloc : ∀ j, (P^2) j=j ∨ (P^3) j=j := by
      intro j
      by_cases h2 : (P^2) j=j
      · exact Or.inl h2
      · right
        by_contra h3
        exact hn ⟨j,h2,h3⟩
    exact hnot (no_nonconstant_two_three_profile P lam hK hr hc hq hlam hloc hc2 hstep)
  obtain ⟨j,h2,h3⟩ := hex
  exact ⟨j,orbit_six_injective P h6 j h2 h3⟩

theorem at_least_six_columns {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (P : Equiv.Perm J) (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k) (h6 : P^6=1)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput P q k) j=lam k*direction P q (k+1) j)
    (hnot : ¬∀ j, q (P j)=q j) : 6≤Fintype.card J := by
  obtain ⟨j,hj⟩ := six_column_orbit_necessary P lam hK hr hc hq hlam h6 hc2 hstep hnot
  simpa only [Fintype.card_fin] using Fintype.card_le_of_injective (fun k : Fin 6 => (P^k.val) j) hj

/-- Complete no-profile corollary for at most five columns and a permutation of order dividing six. -/
theorem at_most_five_profile_constant {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (P : Equiv.Perm J) (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k) (h6 : P^6=1) (hcard : Fintype.card J≤5)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput P q k) j=lam k*direction P q (k+1) j) :
    ∀ j, q (P j)=q j := by
  by_contra hn
  have h := at_least_six_columns P lam hK hr hc hq hlam h6 hc2 hstep hn
  omega

/-- On exactly six columns every column lies on the required six-cycle. -/
theorem six_columns_full_orbit {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (P : Equiv.Perm J) (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k) (h6 : P^6=1) (hcard : Fintype.card J=6)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput P q k) j=lam k*direction P q (k+1) j)
    (hnot : ¬∀ j, q (P j)=q j) :
    ∃ j : J, Function.Bijective (fun k : Fin 6 => (P^k.val) j) := by
  obtain ⟨j,hj⟩ := six_column_orbit_necessary P lam hK hr hc hq hlam h6 hc2 hstep hnot
  refine ⟨j,(Fintype.bijective_iff_injective_and_card _).mpr ⟨hj,?_⟩⟩
  simp [hcard]

#print axioms six_column_orbit_necessary
#print axioms at_most_five_profile_constant
#print axioms six_columns_full_orbit
end
end BDRS.SixColumnNecessity
