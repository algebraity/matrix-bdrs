"""Exact dual differentiation of the literal positive rational response."""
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
    helper = root/'code/2xn/balanced_two_atom_decomposition/independent_audit.py'
    helper_hash = '9c73eda63fd5368f85148ecbad22c6d80de66c1e373dbca6d18c58f5314c989b'
    assert hashlib.sha256(helper.read_bytes()).hexdigest() == helper_hash
    spec = importlib.util.spec_from_file_location('agent4_raw_dual_helper',helper)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    k = [Q(1,256),Q(1),Q(256)]
    c = [Q(256,513),Q(1,513),Q(256,513)]
    u,y = Q(1,128),Q(1,16)
    x,_ = module.raw(k,c,y,u,Q(1))
    assert x == Q(241927193,636163993)
    z,_ = module.raw(k,c,x,y,Q(1))
    jet,_ = module.raw(k,c,module.Dual(x,1,0),module.Dual(y,0,1),Q(1))
    assert jet.v == z
    a,b = x*jet.dx/z,-y*jet.dy/z
    assert a>Q(389,200) and Q(9,10)<b<Q(13,14)
    assert 1+b-a < -Q(23,1400)
    assert Q(121,100)-Q(11,10)*a+b < -Q(13,14000)
    assert all(Q(1,256)<v<Q(256) for v in [u,y,x,z])
    inverse,_ = module.raw(k,c,1/x,1/y,Q(1))
    assert inverse*z == 1
    manifest_path = root/'results/2x3/reciprocal_image_jacobian_expansion/SOURCE_MANIFEST.json'
    raw = manifest_path.read_bytes()
    manifest = json.loads(raw)
    for path,h in manifest['files'].items():
        assert hashlib.sha256((root/path).read_bytes()).hexdigest() == h
    record = dict(status='PASS independent automatic-dual reciprocal image derivative',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Unbounded exact Fraction with two formal dual directions',
        a_lower_margin=str(a-Q(389,200)),b_lower_margin=str(b-Q(9,10)),
        b_upper_margin=str(Q(13,14)-b),negative_Jury_margin=str(a-1-b),
        negative_characteristic_at_eleven_tenths=str(Q(121,100)-Q(11,10)*a+b),
        all_four_scalar_states_in_I=True,reciprocal_transition_exact=True,
        source_manifest_sha256=hashlib.sha256(raw).hexdigest(),
        helper_sha256=helper_hash,
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        solver_checks=0,worker_launches=0,
        scope='One positive-history logarithmic pair derivative only; no periodic orbit, original failure or global convergence inference.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps({k:v for k,v in record.items() if 'margin' not in k and not k.startswith('negative_characteristic')}))


if __name__ == '__main__':
    main()
