#!/usr/bin/env python3
"""Exact valid-start calibration of the row/transposed-update distinction."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json

ROOT=Path(__file__).resolve().parents[3]


def main():
    start=datetime.now(timezone.utc).isoformat(timespec='microseconds')
    k=[[Q(1),Q(2),Q(4)],[Q(1),Q(1),Q(1)]]
    r,c=[Q(1,2)]*2,[Q(1,3)]*3
    a,b=[Q(1,2),Q(1)],[Q(3,2),Q(2)]
    tr=lambda v:[sum(k[i][j]*v[i] for i in range(2)) for j in range(3)]
    mv=lambda v:[sum(k[i][j]*v[j] for j in range(3)) for i in range(2)]
    u,v,w=tr(a),tr(b),tr([a[i]**2/b[i] for i in range(2)])
    gaps=[v[j]*w[j]-u[j]**2 for j in range(3)]
    assert all(gaps[j]==k[0][j]*k[1][j]*b[0]*b[1]*(a[0]/b[0]-a[1]/b[1])**2>0
               for j in range(3))
    h=[r[i]/den for i,den in enumerate(mv([c[j]*v[j]/u[j]**2 for j in range(3)]))]
    dual=[r[i]/den for i,den in enumerate(mv([c[j]/w[j] for j in range(3)]))]
    assert h==[Q(27,137),Q(54,133)] and dual==[Q(35,171),Q(35,83)]
    assert all(h[i]<dual[i] for i in range(2))
    assert h[0]/h[1]==Q(133,274) and dual[0]/dual[1]==Q(83,171)
    assert 133*171-83*274==1
    ca,cb=[c[j]/u[j] for j in range(3)],[c[j]/v[j] for j in range(3)]
    m=[[a[i]*k[i][j]*ca[j] for j in range(3)] for i in range(2)]
    aux=[ca[j]/cb[j] for j in range(3)]
    assert m==[[Q(1,9),Q(1,6),Q(2,9)],[Q(2,9),Q(1,6),Q(1,9)]]
    assert aux==[Q(7,3),Q(5,2),Q(8,3)]
    assert [sum(m[i][j] for i in range(2)) for j in range(3)]==c
    den=[sum(m[i][j]*aux[j] for j in range(3)) for i in range(2)]
    row=[r[i]/den[i] for i in range(2)]
    assert row==[Q(54,137),Q(54,133)]
    assert [a[i]*row[i] for i in range(2)]==h
    nxtaux=[c[j]/sum(m[i][j]*row[i] for i in range(2)) for j in range(3)]
    nxt=[[row[i]*m[i][j]*nxtaux[j] for j in range(3)] for i in range(2)]
    nh=tr(h)
    assert nxt==[[h[i]*k[i][j]*c[j]/nh[j] for j in range(3)] for i in range(2)]
    proof=ROOT/'proofs/2xn/transposition_comparison/PROOF.md'
    out=ROOT/'results/2xn/transposition_comparison/exact_check.json'
    record={'agent':'Agent2','started':start,'stopped':datetime.now(timezone.utc).isoformat(timespec='microseconds'),
            'status':'PASS exact rational algebra and one valid original update','shape':[2,3],
            'checker_sha256':sha256(Path(__file__).read_bytes()).hexdigest(),
            'proof_sha256':sha256(proof.read_bytes()).hexdigest(),'arithmetic':'Exact Fraction; no solver',
            'actual_row_direction':'133/274','transposed_inertial_direction':'83/171',
            'cross_difference':1,'cauchy_gaps':list(map(str,gaps)),
            'scope':'Distinguishes two recurrences only; no convergence or divergence assertion.'}
    out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record,indent=2),flush=True)


if __name__=='__main__':main()
