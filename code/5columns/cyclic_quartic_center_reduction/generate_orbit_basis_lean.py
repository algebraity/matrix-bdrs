#!/usr/bin/env python3
"""Emit the 20 exact C4 quartic orbit representatives and generic Lean proof.

The mathematical identities and inequalities are checked by the Lean kernel.
This small exact enumeration is not a trusted polynomial oracle.
"""
import argparse
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def rotate(m):
    return (m[3], m[0], m[1], m[2], m[4])


def orbit(m):
    out = set()
    for _ in range(4):
        out.add(m)
        m = rotate(m)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output", type=Path,
                    default=ROOT/"lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean")
    args = ap.parse_args()
    monomials = [(a,b,c,d,4-a-b-c-d) for a in range(5) for b in range(5-a)
                 for c in range(5-a-b) for d in range(5-a-b-c)]
    reps = sorted({max(orbit(m)) for m in monomials},
                  key=lambda m: (m[4],)+tuple(-x for x in m[:4]))
    assert len(monomials) == 70 and len(reps) == 20
    assert reps[9] == (1,1,1,1,0) and all(m[4] == 0 for m in reps[:10])
    assert all(m[4] > 0 for m in reps[10:])
    assert set().union(*(orbit(m) for m in reps)) == set(monomials)
    multiplicity = [4//len(orbit(m)) for m in reps]
    table = ",\n    ".join("!["+",".join(map(str,m))+"]" for m in reps)
    source = '''import FourTermAMGM
import PartialRotation5

namespace BDRS.CyclicQuartic
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
abbrev C := Fin 5
abbrev T := Fin 4
abbrev K := Fin 20
def exponents : K → C → ℕ :=
  !['''+table+''']
def multiplicity : K → ℝ := !['''+",".join(map(str,multiplicity))+''']
def monomial (k : K) (s : C → ℝ) : ℝ := ∏ j, (s j)^(exponents k j)
def rotatedMonomial (k : K) (s : C → ℝ) (t : T) : ℝ :=
  monomial k (fun j => s (BDRS.PartialRotation5.idx t j))
def term (k : K) (s : C → ℝ) : ℝ := (∑ t, rotatedMonomial k s t)/multiplicity k
def eval (v : K → ℝ) (s : C → ℝ) : ℝ := ∑ k, v k*term k s
def uniformSeed : C → ℝ := ![1,1,1,1,0]
def movingProduct (s : C → ℝ) : ℝ := s 0*s 1*s 2*s 3
def pureIndex (k : Fin 10) : K := ⟨k.val,lt_trans k.isLt (by decide)⟩

lemma multiplicity_pos (k : K) : 0 < multiplicity k := by
  fin_cases k <;> norm_num [multiplicity]
lemma monomial_nonnegative {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) (k : K) : 0 ≤ monomial k s :=
  Finset.prod_nonneg (fun j _ => pow_nonneg (hs j) _)
lemma term_nonnegative {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) (k : K) : 0 ≤ term k s :=
  div_nonneg (Finset.sum_nonneg (fun t _ => monomial_nonnegative (fun j => hs _) k))
    (multiplicity_pos k).le

lemma pure_product (k : Fin 10) (s : C → ℝ) :
    rotatedMonomial (pureIndex k) s 0*rotatedMonomial (pureIndex k) s 1*
      rotatedMonomial (pureIndex k) s 2*rotatedMonomial (pureIndex k) s 3=(movingProduct s)^4 := by
  fin_cases k <;>
    norm_num [rotatedMonomial,monomial,pureIndex,exponents,BDRS.PartialRotation5.idx,
      movingProduct,Fin.prod_univ_succ] <;> ring
lemma term_as_four (k : K) (s : C → ℝ) :
    term k s=(rotatedMonomial k s 0+rotatedMonomial k s 1+
      rotatedMonomial k s 2+rotatedMonomial k s 3)/multiplicity k := by
  norm_num [term,Fin.sum_univ_succ]
  ring
lemma pure_uniform (k : Fin 10) : term (pureIndex k) uniformSeed=4/multiplicity (pureIndex k) := by
  fin_cases k <;>
    norm_num [term,rotatedMonomial,monomial,pureIndex,exponents,multiplicity,
      uniformSeed,BDRS.PartialRotation5.idx,Fin.prod_univ_succ,Fin.sum_univ_succ]
lemma fixed_uniform (k : K) (hk : 10 ≤ k.val) : term k uniformSeed=0 := by
  fin_cases k <;>
    norm_num [term,rotatedMonomial,monomial,exponents,multiplicity,
      uniformSeed,BDRS.PartialRotation5.idx,Fin.prod_univ_succ,Fin.sum_univ_succ] at *
lemma central_term (s : C → ℝ) : term 9 s=movingProduct s := by
  norm_num [term,rotatedMonomial,monomial,exponents,multiplicity,BDRS.PartialRotation5.idx,
    movingProduct,Fin.prod_univ_succ,Fin.sum_univ_succ]
  ring

theorem term_lower_bound {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) (k : K) :
    term k uniformSeed*movingProduct s ≤ term k s := by
  by_cases hk : k.val < 10
  · let i : Fin 10 := ⟨k.val,hk⟩
    have heq : pureIndex i=k := Fin.ext rfl
    rw [←heq,pure_uniform,term_as_four]
    have hp (t : T) : 0 ≤ rotatedMonomial (pureIndex i) s t :=
      monomial_nonnegative (fun j => hs _) _
    have hm : 0 ≤ movingProduct s := mul_nonneg (mul_nonneg (mul_nonneg (hs 0) (hs 1)) (hs 2)) (hs 3)
    have hh := four_term_sum (hp 0) (hp 1) (hp 2) (hp 3) hm (pure_product i s)
    apply (le_div_iff₀ (multiplicity_pos (pureIndex i))).2
    calc
      (4/multiplicity (pureIndex i)*movingProduct s)*multiplicity (pureIndex i)=4*movingProduct s := by
        field_simp [ne_of_gt (multiplicity_pos (pureIndex i))]
        <;> ring
      _ ≤ _ := hh
  · rw [fixed_uniform k (by omega),zero_mul]
    exact term_nonnegative hs k

/-- A cyclic quartic in the complete20-orbit basis may have one negative
central coefficient; the uniform moving value controls it exactly. -/
theorem quartic_center_bound (v : K → ℝ) (hc : ∀ k, k≠9 → 0 ≤ v k)
    {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) :
    eval v uniformSeed*movingProduct s ≤ eval v s := by
  unfold eval
  rw [Finset.sum_mul]
  apply Finset.sum_le_sum
  intro k _
  by_cases hk : k=9
  · subst k
    rw [central_term,central_term]
    norm_num [movingProduct,uniformSeed]
  · have hh := mul_le_mul_of_nonneg_left (term_lower_bound hs k) (hc k hk)
    simpa only [mul_assoc] using hh

theorem quartic_center_nonnegative (v : K → ℝ) (hc : ∀ k, k≠9 → 0 ≤ v k)
    (hu : 0 ≤ eval v uniformSeed) {s : C → ℝ} (hs : ∀ j, 0 ≤ s j) : 0 ≤ eval v s := by
  have hm : 0 ≤ movingProduct s := mul_nonneg (mul_nonneg (mul_nonneg (hs 0) (hs 1)) (hs 2)) (hs 3)
  exact (mul_nonneg hu hm).trans (quartic_center_bound v hc hs)
theorem quartic_center_positive (v : K → ℝ) (hc : ∀ k, k≠9 → 0 ≤ v k)
    (hu : 0 < eval v uniformSeed) {s : C → ℝ} (hs : ∀ j, 0 < s j) : 0 < eval v s := by
  have hm : 0 < movingProduct s := mul_pos (mul_pos (mul_pos (hs 0) (hs 1)) (hs 2)) (hs 3)
  exact (mul_pos hu hm).trans_le (quartic_center_bound v hc (fun j => (hs j).le))

#print axioms quartic_center_bound
#print axioms quartic_center_nonnegative
#print axioms quartic_center_positive
end
end BDRS.CyclicQuartic
'''
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(source)
    print({"representatives":reps,"multiplicity":multiplicity})


if __name__ == "__main__":
    main()
