import QuarticOrbitBasis
import C4RowMixture

namespace BDRS.CyclicQuarticSquares
open BDRS.CyclicQuartic BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0

def squareGenerator (beta : C → ℕ) (i j : C) (s : C → ℝ) : ℝ :=
  ∑ k : T, (∏ h : C, (s (BDRS.PartialRotation5.idx k h))^(beta h))*
    (s (BDRS.PartialRotation5.idx k i)-s (BDRS.PartialRotation5.idx k j))^2

lemma squareGenerator_nonnegative {s : C → ℝ} (hs : ∀ j, 0 ≤ s j)
    (beta : C → ℕ) (i j : C) : 0 ≤ squareGenerator beta i j s := by
  apply Finset.sum_nonneg
  intro k _
  exact mul_nonneg (Finset.prod_nonneg (fun h _ => pow_nonneg (hs _) _)) (sq_nonneg _)

def centerDeficit (k : K) (s : C → ℝ) : ℝ :=
  term k s-term k uniformSeed*movingProduct s

lemma centerDeficit_nonnegative {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) (k : K) :
    0 ≤ centerDeficit k s := sub_nonneg.mpr (term_lower_bound hs k)

lemma term_positive {s : C → ℝ} (hs : ∀ j, 0 < s j) (k : K) : 0 < term k s := by
  apply div_pos ?_ (multiplicity_pos k)
  have h0 : 0 < rotatedMonomial k s 0 := by
    change 0 < ∏ j : C, (s (BDRS.PartialRotation5.idx 0 j))^(exponents k j)
    exact Finset.prod_pos (fun j _ => pow_pos (hs _) _)
  exact lt_of_lt_of_le h0 (Finset.single_le_sum
    (fun t _ => monomial_nonnegative (fun j => (hs _).le) k) (Finset.mem_univ 0))

variable {G : Type*} [Fintype G]

/-- Exact functional identities can be proved by ring from a finite coefficient packet.
Positive divisors permit primitive gcd-normalized square generators. -/
def cone (alpha : K → ℝ) (weights : G → ℝ) (mu : K → ℝ)
    (beta : G → C → ℕ) (left right : G → C) (divisor : G → ℝ) (s : C → ℝ) : ℝ :=
  (∑ k, alpha k*term k s)+
  (∑ g, weights g*(squareGenerator (beta g) (left g) (right g) s/divisor g))+
  (∑ k, mu k*centerDeficit k s)

theorem cone_nonnegative {alpha : K → ℝ} {weights : G → ℝ} {mu : K → ℝ}
    (beta : G → C → ℕ) (left right : G → C) (divisor : G → ℝ)
    (ha : ∀ k, 0 ≤ alpha k) (hw : ∀ g, 0 ≤ weights g) (hm : ∀ k, 0 ≤ mu k)
    (hd : ∀ g, 0 < divisor g) {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) :
    0 ≤ cone alpha weights mu beta left right divisor s := by
  exact add_nonneg
    (add_nonneg (Finset.sum_nonneg (fun k _ => mul_nonneg (ha k) (term_nonnegative hs k)))
      (Finset.sum_nonneg (fun g _ => mul_nonneg (hw g)
        (div_nonneg (squareGenerator_nonnegative hs _ _ _) (hd g).le))))
    (Finset.sum_nonneg (fun k _ => mul_nonneg (hm k) (centerDeficit_nonnegative hs k)))

theorem cone_positive {alpha : K → ℝ} {weights : G → ℝ} {mu : K → ℝ}
    (beta : G → C → ℕ) (left right : G → C) (divisor : G → ℝ)
    (ha : ∀ k, 0 ≤ alpha k) (hw : ∀ g, 0 ≤ weights g) (hm : ∀ k, 0 ≤ mu k)
    (hd : ∀ g, 0 < divisor g) (hpos : ∃ k, 0 < alpha k)
    {s : C → ℝ} (hs : ∀ j, 0 < s j) :
    0 < cone alpha weights mu beta left right divisor s := by
  obtain ⟨k,hk⟩ := hpos
  have hfirst : 0 < ∑ l, alpha l*term l s :=
    lt_of_lt_of_le (mul_pos hk (term_positive hs k))
      (Finset.single_le_sum (fun l _ => mul_nonneg (ha l) (term_nonnegative (fun j => (hs j).le) l))
        (Finset.mem_univ k))
  have hsecond : 0 ≤ ∑ g, weights g*(squareGenerator (beta g) (left g) (right g) s/divisor g) :=
    Finset.sum_nonneg (fun g _ => mul_nonneg (hw g)
      (div_nonneg (squareGenerator_nonnegative (fun j => (hs j).le) _ _ _) (hd g).le))
  have hthird : 0 ≤ ∑ l, mu l*centerDeficit l s :=
    Finset.sum_nonneg (fun l _ => mul_nonneg (hm l) (centerDeficit_nonnegative (fun j => (hs j).le) l))
  exact add_pos_of_pos_of_nonneg (add_pos_of_pos_of_nonneg hfirst hsecond) hthird

variable {I : Type*} [Fintype I] [Nonempty I]

/-- A checked nonnegative cone identity and strict negative actual target
exclude arbitrary positive actual kernels, without a covariance assumption. -/
theorem no_actual_phase_of_square_cone {A : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    {alpha : K → ℝ} {weights : G → ℝ} {mu : K → ℝ}
    (beta : G → C → ℕ) (left right : G → C) (divisor : G → ℝ)
    (ha : ∀ k, 0 ≤ alpha k) (hw : ∀ g, 0 ≤ weights g) (hm : ∀ k, 0 ≤ mu k)
    (hd : ∀ g, 0 < divisor g)
    (hidentity : ∀ s : C → ℝ,
      BDRS.C4RowMixture.numerator Y Z s=cone alpha weights mu beta left right divisor s)
    (lam : T → ℝ) (hA : ∀ i j, 0 < A i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (BDRS.C4RowMixture.idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (htarget : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q) < 0) :
    ¬ (∀ t j, sinkhorn A r c (BDRS.C4RowMixture.phase Z t) j=
      lam t*BDRS.C4RowMixture.phase q t j) := by
  apply BDRS.C4RowMixture.no_actual_phase_mixture lam hA hr hc hZ hq hinv hlam
  · intro s hs
    rw [hidentity]
    exact cone_nonnegative beta left right divisor ha hw hm hd (fun j => (hs j).le)
  · exact htarget

theorem no_actual_phase_of_square_cone_weak_target {A : I → C → ℝ} {r : I → ℝ} {c Z q Y : C → ℝ}
    {alpha : K → ℝ} {weights : G → ℝ} {mu : K → ℝ}
    (beta : G → C → ℕ) (left right : G → C) (divisor : G → ℝ)
    (ha : ∀ k, 0 ≤ alpha k) (hw : ∀ g, 0 ≤ weights g) (hm : ∀ k, 0 ≤ mu k)
    (hd : ∀ g, 0 < divisor g) (hpos : ∃ k, 0 < alpha k)
    (hidentity : ∀ s : C → ℝ,
      BDRS.C4RowMixture.numerator Y Z s=cone alpha weights mu beta left right divisor s)
    (lam : T → ℝ) (hA : ∀ i j, 0 < A i j) (hr : ∀ i, 0 < r i)
    (hc : ∀ j, 0 < c j) (hZ : ∀ j, 0 < Z j) (hq : ∀ j, 0 < q j)
    (hinv : ∀ t j, c (BDRS.C4RowMixture.idx t j)=c j) (hlam : ∀ t, 0 < lam t)
    (htarget : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q) ≤ 0) :
    ¬ (∀ t j, sinkhorn A r c (BDRS.C4RowMixture.phase Z t) j=
      lam t*BDRS.C4RowMixture.phase q t j) := by
  apply BDRS.C4RowMixture.no_actual_phase_mixture_weak_target lam hA hr hc hZ hq hinv hlam
  · intro s hs
    rw [hidentity]
    exact cone_positive beta left right divisor ha hw hm hd hpos hs
  · exact htarget

#print axioms no_actual_phase_of_square_cone
#print axioms no_actual_phase_of_square_cone_weak_target
end
end BDRS.CyclicQuarticSquares
