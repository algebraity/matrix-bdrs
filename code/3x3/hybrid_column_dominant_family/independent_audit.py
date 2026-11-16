#!/usr/bin/env python3
"""Different-method exact audit: Newton interpolation and raw rational spreads.

No production or family checker is imported. Polynomial interpolation is
independent of the author's direct convolution and binomial translation.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import json


def value(L):
    A = (5*L-7)*L**4+L+1
    return A*(3*L**2+3*L+1)-12*(L-1)*(L+1)**3


def multiply_linear(p, b, a):
    out = [F(0)]*(len(p)+1)
    for i, v in enumerate(p):
        out[i] += b*v
        out[i+1] += a*v
    return out


def audit():
    # Degree is at most seven. Eight exact values determine the full
    # shifted polynomial; convert its finite differences through x choose k.
    data = [F(value(4+i)) for i in range(8)]
    diffs = []
    while data:
        diffs.append(data[0])
        data = [b-a for a, b in zip(data[:-1], data[1:], strict=True)]
    coeff = [F(0)]*8
    basis = [F(1)]
    for k, d in enumerate(diffs):
        for j, b in enumerate(basis):
            coeff[j] += d*b
        if k < 7:
            basis = [x/F(k+1) for x in multiply_linear(basis, -k, 1)]
    expected = [198813, 366940, 287210, 123835, 31821, 4880, 414, 15]
    assert coeff == list(map(F, expected)) and min(coeff) > 0
    records = []
    for L in [F(4), F(9, 2), F(5), F(17, 3), F(100)]:
        K = [[F(1)]*3, [L, F(1), F(1)], [F(1), L, F(1)]]
        rs = [[max(K[l][j]*K[i][h]/(K[i][j]*K[l][h])
                   for j in range(3) for h in range(3)) for i in range(3)]
              for l in range(3)]
        cs = [[max(K[i][h]*K[l][j]/(K[i][j]*K[l][h])
                   for i in range(3) for l in range(3)) for j in range(3)]
              for h in range(3)]
        assert max(map(max, rs)) == L**2
        tr = sum(1/sum(rs[l][i] for l in range(3)) for i in range(3))
        t0 = 4*L**2*(L-2)/(L+1)
        chi = (L-1)/(L+1)
        assert 1-tr == 2*(L-1)*(L+1)**2/((2*L+1)*(L**2+L+1))
        assert chi*2*L**2/(t0+2*L**2) == F(1, 3)
        for T in [t0, t0+F(1, 2), 3*t0]:
            c = [1/(T+2), 1/(T+2), T/(T+2)]
            tc = sum(c[j]/sum(c[h]*cs[h][j]**2 for h in range(3)) for j in range(3))
            qc = 1-tc
            assert qc == 2*L**2/(T+2*L**2)-2/(1+L**4+T*L**2)
            assert 0 <= qc and chi*qc < F(1, 3)
            if T == t0:
                D = (2*L+1)*(L**2+L+1)
                A = (5*L-7)*L**4+L+1
                assert (1-tr)*qc-F(1, 3) == value(L)/(3*D*A) > 0
                assert chi**2 > F(1, 3)
                records.append({'L':str(L), 'T0':str(t0),
                                'hybrid_all_row_upper':str(chi*qc),
                                'old_combined_uniform_rows':str((1-tr)*qc)})
    return {'shifted_coefficients_by_interpolation':expected,
            'exact_real_family_sample_records':records,
            'raw_spread_cases':5, 'column_marginal_cases':15}


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--out', required=True, type=Path)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    finite = audit()
    proof = Path('proofs/3x3/hybrid_column_dominant_family/PROOF.md')
    result = {'status':'PASS', 'started_utc':start,
              'stopped_utc':datetime.now(timezone.utc).isoformat(),
              'proof_sha256':sha256(proof.read_bytes()).hexdigest(),
              'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
              'method':'Exact Newton forward interpolation/falling factorials; raw rational matrix spreads; no production imports',
              'scope':'Full analytic review separate; finite exact polynomial identity/constant binding only', **finite}
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
