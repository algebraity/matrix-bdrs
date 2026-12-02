import WeightedComplementLogResponse

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.SymmetricComplement Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 0
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

lemma logGap_eq_sub {q : I → ℝ} (hq : ∀ j,0<q j) (i j : I) :
    logGap q i j=Real.log (q i)-Real.log (q j) :=
  Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j))

lemma extrap_pos {Q : ℕ → I → ℝ} (hQ : ∀ n j,0<Q n j) (n : ℕ) :
    ∀ j,0<extrap Q n j := fun j =>
  div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)

lemma logGap_extrap {Q : ℕ → I → ℝ} (hQ : ∀ n j,0<Q n j)
    (n : ℕ) (i j : I) :
    logGap (extrap Q n) i j=2*logGap (Q (n+1)) i j-logGap (Q n) i j := by
  rw [logGap_eq_sub (extrap_pos hQ n),logGap_eq_sub (hQ (n+1)),logGap_eq_sub (hQ n)]
  change Real.log ((Q (n+1) i)^2/Q n i)-Real.log ((Q (n+1) j)^2/Q n j)=_
  rw [Real.log_div (ne_of_gt (sq_pos_of_pos (hQ (n+1) i))) (ne_of_gt (hQ n i)),
    Real.log_div (ne_of_gt (sq_pos_of_pos (hQ (n+1) j))) (ne_of_gt (hQ n j)),
    Real.log_pow,Real.log_pow]
  norm_num
  <;> ring

/-- Actual SAME-history synchronization from one adjacent low-gap pair. -/
theorem actual_history_gap_converges {c : I → ℝ} {a : ℝ} {Q : ℕ → I → ℝ}
    (ha0 : 0<a) (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hcard : 3≤Fintype.card I) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary c a (extrap Q n) j=Q (n+2) j) (i j : I)
    (h0 : |logGap (Q 0) i j|≤lowGap) (h1 : |logGap (Q 1) i j|≤lowGap) :
    Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  apply real_tube_converges (h0:=h0) (h1:=h1)
  intro n hsmall
  have hbare : |logGap (extrap Q n) i j|≤sectorWidth := by
    rw [logGap_extrap hQ]
    exact hsmall
  obtain ⟨l,hl0,hlr,heq⟩ := actual_pair_gain ha0 hc ha (extrap_pos hQ n) i j hcard hbare
  refine ⟨l,hl0,hlr,?_⟩
  have hout : ordinary c a (extrap Q n)=Q (n+2) := funext (hrec n)
  rwa [hout,logGap_extrap hQ] at heq

theorem actual_history_gap_converges_of_tail {c : I → ℝ} {a : ℝ} {Q : ℕ → I → ℝ}
    (ha0 : 0<a) (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hcard : 3≤Fintype.card I) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary c a (extrap Q n) j=Q (n+2) j) (i j : I) (N : ℕ)
    (h0 : |logGap (Q N) i j|≤lowGap) (h1 : |logGap (Q (N+1)) i j|≤lowGap) :
    Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  let R : ℕ → I → ℝ := fun n => Q (n+N)
  have hR : ∀ n j,0<R n j := fun n j => hQ _ _
  have hrecR : ∀ n j,ordinary c a (extrap R n) j=R (n+2) j := by
    intro n j
    have he : extrap R n=extrap Q (n+N) := by
      funext k
      simp only [R,extrap,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]
    rw [he]
    simpa only [R,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hrec (n+N) j
  have hh := actual_history_gap_converges ha0 hc ha hcard hR hrecR i j
    (by simpa [R] using h0) (by simpa [R,Nat.add_comm] using h1)
  exact (tendsto_add_atTop_iff_nat N).1 hh

#print axioms actual_history_gap_converges_of_tail
end
end BDRS.WeightedDiagonalComplement
