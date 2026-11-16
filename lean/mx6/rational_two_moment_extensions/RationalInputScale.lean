import Cycle

namespace BDRS.TwoMomentSix
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def RationalReal (x : ℝ) : Prop := ∃ q : ℚ, (q:ℝ)=x
lemma rr_rat (q : ℚ) : RationalReal (q:ℝ) := ⟨q,rfl⟩
lemma rr_nat (n : ℕ) : RationalReal (n:ℝ) := ⟨n,by simp⟩
lemma rr_add {a b : ℝ} (ha : RationalReal a) (hb : RationalReal b) : RationalReal (a+b) := by
  obtain ⟨q,rfl⟩ := ha
  obtain ⟨p,rfl⟩ := hb
  exact ⟨q+p,by push_cast; rfl⟩
lemma rr_sub {a b : ℝ} (ha : RationalReal a) (hb : RationalReal b) : RationalReal (a-b) := by
  obtain ⟨q,rfl⟩ := ha
  obtain ⟨p,rfl⟩ := hb
  exact ⟨q-p,by push_cast; rfl⟩
lemma rr_mul {a b : ℝ} (ha : RationalReal a) (hb : RationalReal b) : RationalReal (a*b) := by
  obtain ⟨q,rfl⟩ := ha
  obtain ⟨p,rfl⟩ := hb
  exact ⟨q*p,by push_cast; rfl⟩
lemma rr_div {a b : ℝ} (ha : RationalReal a) (hb : RationalReal b) : RationalReal (a/b) := by
  obtain ⟨q,rfl⟩ := ha
  obtain ⟨p,rfl⟩ := hb
  exact ⟨q/p,by push_cast; rfl⟩
lemma rr_pow {a : ℝ} (ha : RationalReal a) (n : ℕ) : RationalReal (a^n) := by
  obtain ⟨q,rfl⟩ := ha
  exact ⟨q^n,by push_cast; rfl⟩
lemma rr_sum {I : Type*} [Fintype I] {f : I → ℝ} (hf : ∀ i, RationalReal (f i)) :
    RationalReal (∑ i, f i) := by
  choose q hq using hf
  refine ⟨∑ i, q i,?_⟩
  push_cast
  exact Finset.sum_congr rfl (fun i _ => hq i)

/-- A finite positive rational array becomes a positive integer array after
one common positive integer scaling. No effective denominator size is assumed. -/
theorem integer_common_scale {I : Type*} [Fintype I] (f : I → ℝ)
    (hf : ∀ i, RationalReal (f i)) (hpos : ∀ i, 0 < f i) :
    ∃ A : ℕ, 0 < A ∧ ∃ g : I → ℕ, ∀ i, 0 < g i ∧ (g i:ℝ)=(A:ℝ)*f i := by
  choose q hq using hf
  let A : ℕ := ∏ i, (q i).den
  have hA : 0 < A := Finset.prod_pos (fun i _ => (q i).pos)
  have hdvd (i : I) : (q i).den ∣ A := Finset.dvd_prod_of_mem (fun i => (q i).den) (Finset.mem_univ i)
  let g : I → ℕ := fun i => (A/(q i).den)*(q i).num.natAbs
  have hcast (i : I) : (g i:ℝ)=(A:ℝ)*f i := by
    have hqi : 0 < q i := by exact_mod_cast (hq i ▸ hpos i)
    have hn : (0:ℤ) ≤ (q i).num := (Rat.num_pos.mpr hqi).le
    have hnum : ((q i).num.natAbs:ℝ)=((q i).num:ℝ) := by
      simpa only [Int.cast_natCast] using
        congrArg (fun a : ℤ => (a:ℝ)) (Int.natAbs_of_nonneg hn)
    have hden : ((q i).den:ℝ) ≠ 0 := by exact_mod_cast (q i).den_ne_zero
    have hprod : (A:ℝ)=((A/(q i).den:ℕ):ℝ)*((q i).den:ℝ) := by
      exact_mod_cast (Nat.div_mul_cancel (hdvd i)).symm
    dsimp [g]
    push_cast
    rw [hnum,hprod,←hq i,Rat.cast_def]
    field_simp [hden]
  refine ⟨A,hA,g,?_⟩
  intro i
  refine ⟨?_,hcast i⟩
  have hh : (0:ℝ) < (g i:ℝ) := by rw [hcast i]; exact mul_pos (by exact_mod_cast hA) (hpos i)
  exact_mod_cast hh

#print axioms integer_common_scale
end
end BDRS.TwoMomentSix
