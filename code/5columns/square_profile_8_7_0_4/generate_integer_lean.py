#!/usr/bin/env python3
"""Emit a separately checked literal integer SOS certificate.

Orbit weights are matched by exponents, never by the catalogue's position.
Lean checks the entire polynomial identity and actual-matrix implication.
"""
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT=Path(__file__).resolve().parents[3]
sys.path.insert(0,str(ROOT/'code/5columns/cyclic_quartic_center_reduction'))
from generate_coefficient_formula_lean import representatives
from generate_orbit_basis_lean import orbit


def rational(x):
    x=Q(x)
    return str(x.numerator) if x.denominator==1 else f'({x.numerator}/{x.denominator})'


def vector(values):
    return '!['+','.join(map(rational,values))+']'


def main():
    packet=ROOT/'results/5columns/square_profile_8_7_0_4/integer_witness.json'
    raw=packet.read_bytes();data=json.loads(raw)
    by_orbit={min(orbit(tuple(row['exponents']))):row['weight'] for row in data['monomial_orbits']}
    reps=representatives();alpha=[by_orbit[min(orbit(r))] for r in reps]
    assert len(by_orbit)==20 and min(alpha)>0 and len(data['squares'])==7
    squares=data['squares']
    source='''import SquareCone5

namespace BDRS.IntegerSquareProfile5
open BDRS.CyclicQuartic BDRS.CyclicQuarticSquares BDRS.Cycle
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
'''
    source+='-- Frozen integer packet SHA256: '+hashlib.sha256(raw).hexdigest()+'\n'
    for name,values in [('q',data['q']),('c',data['c']),('Z',data['Z']),('Y',data['separator'])]:
        source+=f'def {name} : C → ℝ := {vector(values)}\n'
    source+='def z : C → ℝ := ![16384,1/16,1,512,1]\n'
    source+=f'def alpha : K → ℝ := {vector(alpha)}\n'
    source+=f'def weights : Fin 7 → ℝ := {vector([s["weight"] for s in squares])}\n'
    source+='def beta : Fin 7 → C → ℕ := !['+','.join(vector(s['beta']) for s in squares)+']\n'
    source+=f'def left : Fin 7 → C := {vector([s["pair"][0] for s in squares])}\n'
    source+=f'def right : Fin 7 → C := {vector([s["pair"][1] for s in squares])}\n'
    source+='''
lemma alpha_positive (k : K) : 0 < alpha k := by
  fin_cases k <;> norm_num [alpha]
lemma weights_positive (g : Fin 7) : 0 < weights g := by
  fin_cases g <;> norm_num [weights]

theorem numerator_decomposition (s : C → ℝ) :
    BDRS.C4RowMixture.numerator Y Z s=
      cone alpha weights (fun _ => 0) beta left right (fun _ => 1) s := by
  norm_num [BDRS.C4RowMixture.numerator,BDRS.C4RowMixture.N,BDRS.C4RowMixture.L,
    cone,squareGenerator,alpha,weights,beta,left,right,Y,Z,
    BDRS.CyclicQuartic.term,BDRS.CyclicQuartic.rotatedMonomial,BDRS.CyclicQuartic.monomial,
    BDRS.CyclicQuartic.exponents,BDRS.CyclicQuartic.multiplicity,
    BDRS.PartialRotation5.idx,Fin.prod_univ_succ,Fin.sum_univ_succ]
  ring

lemma q_positive (j : C) : 0 < q j := by fin_cases j <;> norm_num [q]
lemma Z_positive (j : C) : 0 < Z j := by fin_cases j <;> norm_num [Z]
lemma z_positive (j : C) : 0 < z j := by fin_cases j <;> norm_num [z]
lemma c_positive (j : C) : 0 < c j := by fin_cases j <;> norm_num [c]
lemma c_invariant (k : T) (j : C) : c (BDRS.C4RowMixture.idx k j)=c j := by
  fin_cases k <;> fin_cases j <;> norm_num [c,BDRS.C4RowMixture.idx,BDRS.PartialRotation5.idx]
lemma scaled_input (j : C) : Z j=16*z j := by fin_cases j <;> norm_num [Z,z]
lemma target_value : BDRS.C4RowMixture.separator Y (BDRS.C4RowMixture.target c Z q)=(-108097:ℝ)/202753 := by
  norm_num [BDRS.C4RowMixture.separator,BDRS.C4RowMixture.target,BDRS.C4RowMixture.alpha,
    Y,c,Z,q,Fin.sum_univ_succ]

variable {I : Type*} [Fintype I] [Nonempty I]

/-- The separately certified integer SOS separator excludes this point
for every positive actual kernel and row mass, without covariance. -/
theorem no_integer_profile_scaled {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase Z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  apply no_actual_phase_of_square_cone beta left right (fun _ => 1)
    (fun k => (alpha_positive k).le) (fun g => (weights_positive g).le)
    (fun _ => le_rfl) (fun _ => by norm_num) numerator_decomposition
    lam hM hr c_positive Z_positive q_positive c_invariant hlam
  rw [target_value]
  norm_num

theorem no_integer_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c (BDRS.C4RowMixture.phase z k) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  intro hS
  have hh := BDRS.C4RowMixture.scaled_phase_equations lam
    (by norm_num : (0:ℝ)<16) hM hr z_positive scaled_input hS
  exact no_integer_profile_scaled (fun k => 16*lam k) hM hr
    (fun k => mul_pos (by norm_num) (hlam k)) hh

lemma phase_input_from_q (k : T) (j : C) :
    BDRS.C4RowMixture.phase z k j=
      (BDRS.C4RowMixture.phase q (k+1) j)^2/BDRS.C4RowMixture.phase q (k+2) j := by
  fin_cases k <;> fin_cases j <;>
    norm_num [BDRS.C4RowMixture.phase,BDRS.C4RowMixture.back,BDRS.PartialRotation5.back,q,z]

theorem no_integer_recurrence_profile {M : I → C → ℝ} {r : I → ℝ} (lam : T → ℝ)
    (hM : ∀ i j, 0 < M i j) (hr : ∀ i, 0 < r i) (hlam : ∀ k, 0 < lam k) :
    ¬ (∀ k j, sinkhorn M r c
      (fun h => (BDRS.C4RowMixture.phase q (k+1) h)^2/BDRS.C4RowMixture.phase q (k+2) h) j=
      lam k*BDRS.C4RowMixture.phase q k j) := by
  intro hS
  apply no_integer_profile lam hM hr hlam
  intro k j
  have hf := funext (phase_input_from_q k)
  rw [hf]
  exact hS k j

#print axioms numerator_decomposition
#print axioms no_integer_profile
#print axioms no_integer_recurrence_profile
end
end BDRS.IntegerSquareProfile5
'''
    out=ROOT/'lean/5columns/square_profile_8_7_0_4/IntegerProfile5.lean'
    out.parent.mkdir(parents=True,exist_ok=True);out.write_text(source)
    print(out.relative_to(ROOT))


if __name__=='__main__':main()
