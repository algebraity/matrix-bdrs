#!/usr/bin/env python3
"""Generate exact Lean data from the frozen 24x6 rational witness."""
import json
from fractions import Fraction
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
d = json.loads((ROOT/'results/24x6/reduced_crossratio_six_cycle/witness.json').read_text())
assert d['matrix_size']==[24,6]
blocks=d['seed_exponents']; rows=d['row_blocks']
assert len(rows)==24 and sum(map(len,blocks))==24

def num(x):
    f=Fraction(x)
    return str(f.numerator) if f.denominator==1 else f'({f.numerator} / {f.denominator})'
def vec(xs):return '!['+', '.join(map(str,xs))+']'
def mat(xss):return vec([vec(xs) for xs in xss])
exp=[[blocks[l][(j-i)%len(blocks[l])] for j in range(6)] for l,i in rows]
K=[[Fraction(2)**e for e in row] for row in exp]
z=list(map(Fraction,d['z']))
Dz=[sum(K[i][j]*z[j] for j in range(6)) for i in range(24)]
index={tuple(row):i for i,row in enumerate(rows)}
perms=[[index[l,(i-k)%len(blocks[l])] for l,i in rows] for k in range(6)]
s='''import Cycle

namespace BDRS.Cycle.Witness24Reduced
open scoped BigOperators
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0
abbrev C6 := Fin 6
abbrev Rows := Fin 24
'''
s+=f'def block : Rows → C6 := {vec([l for l,i in rows])}\n'
s+=f'def sizes : C6 → ℝ := {vec(list(map(len,blocks)))}\n'
s+=f'def exponent : Rows → C6 → ℕ := {mat(exp)}\n'
s+=f'def w : C6 → ℝ := {vec(list(map(num,d["w"])))}\n'
s+=f'def q : C6 → ℝ := {vec(list(map(num,d["q"])))}\n'
s+=f'def z : C6 → ℝ := {vec(list(map(num,d["z"])))}\n'
s+=f'def p : C6 → ℝ := {vec(list(map(num,d["p"])))}\n'
s+=f'def alpha : ℝ := {num(d["alpha"])}\n'
s+=f'def Dz : Rows → ℝ := {vec(list(map(num,Dz)))}\n'
s+=f'def rowShift : C6 → Rows → Rows := {mat(perms)}\n'
s+='''def K (i : Rows) (j : C6) : ℝ := 2^(exponent i j)
def r (i : Rows) : ℝ := w (block i)/sizes (block i)
def c (_ : C6) : ℝ := 1/6
lemma K_pos (i : Rows) (j : C6) : 0 < K i j := by unfold K; positivity
lemma q_pos (j : C6) : 0 < q j := by fin_cases j <;> norm_num [q]
lemma z_pos (j : C6) : 0 < z j := by fin_cases j <;> norm_num [z]
lemma w_pos (j : C6) : 0 < w j := by fin_cases j <;> norm_num [w]
lemma sizes_pos (j : C6) : 0 < sizes j := by fin_cases j <;> norm_num [sizes]
lemma r_pos (i : Rows) : 0 < r i := div_pos (w_pos _) (sizes_pos _)
lemma c_pos (j : C6) : 0 < c j := by norm_num [c]
lemma alpha_pos : 0 < alpha := by norm_num [alpha]
lemma row_mass : ∑ i, r i = 1 := by norm_num [r,block,sizes,w,Fin.sum_univ_succ]
lemma column_mass : ∑ j, c j = 1 := by norm_num [c,Fin.sum_univ_succ]
lemma rowDen_base (i : Rows) : rowDen K z i = Dz i := by
  fin_cases i <;> norm_num [rowDen,K,exponent,z,Dz,Fin.sum_univ_succ]
lemma base_colDen (j : C6) : colDen K r z j = p j/z j := by
  unfold colDen
  simp only [rowDen_base]
  fin_cases j <;> norm_num [K,exponent,r,block,sizes,w,p,z,Dz,Fin.sum_univ_succ]
lemma p_relation (j : C6) : p j/z j = c j/(alpha*q j) := by
  fin_cases j <;> norm_num [p,z,c,alpha,q]
lemma base_sinkhorn (j : C6) : sinkhorn K r c z j = alpha*q j := by
  unfold sinkhorn
  rw [base_colDen,p_relation]
  field_simp [ne_of_gt (c_pos j),ne_of_gt alpha_pos,ne_of_gt (q_pos j)]

#print axioms base_colDen
'''
(ROOT/'lean/24x6/reduced_crossratio_six_cycle/Witness24Reduced.lean').write_text(s)
print('Generated Witness24Reduced.lean from exact frozen rational witness')
