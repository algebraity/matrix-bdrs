"""Exact physical calibration of the symmetric sufficient six-cycle family.

No solver or orbit search. Arbitrary fixtures verify identities, not feasibility.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
import json
from pathlib import Path


def now():
    return datetime.now(timezone.utc).isoformat()


def load_emitter():
    path = Path(__file__).with_name('polynomials.py')
    assert hashlib.sha256(path.read_bytes()).hexdigest() == 'f6d1f9e553d8fa7730affbbab7c1e9e15e1f85cce99f9ce910ceb75bd0af7fad'
    spec = importlib.util.spec_from_file_location('symmetric_family_frozen_polynomials', path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def response(y, x, z, k):
    return (1+k*y)*(k*z-1)/(1+k*x)**2


def phase_geometry(b, c, d):
    return [(1/c, 1/d, 1/b), (1/d, 1/b, c), (1/b, c, d)]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output', type=Path, required=True)
    args = ap.parse_args()
    assert not args.output.exists()
    start = now()
    emitter = load_emitter()
    response_controls = compression_controls = eta_controls = symmetry_controls = 0
    fixed_controls = original_steps = distinct_outputs = 0
    M_values = [F(2), F(3), F(10), F(64)]
    for M in M_values:
        k = [1/M, F(1), M]
        triples = [(1+(M-1)/4, 1+(M-1)/2, 1+3*(M-1)/4)]
        if M > 5:
            triples += [(F(2), F(3), F(5))]
        for b, c, d in triples:
            assert 1 < b < c < d < M
            T = M+1/M
            assert T > 2 and T*d > d*d+1
            direct = emitter.direct_polynomials(M, b, c, d)
            compressed = emitter.compressed_polynomials(T, b, c, d)
            denominators = [((M*d+1)**2, (d+1)**2, (d+M)**2),
                            ((M*b+1)**2, (b+1)**2, (b+M)**2),
                            ((M+c)**2, (c+1)**2, (M*c+1)**2)]
            factors = [d*d/(b*c), b*b/d, 1/b]
            homogeneous = [(F(1),d,F(1),c,F(1),b),
                           (F(1),b,F(1),d,c,F(1)),
                           (c,F(1),F(1),b,d,F(1))]
            for i, (y, x, z) in enumerate(phase_geometry(b, c, d)):
                low, mid, high = [response(y, x, z, ratio) for ratio in k]
                den = F(1)
                for v in denominators[i]:
                    assert v > 0
                    den *= v
                g, p = direct[i]
                assert mid == factors[i]*g/den
                assert low+high == factors[i]*p/den
                U,V,Y,R,Z,S = homogeneous[i]
                P = V*V+T*U*V+U*U
                factor = V*V/(R*S*(U+V)**2*P**2)
                gg, pp = compressed[i]
                assert mid == factor*gg and low+high == factor*pp
                compression_controls += 1
                for eta in [F(1, 10), F(1), F(10)]:
                    assert mid+eta*(low+high) == factors[i]*(g+eta*p)/den
                    assert mid+eta*(low+high) == factor*(gg+eta*pp)
                    response_controls += 1
                for ratio in k:
                    assert response(1/y,1/x,1/z,1/ratio) == -x*x/(y*z)*response(y,x,z,ratio)
                    symmetry_controls += 1
            for pairs in [direct, compressed]:
                g0, p0 = pairs[0]
                assert g0 < 0 and pairs[1][0] > 0 and pairs[2][0] > 0
                if p0 > 0:
                    eta = -g0/p0
                    assert eta > 0 and g0+eta*p0 == 0
                    pzero, e1, e2 = emitter.eliminate_eta(pairs)
                    assert pzero == p0
                    assert pairs[1][0]+eta*pairs[1][1] == e1/p0
                    assert pairs[2][0]+eta*pairs[2][1] == e2/p0
                    eta_controls += 1
        for eta in [F(1, 10), F(1), F(10)]:
            masses = [eta/(1+2*eta), 1/(1+2*eta), eta/(1+2*eta)]
            r = [F(1,2), F(1,2)]
            assert min(k+masses+r)>0 and sum(masses)==sum(r)==1
            def step(x, y):
                weights = [cc*(1+kk*y)/(1+kk*x)**2 for kk,cc in zip(k,masses)]
                return sum(weights)/sum(kk*ww for kk,ww in zip(k,weights))
            assert step(F(1),F(1)) == 1
            assert sum(cc/(1+kk) for cc,kk in zip(masses,k)) == F(1,2)
            fixed_controls += 1
            for x, y in [(F(1,3), F(1,7)), (F(2),F(5)), (F(7),F(1,2))]:
                z = step(x,y)
                assert 1/M < z < M
                assert step(1/x,1/y) == 1/z
                symmetry_controls += 1
            # Two literal original updates with the stated valid recentered initialization.
            previous, current = F(1,5), F(1,3)
            def profile(x):
                return [cc/(1+kk*x) for cc,kk in zip(masses,k)]
            K = [k, [F(1)]*3]
            qold, qcur = profile(previous), profile(current)
            matrix = [[kk*qq for kk,qq in zip(row,qcur)] for row in K]
            auxiliary = [a/bb for a,bb in zip(qcur,qold)]
            for _ in range(2):
                next_state = step(current, previous)
                ru = [mass/sum(mm*vv for mm,vv in zip(row,auxiliary)) for mass,row in zip(r,matrix)]
                vn = [masses[j]/sum(matrix[i][j]*ru[i] for i in range(2)) for j in range(3)]
                matrix = [[ru[i]*matrix[i][j]*vn[j] for j in range(3)] for i in range(2)]
                expected = [[masses[j]*k[j]*next_state/(1+k[j]*next_state) for j in range(3)],
                            [masses[j]/(1+k[j]*next_state) for j in range(3)]]
                assert matrix == expected and min(ru+vn)>0
                assert all(mm>0 for row in matrix for mm in row)
                auxiliary = vn
                previous, current = current, next_state
                original_steps += 1
            arbitrary_word = [F(1,5),F(1,2),F(3),F(5),F(2),F(1,3)]
            assert len(set(arbitrary_word)) == 6
            row_entries = [masses[0]*k[0]*a/(1+k[0]*a) for a in arbitrary_word]
            assert len(set(row_entries)) == 6
            distinct_outputs += 1
    # Strict-order collapse is a rejected control; it supplies no periodic witness.
    for T in [F(3),F(5),F(20)]:
        pairs=emitter.compressed_polynomials(T,F(1),F(1),F(1))
        assert pairs[0][0] == 0 and emitter.eliminate_eta(pairs) == (F(0),F(0),F(0))
    assert eta_controls > 0
    root = Path(__file__).resolve().parents[3]
    files = ['proofs/2x3/symmetric_antiperiodic_family/PROOF.md',
             'proofs/2x3/symmetric_antiperiodic_family/EMITTER_SPEC.md',
             'code/2x3/symmetric_antiperiodic_family/polynomials.py',
             'code/2x3/symmetric_antiperiodic_family/check.py']
    out = dict(status='PASS exact symmetric family physical calibration',
               started_utc=start, stopped_utc=now(), arithmetic='Exact unbounded Fractions; no numerical root',
               cleared_phase_response_controls=response_controls,
               compressed_phase_controls=compression_controls,
               positive_eta_elimination_controls=eta_controls,
               reciprocal_transition_response_controls=symmetry_controls,
               exact_fixed_point_controls=fixed_controls,
               literal_original_matrix_updates=original_steps,
               distinct_output_injectivity_controls=distinct_outputs,
               solver_checks=0, worker_launches=0,
               source_hashes={p:hashlib.sha256((root/p).read_bytes()).hexdigest() for p in files},
               scope='Finite algebra and literal positive original-prefix controls only. No nonconstant cyclic feasible tuple, physical counterexample, general two-row convergence or solver verdict.')
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'source_hashes'}))


if __name__ == '__main__':
    main()
