import TraceParameters

namespace BDRS.DiagonalTrace
open BDRS.Cycle BDRS.PosteriorOverlap BDRS.ProducedPosterior
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 600000

private lemma six_arc_cases (a b c d e f : Prop)
    (hac : a → ¬ c) (hbe : b → ¬ e) (hdf : d → ¬ f)
    (had : a → ¬ d) (hbf : b → ¬ f) (hcb : c → ¬ b)
    (hde : d → ¬ e) (hea : e → ¬ a) (hfc : f → ¬ c) :
    (¬ c ∧ ¬ d ∧ ¬ e ∧ ¬ f) ∨
    (¬ a ∧ ¬ b ∧ ¬ e ∧ ¬ f) ∨
    (¬ a ∧ ¬ b ∧ ¬ c ∧ ¬ d) ∨
    (¬ a ∧ ¬ b ∧ ¬ d ∧ ¬ f) ∨
    (¬ b ∧ ¬ c ∧ ¬ d ∧ ¬ e) ∨
    (¬ a ∧ ¬ c ∧ ¬ e ∧ ¬ f) := by
  classical
  by_cases ha : a <;> by_cases hb : b <;> by_cases hc : c <;>
    by_cases hd : d <;> by_cases he : e <;> by_cases hf : f <;> simp_all

/-- The six possible off-arcs with no opposite pair or directed two-path
share one source or one target. This includes the empty graph. -/
theorem three_label_star {E : Index → Index → Prop}
    (hdiag : ∀ i, ¬ E i i)
    (hopp : ∀ i j, E i j → ¬ E j i)
    (hpath : ∀ i j k, i ≠ k → E i j → ¬ E j k) :
    (∃ s, ∀ i j, E i j → i = s) ∨
      (∃ t, ∀ i j, E i j → j = t) := by
  have h01 := hopp 0 1
  have h02 := hopp 0 2
  have h12 := hopp 1 2
  have h012 := hpath 0 1 2 (by decide)
  have h021 := hpath 0 2 1 (by decide)
  have h102 := hpath 1 0 2 (by decide)
  have h120 := hpath 1 2 0 (by decide)
  have h201 := hpath 2 0 1 (by decide)
  have h210 := hpath 2 1 0 (by decide)
  have hs :
      (¬ E 1 0 ∧ ¬ E 1 2 ∧ ¬ E 2 0 ∧ ¬ E 2 1) ∨
      (¬ E 0 1 ∧ ¬ E 0 2 ∧ ¬ E 2 0 ∧ ¬ E 2 1) ∨
      (¬ E 0 1 ∧ ¬ E 0 2 ∧ ¬ E 1 0 ∧ ¬ E 1 2) ∨
      (¬ E 0 1 ∧ ¬ E 0 2 ∧ ¬ E 1 2 ∧ ¬ E 2 1) ∨
      (¬ E 0 2 ∧ ¬ E 1 0 ∧ ¬ E 1 2 ∧ ¬ E 2 0) ∨
      (¬ E 0 1 ∧ ¬ E 1 0 ∧ ¬ E 2 0 ∧ ¬ E 2 1) := by
    exact six_arc_cases _ _ _ _ _ _ h01 h02 h12 h012 h021 h102 h120 h201 h210
  rcases hs with hs | hs | hs | hs | hs | hs
  · left
    refine ⟨0, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · left
    refine ⟨1, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · left
    refine ⟨2, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · right
    refine ⟨0, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · right
    refine ⟨1, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all
  · right
    refine ⟨2, ?_⟩
    intro i j hij
    fin_cases i <;> fin_cases j <;> simp_all

lemma posterior_le_one {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j) (i j : Index) :
    rowProb K z i j ≤ 1 := by
  rw [← rowProb_sum hK hz i]
  exact Finset.single_le_sum (fun k _ => (rowProb_pos hK hz i k).le)
    (Finset.mem_univ j)

lemma posterior_pair_identity {K : Index → Index → ℝ} {z : Index → ℝ}
    (_hK : ∀ i j, 0 < K i j) (_hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) (i j : Index) :
    rowProb K z i j * rowProb K z j i =
      (K i j * K j i) * (rowProb K z i i * rowProb K z j j) := by
  unfold rowProb
  rw [hdiag, hdiag]
  ring

lemma posterior_path_identity {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (_hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) (i j k : Index) :
    rowProb K z i j * rowProb K z j k =
      (K i j * K j k / K i k) * (rowProb K z i k * rowProb K z j j) := by
  unfold rowProb
  rw [hdiag]
  field_simp [ne_of_gt (hK i k)]

lemma posterior_pair_bound {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) {i j : Index} (hij : i ≠ j) :
    rowProb K z i j * rowProb K z j i ≤ beta K ^ 2 := by
  rw [posterior_pair_identity hK hz hdiag]
  have hp := mul_le_mul (posterior_le_one hK hz i i)
    (posterior_le_one hK hz j j) (rowProb_pos hK hz j j).le (by norm_num : (0:ℝ)≤1)
  norm_num only [one_mul] at hp
  have hk := mul_le_mul (le_beta hij) (le_beta hij.symm)
    (hK j i).le (beta_pos hK).le
  calc
    K i j * K j i * (rowProb K z i i * rowProb K z j j)
        ≤ K i j * K j i * 1 :=
      mul_le_mul_of_nonneg_left hp (mul_pos (hK i j) (hK j i)).le
    _ ≤ beta K ^ 2 := by nlinarith

lemma posterior_path_bound {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) {i j k : Index}
    (hij : i ≠ j) (hjk : j ≠ k) (hik : i ≠ k) :
    rowProb K z i j * rowProb K z j k ≤ chi K := by
  rw [posterior_path_identity hK hz hdiag]
  have hp := mul_le_mul (posterior_le_one hK hz i k)
    (posterior_le_one hK hz j j) (rowProb_pos hK hz j j).le (by norm_num : (0:ℝ)≤1)
  norm_num only [one_mul] at hp
  have hk := mul_le_mul (le_beta hij) (le_beta hjk) (hK j k).le (beta_pos hK).le
  have hc : K i j * K j k / K i k ≤ chi K := by
    unfold chi
    apply (div_le_div_iff₀ (hK i k) (alpha_pos hK)).2
    have h1 := mul_le_mul_of_nonneg_right hk (alpha_pos hK).le
    have h2 := mul_le_mul_of_nonneg_left (alpha_le (K:=K) hik) (sq_nonneg (beta K))
    nlinarith
  calc
    K i j * K j k / K i k * (rowProb K z i k * rowProb K z j j)
        ≤ K i j * K j k / K i k * 1 :=
      mul_le_mul_of_nonneg_left hp (div_pos (mul_pos (hK i j) (hK j k)) (hK i k)).le
    _ ≤ chi K := by simpa using hc

def activeEdge (K : Index → Index → ℝ) (z : Index → ℝ)
    (eta : ℝ) (i j : Index) : Prop := i ≠ j ∧ eta ≤ rowProb K z i j

/-- Literal posterior support classification used by the global curvature proof. -/
theorem actual_active_star {K : Index → Index → ℝ} {z : Index → ℝ} {eta : ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) (heta : 0 < eta)
    (hbeta : beta K ^ 2 < eta ^ 2) (hchi : chi K < eta ^ 2) :
    (∃ s, ∀ i j, activeEdge K z eta i j → i = s) ∨
      (∃ t, ∀ i j, activeEdge K z eta i j → j = t) := by
  apply three_label_star
  · intro i hi
    exact hi.1 rfl
  · intro i j hij hji
    have he := mul_le_mul hij.2 hji.2 heta.le (rowProb_pos hK hz i j).le
    have hp := posterior_pair_bound hK hz hdiag hij.1
    nlinarith
  · intro i j k hik hij hjk
    have he := mul_le_mul hij.2 hjk.2 heta.le (rowProb_pos hK hz i j).le
    have hp := posterior_path_bound hK hz hdiag hij.1 hjk.1 hik
    nlinarith

/-- The full coefficient criterion derives the literal 1/288 support split. -/
theorem criterion_active_star {K : Index → Index → ℝ} {z : Index → ℝ}
    (hK : ∀ i j, 0 < K i j) (hz : ∀ j, 0 < z j)
    (hdiag : ∀ i, K i i = 1) (hcrit : EntryCriterion K) :
    (∃ s, ∀ i j, activeEdge K z (1/288) i j → i = s) ∨
      (∃ t, ∀ i j, activeEdge K z (1/288) i j → j = t) := by
  have hsmall : chi K < (1/288:ℝ)^2 := by
    norm_num
    exact hcrit.1
  have hsq : beta K ^ 2 ≤ chi K := by
    have h0 := beta_pos hK
    have h1 := criterion_beta_lt_one hK hcrit
    have h2 := beta_le_chi hK
    nlinarith
  exact actual_active_star hK hz hdiag (by norm_num) (hsq.trans_lt hsmall) hsmall

#print axioms three_label_star
#print axioms actual_active_star
#print axioms criterion_active_star
end
end BDRS.DiagonalTrace
