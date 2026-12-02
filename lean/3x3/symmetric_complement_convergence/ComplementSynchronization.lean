import ComplementLogResponse
import Mathlib.Analysis.SpecificLimits.Normed

namespace BDRS.SymmetricComplement
open BDRS.Cycle Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 700000

lemma storage_tube_margin :
    (tubeRho/tubeR)*(tubeBoxCoeff*lowGap)<sectorWidth := by
  convert bootstrap_log_margin using 1
  norm_num [tubeRho,tubeR,tubeBoxCoeff]
  ring

lemma real_tube_storage {d : ℕ → ℝ}
    (hstep : ∀ n,|2*d (n+1)-d n|≤sectorWidth →
      ∃ l : ℝ,0≤l ∧ l≤tubeR ∧ d (n+2)=l*(2*d (n+1)-d n))
    (h0 : |d 0|≤lowGap) (h1 : |d 1|≤lowGap) :
    ∀ n,pairStorage (d (n+1),d n)≤tubeRho^n*(tubeBoxCoeff*lowGap) := by
  have hB : 0≤tubeBoxCoeff*lowGap := mul_nonneg tubeBoxCoeff_pos.le lowGap_pos.le
  intro n
  induction n with
  | zero => simpa using pairStorage_box_bound lowGap_pos.le h1 h0
  | succ n ih =>
    have hstay : pairStorage (d (n+1),d n)≤tubeBoxCoeff*lowGap := by
      calc
        pairStorage (d (n+1),d n)≤tubeRho^n*(tubeBoxCoeff*lowGap) := ih
        _ ≤1*(tubeBoxCoeff*lowGap) := mul_le_mul_of_nonneg_right
          (pow_le_one₀ tubeRho_pos.le tubeRho_lt_one.le) hB
        _ =tubeBoxCoeff*lowGap := one_mul _
    have hbare : |2*d (n+1)-d n|≤sectorWidth := by
      apply le_of_lt
      calc
        |2*d (n+1)-d n|≤(tubeRho/tubeR)*pairStorage (d (n+1),d n) :=
          pairStorage_bare_bound (d (n+1),d n)
        _ ≤(tubeRho/tubeR)*(tubeBoxCoeff*lowGap) :=
          mul_le_mul_of_nonneg_left hstay (div_nonneg tubeRho_pos.le tubeR_pos.le)
        _ <sectorWidth := storage_tube_margin
    obtain ⟨l,hl0,hlr,hnext⟩ := hstep n hbare
    have hstate : (d (n+2),d (n+1))=linearPairStep l (d (n+1),d n) := by
      apply Prod.ext
      · change d (n+2)=2*l*d (n+1)-l*d n
        linarith
      · rfl
    calc
      pairStorage (d (n+1+1),d (n+1))=
          pairStorage (linearPairStep l (d (n+1),d n)) := congrArg pairStorage hstate
      _ ≤tubeRho*pairStorage (d (n+1),d n) := pairStorage_gain_contract hl0 hlr _
      _ ≤tubeRho*(tubeRho^n*(tubeBoxCoeff*lowGap)) :=
        mul_le_mul_of_nonneg_left ih tubeRho_pos.le
      _ =tubeRho^(n+1)*(tubeBoxCoeff*lowGap) := by rw [pow_succ]; ring

theorem real_tube_converges {d : ℕ → ℝ}
    (hstep : ∀ n,|2*d (n+1)-d n|≤sectorWidth →
      ∃ l : ℝ,0≤l ∧ l≤tubeR ∧ d (n+2)=l*(2*d (n+1)-d n))
    (h0 : |d 0|≤lowGap) (h1 : |d 1|≤lowGap) :
    Tendsto d atTop (𝓝 0) := by
  have hstore := real_tube_storage hstep h0 h1
  have hgeo : Tendsto (fun n => tubeRho^n*(tubeBoxCoeff*lowGap)) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one tubeRho_pos.le tubeRho_lt_one).mul_const
      (tubeBoxCoeff*lowGap)
  have habs : Tendsto (fun n => |d (n+1)|) atTop (𝓝 0) := by
    apply squeeze_zero (fun _ => abs_nonneg _)
    · intro n
      exact (pairStorage_fst_abs_le (d (n+1),d n)).trans (hstore n)
    · exact hgeo
  have hshift : Tendsto (fun n => d (n+1)) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    simpa only [Real.norm_eq_abs] using habs
  exact (tendsto_add_atTop_iff_nat 1).1 hshift

lemma logGap_eq_sub {q : Index → ℝ} (hq : ∀ j,0<q j) (i j : Index) :
    logGap q i j=Real.log (q i)-Real.log (q j) :=
  Real.log_div (ne_of_gt (hq i)) (ne_of_gt (hq j))

lemma extrap_pos {Q : ℕ → Index → ℝ} (hQ : ∀ n j,0<Q n j) (n : ℕ) :
    ∀ j,0<extrap Q n j := fun j =>
  div_pos (sq_pos_of_pos (hQ (n+1) j)) (hQ n j)

lemma logGap_extrap {Q : ℕ → Index → ℝ} (hQ : ∀ n j,0<Q n j)
    (n : ℕ) (i j : Index) :
    logGap (extrap Q n) i j=2*logGap (Q (n+1)) i j-logGap (Q n) i j := by
  rw [logGap_eq_sub (extrap_pos hQ n),logGap_eq_sub (hQ (n+1)),logGap_eq_sub (hQ n)]
  change Real.log ((Q (n+1) i)^2/Q n i)-Real.log ((Q (n+1) j)^2/Q n j)=_
  rw [Real.log_div (ne_of_gt (sq_pos_of_pos (hQ (n+1) i))) (ne_of_gt (hQ n i)),
    Real.log_div (ne_of_gt (sq_pos_of_pos (hQ (n+1) j))) (ne_of_gt (hQ n j)),
    Real.log_pow,Real.log_pow]
  norm_num
  <;> ring

/-- Actual SAME-history synchronization from one adjacent low-gap pair. -/
theorem actual_history_gap_converges {a : ℝ} {Q : ℕ → Index → ℝ}
    (ha0 : 0<a) (ha1 : a<1) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary a (extrap Q n) j=Q (n+2) j) (i j : Index)
    (h0 : |logGap (Q 0) i j|≤lowGap) (h1 : |logGap (Q 1) i j|≤lowGap) :
    Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  apply real_tube_converges (h0:=h0) (h1:=h1)
  intro n hsmall
  have hbare : |logGap (extrap Q n) i j|≤sectorWidth := by
    rw [logGap_extrap hQ]
    exact hsmall
  obtain ⟨l,hl0,hlr,heq⟩ := actual_pair_gain ha0 ha1 (extrap_pos hQ n) i j hbare
  refine ⟨l,hl0,hlr,?_⟩
  have hout : ordinary a (extrap Q n)=Q (n+2) := funext (hrec n)
  rwa [hout,logGap_extrap hQ] at heq

theorem actual_history_gap_converges_of_tail {a : ℝ} {Q : ℕ → Index → ℝ}
    (ha0 : 0<a) (ha1 : a<1) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary a (extrap Q n) j=Q (n+2) j) (i j : Index) (N : ℕ)
    (h0 : |logGap (Q N) i j|≤lowGap) (h1 : |logGap (Q (N+1)) i j|≤lowGap) :
    Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  let R : ℕ → Index → ℝ := fun n => Q (n+N)
  have hR : ∀ n j,0<R n j := fun n j => hQ _ _
  have hrecR : ∀ n j,ordinary a (extrap R n) j=R (n+2) j := by
    intro n j
    have he : extrap R n=extrap Q (n+N) := by
      funext k
      simp only [R,extrap,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm]
    rw [he]
    simpa only [R,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hrec (n+N) j
  have hh := actual_history_gap_converges ha0 ha1 hR hrecR i j
    (by simpa [R] using h0) (by simpa [R,Nat.add_comm] using h1)
  exact (tendsto_add_atTop_iff_nat N).1 hh

#print axioms real_tube_converges
#print axioms actual_history_gap_converges_of_tail
end
end BDRS.SymmetricComplement
