import WeightedComplementSynchronization
import WeightedComplementCommonPair

namespace BDRS.WeightedDiagonalComplement
open BDRS.Cycle BDRS.SymmetricComplement Filter
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]
open scoped Topology
noncomputable section
set_option maxHeartbeats 700000

lemma ordinary_logGap_neg_iff {c z : I → ℝ} {a : ℝ} (ha0 : 0<a)
    (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hz : ∀ j,0<z j) (i j : I) :
    logGap (ordinary c a z) i j<0 ↔ logGap z i j<0 := by
  rw [logGap_swap (ordinary_pos hc ha hz) j i,logGap_swap hz j i]
  exact neg_lt_zero.trans ((ordinary_logGap_pos_iff ha0 hc ha hz j i).trans neg_lt_zero.symm)

/-- Honest Q2..Q6 production plus actual sign dynamics gives ONE fixed
coordinate pair synchronized for the WHOLE tail, irrespective of labels. -/
theorem actual_history_some_pair_synchronizes {c : I → ℝ} {a : ℝ} {Q : ℕ → I → ℝ}
    (ha0 : 0<a) (hc : ∀ i,0<c i) (ha : ∀ i,a<c i) (hcard : 3≤Fintype.card I) (hQ : ∀ n j,0<Q n j)
    (hrec : ∀ n j,ordinary c a (extrap Q n) j=Q (n+2) j) :
    ∃ i j : I,i≠j ∧ Tendsto (fun n => logGap (Q n) i j) atTop (𝓝 0) := by
  let x : ℕ → I → ℝ := fun n j => Real.log (Q (n+2) j)
  have hout (n : ℕ) : ordinary c a (extrap Q n)=Q (n+2) := funext (hrec n)
  have hlow : ∀ n : ℕ,n≤4 → ∀ top : I,(∀ k,x n k≤x n top) →
      ∀ i j : I,i≠top → j≠top → i≠j → |x n i-x n j|≤lowGap := by
    intro n hn top htop i j hit hjt hij
    have hz := extrap_pos hQ n
    have hSi := ordinary_pos hc ha hz i
    have hSj := ordinary_pos hc ha hz j
    have hStop := ordinary_pos hc ha hz top
    have hiMax : ordinary c a (extrap Q n) i≤ordinary c a (extrap Q n) top := by
      apply (Real.log_le_log_iff hSi hStop).1
      rw [hout n]
      exact htop i
    have hjMax : ordinary c a (extrap Q n) j≤ordinary c a (extrap Q n) top := by
      apply (Real.log_le_log_iff hSj hStop).1
      rw [hout n]
      exact htop j
    have hh := produced_low_gap hc ha ha0 hz hit.symm hjt.symm hij hiMax hjMax
    change |logGap (ordinary c a (extrap Q n)) i j|≤lowGap at hh
    rw [hout n,logGap_eq_sub (hQ (n+2))] at hh
    exact hh
  have hneg : ∀ n : ℕ,n≤2 → ∀ i j : I,i≠j →
      2*(x (n+1) i-x (n+1) j)-(x n i-x n j)<0 → x (n+2) i-x (n+2) j<0 := by
    intro n hn i j hij hb
    have hbare : logGap (extrap Q (n+2)) i j<0 := by
      rw [logGap_extrap hQ,logGap_eq_sub (hQ (n+2+1)),logGap_eq_sub (hQ (n+2))]
      simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hb
    have hh := (ordinary_logGap_neg_iff ha0 hc ha (extrap_pos hQ (n+2)) i j).2 hbare
    rw [hout (n+2),logGap_eq_sub (hQ (n+2+2))] at hh
    exact hh
  have hpos : ∀ n : ℕ,n≤2 → ∀ i j : I,i≠j →
      0<2*(x (n+1) i-x (n+1) j)-(x n i-x n j) → 0<x (n+2) i-x (n+2) j := by
    intro n hn i j hij hb
    have hbare : 0<logGap (extrap Q (n+2)) i j := by
      rw [logGap_extrap hQ,logGap_eq_sub (hQ (n+2+1)),logGap_eq_sub (hQ (n+2))]
      simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using hb
    have hh := (ordinary_logGap_pos_iff ha0 hc ha (extrap_pos hQ (n+2)) i j).2 hbare
    rw [hout (n+2),logGap_eq_sub (hQ (n+2+2))] at hh
    exact hh
  obtain ⟨N,hN,hsmall⟩ := finite_labels_small_pair x hcard lowGap_pos.le hlow hneg hpos
  obtain ⟨i,j,hij,h0,h1⟩ := hsmall
  refine ⟨i,j,hij,actual_history_gap_converges_of_tail ha0 hc ha hcard hQ hrec i j (N+2) ?_ ?_⟩
  · rw [logGap_eq_sub (hQ (N+2))]
    exact h0
  · rw [logGap_eq_sub (hQ (N+2+1))]
    simpa only [x,Nat.add_assoc,Nat.add_left_comm,Nat.add_comm] using h1

#print axioms actual_history_some_pair_synchronizes
end
end BDRS.WeightedDiagonalComplement
