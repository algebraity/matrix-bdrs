#!/usr/bin/env python3
"""Independent exact matrix-products replay of the fixed2x3 comparison, no production imports."""
from fractions import Fraction as F
from pathlib import Path
from datetime import datetime,timezone
import hashlib,json

def main():
    start=datetime.now(timezone.utc).isoformat()
    K=((F(1),F(2),F(4)),(F(1),F(1),F(1)))
    r=(F(1,2),)*2;c=(F(1,3),)*3
    a=(F(1,2),F(1));b=(F(3,2),F(2))
    def C(u):return tuple(c[j]/sum(K[i][j]*u[i] for i in range(2)) for j in range(3))
    ca,cb=C(a),C(b)
    extrap=tuple(ca[j]*ca[j]/cb[j] for j in range(3))
    actual=tuple(r[i]/sum(K[i][j]*extrap[j] for j in range(3)) for i in range(2))
    rowextrap=tuple(a[i]*a[i]/b[i] for i in range(2))
    dualcol=C(rowextrap)
    dual=tuple(r[i]/sum(K[i][j]*dualcol[j] for j in range(3)) for i in range(2))
    assert actual==(F(27,137),F(54,133)) and dual==(F(35,171),F(35,83))
    assert all(actual[i]<dual[i] for i in range(2))
    assert actual[0]/actual[1]-dual[0]/dual[1]==F(1,274*171)
    # Direct original algorithm step; keep its auxiliary input separate.
    M=tuple(tuple(a[i]*K[i][j]*ca[j] for j in range(3)) for i in range(2))
    v=tuple(ca[j]/cb[j] for j in range(3))
    u=tuple(r[i]/sum(M[i][j]*v[j] for j in range(3)) for i in range(2))
    w=tuple(c[j]/sum(M[i][j]*u[i] for i in range(2)) for j in range(3))
    X=tuple(tuple(u[i]*M[i][j]*w[j] for j in range(3)) for i in range(2))
    assert all(X[0][j]*K[1][j]/(X[1][j]*K[0][j])==F(133,274) for j in range(3))
    assert all(F(1,4)<q<F(1) for q in (a[0]/a[1],b[0]/b[1]))
    gaps=[]
    for j in range(3):
        U=sum(K[i][j]*a[i] for i in range(2));V=sum(K[i][j]*b[i] for i in range(2));W=sum(K[i][j]*a[i]**2/b[i] for i in range(2))
        squared=K[0][j]*K[1][j]*b[0]*b[1]*(a[0]/b[0]-a[1]/b[1])**2
        assert V*W-U*U==squared>0;gaps.append(str(squared))
    proof=Path('proofs/2xn/transposition_comparison/PROOF.md')
    out=Path('results/2xn/transposition_comparison/AGENT3_REPLAY.json');assert not out.exists()
    rec={'status':'PASS','started_utc':start,'stopped_utc':datetime.now(timezone.utc).isoformat(),'arithmetic':'Independent exact Fraction matrix products and original first update','checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'proof_sha256':hashlib.sha256(proof.read_bytes()).hexdigest(),'actual_direction':'133/274','dual_direction':'83/171','direction_difference':'1/46854','cauchy_gaps':gaps,'solver':None,'scope':'Fixed positive valid-start comparison only; no convergence/divergence claim.'}
    out.write_text(json.dumps(rec,indent=2)+'\n');print(json.dumps(rec,indent=2))
if __name__=='__main__':main()
