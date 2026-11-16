"""Exact physical/emitter controls for the sufficient symmetric eight-word.

No nonlinear solver, periodic root search or floating-point arithmetic.
"""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
import hashlib,importlib.util,json
from pathlib import Path


def now():return datetime.now(timezone.utc).isoformat()


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--output',type=Path,required=True);args=ap.parse_args();assert not args.output.exists();start=now()
    source=Path(__file__).with_name('polynomials.py');assert hashlib.sha256(source.read_bytes()).hexdigest()=='a8b4199be98734001b7cf84c1250215817e037b869e6800a02ec9ac34e006111'
    spec=importlib.util.spec_from_file_location('frozen_symmetric_eight_calibration',source);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
    phase_controls=elimination_controls=reciprocal_controls=endpoint_controls=original_updates=least_period_controls=0
    for M in [F(4),F(16),F(64)]:
        T=M+1/M;k=[1/M,F(1),M]
        d=(M+1)/2
        fixtures=[(F(1)/d,F(1),d),(F(1,2),F(1)/d,F(1)/d),(F(3,4),d,F(1)),(F(2)/d,F(1),F(2))]
        for a,q,p in fixtures:
            if not (1/d<=a<1 and 1/d<=q<=d and 1/d<=p<=d):continue
            assert d>1 and T>2 and T*d>d*d+1
            word=[1/d,a,q,p,d,1/a,1/q,1/p]
            assert max(word)==d and min(word)==1/d
            assert all(word[(i+4)%8]==1/word[i] for i in range(8))
            assert all(not all(word[(i+h)%8]==word[i] for i in range(8)) for h in range(1,8))
            least_period_controls+=1
            if a==1/d or q in [1/d,d] or p in [1/d,d]:endpoint_controls+=1
            pairs=module.compressed_polynomials(T,d,a,q,p)
            homogeneous=[(F(1),d,F(1),p,a,F(1)),(a,F(1),F(1),d,q,F(1)),(q,F(1),a,F(1),p,F(1)),(p,F(1),q,F(1),d,F(1))]
            def E(y,x,z,kk):return (1+kk*y)*(kk*z-1)/(1+kk*x)**2
            for (g,pp),(U,V,Y,R,Z,S) in zip(pairs,homogeneous):
                x,y,z=U/V,Y/R,Z/S;P=V*V+T*U*V+U*U;factor=V*V/(R*S*(U+V)**2*P**2)
                mid=E(y,x,z,F(1));outer=E(y,x,z,1/M)+E(y,x,z,M)
                assert factor>0 and mid==factor*g and outer==factor*pp
                for eta in [F(1,16),F(1),F(16)]:
                    assert mid+eta*outer==factor*(g+eta*pp)
                    phase_controls+=1
                for kk in k:
                    assert E(1/y,1/x,1/z,1/kk)==-x*x/(y*z)*E(y,x,z,kk)
                    reciprocal_controls+=1
            g0,p0=pairs[0];assert g0<0
            guard,*ee=module.eliminate_eta(pairs);assert guard==p0
            if p0>0:
                eta=-g0/p0;assert eta>0 and g0+eta*p0==0
                for (g,pp),equation in zip(pairs[1:],ee):assert g+eta*pp==equation/p0
                elimination_controls+=1
        for eta in [F(1,16),F(1),F(16)]:
            masses=[eta/(1+2*eta),1/(1+2*eta),eta/(1+2*eta)];r=[F(1,2)]*2;assert sum(masses)==sum(r)==1
            def Fstep(x,y):
                wt=[cc*(1+kk*y)/(1+kk*x)**2 for cc,kk in zip(masses,k)];return sum(wt)/sum(kk*w for kk,w in zip(k,wt))
            assert Fstep(F(1),F(1))==1
            previous,current=1/d,F(3,4)
            phi=lambda x:[cc/(1+kk*x) for cc,kk in zip(masses,k)]
            old,cur=phi(previous),phi(current);K=[k,[F(1)]*3];matrix=[[kk*qq for kk,qq in zip(row,cur)] for row in K];aux=[aa/bb for aa,bb in zip(cur,old)]
            for _ in range(2):
                z=Fstep(current,previous);assert 1/M<z<M
                ru=[rr/sum(mm*vv for mm,vv in zip(row,aux)) for rr,row in zip(r,matrix)]
                vn=[masses[j]/sum(matrix[i][j]*ru[i] for i in range(2)) for j in range(3)]
                matrix=[[ru[i]*matrix[i][j]*vn[j] for j in range(3)] for i in range(2)]
                assert matrix==[[masses[j]*k[j]*z/(1+k[j]*z) for j in range(3)],[masses[j]/(1+k[j]*z) for j in range(3)]]
                assert all(v>0 for row in matrix for v in row) and min(ru+vn)>0
                aux=vn;previous,current=current,z;original_updates+=1
    assert elimination_controls>0 and endpoint_controls>0
    root=Path(__file__).resolve().parents[3];files=['proofs/2x3/symmetric_antiperiodic_eight/PROOF.md','proofs/2x3/symmetric_antiperiodic_eight/EMITTER_SPEC.md','code/2x3/symmetric_antiperiodic_eight/polynomials.py','code/2x3/symmetric_antiperiodic_eight/check.py']
    out=dict(status='PASS exact physical symmetric anti-eight calibration',started_utc=start,stopped_utc=now(),arithmetic='Unbounded Fraction physical response and original-update algebra',cleared_phase_controls=phase_controls,positive_eta_elimination_controls=elimination_controls,reciprocal_response_controls=reciprocal_controls,weak_endpoint_fixtures=endpoint_controls,least_period_eight_word_controls=least_period_controls,literal_original_updates=original_updates,solver_checks=0,source_hashes={n:hashlib.sha256((root/n).read_bytes()).hexdigest() for n in files},scope='Finite calibration of sufficient physical family only. No cyclic feasible tuple, counterexample, global convergence, rational-density claim or solver verdict.')
    args.output.parent.mkdir(parents=True,exist_ok=True);args.output.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items() if k!='source_hashes'}))


if __name__=='__main__':main()
