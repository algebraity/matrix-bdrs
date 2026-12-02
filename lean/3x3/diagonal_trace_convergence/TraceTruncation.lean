import TraceCovariance
import TraceGraph

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 450000

def retainedRaw (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i j : Index) : ℝ :=
  if i=j ∨ eta≤rowProb K z i j then rowProb K z i j else 0
def droppedRaw (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i j : Index) : ℝ :=
  if i=j ∨ eta≤rowProb K z i j then 0 else rowProb K z i j
def retainedMass (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i : Index) : ℝ :=
  ∑ j,retainedRaw K z eta i j
def droppedMass (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i : Index) : ℝ :=
  ∑ j,droppedRaw K z eta i j
def retainedProb (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i j : Index) : ℝ :=
  retainedRaw K z eta i j/retainedMass K z eta i

lemma retainedRaw_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i j : Index) : 0≤retainedRaw K z eta i j := by
  unfold retainedRaw
  split_ifs
  · exact (rowProb_pos hK hz i j).le
  · exact le_rfl
lemma droppedRaw_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i j : Index) : 0≤droppedRaw K z eta i j := by
  unfold droppedRaw
  split_ifs
  · exact le_rfl
  · exact (rowProb_pos hK hz i j).le
lemma retainedRaw_diag (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i : Index) :
    retainedRaw K z eta i i=rowProb K z i i := by simp [retainedRaw]
lemma droppedRaw_diag (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i : Index) :
    droppedRaw K z eta i i=0 := by simp [droppedRaw]
lemma retained_add_dropped (K : Index → Index → ℝ) (z : Index → ℝ) (eta : ℝ) (i j : Index) :
    retainedRaw K z eta i j+droppedRaw K z eta i j=rowProb K z i j := by
  unfold retainedRaw droppedRaw
  split_ifs <;> ring
lemma retainedMass_add_dropped {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i : Index) :
    retainedMass K z eta i+droppedMass K z eta i=1 := by
  unfold retainedMass droppedMass
  rw [←Finset.sum_add_distrib]
  simp_rw [retained_add_dropped]
  exact rowProb_sum hK hz i
lemma retainedMass_pos {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i : Index) : 0<retainedMass K z eta i := by
  have hh : retainedRaw K z eta i i≤retainedMass K z eta i :=
    Finset.single_le_sum (fun j _ => retainedRaw_nonneg hK hz eta i j) (Finset.mem_univ i)
  rw [retainedRaw_diag] at hh
  exact (rowProb_pos hK hz i i).trans_le hh
lemma retainedMass_le_one {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i : Index) : retainedMass K z eta i≤1 := by
  have hh := retainedMass_add_dropped hK hz eta i
  have hd : 0≤droppedMass K z eta i :=
    Finset.sum_nonneg (fun j _ => droppedRaw_nonneg hK hz eta i j)
  linarith
lemma retainedProb_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i j : Index) :
    0≤retainedProb K z eta i j := div_nonneg (retainedRaw_nonneg hK hz eta i j) (retainedMass_pos hK hz eta i).le
lemma retainedProb_sum {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i : Index) :
    ∑ j,retainedProb K z eta i j=1 := by
  unfold retainedProb
  rw [←Finset.sum_div]
  exact div_self (ne_of_gt (retainedMass_pos hK hz eta i))

lemma droppedMass_le_two_eta {K : Index → Index → ℝ} {z : Index → ℝ} {eta : ℝ}
    (heta : 0≤eta) (i : Index) : droppedMass K z eta i≤2*eta := by
  have hpiece (j : Index) : droppedRaw K z eta i j≤(if j=i then 0 else eta) := by
    by_cases hji : j=i
    · subst j
      simp [droppedRaw]
    · have hij : i≠j := Ne.symm hji
      by_cases hk : eta≤rowProb K z i j
      · simp [droppedRaw,hij,hk,hji,heta]
      · have hh : rowProb K z i j<eta := lt_of_not_ge hk
        simp only [droppedRaw,hij,false_or,hk,ite_false,hji]
        exact hh.le
  have hh : droppedMass K z eta i≤∑ j : Index,(if j=i then (0:ℝ) else eta) :=
    Finset.sum_le_sum (fun j _ => hpiece j)
  have hcount : (∑ j : Index,if j=i then (0:ℝ) else eta)=2*eta := by
    fin_cases i <;> norm_num [Fin.sum_univ_three] <;> ring
  exact hh.trans_eq hcount

lemma retained_row_l1_exact {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (eta : ℝ) (i : Index) :
    (∑ j,|rowProb K z i j-retainedProb K z eta i j|)=2*droppedMass K z eta i := by
  have hM := retainedMass_pos hK hz eta i
  have hMone := retainedMass_le_one hK hz eta i
  have hpiece (j : Index) : |rowProb K z i j-retainedProb K z eta i j|=
      retainedProb K z eta i j-retainedRaw K z eta i j+droppedRaw K z eta i j := by
    by_cases hk : i=j ∨ eta≤rowProb K z i j
    · have hle : rowProb K z i j≤retainedProb K z eta i j := by
        unfold retainedProb
        rw [show retainedRaw K z eta i j=rowProb K z i j by simp [retainedRaw,hk]]
        apply (le_div_iff₀ hM).2
        nlinarith [mul_le_mul_of_nonneg_left hMone (rowProb_pos hK hz i j).le]
      rw [abs_of_nonpos (sub_nonpos.2 hle)]
      simp only [retainedRaw,droppedRaw,hk,ite_true]
      ring
    · simp [retainedProb,retainedRaw,droppedRaw,hk,abs_of_pos (rowProb_pos hK hz i j)]
  simp_rw [hpiece]
  rw [Finset.sum_add_distrib,Finset.sum_sub_distrib,retainedProb_sum hK hz]
  have hh := retainedMass_add_dropped hK hz eta i
  change 1-retainedMass K z eta i+droppedMass K z eta i=2*droppedMass K z eta i
  linarith
theorem actual_retained_row_l1 {K : Index → Index → ℝ} {z : Index → ℝ} {eta : ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (heta : 0≤eta) (i : Index) :
    (∑ j,|rowProb K z i j-retainedProb K z eta i j|)≤4*eta := by
  rw [retained_row_l1_exact hK hz]
  linarith [droppedMass_le_two_eta (K:=K) (z:=z) heta i]

lemma retained_active_of_nonzero {K : Index → Index → ℝ} {z : Index → ℝ} {eta : ℝ}
    {i j : Index} (hij : i≠j) (hp : retainedProb K z eta i j≠0) : activeEdge K z eta i j := by
  refine ⟨hij,?_⟩
  by_contra hh
  have hk : ¬(i=j ∨ eta≤rowProb K z i j) := not_or.mpr ⟨hij,hh⟩
  exact hp (by simp [retainedProb,retainedRaw,hk])
theorem criterion_retained_support {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j,0<K i j) (hz : ∀ j,0<z j) (hdiag : ∀ i,K i i=1) (hcrit : EntryCriterion K) :
    (∃ s,∀ i j,i≠j → retainedProb K z (1/288) i j≠0 → i=s) ∨
      (∃ t,∀ i j,i≠j → retainedProb K z (1/288) i j≠0 → j=t) := by
  rcases criterion_active_star hK hz hdiag hcrit with ⟨s,hs⟩ | ⟨t,ht⟩
  · exact Or.inl ⟨s,fun i j hij hp => hs i j (retained_active_of_nonzero hij hp)⟩
  · exact Or.inr ⟨t,fun i j hij hp => ht i j (retained_active_of_nonzero hij hp)⟩

#print axioms actual_retained_row_l1
#print axioms criterion_retained_support
end
end BDRS.DiagonalTrace
