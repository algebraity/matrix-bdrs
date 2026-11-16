#!/usr/bin/env python3
"""Exact shooting-source calibration and compressed uniform-row counts.

No production model, numerical root checker, Lean generator or other project
code is imported. Universal perturbation/rounding statements use PROOF.md.
No large expanded matrix is allocated and no new numerical orbit is assumed.
"""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
from itertools import combinations
import argparse, hashlib, json, sys
sys.set_int_max_str_digits(0)
SOURCES = [('11x5', 'f2dc87fe7c68e67464389e2d5c0cc44f6fd4258836c3dc6d7035dd96520dcf57', '365554b9ddfe991715feb9f46b7b98198f3ec73010abd622f4a3cf33f1d353fe', 64), ('12x5', '00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e', 'd0a30016b257e6b33629774afbe95e4a8bf16dde804364d13ed85f15e5b33ed6', 128), ('10x5', '88388fe9f81c0eb2400c7cb5d7cab0be7926c258266cf0dce5ebece3adb0893f', '9b2c97f5d9f060777f76cfe326f7d0e0d41384692fea604b83921b3c9b51ef1e', 256), ('8x6', 'a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9', '8b658afee7dd36fe4749a1819cf427c0c3d0a0e89798a770bdfb46d4c41d6e40', 256), ('9x5', 'db5a67ec6d2b0652eeed3d8803ec28677592170bb1de4015ce9e7ed036c30862', '45fce2921598ec143265831856cf75931faebbe62306c81f90b5951c3f758bf4', 512), ('10x6', '52ee0e8531031ef93a2884839d29973bc8d0351517b44e26747be7138f099b2c', 'bcf3f75c80d84e9b286c0a21ae242d991ab8904710652c43c9da8c24a3854f09', 128), ('9x6', '9d9561b216af1b1f9e9e202d0d339760d7847778a7f6093540f1a72d7d94fbba', '13a56d8d52b8f7534545cccc28b1ce4b2ac825be3e600fce5f386d09a8cf0ab5', 256), ('7x6', '9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8', '39971ae5d710b63168b2df013ae88119f4d73953435041b7c3dad78679d7435f', 1024), ('8x5', '53d703a6b3a8e48bf61beabe30a863cb31e4968b739df6a5327e796a8dad7b69', '8da85ff0af225ce09d0b896b1e8c95b71f943a782e5d0026d63bd4485357f043', 4096)]

def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

def ceilq(x):
    return (x.numerator+x.denominator-1)//x.denominator

def contrast(K):
    best=F(1);where=None
    for i,k in combinations(range(len(K)),2):
        for j,h in combinations(range(len(K[0])),2):
            v=K[i][j]*K[k][h]/(K[i][h]*K[k][j])
            for q,indices in [(v,[i,k,j,h]),(1/v,[i,k,h,j])]:
                if q>best:best,where=q,indices
    exponent=0
    while F(2)**exponent<=best:exponent+=1
    return best,where,exponent

def source_case(spec):
    shape,digest,manifest_digest,cap=spec
    folder=Path('results')/shape/'compact_state_six_cycle'
    path=folder/'shooting_packet.json';manifest=folder/'LEAN_SOURCE_MANIFEST.json'
    assert sha(path)==digest and sha(manifest)==manifest_digest
    frozen=json.loads(manifest.read_text())
    for name,h in frozen['files'].items():assert sha(name)==h,name
    d=json.loads(path.read_text());m,n=d['shape'];p=d['period'];width=n-1;dim=p*width
    assert shape==f'{m}x{n}' and p==6 and d['unknowns']==dim
    K=[list(map(F,row)) for row in d['kernel']]
    r=list(map(F,d['row_marginals']));c=list(map(F,d['column_marginals']))
    s=[list(map(F,row)) for row in d['phase_centers']]
    assert all(len(row)==n and min(row)>0 for row in K)
    assert len(r)==m and min(r)>0 and sum(r)==1 and c==[F(1,n)]*n
    assert len(s)==p and all(len(row)==n and min(row)>0 and row[-1]==1 for row in s)
    R=F(d['normalized_shooting_radius']);assert R==F(1,10**20)
    assert ((1+R)/(1-R))**3<2
    P=[];W=[];A=[]
    for t in range(p):
        z=[s[t][j]**2/s[(t-1)%p][j] for j in range(n)]
        den=[sum(K[i][j]*z[j] for j in range(n)) for i in range(m)]
        prob=[[K[i][j]*z[j]/den[i] for j in range(n)] for i in range(m)]
        H=[sum(r[i]*prob[i][j] for i in range(m)) for j in range(n)]
        post=[[r[i]*prob[i][j]/H[j] for j in range(n)] for i in range(m)]
        out=[(c[j]/c[-1])*H[-1]*z[j]/(H[j]*z[-1]*s[(t+1)%p][j]) for j in range(width)]
        assert all(min(row)>0 and sum(row)==1 for row in prob)
        assert all(sum(post[i][j] for i in range(m))==1 for j in range(n))
        assert prob==[list(map(F,row)) for row in d['row_posteriors'][t]]
        assert post==[list(map(F,row)) for row in d['column_posteriors'][t]]
        assert out==list(map(F,d['one_step_center_ratios'][t]))
        P.append(prob);W.append(post);A.append(out)
    assert min(x for row in A for x in row)>0 and max(x for row in A for x in row)<=2
    delta=max(abs(x-1) for row in A for x in row);assert delta<=F(1,10**38)
    L=int(d['dyadic_scale']);assert L==2**64
    pi=[[[int(x) for x in row] for row in time] for time in d['dyadic_row_posterior_numerators']]
    wi=[[[int(x) for x in row] for row in time] for time in d['dyadic_column_posterior_numerators']]
    ci=[[int(x) for x in row] for row in d['dyadic_inverse_numerators']]
    eps=F(1,2**48)
    for t in range(p):
        for i in range(m):
            for j in range(n):
                assert 0<=pi[t][i][j]<=L and 0<=wi[t][i][j]<=L
                assert abs(F(pi[t][i][j],L)-P[t][i][j])<=eps
                assert abs(F(wi[t][i][j],L)-W[t][i][j])<=eps
    J=[[0]*dim for _ in range(dim)]
    for t in range(p):
        for j in range(width):
            o=t*width+j
            for h in range(width):
                b=sum((wi[t][i][j]-wi[t][i][-1])*pi[t][i][h] for i in range(m))
                J[o][t*width+h]+=2*b
                J[o][((t-1)%p)*width+h]-=b
            J[o][((t+1)%p)*width+j]-=L**2
    assert len(ci)==dim and all(len(row)==dim for row in ci)
    emax=max(sum(abs((L**3 if o==h else 0)-sum(ci[o][j]*J[j][h] for j in range(dim)))
                 for h in range(dim)) for o in range(dim))
    assert 10**6*emax<=L**3
    M=F(max(sum(abs(x) for x in row) for row in ci),L);assert 1<=M<=cap
    entry=4*delta+2*m*(2+2*n)*eps;assert entry<F(1,10**10)
    kappa=F(1,10**6)+M*dim*(F(1,10**10)+8000*R);assert kappa<=F(1,4)
    eta=M*delta;assert eta<=R/16
    gaps=[]
    for a,b in combinations(range(p),2):
        alo,ahi=s[a][0]*(1-R),s[a][0]*(1+R)
        blo,bhi=s[b][0]*(1-R),s[b][0]*(1+R)
        assert ahi<blo or bhi<alo
        gaps.append([a,b])
    rmin=min(r);epsilon=R/(256*M);N0=ceilq(1/(epsilon*rmin))
    assert epsilon<=F(1,2) and 256*M/(R*rmin)<=N0
    gamma,attainer,expbound=contrast(K)
    result=dict(shape=shape,source_rows=m,columns=n,period=p,controls=dim,
        shooting_sha256=digest,manifest_sha256=manifest_digest,published_cap=cap,
        C_norm=str(M),source_minimum_row_mass=str(rmin),minimum_mass_row=r.index(rmin),
        radius=str(R),source_center_displacement_upper=str(eta),
        source_induced_contraction_upper=str(kappa),center_entry_error_upper=str(entry),
        dyadic_defect_upper=str(F(emax,L**3)),calibration_entries=2*p*m*n+p*width,
        whole_cube_phase_pairs=len(gaps),relative_mass_tolerance=str(epsilon),
        effective_threshold=str(N0),threshold_digits=len(str(N0)),threshold_mod6=N0%6,
        published_cap_threshold=str(ceilq(F(256*cap)/(R*rmin))),
        exact_source_crossratio=str(gamma),crossratio_attainer=attainer,
        strict_crossratio_power2_upper=expbound)
    return result,dict(K=K,r=r,c=c,s=s,P=P,W=W,A=A,R=R,M=M,kappa=kappa,eta=eta,N0=N0,epsilon=epsilon)

def count_cases(source,raw):
    K,r,c,s,P,W,A=(raw[k] for k in ('K','r','c','s','P','W','A'))
    R,M,N0=raw['R'],raw['M'],raw['N0'];m,n=len(r),len(c);p=len(s);width=n-1
    cases=[]
    for N in (N0,N0+1,N0+2,N0+37):
        floor=[(N*x).numerator//(N*x).denominator for x in r]
        remainder=N-sum(floor);assert 0<=remainder<m
        counts=[x+int(i<remainder) for i,x in enumerate(floor)]
        assert sum(counts)==N and min(counts)>=1
        rp=[F(k,N) for k in counts]
        assert sum(rp)==1 and min(rp)>0
        error=max(abs(rp[i]/r[i]-1) for i in range(m));assert error<=raw['epsilon']
        assert all(abs(rp[i]-r[i])<=F(1,N) for i in range(m))
        value=jac=F(0)
        for t in range(p):
            z=[s[t][j]**2/s[(t-1)%p][j] for j in range(n)]
            H=[sum(r[i]*P[t][i][j] for i in range(m)) for j in range(n)]
            Hp=[sum(rp[i]*P[t][i][j] for i in range(m)) for j in range(n)]
            Wp=[[rp[i]*P[t][i][j]/Hp[j] for j in range(n)] for i in range(m)]
            Ap=[(c[j]/c[-1])*Hp[-1]*z[j]/(Hp[j]*z[-1]*s[(t+1)%p][j]) for j in range(width)]
            for j in range(width):
                value=max(value,abs(Ap[j]-A[t][j]))
                total=F(0)
                for h in range(width):
                    old=sum((W[t][i][j]-W[t][i][-1])*P[t][i][h] for i in range(m))
                    new=sum((Wp[i][j]-Wp[i][-1])*P[t][i][h] for i in range(m))
                    total+=3*abs(Ap[j]*new-A[t][j]*old)
                jac=max(jac,total)
        assert value<=16*error and jac<=640*error
        eta_new=raw['eta']+16*M*error;kappa_new=raw['kappa']+640*M*error
        assert eta_new<=R/8 and kappa_new<=F(11,40)
        assert eta_new+kappa_new*R<R and eta_new/(1-kappa_new)<=5*R/29
        cases.append(dict(N=str(N),N_mod6=N%6,counts=list(map(str,counts)),
            total_count=str(sum(counts)),minimum_count=str(min(counts)),
            maximum_relative_row_error=str(error),
            actual_center_value_difference=str(value),actual_center_jacobian_difference=str(jac),
            center_displacement_upper=str(eta_new),induced_contraction_upper=str(kappa_new),
            new_root_displacement_upper=str(eta_new/(1-kappa_new)),
            scope='Compressed uniform-row parameters and theorem hypotheses only; unknown actual root/M/start not printed'))
    return cases

def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--out',required=True,type=Path)
    args=ap.parse_args();assert not args.out.exists()
    started=datetime.now(timezone.utc).isoformat();sources=[];raw={}
    for spec in SOURCES:
        result,data=source_case(spec);sources.append(result);raw[result['shape']]=data
    selected=[]
    for n in (5,6):
        best=min((s for s in sources if s['columns']==n),key=lambda s:int(s['effective_threshold']))
        selected.append(dict(columns=n,source_shape=best['shape'],threshold=best['effective_threshold'],
                             count_cases=count_cases(best,raw[best['shape']])))
    proof=Path('proofs/general/multiplicative_row_mass_perturbation/PROOF.md')
    result=dict(status='PASS',started_utc=started,stopped_utc=datetime.now(timezone.utc).isoformat(),
        checker_sha256=sha(Path(__file__)),proof_sha256=sha(proof),
        python_version=sys.version.split()[0],arithmetic='Exact unbounded integers and Fractions',
        sources_compared=len(sources),sources=sources,selected_width_applications=selected,
        solver=None,solver_variables=0,solver_assertions=0,
        scope='Complete finite source calibration, threshold comparison and sample compressed count identities. Universal mass/rounding/all-N existence uses the complete analytic proof; no unknown new root, huge matrix, numerical orbit or actual-input openness is asserted.')
    args.out.parent.mkdir(parents=True,exist_ok=True);args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(dict(status=result['status'],started_utc=started,stopped_utc=result['stopped_utc'],
        sources_compared=len(sources),selected=[dict(columns=s['columns'],source=s['source_shape'],threshold=s['threshold']) for s in selected],
        checker_sha256=result['checker_sha256']),indent=2))
if __name__=='__main__':main()
