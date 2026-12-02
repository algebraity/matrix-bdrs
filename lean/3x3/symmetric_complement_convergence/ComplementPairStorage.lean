import ComplementPairPowers
import Mathlib.Order.ConditionallyCompleteLattice.Basic

namespace BDRS.SymmetricComplement
noncomputable section
set_option maxHeartbeats 500000

def pairStorage (z : ℝ × ℝ) : ℝ := sSup (Set.range (pairTerm z))

lemma pairTerm_le_storage (z : ℝ × ℝ) (n : ℕ) : pairTerm z n≤pairStorage z :=
  le_csSup (pairTerm_bdd z) (Set.mem_range_self n)

lemma pairStorage_nonneg (z : ℝ × ℝ) : 0≤pairStorage z :=
  (pairTerm_nonneg z 0).trans (pairTerm_le_storage z 0)

lemma pairStorage_fst_abs_le (z : ℝ × ℝ) : |z.1|≤pairStorage z := by
  simpa only [pairTerm,pairPower_zero,pow_zero,div_one] using pairTerm_le_storage z 0

lemma pairStorage_bare_bound (z : ℝ × ℝ) :
    |2*z.1-z.2|≤(tubeRho/tubeR)*pairStorage z := by
  have hh := pairTerm_le_storage z 1
  rw [pairTerm,pairPower_one_fst,pow_one,abs_mul,abs_of_pos tubeR_pos] at hh
  have hm := (div_le_iff₀ tubeRho_pos).1 hh
  calc
    |2*z.1-z.2|≤(tubeRho*pairStorage z)/tubeR :=
      (le_div_iff₀ tubeR_pos).2 (by nlinarith)
    _ =(tubeRho/tubeR)*pairStorage z := by ring

lemma pairStorage_box_bound {B : ℝ} {z : ℝ × ℝ} (hB : 0≤B)
    (hx : |z.1|≤B) (hy : |z.2|≤B) : pairStorage z≤tubeBoxCoeff*B := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨n,rfl⟩
  exact pairTerm_box_bound hB hx hy n

lemma pairTerm_add_le (z w : ℝ × ℝ) (n : ℕ) :
    pairTerm (z+w) n≤pairTerm z n+pairTerm w n := by
  unfold pairTerm
  rw [pairPower_add]
  change |(pairPower z n).1+(pairPower w n).1|/tubeRho^n≤_
  calc
    |(pairPower z n).1+(pairPower w n).1|/tubeRho^n
        ≤(|(pairPower z n).1|+|(pairPower w n).1|)/tubeRho^n :=
      div_le_div_of_nonneg_right (abs_add_le _ _) (pow_pos tubeRho_pos n).le
    _ = _ := add_div _ _ _

lemma pairStorage_add_le (z w : ℝ × ℝ) :
    pairStorage (z+w)≤pairStorage z+pairStorage w := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨n,rfl⟩
  exact (pairTerm_add_le z w n).trans (add_le_add
    (pairTerm_le_storage z n) (pairTerm_le_storage w n))

lemma pairTerm_nonneg_smul {t : ℝ} (ht : 0≤t) (z : ℝ × ℝ) (n : ℕ) :
    pairTerm (t • z) n=t*pairTerm z n := by
  unfold pairTerm
  rw [pairPower_smul]
  simp only [Prod.smul_fst,smul_eq_mul,abs_mul,abs_of_nonneg ht]
  ring

lemma pairStorage_nonneg_smul_le {t : ℝ} (ht : 0≤t) (z : ℝ × ℝ) :
    pairStorage (t • z)≤t*pairStorage z := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨n,rfl⟩
  rw [pairTerm_nonneg_smul ht]
  exact mul_le_mul_of_nonneg_left (pairTerm_le_storage z n) ht

lemma pairTerm_base_shift (z : ℝ × ℝ) (n : ℕ) :
    pairTerm (basePairStep z) n=tubeRho*pairTerm z (n+1) := by
  unfold pairTerm
  rw [pairPower_base,pow_succ]
  field_simp [ne_of_gt tubeRho_pos,ne_of_gt (pow_pos tubeRho_pos n)]

lemma pairStorage_base_contract (z : ℝ × ℝ) :
    pairStorage (basePairStep z)≤tubeRho*pairStorage z := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨n,rfl⟩
  rw [pairTerm_base_shift]
  exact mul_le_mul_of_nonneg_left (pairTerm_le_storage z (n+1)) tubeRho_pos.le

lemma pairTerm_zero_gain_eq (z : ℝ × ℝ) (n : ℕ) :
    pairTerm (linearPairStep 0 z) n=|z.1| * pairTerm (0,1) n := by
  unfold pairTerm
  rw [pairPower_zero_gain]
  simp only [Prod.smul_fst,smul_eq_mul,abs_mul]
  ring

lemma pairStorage_zero_gain_contract (z : ℝ × ℝ) :
    pairStorage (linearPairStep 0 z)≤tubeRho*pairStorage z := by
  apply csSup_le (Set.range_nonempty _)
  rintro _ ⟨n,rfl⟩
  rw [pairTerm_zero_gain_eq]
  calc
    |z.1| * pairTerm (0,1) n≤|z.1| * tubeRho := mul_le_mul_of_nonneg_left
      (pairTerm_zero_gain_bound n) (abs_nonneg _)
    _ ≤tubeRho*pairStorage z := by
      nlinarith [mul_le_mul_of_nonneg_right (pairStorage_fst_abs_le z) tubeRho_pos.le]

theorem pairStorage_gain_contract {l : ℝ} (hl0 : 0≤l) (hlr : l≤tubeR)
    (z : ℝ × ℝ) : pairStorage (linearPairStep l z)≤tubeRho*pairStorage z := by
  have ht : 0≤l/tubeR := div_nonneg hl0 tubeR_pos.le
  have ht1 : l/tubeR≤1 := (div_le_one₀ tubeR_pos).2 hlr
  have hc : 0≤1-l/tubeR := sub_nonneg.2 ht1
  rw [linearPairStep_decomposition]
  calc
    pairStorage ((l/tubeR) • basePairStep z+(1-l/tubeR) • linearPairStep 0 z)
        ≤pairStorage ((l/tubeR) • basePairStep z)+
          pairStorage ((1-l/tubeR) • linearPairStep 0 z) := pairStorage_add_le _ _
    _ ≤(l/tubeR)*pairStorage (basePairStep z)+
          (1-l/tubeR)*pairStorage (linearPairStep 0 z) := add_le_add
      (pairStorage_nonneg_smul_le ht _) (pairStorage_nonneg_smul_le hc _)
    _ ≤(l/tubeR)*(tubeRho*pairStorage z)+
          (1-l/tubeR)*(tubeRho*pairStorage z) := add_le_add
      (mul_le_mul_of_nonneg_left (pairStorage_base_contract z) ht)
      (mul_le_mul_of_nonneg_left (pairStorage_zero_gain_contract z) hc)
    _ =tubeRho*pairStorage z := by ring

#print axioms pairStorage_nonneg
#print axioms pairStorage_fst_abs_le
#print axioms pairStorage_bare_bound
#print axioms pairStorage_box_bound
#print axioms pairStorage_gain_contract
end
end BDRS.SymmetricComplement
