#!/usr/bin/env python3
"""Independent exact identities/corner arithmetic; no physical search.

All inequality hypotheses are reviewed in the full analytic proof.
This calibrates universal identities and finite rational LMI data only.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,json
from pathlib import Path
import sympy as s


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--output',type=Path,required=True)
    args=ap.parse_args();assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    ids=[]
    def check(name,left,right):
        assert s.cancel(left-right)==0,name
        ids.append(name)
    g,m,R,z,alpha,beta,t,u=s.symbols('g m R z alpha beta t u')
    chi=(g-1)/(g+1)
    bound=(g*g-m)*(m-1)/((g*g-1)*m)
    check('positive-part chord high branch',
          (g*g-m)*(R-1)/(g*g-1)-(R-m),
          (m-1)*(g*g-R)/(g*g-1))
    check('tilt TV exact square gap',chi-bound,(m-g)**2/((g*g-1)*m))
    check('logistic span exact square gap',
          chi-(g*g-1)*z/((1+z)*(1+g*g*z)),
          chi*(1-g*z)**2/((1+z)*(1+g*g*z)))
    check('Q lower coercivity',5*t*t-2*t*u+2*u*u-(t*t+u*u),(u-t)**2+3*t*t)
    check('Q upper norm bound',6*(t*t+u*u)-(5*t*t-2*t*u+2*u*u),(t+u)**2+3*u*u)
    assert s.cancel(chi.subs(g,s.Rational(26,5)))==s.Rational(21,31)
    assert F(23,50)-F(441,961)==F(53,48050)>0
    Q=s.Matrix([[5,-1],[-1,2]])
    theta=s.Rational(99,100)
    A=lambda a,b:s.Matrix([[a,-b],[1,0]])
    B=theta*Q-A(alpha,beta).T*Q*A(alpha,beta)
    expected=s.Matrix([[s.Rational(59,20)+2*alpha-5*alpha**2,
                        -s.Rational(99,100)-beta+5*alpha*beta],
                       [-s.Rational(99,100)-beta+5*alpha*beta,
                        s.Rational(99,50)-5*beta**2]])
    for i in range(2):
        for j in range(2):
            check(f'raw matrix entry{i}{j}',B[i,j],expected[i,j])
    U,V=s.Rational(23,25),s.Rational(23,50)
    p,q=alpha/U,beta/V
    weights=[(1-p)*(1-q),p*(1-q),(1-p)*q,p*q]
    corners=[(0,0),(U,0),(0,V),(U,V)]
    table=[(F(59,20),F(48609,10000)),(F(279,500),F(6237,50000)),
           (F(59,20),F(3087,5000)),(F(279,500),F(1773,25000))]
    total=s.zeros(2)
    records=[]
    for w,(a,b),(lead,det) in zip(weights,corners,table):
        C=theta*Q-A(a,b).T*Q*A(a,b)
        assert C[0,0]==s.Rational(lead.numerator,lead.denominator)
        assert C.det()==s.Rational(det.numerator,det.denominator)
        assert lead>0 and det>0
        total+=w*C
        records.append({'alpha':str(a),'beta':str(b),'leading':str(lead),'determinant':str(det)})
    diag=s.diag(5*alpha*(U-alpha),5*beta*(V-beta))
    for i in range(2):
        for j in range(2):
            check(f'product-corner interpolation{i}{j}',B[i,j],total[i,j]+diag[i,j])
    check('weights sum',sum(weights),1)
    root=Path(__file__).resolve().parents[3]
    proof=root/'proofs/2xn/quadratic_crossratio_convergence/PROOF.md'
    expected_hash='d23dcb2d47c03902b9c27487222ba844e1830ce5526ce1a8c1f177729056525e'
    assert hashlib.sha256(proof.read_bytes()).hexdigest()==expected_hash
    out={'status':'PASS independent exact identities and four rational corners',
         'author':'agent4','started_utc':start,'finished_utc':datetime.now(timezone.utc).isoformat(),
         'universal_identity_count':len(ids),'universal_identities':ids,
         'rational_corners':records,'proof_sha256':expected_hash,
         'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'sampled_physical_models':0,'solver_checks':0,'compiler_calls':0,'worker_launches':0,
         'scope':'Exact algebra calibration after complete analytic review; no specialized Lean or solver/global-beyond-contrast claim.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':main()
