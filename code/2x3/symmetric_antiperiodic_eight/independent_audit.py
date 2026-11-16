"""Independent raw-response audit of the frozen anti-eight pure emitter.

No solver, query builder, feasibility test or process is used. The universal
clearing identity is checked before exact endpoint/repeated-state controls.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sympy as s


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    source = root / 'code/2x3/symmetric_antiperiodic_eight/polynomials.py'
    assert hashlib.sha256(source.read_bytes()).hexdigest() == 'a8b4199be98734001b7cf84c1250215817e037b869e6800a02ec9ac34e006111'
    spec = importlib.util.spec_from_file_location('frozen_anti_eight_emitter', source)
    emitter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    identities = 0

    def zero(value):
        nonlocal identities
        assert s.cancel(value) == 0
        identities += 1

    M, U, V, Y, R, Z, S = s.symbols('M U V Y R Z S', positive=True)
    T = M + 1/M
    g, p = emitter.compressed_phase(T, U, V, Y, R, Z, S)
    # Clear the TWO raw physical outer responses directly, without using
    # the proposed compressed moments A_h,B_h,C_h.
    raw_g_M2 = (Y+R)*(Z-S)*(V+M*U)**2*(M*V+U)**2
    raw_p_M2 = (U+V)**2 * (
        (R+M*Y)*(M*Z-S)*(M*V+U)**2
        + (M*R+Y)*(Z-M*S)*(V+M*U)**2)
    zero(M**2*g - raw_g_M2)
    zero(M**2*p - raw_p_M2)
    y, x, z, k = s.symbols('y x z k', positive=True)
    response = lambda yy, xx, zz, kk: (1+kk*yy)*(kk*zz-1)/(1+kk*xx)**2
    zero(response(1/y, 1/x, 1/z, 1/k) + x*x/(y*z)*response(y, x, z, k))
    zero(M*(T*x-x*x-1) - (M-x)*(M*x-1))
    gg = s.symbols('g0:4')
    pp = s.symbols('p0:4')
    eliminated = emitter.eliminate_eta(list(zip(gg, pp)))
    assert eliminated[0] == pp[0]
    for i in range(1, 4):
        zero(gg[i] - gg[0]*pp[i]/pp[0] - eliminated[i]/pp[0])

    # Literal rational controls include every weak endpoint and repeated
    # scalar values. They check identities, not proposed feasible cycles.
    controls = [
        (Q(16), Q(4), Q(1,4), Q(1,4), Q(4)),
        (Q(16), Q(4), Q(1,2), Q(4), Q(1,4)),
        (Q(16), Q(4), Q(1,2), Q(1), Q(1)),
        (Q(256), Q(8), Q(1,4), Q(2), Q(4)),
    ]
    phase_checks = reciprocal_checks = prefix_checks = least_word_checks = 0

    def physical_model(mm, eta):
        kk = [1/mm, Q(1), mm]
        cc = [eta/(1+2*eta), 1/(1+2*eta), eta/(1+2*eta)]
        return kk, cc

    def physical_f(kk, cc, current, previous):
        weights = [c*(1+k*previous)/(1+k*current)**2 for k,c in zip(kk,cc)]
        return sum(weights)/sum(k*w for k,w in zip(kk,weights))

    for mm,d,a,q,p in controls:
        tt = mm + 1/mm
        pairs = emitter.compressed_polynomials(tt,d,a,q,p)
        triples = [(1/d,1/p,a), (a,1/d,q), (q,a,p), (p,q,d)]
        encodings = [(1,d,1,p,a,1), (a,1,1,d,q,1),
                     (q,1,a,1,p,1), (p,1,q,1,d,1)]
        eta = Q(3,7)
        kk,cc = physical_model(mm,eta)
        for (cur,prev,nxt),(uu,vv,yy,rr,zz,ss),(gc,pc) in zip(triples,encodings,pairs):
            raw = sum(c*response(prev,cur,nxt,k) for k,c in zip(kk,cc))
            ph = (vv+mm*uu)*(mm*vv+uu)/mm
            factor = rr*ss*(uu+vv)**2*ph**2/vv**2
            assert (1+2*eta)*factor*raw == gc+eta*pc
            phase_checks += 1
            assert physical_f(kk,cc,1/cur,1/prev)*physical_f(kk,cc,cur,prev) == 1
            reciprocal_checks += 1
        assert pairs[0][0] == (1+p)*(a-1)*(d*d+tt*d+1)**2 < 0
        word = [1/d,a,q,p,d,1/a,1/q,1/p]
        assert all(word[(i+4)%8]*word[i] == 1 for i in range(8))
        assert min(word) == 1/d and max(word) == d
        assert not any(all(word[(i+h)%8] == word[i] for i in range(8)) for h in range(1,8))
        least_word_checks += 1
        # Two actual original updates from the stated positive seed, with
        # their actual F outputs; no hypothetical phase equations assumed.
        kernel = [kk, [Q(1)]*3]
        phi = lambda u: [c/(1+k*u) for c,k in zip(cc,kk)]
        current, previous = a, 1/d
        matrix = [[kernel[i][j]*phi(current)[j] for j in range(3)] for i in range(2)]
        auxiliary = [v/w for v,w in zip(phi(current),phi(previous))]
        for _ in range(2):
            advanced = physical_f(kk,cc,current,previous)
            # The row-factor denominator uses M*v; the actual matrix
            # update itself uses M, followed by its new column factor.
            weighted = [[matrix[i][j]*auxiliary[j] for j in range(3)] for i in range(2)]
            row_scale = [Q(1,2)/sum(row) for row in weighted]
            row_scaled = [[row_scale[i]*matrix[i][j] for j in range(3)] for i in range(2)]
            auxiliary = [cc[j]/sum(row_scaled[i][j] for i in range(2)) for j in range(3)]
            matrix = [[row_scaled[i][j]*auxiliary[j] for j in range(3)] for i in range(2)]
            expected = [[cc[j]*kk[j]*advanced/(1+kk[j]*advanced) for j in range(3)],
                        [cc[j]/(1+kk[j]*advanced) for j in range(3)]]
            assert matrix == expected
            previous,current = current,advanced
            prefix_checks += 1

    manifest_path = root/'results/2x3/symmetric_antiperiodic_eight/SOURCE_MANIFEST.json'
    raw_manifest = manifest_path.read_bytes()
    manifest = json.loads(raw_manifest)
    hashes = {}
    for entry in manifest['files']:
        data = (root/entry['path']).read_bytes()
        assert len(data) == entry['bytes']
        assert hashlib.sha256(data).hexdigest() == entry['sha256']
        hashes[entry['path']] = entry['sha256']
    result = dict(status='PASS', started_utc=started,
        stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Exact symbolic rational identities and raw Fraction original updates',
        universal_identities=identities, raw_phase_controls=phase_checks,
        reciprocal_controls=reciprocal_checks, least_eight_words=least_word_checks,
        literal_original_prefix_updates=prefix_checks,
        source_manifest_sha256=hashlib.sha256(raw_manifest).hexdigest(),
        source_hashes=hashes, sympy_version=s.__version__,
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        solver_checks=0, worker_launches=0,
        scope='Conditional emitter/physical/original binding; no feasible tuple or search outcome')
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k != 'source_hashes'}))


if __name__ == '__main__':
    main()
