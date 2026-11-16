"""Exact symbolic comparison against raw physical response; no query or solver."""
import argparse
from datetime import datetime, timezone
import hashlib
import importlib.util
import json
from pathlib import Path
import sympy as s


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    emitter_path = root/'code/2x3/symmetric_antiperiodic_family/polynomials.py'
    assert hashlib.sha256(emitter_path.read_bytes()).hexdigest() == 'f6d1f9e553d8fa7730affbbab7c1e9e15e1f85cce99f9ce910ceb75bd0af7fad'
    spec = importlib.util.spec_from_file_location('frozen_pure_family_emitter',emitter_path)
    emitter = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(emitter)
    M,b,c,d = s.symbols('M b c d',positive=True)
    T = M+1/M
    def response(y,x,z,k):
        return (1+k*y)*(k*z-1)/(1+k*x)**2
    identities = 0
    def zero(value):
        nonlocal identities
        assert s.cancel(value) == 0
        identities += 1
    yy,xx,zz,kk = s.symbols('y x z k',positive=True)
    zero(response(1/yy,1/xx,1/zz,1/kk)+xx**2/(yy*zz)*response(yy,xx,zz,kk))
    triples = [(1/c,1/d,1/b),(1/d,1/b,c),(1/b,c,d)]
    component_numerators = [
        ((M*c+1)*(1-M*b),(c+1)*(1-b),(c+M)*(M-b)),
        ((M*d+1)*(c-M),(d+1)*(c-1),(d+M)*(M*c-1)),
        ((M*b+1)*(d-M),(b+1)*(d-1),(b+M)*(M*d-1)),
    ]
    component_denominators = [
        ((M*d+1)**2,(d+1)**2,(d+M)**2),
        ((M*b+1)**2,(b+1)**2,(b+M)**2),
        ((M+c)**2,(c+1)**2,(M*c+1)**2),
    ]
    factors = [d**2/(b*c),b**2/d,1/b]
    direct = emitter.direct_polynomials(M,b,c,d)
    compressed = emitter.compressed_polynomials(T,b,c,d)
    for i,(prev,current,nxt) in enumerate(triples):
        raw = [response(prev,current,nxt,k) for k in [1/M,s.Integer(1),M]]
        for value,numerator,denominator in zip(raw,component_numerators[i],component_denominators[i]):
            zero(value-factors[i]*numerator/denominator)
        g,p = direct[i]
        zero(raw[1]*p-(raw[0]+raw[2])*g)
        # Independent compressed moments are built from the two literal ratios.
        a0 = 1/(1+current)**2
        a1,b1,c1 = [sum(k**power/(1+k*current)**2 for k in [1/M,M]) for power in range(3)]
        middle = a0*(prev+1)*(nxt-1)
        outer = c1*prev*nxt+b1*(nxt-prev)-a1
        gc,pc = compressed[i]
        zero(middle*pc-outer*gc)
        zero(g*pc-gc*p)
    X = s.symbols('X',positive=True)
    P = 1+T*X+X**2
    formulas = [(2+2*T*X+(T**2-2)*X**2)/P**2,
                (T+4*X+T*X**2)/P**2,
                (T**2-2+2*T*X+2*X**2)/P**2]
    for power,formula in enumerate(formulas):
        zero(sum(k**power/(1+k*X)**2 for k in [1/M,M])-formula)
    zero(M*(T*d-d*d-1)-(M-d)*(M*d-1))
    p0,e1,e2 = emitter.eliminate_eta(direct)
    g0 = direct[0][0]
    eta = -g0/p0
    zero(direct[1][0]+eta*direct[1][1]-e1/p0)
    zero(direct[2][0]+eta*direct[2][1]-e2/p0)
    manifest_path = root/'results/2x3/symmetric_antiperiodic_family/SOURCE_MANIFEST.json'
    raw_manifest = manifest_path.read_bytes()
    manifest = json.loads(raw_manifest)
    for path,h in manifest['files'].items():
        assert hashlib.sha256((root/path).read_bytes()).hexdigest() == h
    result = dict(status='PASS independent symbolic raw-family identities',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Exact symbolic rational cancellation; no numerical values or floating-point signs',
        symbolic_identities=identities,sympy_version=s.__version__,
        source_manifest_sha256=hashlib.sha256(raw_manifest).hexdigest(),
        source_hashes=manifest['files'],
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        solver_checks=0,worker_launches=0,
        scope='Emitter/physical-response identities only; no feasible tuple, phase word or solver result supplied.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_hashes'}))


if __name__ == '__main__':
    main()
