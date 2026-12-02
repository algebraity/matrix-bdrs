import ComplementSynchronization
import ComplementFiveLabels

namespace BDRS.SymmetricComplement
open BDRS.Cycle Filter
open scoped Topology
noncomputable section
set_option maxHeartbeats 700000

lemma ordinary_logGap_neg_iff {a : ℝ} {z : Index → ℝ} (ha0 : 0<a)
    (ha1 : a<1) (hz : ∀ j,0<z j) (i j : Index) :
    logGap (ordinary a z) i j<0 ↔ logGap z i j<0 := by
  rw [logGap_swap (ordinary_pos ha1 hz) j i,logGap_swap hz j i]
  exact neg_lt_zero.trans ((ordinary_logGap_pos_iff ha0 ha1 hz j i).trans neg_lt_zero.symm)

/-- Honest Q2..Q6 production plus actual sign dynamics gives ONE fixed
coordinate pair synchronized for the WHOLE tail, irrespective of labels. -/
theorem actual_history_some_pair_synchronizes {a : ℝ} {Q : ℕ → Index → ℝ}
    (ha0 : 0<a) (ha1 : a<1) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary a (extrap Q n) j=Q (n+2) j) :
    ∃ i j : Index,i≠j ∧ Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  let x : ℕ → Index → ℝ := fun n j => Real.log (Q (n+2) j)
  have hout (n : ℕ) : ordinary a (extrap Q n)=Q (n+2) := funext (hrec n)
  have hlow : ∀ n : ℕ,n≤4 → ∀ top : Index,(∀ k,x n k≤x n top) →
      ∀ i j : Index,i≠top → j≠top → i≠j → |x n i-x n j|≤lowGap := by
    intro n hn top htop i j hit hjt hij
    have hz := extrap_pos hQ n
    have hSi := ordinary_pos ha1 hz i
    have hSj := ordinary_pos ha1 hz j
    have hStop := ordinary_pos ha1 hz top
    have hiMax : ordinary a (extrap Q n) i≤ordinary a (extrap Q n) top := by
      apply (Real.log_le_log_iff hSi hStop).1
      rw [hout n]
      exact htop i
    have hjMax : ordinary a (extrap Q n) j≤ordinary a (extrap Q n) top := by
      apply (Real.log_le_log_iff hSj hStop).1
      rw [hout n]
      exact htop j
    have hh := produced_low_gap ha0 ha1 hz hit.symm hjt.symm hij hiMax hjMax
    change |logGap (ordinary a (extrap Q n)) i j|≤lowGap at hh
    rw [hout n,logGap_eq_sub (hQ (n+2))] at hh
    exact hh
  have hneg : ∀ n : ℕ,n≤2 → ∀ i j : Index,i≠j →
      2*(x (n+1) i-x (n+1) j)-(x n i-x n j)<0 → x (n+2) i-x (n+2) j<0 := by
    intro n hn i j hij hb
    have hbare : logGap (extrap Q (n+2)) i j<0 := by
      rw [logGap_extrap hQ,logGap_eq_sub (hQ (n+2+1)),logGap_eq_sub (hQ (n+2))]
      simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hb
    have hh := (ordinary_logGap_neg_iff ha0 ha1 (extrap_pos hQ (n+2)) i j).2 hbare
    rw [hout (n+2),logGap_eq_sub (hQ (n+2+2))] at hh
    exact hh
  have hpos : ∀ n : ℕ,n≤2 → ∀ i j : Index,i≠j →
      0<2*(x (n+1) i-x (n+1) j)-(x n i-x n j) → 0<x (n+2) i-x (n+2) j := by
    intro n hn i j hij hb
    have hbare : 0<logGap (extrap Q (n+2)) i j := by
      rw [logGap_extrap hQ,logGap_eq_sub (hQ (n+2+1)),logGap_eq_sub (hQ (n+2))]
      simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hb
    have hh := (ordinary_logGap_pos_iff ha0 ha1 (extrap_pos hQ (n+2)) i j).2 hbare
    rw [hout (n+2),logGap_eq_sub (hQ (n+2+2))] at hh
    exact hh
  obtain ⟨N,hN,hsmall⟩ := five_labels_small_pair x lowGap_pos.le hlow hneg hpos
  obtain ⟨i,j,hij,h0,h1⟩ := hsmall
  refine ⟨i,j,hij,actual_history_gap_converges_of_tail ha0 ha1 hQ hrec i j (N+2) ?_ ?_⟩
  · rw [logGap_eq_sub (hQ (N+2))]
    exact h0
  · rw [logGap_eq_sub (hQ (N+2+1))]
    simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using h1

#print axioms actual_history_some_pair_synchronizes
end
end BDRS.SymmetricComplement
