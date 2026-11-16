"""Exact finite calibration of the half-line Gram coefficient representation.

The universal theorem is the accompanying proof. No solver, phase feasibility
claim, or inference of positivity from finitely many sample values is used.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from itertools import combinations, permutations
import hashlib
import json
from pathlib import Path


def trim(p):
    p = list(map(F, p))
    while p and p[-1] == 0:
        p.pop()
    return p


def add(a, b):
    return trim([(a[i] if i < len(a) else 0) +
                 (b[i] if i < len(b) else 0)
                 for i in range(max(len(a), len(b)))])


def scale(a, c):
    return trim([c*x for x in a])


def mul(a, b):
    if not a or not b:
        return []
    out = [F(0)]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            out[i+j] += x*y
    return trim(out)


def shift(a):
    return trim([0]+list(a))


def norm(a, b):
    return add(mul(a, a), shift(mul(b, b)))


def norm_product(a, b, c, d):
    return add(mul(a, c), scale(shift(mul(b, d)), -1)), add(mul(a, d), mul(b, c))


def evaluate(p, x):
    out = F(0)
    for v in reversed(p):
        out = out*x+v
    return out


def outer(a):
    a = list(a)+[0]*(3-len(a))
    return [[F(x*y) for y in a] for x in a]


def determinant(a):
    n = len(a)
    out = F(0)
    for pi in permutations(range(n)):
        inversions = sum(pi[i] > pi[j] for i in range(n) for j in range(i+1, n))
        v = F((-1)**inversions)
        for i in range(n):
            v *= a[i][pi[i]]
        out += v
    return out


def principal_minors(a):
    return [determinant([[a[i][j] for j in ix] for i in ix])
            for n in range(1, len(a)+1) for ix in combinations(range(len(a)), n)]


def gram_coefficients(u, v):
    out = [F(0)]*6
    for i in range(3):
        for j in range(3):
            out[i+j] += u[i][j]
            out[i+j+1] += v[i][j]
    return trim(out)


def displayed_coefficients(u, v):
    return trim([u[0][0], 2*u[0][1]+v[0][0],
                 u[1][1]+2*u[0][2]+2*v[0][1],
                 2*u[1][2]+v[1][1]+2*v[0][2],
                 u[2][2]+2*v[1][2], v[2][2]])


def now():
    return datetime.now(timezone.utc).isoformat()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    zero = [[F(0)]*3 for _ in range(3)]
    fixtures = []
    pairs = [([1], []), ([], [1]), ([2,-3,1], [2,-3,1]),
             ([-5,1], [2]), ([0,1], []), ([3,-2,1], [1,-1,2]),
             ([F(1,3),F(-2,5)], [F(4,7),0,F(1,11)]), ([], [])]
    for a,b in pairs:
        fixtures.append((outer(a),outer(b),norm(a,b)))
    # Real quadratic (k-3)^2+4^2=(k-5)^2+4k, and a negative-root factor k+4.
    a,b = norm_product([-5,1],[2],[2],[1])
    assert norm(a,b) == mul([25,-6,1],[4,1])
    fixtures.append((outer(a),outer(b),norm(a,b)))
    # Finite norm products exercise the exact closure and parity degree bounds.
    products = 0
    for a,b in [([1],[1]), ([2],[1]), ([-1,1],[]), ([-2,1],[]), ([],[1])]:
        for c,d in [([2],[1]), ([-3,1],[1]), ([1,-2,1],[]), ([1],[1,1])]:
            aa,bb = norm_product(a,b,c,d)
            p = mul(norm(a,b),norm(c,d))
            assert norm(aa,bb) == p
            if len(p) <= 6:
                assert len(aa) <= 3 and len(bb) <= 3
                fixtures.append((outer(aa),outer(bb),p))
            products += 1
    # Full-rank Grams are allowed; the representation is not rank constrained.
    u = [[F(2),F(1),F(0)],[F(1),F(2),F(1)],[F(0),F(1),F(2)]]
    v = [[F(1),F(0),F(0)],[F(0),F(2),F(0)],[F(0),F(0),F(3)]]
    fixtures.append((u,v,gram_coefficients(u,v)))
    checks, normalized = 0, 0
    for u,v,p in fixtures:
        assert all(u[i][j] == u[j][i] and v[i][j] == v[j][i]
                   for i in range(3) for j in range(3))
        assert min(principal_minors(u)+principal_minors(v)) >= 0
        assert gram_coefficients(u,v) == displayed_coefficients(u,v) == p
        assert all(evaluate(p,F(k,7)) >= 0 for k in range(1,43))
        checks += 14
        mass = sum(evaluate(p,F(k)) for k in range(1,7))
        if p:
            assert mass > 0
            un = [[x/mass for x in row] for row in u]
            vn = [[x/mass for x in row] for row in v]
            pn = scale(p,1/mass)
            assert gram_coefficients(un,vn) == pn
            assert min(principal_minors(un)+principal_minors(vn)) >= 0
            assert sum(evaluate(pn,F(k)) for k in range(1,7)) == 1
            normalized += 1
        else:
            assert mass == 0 and u == zero and v == zero
    control = norm([2,-3,1],[2,-3,1])
    assert control == mul([1,1],mul(mul([-1,1],[-1,1]),mul([-2,1],[-2,1])))
    assert evaluate(control,1) == evaluate(control,2) == 0
    assert any(c < 0 for c in control)
    bad = [[F(0),F(0),F(0)],[F(0),F(-1),F(0)],[F(0),F(0),F(0)]]
    assert all(determinant([row[:n] for row in bad[:n]]) == 0 for n in range(1,4))
    assert min(principal_minors(bad)) < 0
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2xn/halfline_sos_phase_separator/PROOF.md',
             'proofs/2xn/weak_phase_separator/PROOF.md',
             'code/2xn/halfline_sos_phase_separator/check.py']
    out = {'status':'PASS exact finite half-line Gram calibration',
           'started_utc':start,'stopped_utc':now(),
           'arithmetic':'Unbounded exact Fraction polynomial convolution, Leibniz determinants and rational normalization',
           'fixtures':len(fixtures),'norm_products':products,
           'original_principal_minors':checks,'nonzero_normalized_fixtures':normalized,
           'two_positive_root_control_coefficients':[str(c) for c in control],
           'leading_minors_only_failure_checked':True,
           'solver':None,'solver_variables':0,'solver_assertions':0,
           'source_hashes':{p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
           'scope':'Finite identities supporting the universal real half-line positivity proof and conditional chosen-phase separator model. No actual response separator, word exclusion, query mutation or global convergence theorem.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'source_hashes'}))


if __name__ == '__main__':
    main()
