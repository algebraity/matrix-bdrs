"""Exact algebra and original-update controls for balanced two-row convergence.

The preceding complete analytic proof supplies the global minimization,
energy and compactness arguments. This checker has no solver, numerical
logarithm/integral/root, orbit search or universal finite-sample inference.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path

import sympy as S


def symbolic():
    R, c, x = S.symbols('R c x', positive=True)
    pR, px = R/(1+R), x/(1+x)
    py = S.cancel((pR-c*px)/(1-c))
    y = S.cancel(py/(1-py))
    yp = S.cancel(y/(1+y)**2)
    xp = x/(1+x)**2
    k = S.cancel(c*xp/((1-c)*yp))
    x0 = 1-c+c*R
    y0 = R+c*(R**2-1)/2
    z = S.cancel(y0/x0)
    zmin = S.cancel(1+(R-1/R)/2)
    A = c*(R+1)**2/(4*(1-c))
    tau = (R-1)/(R+1)
    q, pp = S.symbols('q pp', real=True)
    mean = c*pp+(1-c)*q
    rr, tt = S.symbols('rr tt', positive=True)
    H, U, V, prob = S.symbols('H U V prob', real=True)
    massvar = prob*(1-prob)
    N = -(H-2*U)*massvar+H**2*(1-2*prob)
    ids = {
        'exact ordinary mean inversion': c*px+(1-c)*y/(1+y)-pR,
        'actual inverse derivative in G': x*S.diff(y,x)/y+k,
        'actual inverse derivative in H': R*S.diff(y,R)/y-(R/(1+R)**2)/((1-c)*yp),
        'strict convexity derivative of k': x*S.diff(k,x)-k*((1-2*px)+k*(1-2*py)),
        'explicit comparison mean Y0': y.subs(x,x0)-y0,
        'comparison denominator identity': 1+y0-(1+R)*(1+x0)/2,
        'comparison k=A/z': k.subs(x,x0)-A/z,
        'strict z below R': R-z-c*(R-1)**2/(2*(1+c*(R-1))),
        'strict z above zmin': z-zmin-(1-c)*(R-1)**2/(2*R*(1+c*(R-1))),
        'exact A over reflection gap': A/(R-z)-(R+1)**2/(4*R*(z-zmin)),
        'positive excess in A lower bound': A/(R-z)-1/(2*tau**2)-c*R/(2*(1-c)*tau**2),
        'zmin in tau coordinates': zmin.subs(R,(1+tt)/(1-tt))-(1+2*tt-tt**2)/(1-tt**2),
        'logarithm lower-bound derivative': S.diff(S.log(rr)-2*(rr-1)/(rr+1),rr)-(rr-1)**2/(rr*(rr+1)**2),
        'tau lower-bound factorization': 1-tt-tt**2+tt**3-(1-tt)**2*(1+tt),
        'strict variance in the envelope derivative': mean*(1-mean)-c*pp*(1-pp)-(1-c)*q*(1-q)-c*(1-c)*(pp-q)**2,
        'physical curvature first Cauchy gap': N+(massvar-H)*H-2*prob*((1-prob)*U-H**2),
        'physical curvature second Cauchy gap': ((massvar-H)*H-N-2*(1-prob)*(prob*V-H**2)).subs(V,H-U),
    }
    for name, expr in ids.items():
        assert S.cancel(expr) == 0, name
    return list(ids)


def fixtures():
    return [
        ([F(3)], [F(1)], F(1), 3),
        ([F(1,128),F(256)], [F(7,13),F(6,13)], F(1), 3),
        ([F(1,16),F(1),F(1024)], [F(1,22),F(8,22),F(13,22)], F(1), 3),
        ([F(2)**n for n in [27,22,18,53,-2]],
         [F(n,68736352257) for n in [1,2**16,2**36,2**24,2**15]], F(1), 2),
        ([F(1,2),F(1,2),F(7),F(7)],
         [F(1,10),F(2,10),F(3,10),F(4,10)], F(7,3), 3),
        ([F(1,2**80),F(1),F(2)**80],
         [F(1,7),F(3,7),F(3,7)], F(7,3), 2),
    ]


def scalar(k,c,x,y):
    weights=[a*(1+b*y)/(1+b*x)**2 for b,a in zip(k,c)]
    return sum(weights)/sum(b*w for b,w in zip(k,weights))


def audit(k, c, total, steps, counts):
    n=len(k)
    assert sum(c)==1 and min(k+c+[total])>0
    nonconstant=len(set(k))>1
    for x,y in [(F(1,8),F(1)),(F(1),F(16)),(F(8),F(3,4))]:
        P=[b*x/(1+b*x) for b in k]
        p=sum(a*b for a,b in zip(c,P))
        deriv=sum(a*b*(1-b) for a,b in zip(c,P))
        alpha=deriv/(p*(1-p))
        assert 0<alpha<=1 and (alpha<1)==nonconstant
        prevprob=p*y/((1-p)*x+p*y)
        mixed=alpha*p+(1-alpha)*prevprob
        assert scalar(k,c,x,y)/x == (1-mixed)/mixed
        U=sum(a*b*b*(1-b) for a,b in zip(c,P))
        V=sum(a*b*(1-b)**2 for a,b in zip(c,P))
        assert deriv==U+V
        g1=(1-p)*U-deriv*deriv
        g2=p*V-deriv*deriv
        assert min(g1,g2)>=0
        if nonconstant:
            assert min(g1,g2)>0
        counts['physical_moment_and_force_controls']+=1

    d=[F(2*j+1,j+2) for j in range(n)]
    K=[[b*g for b,g in zip(k,d)],d[:]]
    col=[total*a for a in c]; row=[total/2,total/2]
    matrix=[line[:] for line in K]
    aux=[F(j+3,3*j+1) for j in range(n)]
    older=[1/a for a in aux]; current=[F(1)]*n
    prow=[F(1),F(1)]; qcol=[F(1)]*n
    params=[]
    for _ in range(steps):
        u=[row[i]/sum(matrix[i][j]*aux[j] for j in range(n)) for i in range(2)]
        v=[col[j]/sum(matrix[i][j]*u[i] for i in range(2)) for j in range(n)]
        matrix=[[u[i]*matrix[i][j]*v[j] for j in range(n)] for i in range(2)]
        aux=v
        prow=[a*b for a,b in zip(prow,u)]
        qcol=[a*b for a,b in zip(qcol,v)]
        Z=[a*a/b for a,b in zip(current,older)]
        Praw=[row[i]/sum(K[i][j]*Z[j] for j in range(n)) for i in range(2)]
        nextQ=[col[j]/sum(K[i][j]*Praw[i] for i in range(2)) for j in range(n)]
        assert prow==Praw and qcol==nextQ
        assert matrix==[[Praw[i]*K[i][j]*nextQ[j] for j in range(n)] for i in range(2)]
        assert [sum(matrix[i][j] for i in range(2)) for j in range(n)]==col
        param=Praw[0]/Praw[1]
        gauges=[q*g*(1+b*param)/a for q,g,b,a in zip(nextQ,d,k,col)]
        assert all(g==gauges[0]>0 for g in gauges)
        params.append(param)
        if len(params)>=3:
            assert params[-1]==scalar(k,col,params[-2],params[-3])
            counts['actual_scalar_prefix_identities']+=1
        if not nonconstant:
            assert param==1/k[0]
            assert [sum(line) for line in matrix]==row
        older,current=current,nextQ
        counts['literal_original_and_cumulative_updates']+=1
    counts['models']+=1


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output',type=Path,required=True)
    args=parser.parse_args(); assert not args.output.exists()
    start=datetime.now(timezone.utc).isoformat()
    identities=symbolic()
    print(json.dumps({'exact_universal_identities_passed':len(identities)}),flush=True)
    counts={k:0 for k in ['models','physical_moment_and_force_controls',
        'literal_original_and_cumulative_updates','actual_scalar_prefix_identities']}
    for f in fixtures():
        audit(*f,counts)
        print(json.dumps({'exact_original_models_completed':counts['models']}),flush=True)
    root=Path(__file__).resolve().parents[3]
    paths=['code/2xn/balanced_logit_force_energy/check.py',
        'proofs/2xn/balanced_logit_force_energy/GLOBAL_CONVERGENCE.md',
        'proofs/2xn/balanced_logit_energy/PROOF.md',
        'proofs/2xn/balanced_logit_force_energy/CALCULUS_REDUCTION.md',
        'proofs/2xn/balanced_logit_force_energy/SMALL_DISPLACEMENT.md']
    out={'status':'PASS exact balanced-global algebra and SAME-original controls',
        'started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),
        'arithmetic':'Exact SymPy rational identities and unbounded Fraction; no approximate log, square root, integral, fixed point or solver',
        'sympy_version':S.__version__,'universal_identities':identities,'counts':counts,
        'source_hashes':{p:sha256((root/p).read_bytes()).hexdigest() for p in paths},
        'solver_calls':0,'numerical_root_solves':0,'quadrature_calls':0,
        'scope':'Supports the preceding complete analytic all-positive-matrix/start theorem with balanced row targets, arbitrary positive column targets and all contrasts. No finite-sample convergence inference, unequal-row theorem or specialized Lean promotion.'}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))


if __name__=='__main__':
    main()

