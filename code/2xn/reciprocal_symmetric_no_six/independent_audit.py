"""Different-arithmetic raw response checks; no author checker imports or solver."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sympy as s


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert not args.output.exists()
    start = datetime.now(timezone.utc).isoformat()
    k,x,y,z = s.symbols('k x y z',positive=True)
    def E(y,x,z,k):
        return (1+k*y)*(k*z-1)/(1+k*x)**2
    factor = k*(k-1)**2*(1-x)**3*(1+x)/((1+k*x)**2*(k+x)**2)
    assert s.cancel(E(x*x,x,1,k)+E(x*x,x,1,1/k)-factor) == 0
    A,B,C,w = s.symbols('A B C w',positive=True)
    def H(w):
        return x*x*B+w*(x*x*C-A)-B*w*w
    assert s.cancel(H(w)-(1-w/(x*x))*H(0)-w/(x*x)*H(x*x)-B*w*(x*x-w)) == 0
    F = (A+y*B)/(B+y*C)
    assert s.cancel((x*x/y-F)*y*(B+y*C)-H(y)) == 0
    assert s.cancel(E(1/y,1/x,1/z,1/k)+x*x/(y*z)*E(y,x,z,k)) == 0
    a,b,c,d,e,f = s.symbols('a b c d e f',positive=True)
    assert s.expand((a*e-b*f)*c*e+(c*e-b*d)*b*f+
                    (b*b-a*c)*e*e+(d*f-e*e)*b*b) == 0
    fixtures = [
        ([Q(1)],[Q(3)]),
        ([Q(1,5),Q(1),Q(5)],[Q(2),Q(7),Q(2)]),
        ([Q(1,7),Q(1,3),Q(1),Q(3),Q(7)],
         [Q(5),Q(2),Q(11),Q(2),Q(5)]),
        ([Q(1,4),Q(1,4),Q(1),Q(4)],
         [Q(1,3),Q(2,3),Q(9),Q(1)]),
    ]
    endpoint_controls = reciprocal_controls = up = down = 0
    for ratios,masses in fixtures:
        grouped = {}
        for pole,mass in zip(ratios,masses):
            assert pole>0 and mass>0
            grouped[pole] = grouped.get(pole,Q(0))+mass
        assert all(grouped[1/pole] == mass for pole,mass in grouped.items())
        def raw(current,previous):
            terms = [mass*(1+pole*previous)/(1+pole*current)**2
                     for pole,mass in zip(ratios,masses)]
            return sum(terms)/sum(pole*term for pole,term in zip(ratios,terms))
        assert raw(Q(1),Q(1)) == 1
        for current in [Q(1,9),Q(1,3),Q(2,3),Q(8,9)]:
            endpoint = raw(current,current*current)
            assert endpoint <= 1 and (endpoint < 1) == (len(grouped)>1)
            endpoint_controls += 1
            for multiplier in [Q(1,10000),Q(1,100),Q(1,3),Q(1),Q(3)]:
                previous = current*current*multiplier
                nxt = raw(current,previous)
                assert raw(1/current,1/previous) == 1/nxt
                reciprocal_controls += 1
                if nxt>1:
                    assert previous < current*current
                    assert previous*nxt < current*current
                    up += 1
                    assert (1/previous)*(1/nxt) > (1/current)**2
                    down += 1
    assert up > 0 and down == up
    # Root one and balanced rows alone do NOT provide the symmetry hypothesis.
    ratios,masses = [Q(1,2),Q(100)],[Q(297),Q(101)]
    def nonsymmetric(current,previous):
        terms = [mass*(1+pole*previous)/(1+pole*current)**2
                 for pole,mass in zip(ratios,masses)]
        return sum(terms)/sum(pole*term for pole,term in zip(ratios,terms))
    assert nonsymmetric(Q(1),Q(1)) == 1
    assert nonsymmetric(Q(1,2),Q(1,4)) > 1
    root = Path(__file__).resolve().parents[3]
    manifest_path = root/'results/2xn/reciprocal_symmetric_no_six/SOURCE_MANIFEST.json'
    manifest_raw = manifest_path.read_bytes()
    manifest = json.loads(manifest_raw)
    for path,h in manifest['files'].items():
        assert hashlib.sha256((root/path).read_bytes()).hexdigest() == h
    result = dict(status='PASS independent reciprocal-symmetric no-six controls',
        started_utc=start,stopped_utc=datetime.now(timezone.utc).isoformat(),
        arithmetic='Exact symbolic rational identities plus independent raw Fraction sums',
        symbolic_identities=5,physical_fixtures=len(fixtures),
        endpoint_controls=endpoint_controls,reciprocal_controls=reciprocal_controls,
        upcrossing_controls=up,downcrossing_controls=down,
        nonsymmetric_balanced_root_one_negative_control=True,
        negative_control_F_at_half_and_quarter=str(nonsymmetric(Q(1,2),Q(1,4))),
        source_manifest_sha256=hashlib.sha256(manifest_raw).hexdigest(),
        source_hashes=manifest['files'],
        auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        solver_checks=0,worker_launches=0,
        scope='Supports the analytic reciprocal-symmetric rho1 period-six exclusion only. No solver UNSAT, arbitrary balanced-row claim or global two-row convergence.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:v for k,v in result.items() if k!='source_hashes'}))


if __name__ == '__main__':
    main()
