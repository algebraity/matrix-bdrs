"""Independent universal identities for the proposed weighted no-six separator.

No samples, solving, physical trajectory, search or floating arithmetic.
Positivity is proved separately from the displayed decompositions.
"""
import json
import hashlib
from pathlib import Path
from datetime import datetime, timezone
import sympy as s

start = datetime.now(timezone.utc).isoformat()
a,b,c,d,e,f,rho,k = s.symbols('a b c d e f rho k')
P = b*d*(1+a*k)*(c*k-rho)*(1+e*k)**2-c*e*(1+d*k)*(f*k-rho)*(1+b*k)**2
coeff = [s.expand(P).coeff(k,i) for i in range(5)]
identities = []

def check(name, left, right):
    assert s.cancel(left-right) == 0, name
    identities.append(name)

C = [s.expand(v).subs(rho,0) for v in coeff]
R = [s.expand(v).coeff(rho,1) for v in coeff]
expected_C = [0,c*(b*d-e*f),c*(d*(a*b+2*b*e-e*f)-2*b*e*f),
              b*c*e*(d*(e+2*a-2*f)-b*f),b*c*d*e*(a*e-b*f)]
expected_R = [c*e-b*d,c*e*(d+2*b)-b*d*(a+2*e),
              b*e*(c*b+d*(2*c-e-2*a)),b*d*e*(b*c-a*e),0]
for i in range(5):
    check(f'raw coefficient{i}',coeff[i],expected_C[i]+rho*expected_R[i])
    assert s.degree(coeff[i],rho) <= 1

Delta = a*e-b*f
S = a*b+2*b*e-e*f
T = e+2*a-2*f
check('C2 positive decomposition',C[2]/c,
      (d-e)*S+b*Delta+b*(e-b)**2+(b-f)*(e**2+2*b*e-b**2))
check('C3 positive decomposition',C[3]/(b*c*e),
      (d-e)*T+2*Delta+(e-b)**2+(b-f)*(2*e-b))
check('T positive certificate',e*T-b*f,
      2*Delta+(e-b)**2+(b-f)*(2*e-b))
check('R1 lower endpoint',R[1].subs(d,c),c*(c*e-a*b))
check('R1 upper endpoint',R[1].subs(d,c*e/b),
      c*e*((e-b)**2/b+e*(c-e)/b+b-a))
check('R2 lower endpoint',R[2].subs(d,c),
      b*c*e*((b-a)+(c-a)+(c-e)))
check('R2 upper endpoint',R[2].subs(d,c*e/b),
      c*e*((b-a)*(b+a)+(e-a)**2+2*e*(c-e)))
theta = (d-c)/(c*e/b-c)
for i in [1,2]:
    check(f'affine endpoint interpolation R{i}',R[i],
          (1-theta)*R[i].subs(d,c)+theta*R[i].subs(d,c*e/b))
E1 = (1+a*k)*(c*k-rho)/(1+b*k)**2
E4 = (1+d*k)*(f*k-rho)/(1+e*k)**2
check('physical phase common denominator',P,
      b*d*(1+b*k)**2*(1+e*k)**2*(E1-c*e/(b*d)*E4))
import argparse
ap = argparse.ArgumentParser(description=__doc__)
ap.add_argument('--output', type=Path, required=True)
args = ap.parse_args()
out = args.output
assert not out.exists()
out.parent.mkdir(parents=True, exist_ok=True)
record = {'status':'PASS universal polynomial identities','author':'agent4',
    'started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
    'identities':identities,'count':len(identities),
    'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    'arithmetic':'Exact symbolic expansion and rational-function cancellation; no assumptions/sampling/solver',
    'scope':'Identities only. Analytic positivity uses 0<a<=f<b<e<c<=d, ae>bf, ce>bd and rho>0. No global convergence or solver UNSAT is asserted.'}
out.write_text(json.dumps(record,indent=2)+'\n')
print(json.dumps(record))
