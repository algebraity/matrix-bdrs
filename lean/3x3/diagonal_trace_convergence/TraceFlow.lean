import TraceGraph

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

def flowDiv (f : Index → Index → ℝ) (j : Index) : ℝ :=
  (∑ i, f i j) - ∑ i, f j i

private lemma dag_six_cases (a b c d e f : Prop)
    (hac : ¬ (a ∧ c)) (hbe : ¬ (b ∧ e)) (hdf : ¬ (d ∧ f))
    (hade : ¬ (a ∧ d ∧ e)) (hbfc : ¬ (b ∧ f ∧ c)) :
    (¬ c ∧ ¬ e ∧ ¬ f) ∨ (¬ e ∧ ¬ c ∧ ¬ d) ∨
    (¬ a ∧ ¬ f ∧ ¬ e) ∨ (¬ f ∧ ¬ a ∧ ¬ b) ∨
    (¬ b ∧ ¬ d ∧ ¬ c) ∨ (¬ d ∧ ¬ b ∧ ¬ a) := by
  classical
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;>
    by_cases hd : d <;> by_cases he : e <;> by_cases hf : f <;> simp_all

private lemma high_pair_product {a b t : ℝ} (ht : 0 ≤ t)
    (ha : t < a) (hb : t < b) : t^2 < a*b := by
  have hb0 : 0 < b := ht.trans_lt hb
  calc
    t^2 = t*t := by ring
    _ ≤ t*b := mul_le_mul_of_nonneg_left hb.le ht
    _ < a*b := mul_lt_mul_of_pos_right ha hb0

private lemma high_triangle_product {a b c t : ℝ} (ht : 0 ≤ t)
    (ha : t < a) (hb : t < b) (hc : t < c) : t^3 < a*b*c := by
  have hab := high_pair_product ht ha hb
  calc
    t^3 = t^2*t := by ring
    _ ≤ t^2*c := mul_le_mul_of_nonneg_left hc.le (sq_nonneg t)
    _ < a*b*c := mul_lt_mul_of_pos_right hab (ht.trans_lt hc)

private lemma flow_bound_of_order {f : Index → Index → ℝ} {t : ℝ}
    (hf : ∀ i j, 0 ≤ f i j) (hdiag : ∀ i, f i i = 0)
    (a b c : Index) (hab : a ≠ b) (hbc : b ≠ c) (hac : a ≠ c)
    (hba : f b a ≤ t) (hca : f c a ≤ t) (hcb : f c b ≤ t) :
    (∑ i, ∑ j, f i j) ≤ (∑ j, |flowDiv f j|) + 7*t := by
  have hexact : (∑ i, ∑ j, f i j) - (-flowDiv f a + flowDiv f c) =
      2*f b a + 3*f c a + 2*f c b - f a c := by
    fin_cases a <;> fin_cases b <;> fin_cases c <;>
      simp_all [flowDiv, Fin.sum_univ_succ] <;> ring
  have hsum : |flowDiv f a| + |flowDiv f c| ≤ ∑ j, |flowDiv f j| := by
    have hh := Finset.sum_le_sum_of_subset_of_nonneg
      (Finset.subset_univ ({a,c} : Finset Index))
      (fun j _ _ => abs_nonneg (flowDiv f j))
    simpa only [Finset.sum_pair hac] using hh
  have ha := neg_le_abs (flowDiv f a)
  have hc := le_abs_self (flowDiv f c)
  have hfac := hf a c
  linarith

/-- Exact finite flow detector; the intermediate bound is seven times the
threshold, and the public interface retains the reviewed constant nine. -/
theorem three_flow_mass_bound {f : Index → Index → ℝ} {t : ℝ}
    (hf : ∀ i j, 0 ≤ f i j) (hdiag : ∀ i, f i i = 0) (ht : 0 ≤ t)
    (hpair : ∀ i j, i ≠ j → f i j*f j i ≤ t^2)
    (htriangle : ∀ i j k, i ≠ j → j ≠ k → i ≠ k →
      f i j*f j k*f k i ≤ t^3) :
    (∑ i, ∑ j, f i j) ≤ (∑ j, |flowDiv f j|) + 9*t := by
  have h01 : ¬ (t < f 0 1 ∧ t < f 1 0) := by
    rintro ⟨ha, hb⟩
    exact (not_lt_of_ge (hpair 0 1 (by decide))) (high_pair_product ht ha hb)
  have h02 : ¬ (t < f 0 2 ∧ t < f 2 0) := by
    rintro ⟨ha, hb⟩
    exact (not_lt_of_ge (hpair 0 2 (by decide))) (high_pair_product ht ha hb)
  have h12 : ¬ (t < f 1 2 ∧ t < f 2 1) := by
    rintro ⟨ha, hb⟩
    exact (not_lt_of_ge (hpair 1 2 (by decide))) (high_pair_product ht ha hb)
  have h012 : ¬ (t < f 0 1 ∧ t < f 1 2 ∧ t < f 2 0) := by
    rintro ⟨ha, hb, hc⟩
    exact (not_lt_of_ge (htriangle 0 1 2 (by decide) (by decide) (by decide)))
      (high_triangle_product ht ha hb hc)
  have h021 : ¬ (t < f 0 2 ∧ t < f 2 1 ∧ t < f 1 0) := by
    rintro ⟨ha, hb, hc⟩
    exact (not_lt_of_ge (htriangle 0 2 1 (by decide) (by decide) (by decide)))
      (high_triangle_product ht ha hb hc)
  have hraw := dag_six_cases _ _ _ _ _ _ h01 h02 h12 h012 h021
  have hcases :
      (f 1 0 ≤ t ∧ f 2 0 ≤ t ∧ f 2 1 ≤ t) ∨
      (f 2 0 ≤ t ∧ f 1 0 ≤ t ∧ f 1 2 ≤ t) ∨
      (f 0 1 ≤ t ∧ f 2 1 ≤ t ∧ f 2 0 ≤ t) ∨
      (f 2 1 ≤ t ∧ f 0 1 ≤ t ∧ f 0 2 ≤ t) ∨
      (f 0 2 ≤ t ∧ f 1 2 ≤ t ∧ f 1 0 ≤ t) ∨
      (f 1 2 ≤ t ∧ f 0 2 ≤ t ∧ f 0 1 ≤ t) := by
    simpa only [not_lt] using hraw
  have hseven : (∑ i, ∑ j, f i j) ≤ (∑ j, |flowDiv f j|) + 7*t := by
    rcases hcases with h | h | h | h | h | h
    · exact flow_bound_of_order hf hdiag 0 1 2 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
    · exact flow_bound_of_order hf hdiag 0 2 1 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
    · exact flow_bound_of_order hf hdiag 1 0 2 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
    · exact flow_bound_of_order hf hdiag 1 2 0 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
    · exact flow_bound_of_order hf hdiag 2 0 1 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
    · exact flow_bound_of_order hf hdiag 2 1 0 (by decide) (by decide) (by decide)
        h.1 h.2.1 h.2.2
  linarith

def offPosterior (K : Index → Index → ℝ) (z : Index → ℝ) (i j : Index) : ℝ :=
  if i = j then 0 else rowProb K z i j

lemma offPosterior_nonneg {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i j : Index) :
    0 ≤ offPosterior K z i j := by
  unfold offPosterior
  split_ifs
  · exact le_rfl
  · exact (rowProb_pos hK hz i j).le

lemma posterior_triangle_identity {K : Index → Index → ℝ} {z : Index → ℝ}
    (hdiag : ∀ i, K i i = 1) (i j k : Index) :
    rowProb K z i j * rowProb K z j k * rowProb K z k i =
      (K i j * K j k * K k i) *
        (rowProb K z i i * rowProb K z j j * rowProb K z k k) := by
  unfold rowProb
  rw [hdiag, hdiag, hdiag]
  ring

lemma posterior_triangle_bound {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) {i j k : Index}
    (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    rowProb K z i j * rowProb K z j k * rowProb K z k i ≤ beta K ^ 3 := by
  rw [posterior_triangle_identity hdiag]
  have hp1 := mul_le_mul (posterior_le_one hK hz i i)
    (posterior_le_one hK hz j j) (rowProb_pos hK hz j j).le (by norm_num : (0:ℝ)≤1)
  norm_num only [one_mul] at hp1
  have hp := mul_le_mul hp1 (posterior_le_one hK hz k k)
    (rowProb_pos hK hz k k).le (by norm_num : (0:ℝ)≤1)
  norm_num only [one_mul] at hp
  have hk1 := mul_le_mul (le_beta (K:=K) hij) (le_beta (K:=K) hjk)
    (hK j k).le (beta_pos hK).le
  have hk := mul_le_mul hk1 (le_beta (K:=K) hik.symm) (hK k i).le
    (mul_nonneg (beta_pos hK).le (beta_pos hK).le)
  have hprod := mul_le_mul_of_nonneg_left hp
    (mul_pos (mul_pos (hK i j) (hK j k)) (hK k i)).le
  nlinarith

lemma offPosterior_div {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (j : Index) :
    flowDiv (offPosterior K z) j = mass K z j - 1 := by
  have hr := rowProb_sum hK hz j
  unfold flowDiv offPosterior mass
  fin_cases j <;> norm_num [Fin.sum_univ_succ] at * <;> linarith

/-- The required detector bound for the SAME actual positive-kernel posterior. -/
theorem actual_off_flow_bound {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (hdiag : ∀ i, K i i = 1) :
    (∑ i, ∑ j, offPosterior K z i j) ≤
      (∑ j, |mass K z j - 1|) + 9*beta K := by
  have hp (i j : Index) (hij : i ≠ j) :
      offPosterior K z i j * offPosterior K z j i ≤ beta K ^ 2 := by
    simpa [offPosterior, hij, hij.symm] using
      posterior_pair_bound hK hz hdiag hij
  have ht (i j k : Index) (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
      offPosterior K z i j * offPosterior K z j k * offPosterior K z k i ≤ beta K ^ 3 := by
    simpa [offPosterior, hij, hjk, hik.symm] using
      posterior_triangle_bound hK hz hdiag hij hjk hik
  have hh := three_flow_mass_bound (offPosterior_nonneg hK hz)
    (fun i => by simp [offPosterior]) (beta_pos hK).le hp ht
  simpa only [offPosterior_div hK hz] using hh

#print axioms three_flow_mass_bound
#print axioms actual_off_flow_bound
end
end BDRS.DiagonalTrace
