"""Exact dual-number verification, importing only an earlier independent auditor."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    auxiliary = root/'code/2xn/balanced_two_atom_decomposition/independent_audit.py'
    expected = '9c73eda63fd5368f85148ecbad22c6d80de66c1e373dbca6d18c58f5314c989b'
    assert hashlib.sha256(auxiliary.read_bytes()).hexdigest() == expected
    spec = importlib.util.spec_from_file_location('agent4_exact_raw_dual',auxiliary)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    k = [Q(2)**e for e in [27,22,18,53,-2]]
    c = [Q(v,68736352257) for v in [1,2**16,2**36,2**24,2**15]]
    rho = Q(1,512)
    u,y = Q(2)**-26,Q(2)**-20
    x,_ = module.raw(k,c,y,u,rho)
    z,_ = module.raw(k,c,x,y,rho)
    value,_ = module.raw(k,c,module.Dual(x,1,0),module.Dual(y,0,1),rho)
    assert value.v == z
    a,b = x*value.dx/z,-y*value.dy/z
    assert a > Q(37,20) and Q(7,10) < b < Q(3,4)
    assert 1+b-a < -Q(1,10)
    assert Q(25,16)-Q(5,4)*a+b < 0
    assert all(Q(2)**-62 < v < Q(1,128) for v in [u,y,x,z])
    aa = sum(w/(1+p*y)**2 for p,w in zip(k,c))
    bb = sum(w*p/(1+p*y)**2 for p,w in zip(k,c))
    cc = sum(w*p*p/(1+p*y)**2 for p,w in zip(k,c))
    assert rho*bb/cc < x < rho*aa/bb
    assert (rho*aa-x*bb)/(x*cc-rho*bb) == u
    manifest_path = root/'results/2xn/image_jacobian_expansion/SOURCE_MANIFEST.json'
    raw_manifest = manifest_path.read_bytes()
    manifest = json.loads(raw_manifest)
    for p,h in manifest['files'].items():
        assert hashlib.sha256((root/p).read_bytes()).hexdigest() == h
    record = dict(status='PASS independent automatic-dual image derivative',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Unbounded exact Fraction with two formal dual directions',
        a_margin=str(a-Q(37,20)),b_lower_margin=str(b-Q(7,10)),
        b_upper_margin=str(Q(3,4)-b),
        negative_Jury_margin=str(a-1-b),
        negative_characteristic_at_five_quarters=str(Q(25,16)-Q(5,4)*a+b),
        incoming_positive_inverse_exact=True,
        source_manifest_sha256=hashlib.sha256(raw_manifest).hexdigest(),
        auxiliary_auditor_sha256=expected,
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        solver_checks=0,worker_launches=0,
        scope='Transient pair derivative and predecessor control only; no fixed-point instability or divergence assertion.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items() if not k.endswith('margin') and not k.startswith('negative_characteristic')}))


if __name__ == '__main__':
    main()
