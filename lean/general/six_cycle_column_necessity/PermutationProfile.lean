import MixedInvolution
import NoPeriodThree

namespace BDRS.SixColumnNecessity
open BDRS.Cycle BDRS.NoPeriodThree
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
variable {I J : Type*} [Fintype I] [Fintype J] [Nonempty I] [Nonempty J]

lemma perm_pow_apply_add (P : Equiv.Perm J) (a b : ℕ) (j : J) :
    (P^(a+b)) j=(P^a) ((P^b) j) := by rw [pow_add]; rfl

lemma fixed_pow_multiple (P : Equiv.Perm J) (j : J) {n : ℕ}
    (hn : (P^n) j=j) (k : ℕ) : (P^(n*k)) j=j := by
  induction k with
  | zero => simp
  | succ k ih => rw [Nat.mul_succ,perm_pow_apply_add,hn,ih]

lemma local_two_three_six (P : Equiv.Perm J)
    (hloc : ∀ j, (P^2) j=j ∨ (P^3) j=j) : P^6=1 := by
  ext j
  change (P^6) j=j
  rcases hloc j with h2|h3
  · simpa using fixed_pow_multiple P j h2 3
  · simpa using fixed_pow_multiple P j h3 2

lemma two_fixed_powers (P : Equiv.Perm J) (j : J) (h2 : (P^2) j=j) :
    (P^3) j=P j ∧ (P^4) j=j ∧ (P^5) j=P j := by
  have h4 : (P^4) j=j := by simpa using fixed_pow_multiple P j h2 2
  have h3 : (P^3) j=P j := by
    change (P^(1+2)) j=P j
    rw [perm_pow_apply_add,h2,pow_one]
  have h5 : (P^5) j=P j := by
    change (P^(1+4)) j=P j
    rw [perm_pow_apply_add,h4,pow_one]
  exact ⟨h3,h4,h5⟩

lemma three_fixed_powers (P : Equiv.Perm J) (j : J) (h3 : (P^3) j=j) :
    (P^4) j=P j ∧ (P^5) j=(P^2) j := by
  constructor
  · change (P^(1+3)) j=P j
    rw [perm_pow_apply_add,h3,pow_one]
  · change (P^(2+3)) j=(P^2) j
    rw [perm_pow_apply_add,h3]

/-- Only the two actual transitions separated by three phases are needed to kill all two-cycles.
Equal column masses are required only on the literal two-cycles. -/
theorem two_transitions_force_third_invariance {K : I → J → ℝ} {r : I → ℝ}
    {c q : J → ℝ} {lam mu : ℝ} (P : Equiv.Perm J)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : 0<lam) (hmu : 0<mu)
    (hloc : ∀ j, (P^2) j=j ∨ (P^3) j=j)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hS0 : ∀ j, sinkhorn K r c (fun j => (q j)^2/q ((P^5) j)) j=lam*q (P j))
    (hS3 : ∀ j, sinkhorn K r c (fun j => (q ((P^3) j))^2/q ((P^2) j)) j=mu*q ((P^4) j)) :
    ∀ j, q ((P^3) j)=q j := by
  have h6 := local_two_three_six P hloc
  have hp (n : ℕ) : P^(n+6)=P^n := by rw [pow_add,h6,mul_one]
  have h7 : P^7=P := by simpa using hp 1
  have h8 : P^8=P^2 := hp 2
  have h9 : P^9=P^3 := hp 3
  let T : J ≃ J := P^3
  let a : J → ℝ := fun j => q ((P^4) j)
  let b : J → ℝ := fun j => q (P j)
  let z : J → ℝ := fun j => (q j)^2/q ((P^5) j)
  let w : J → ℝ := fun j => (q ((P^3) j))^2/q ((P^2) j)
  have hTa : ∀ j, a (T j)=b j := by
    intro j
    dsimp only [a,b,T]
    rw [←perm_pow_apply_add,h7]
  have hTb : ∀ j, b (T j)=a j := by
    intro j
    change q ((P^1) ((P^3) j))=q ((P^4) j)
    rw [←perm_pow_apply_add]
  have hTz : ∀ j, z (T j)=w j := by
    intro j
    dsimp only [z,w,T]
    rw [←perm_pow_apply_add,h8]
  have hTw : ∀ j, w (T j)=z j := by
    intro j
    dsimp only [z,w,T]
    rw [←perm_pow_apply_add,←perm_pow_apply_add,h6]
    simp
  have hTc : ∀ j, c (T j)=c j := by
    intro j
    dsimp only [T]
    rcases hloc j with h2|h3
    · rw [(two_fixed_powers P j h2).1]
      exact hc2 j h2
    · rw [h3]
  have hcase : ∀ j, (a j=b j ∧ z j=w j) ∨ (z j=(a j)^2/b j ∧ w j=(b j)^2/a j) := by
    intro j
    rcases hloc j with h2|h3
    · right
      obtain ⟨hp3,hp4,hp5⟩ := two_fixed_powers P j h2
      dsimp only [a,b,z,w]
      rw [h2,hp3,hp4,hp5]
      exact ⟨rfl,rfl⟩
    · left
      obtain ⟨hp4,hp5⟩ := three_fixed_powers P j h3
      dsimp only [a,b,z,w]
      rw [h3,hp4,hp5]
      exact ⟨rfl,rfl⟩
  have hab : a=b := mixed_involution_constant T hK hr hc (fun j => hq _) (fun j => hq _)
    (fun j => div_pos (sq_pos_of_pos (hq j)) (hq _))
    (fun j => div_pos (sq_pos_of_pos (hq _)) (hq _)) hlam hmu hTc hTa hTb hTz hTw hcase hS0 hS3
  intro j
  have hh := congrFun hab ((P^5) j)
  change q ((P^4) ((P^5) j))=q ((P^1) ((P^5) j)) at hh
  rw [←perm_pow_apply_add,←perm_pow_apply_add,h9,h6] at hh
  simpa using hh

def direction (P : Equiv.Perm J) (q : J → ℝ) (k : Fin 6) : J → ℝ := fun j => q ((P^k.val) j)
def phaseInput (P : Equiv.Perm J) (q : J → ℝ) (k : Fin 6) : J → ℝ :=
  fun j => (direction P q k j)^2/direction P q (k+5) j

lemma phase_zero (P : Equiv.Perm J) (q : J → ℝ) :
    phaseInput P q 0=(fun j => (q j)^2/q ((P^5) j)) := rfl
lemma phase_one (P : Equiv.Perm J) (q : J → ℝ) :
    phaseInput P q 1=(fun j => (q (P j))^2/q j) := rfl
lemma phase_two (P : Equiv.Perm J) (q : J → ℝ) :
    phaseInput P q 2=(fun j => (q ((P^2) j))^2/q (P j)) := rfl
lemma phase_three (P : Equiv.Perm J) (q : J → ℝ) :
    phaseInput P q 3=(fun j => (q ((P^3) j))^2/q ((P^2) j)) := rfl

/-- Complete actual phase-equation exclusion, with arbitrary row count, positive phase gauges
and equal marginals only on the two-cycles. No covariance or equal-total premise remains. -/
theorem no_nonconstant_two_three_profile {K : I → J → ℝ} {r : I → ℝ} {c q : J → ℝ}
    (P : Equiv.Perm J) (lam : Fin 6 → ℝ)
    (hK : ∀ i j, 0<K i j) (hr : ∀ i, 0<r i) (hc : ∀ j, 0<c j) (hq : ∀ j, 0<q j)
    (hlam : ∀ k, 0<lam k)
    (hloc : ∀ j, (P^2) j=j ∨ (P^3) j=j)
    (hc2 : ∀ j, (P^2) j=j → c (P j)=c j)
    (hstep : ∀ k j, sinkhorn K r c (phaseInput P q k) j=lam k*direction P q (k+1) j) :
    ∀ j, q (P j)=q j := by
  have hs0 := hstep (0:Fin 6)
  have hs1 := hstep (1:Fin 6)
  have hs2 := hstep (2:Fin 6)
  have hs3 := hstep (3:Fin 6)
  rw [phase_zero] at hs0
  rw [phase_one] at hs1
  rw [phase_two] at hs2
  rw [phase_three] at hs3
  simp only [direction] at hs0 hs1 hs2 hs3
  change (∀ j, sinkhorn K r c (fun j => (q j)^2/q ((P^5) j)) j=lam 0*q (P j)) at hs0
  change (∀ j, sinkhorn K r c (fun j => (q (P j))^2/q j) j=lam 1*q ((P^2) j)) at hs1
  change (∀ j, sinkhorn K r c (fun j => (q ((P^2) j))^2/q (P j)) j=lam 2*q ((P^3) j)) at hs2
  change (∀ j, sinkhorn K r c (fun j => (q ((P^3) j))^2/q ((P^2) j)) j=lam 3*q ((P^4) j)) at hs3
  have hq3 := two_transitions_force_third_invariance P hK hr hc hq (hlam 0) (hlam 3) hloc hc2 hs0 hs3
  have hq5 : ∀ j, q ((P^5) j)=q ((P^2) j) := by
    intro j
    have hh := hq3 ((P^2) j)
    rw [←perm_pow_apply_add] at hh
    exact hh
  simp only [hq5] at hs0
  simp only [hq3] at hs2
  obtain ⟨t,u,ht,hu,hqt,hqu⟩ := no_projective_three_cycle
    (a:=q) (b:=fun j => q (P j)) (d:=fun j => q ((P^2) j)) hK hr hc hq
    (fun j => hq (P j)) (fun j => hq ((P^2) j))
    (hlam 0) (hlam 1) (hlam 2) hs0 hs1 hs2
  have hsumpos : 0<∑ j, q j := Finset.sum_pos (fun j _ => hq j) Finset.univ_nonempty
  have heq : (∑ j, q j)=t*(∑ j, q j) := by
    calc
      (∑ j, q j)=∑ j, t*q (P j) := Finset.sum_congr rfl (fun j _ => hqt j)
      _ = t*(∑ j, q (P j)) := by rw [Finset.mul_sum]
      _ = t*(∑ j, q j) := by rw [Equiv.sum_comp P q]
  have ht1 : t=1 := by nlinarith
  intro j
  have hh := hqt j
  simpa only [ht1,one_mul] using hh.symm

#print axioms two_transitions_force_third_invariance
#print axioms no_nonconstant_two_three_profile
end
end BDRS.SixColumnNecessity
