#!/usr/bin/env python3
"""Emit compact-tail literals and kernel-checked univariate identities.

No emitter output is trusted: Lean ring checks every coefficient identity,
and positivity checks the displayed shifted integer polynomials.
"""
import argparse
import hashlib
import json
from math import comb
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT/"code/5columns/cyclic_quartic_center_reduction"))
from generate_coefficient_formula_lean import features


def add(a,b):
    out = [0]*max(len(a),len(b))
    for i,x in enumerate(a): out[i] += x
    for i,x in enumerate(b): out[i] += x
    while out and not out[-1]: out.pop()
    return out


def shift(poly,h):
    return [sum(poly[k]*comb(k,j)*h**(k-j) for k in range(j,len(poly)))
            for j in range(len(poly))]


def integer(x):
    return f"({x})" if x < 0 else str(x)


def horner(poly,var):
    if not poly: return "0"
    expression = integer(poly[-1])
    for c in reversed(poly[:-1]):
        expression = f"{integer(c)}+{var}*({expression})"
    return "("+expression+")"


def eliminate_fin(proofs, variable="k"):
    """A lazy Fin.cases proof avoids unfolding every large vector entry."""
    names=[variable]+[f"i{j}" for j in range(1,len(proofs)+1)]
    term=f"Fin.elim0 {names[-1]}"
    for j in reversed(range(len(proofs))):
        term=f"Fin.cases ({proofs[j]}) (fun {names[j+1]} => {term}) {names[j]}"
    return term


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--output",type=Path,
                    default=ROOT/"lean/5columns/parametric_quartic_tail")
    args = ap.parse_args();args.output.mkdir(parents=True,exist_ok=True)
    path=ROOT/"results/5columns/parametric_quartic_tail/compact_certificate.json"
    raw=path.read_bytes()
    digest=hashlib.sha256(raw).hexdigest()
    assert digest == "cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad"
    data=json.loads(raw)
    y=data["separator_coefficients_ascending"]
    zc,ze=zip(*data["scaled_input_monomials"])
    reps, formula=features()
    coefficients=[]
    for r in reps:
        poly=[]
        for powers,count in formula[r].items():
            factor=count
            degree=0
            yp=[]
            for j,n in enumerate(powers):
                factor*=zc[j]**n;degree+=ze[j]*n
                yp=add(yp,[n*v for v in y[j]])
            poly=add(poly,[0]*degree+[factor*v for v in yp])
        coefficients.append(poly)
    translated=[shift(p,4096) for p in coefficients]
    assert all(p and min(p)>=0 and p[0]>0 for k,p in enumerate(translated) if k!=9)
    a=data["uniform_moving_polynomial_ascending"]
    target=data["target_numerator_polynomial_ascending"]
    ashift=shift(a,4096);nshift=shift([-v for v in target],4096)
    assert min(ashift)>0 and min(nshift)>0
    entries=[horner(p,"u") if k!=9 else "0"
             for k,p in enumerate(translated)]
    literal='''import ParametricGeometry5
import QuarticCoefficientFormula

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
/- Frozen compact certificate SHA256 '''+digest+''' -/
def V (t : ℝ) : C → ℝ := !['''+",".join(horner(p,"t") for p in y)+''']
def A (t : ℝ) : ℝ := '''+horner(a,"t")+'''
def targetNumerator (t : ℝ) : ℝ := '''+horner(target,"t")+'''
def shiftedA (u : ℝ) : ℝ := '''+horner(ashift,"u")+'''
def negativeTargetShifted (u : ℝ) : ℝ := '''+horner(nshift,"u")+'''
def shiftedCoefficients (u : ℝ) : Fin 20 → ℝ :=
  !['''+",\n    ".join(entries)+''']
end
end BDRS.ParametricQuarticTail
'''
    (args.output/"CompactData5.lean").write_text(literal)
    original=[horner(p,"t") if k!=9 else "0"
              for k,p in enumerate(coefficients)]
    explicit=[]
    for r in reps:
        terms=[]
        for powers,count in sorted(formula[r].items(),reverse=True):
            yp=" + ".join(f"(V t) {j}" if e==1 else f"{e}*(V t) {j}"
                          for j,e in enumerate(powers) if e)
            zp="*".join(f"((Z t) {j})^{e}" for j,e in enumerate(powers) if e)
            terms.append(f"{count}*({yp})*{zp}")
        explicit.append("("+" + ".join(terms)+")")
    collection_lemmas=[]
    translation_lemmas=[]
    for k in range(20):
        collection_lemmas.append("" if k==9 else f"lemma collect_{k} (t : ℝ) : BDRS.CyclicQuartic.coefficients (V t) (Z t) {k}=unshiftedCoefficients t {k} := by\n  change {explicit[k]}={original[k]}\n  norm_num [V,Z]\n  ring\n")
        translation_lemmas.append("" if k==9 else f"lemma translate_{k} (u : ℝ) : unshiftedCoefficients (4096+u) {k}=shiftedCoefficients u {k} := by\n  change {original[k].replace('t','(4096+u)')}={entries[k]}\n  ring\n")
    raw_defs='''import CompactData5

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def unshiftedCoefficients (t : ℝ) : Fin 20 → ℝ :=
  !['''+",\n    ".join(original)+''']

end
end BDRS.ParametricQuarticTail
'''
    (args.output/"CompactRaw5.lean").write_text(raw_defs)
    cases_header='''import CompactRaw5

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
'''
    ending='''end
end BDRS.ParametricQuarticTail
'''
    (args.output/"CompactPolynomialCases5.lean").write_text(cases_header+"\n".join(
        lemma+f"#print axioms collect_{k}\n" for k,lemma in enumerate(collection_lemmas) if k!=9)+ending)
    (args.output/"CompactTranslationCases5.lean").write_text(cases_header+"\n".join(
        lemma+f"#print axioms translate_{k}\n" for k,lemma in enumerate(translation_lemmas) if k!=9)+ending)
    collect='''import CompactPolynomialCases5
import CompactTranslationCases5

namespace BDRS.ParametricQuarticTail
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem coefficient_polynomial (t : ℝ) (k : Fin 20) (hk : k≠9) :
    BDRS.CyclicQuartic.coefficients (V t) (Z t) k=unshiftedCoefficients t k := by
  fin_cases k
'''+"\n".join("  · exact False.elim (hk rfl)" if k==9 else f"  · exact collect_{k} t" for k in range(20))+'''

theorem coefficient_translate (u : ℝ) (k : Fin 20) (hk : k≠9) :
    unshiftedCoefficients (4096+u) k=shiftedCoefficients u k := by
  fin_cases k
'''+"\n".join("  · exact False.elim (hk rfl)" if k==9 else f"  · exact translate_{k} u" for k in range(20))+'''

#print axioms coefficient_polynomial
#print axioms coefficient_translate
end
end BDRS.ParametricQuarticTail
'''
    (args.output/"CompactCollect5.lean").write_text(collect)
    positive_lemmas="\n".join(f"lemma positive_{k} {{u : ℝ}} (hu : 0 ≤ u) : 0 < shiftedCoefficients u {k} := by\n  change 0 < {entries[k]}\n  positivity\n" for k in range(20) if k!=9)
    positive_cases=[f"fun _ => positive_{k} hu" if k!=9 else "fun h => False.elim (h rfl)" for k in range(20)]
    proof='''import CompactCollect5

namespace BDRS.ParametricQuarticTail
open scoped BigOperators
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem coefficient_shifted (u : ℝ) (k : Fin 20) (hk : k≠9) :
    BDRS.CyclicQuartic.coefficients (V (4096+u)) (Z (4096+u)) k=shiftedCoefficients u k := by
  rw [coefficient_polynomial _ _ hk,coefficient_translate _ _ hk]

theorem shifted_coefficients_positive {u : ℝ} (hu : 0 ≤ u) (k : Fin 20) (hk : k≠9) :
    0 < shiftedCoefficients u k := by
  have hall (l : Fin 20) : l≠9 → 0 < shiftedCoefficients u l := by
    exact FIN_POSITIVE_CASES
  exact hall k hk
'''
    proof=proof.replace("theorem shifted_coefficients_positive",positive_lemmas+"\ntheorem shifted_coefficients_positive")
    proof=proof.replace("FIN_POSITIVE_CASES",eliminate_fin(positive_cases,"l"))
    proof+='''

theorem coefficients_positive {t : ℝ} (ht : 4096 ≤ t) (k : Fin 20) (hk : k≠9) :
    0 < BDRS.CyclicQuartic.coefficients (V t) (Z t) k := by
  have hu : 0 ≤ t-4096 := by linarith
  have hf : t=4096+(t-4096) := by ring
  rw [hf,coefficient_shifted _ _ hk]
  exact shifted_coefficients_positive hu k hk

lemma weighted_moving (t : ℝ) :
    V t 0*Z t 0+V t 1*Z t 1+V t 2*Z t 2+V t 3*Z t 3=A t := by
  norm_num [V,Z,A]
  ring
lemma A_shift (u : ℝ) : A (4096+u)=shiftedA u := by
  norm_num [A,shiftedA]
  ring
lemma negative_target_shift (u : ℝ) : -targetNumerator (4096+u)=negativeTargetShifted u := by
  norm_num [targetNumerator,negativeTargetShifted]
  ring
lemma A_positive {t : ℝ} (ht : 4096 ≤ t) : 0 < A t := by
  have hu : 0 ≤ t-4096 := by linarith
  have hf : t=4096+(t-4096) := by ring
  rw [hf,A_shift]
  unfold shiftedA
  positivity
lemma targetNumerator_negative {t : ℝ} (ht : 4096 ≤ t) : targetNumerator t < 0 := by
  have hu : 0 ≤ t-4096 := by linarith
  have hf : t=4096+(t-4096) := by ring
  have hh : 0 < -targetNumerator (4096+(t-4096)) := by
    rw [negative_target_shift]
    unfold negativeTargetShifted
    positivity
  rw [←hf] at hh
  linarith

theorem uniform_positive {t : ℝ} (ht : 4096 ≤ t) :
    0 < BDRS.CyclicQuartic.eval (BDRS.CyclicQuartic.coefficients (V t) (Z t)) BDRS.CyclicQuartic.uniformSeed := by
  have ht0 : 0 < t := by linarith
  rw [BDRS.CyclicQuartic.uniform_coefficients,moving_sum,weighted_moving]
  exact mul_pos (mul_pos (by norm_num) (pow_pos (S_pos ht0) 3)) (A_positive ht)

lemma target_separator_value (t : ℝ) : BDRS.C4RowMixture.separator (V t) (p t)=targetNumerator t/D t := by
  norm_num [BDRS.C4RowMixture.separator,p,V,targetNumerator,Fin.sum_univ_succ]
  ring

theorem target_separator_negative {t : ℝ} (ht : 4096 ≤ t) :
    BDRS.C4RowMixture.separator (V t) (BDRS.C4RowMixture.target c (Z t) (q t)) < 0 := by
  have ht0 : 0 < t := by linarith
  have hp : BDRS.C4RowMixture.target c (Z t) (q t)=p t := funext (target_value ht0)
  rw [hp,target_separator_value]
  exact div_neg_of_neg_of_pos (targetNumerator_negative ht) (D_pos ht0)

#print axioms coefficient_shifted
#print axioms coefficients_positive
#print axioms uniform_positive
#print axioms target_separator_negative
end
end BDRS.ParametricQuarticTail
'''
    (args.output/"CompactSigns5.lean").write_text(proof)
    print(json.dumps({"compact_sha256":digest,"orbit_representatives":len(reps),
                      "shifted_noncentral_coefficients":sum(len(p) for k,p in enumerate(translated) if k!=9),
                      "maximum_degree":max(map(len,coefficients))-1}))


if __name__ == "__main__":
    main()
