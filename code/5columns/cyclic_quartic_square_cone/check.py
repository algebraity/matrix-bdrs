#!/usr/bin/env python3
"""Exact cyclic quartic weighted-square catalogue; no feasibility query.

The proof establishes positivity, while this checks all finite coefficients.
"""
import argparse
from datetime import datetime, timezone
from functools import reduce
import hashlib
import itertools
import json
from math import gcd
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / 'results/5columns/cyclic_quartic_square_cone'


def utc():
    return datetime.now(timezone.utc).isoformat()


def powers(n, degree):
    if n == 1:
        return [(degree,)]
    return [(h,) + p for h in range(degree+1) for p in powers(n-1,degree-h)]


def rotate(a, k=1):
    k %= 4
    return a[k:4] + a[:k] + a[4:]


def orbit(a):
    return sorted(set(rotate(a,k) for k in range(4)))


def add(p, q, scale=1):
    out = p.copy()
    for a,c in q.items():
        out[a] = out.get(a,0) + scale*c
        if not out[a]: del out[a]
    return out


def mul(p,q):
    out = {}
    for a,c in p.items():
        for b,d in q.items():
            e = tuple(x+y for x,y in zip(a,b))
            out[e] = out.get(e,0)+c*d
    return {a:c for a,c in out.items() if c}


def power(p,n):
    out = {(0,)*5:1}
    for _ in range(n): out = mul(out,p)
    return out


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--write',action='store_true')
    args = ap.parse_args()
    started = utc()
    monos = powers(5,4)
    reps = sorted({min(orbit(a)) for a in monos})
    assert len(monos)==70 and len(reps)==20
    basis = [{a:1 for a in orbit(rep)} for rep in reps]
    assert sorted(a for p in basis for a in p)==sorted(monos)
    def coordinates(p):
        assert all(p.get(a,0)==p.get(rotate(a),0) for a in monos)
        v = [p.get(a,0) for a in reps]
        rebuilt = {}
        for c,b in zip(v,basis): rebuilt=add(rebuilt,b,c)
        assert rebuilt==p
        return v
    primitives = {}
    raw = []
    for beta in powers(5,2):
        for i,j in itertools.combinations(range(5),2):
            p = {}
            for k in range(4):
                for a,b,c in [(i,i,1),(j,j,1),(i,j,-2)]:
                    e = list(beta);e[a]+=1;e[b]+=1
                    p=add(p,{rotate(tuple(e),k):c})
            assert p
            divisor = reduce(gcd,(abs(v) for v in p.values()))
            p = {a:c//divisor for a,c in p.items()}
            vec = tuple(coordinates(p))
            record={'beta':list(beta),'pair':[i,j],'positive_divisor':divisor}
            primitives.setdefault(vec,record)
            raw.append((vec,record))
    assert len(raw)==150 and len(primitives)==39
    squares=[{'basis_coefficients':list(v),'raw_representative':primitives[v]} for v in sorted(primitives)]
    central=(1,1,1,1,0)
    deficits=[]
    for rep in reps:
        if rep[4] or rep==central: continue
        p=add({a:1 for a in orbit(rep)},{central:1},-len(orbit(rep)))
        assert tuple(sum(a[h] for a in [rotate(rep,k) for k in range(4)]) for h in range(5))==(4,4,4,4,0)
        deficits.append({'orbit_representative':list(rep),'orbit_size':len(orbit(rep)),
                         'basis_coefficients':coordinates(p)})
    assert len(deficits)==9
    # Exact expansion of the four-number fourth-power SOS identity in the proof.
    x=[{tuple(int(h==j) for h in range(5)):1} for j in range(4)]
    u=add(x[0],x[2]);v=add(x[1],x[3]);S=add(u,v)
    lhs=add(power(S,4),mul(mul(x[0],x[1]),mul(x[2],x[3])),-256)
    rhs=mul(power(add(u,v,-1),2),add(power(S,2),mul(u,v),4))
    rhs=add(rhs,mul(power(v,2),power(add(x[0],x[2],-1),2)),16)
    rhs=add(rhs,mul(mul(x[0],x[2]),power(add(x[1],x[3],-1),2)),64)
    assert lhs==rhs
    data={'variables':['a0','a1','a2','a3','f'],'degree':4,
          'rotation':'cyclic first four variables; f fixed',
          'orbit_representatives':[list(a) for a in reps],
          'orbit_sizes':[len(orbit(a)) for a in reps],
          'monomial_basis_columns':'identity20; each column is a distinct monomial orbit sum',
          'primitive_weighted_square_columns':squares,
          'optional_cyclic_center_deficit_columns':deficits,
          'raw_square_generators':150,'primitive_square_generators':39,
          'positivity_scope':'nonnegative orthant; exact identity and nonnegative weights give sufficient positivity',
          'query_status':'No query or literal profile certificate'}
    packet=DEST/'catalogue.json'
    if args.write:
        assert not packet.exists(),'Preserve the frozen catalogue'
        packet.write_text(json.dumps(data,indent=2)+'\n')
    else:
        assert json.loads(packet.read_text())==data
    report={'status':'PASS: exact coefficient/orbit/SOS catalogue replay','started_utc':started,'stopped_utc':utc(),
            'arithmetic':'Unbounded integer polynomial operations; no solver or numerical evaluation',
            'monomials':70,'basis_columns':20,'raw_square_columns':150,'primitive_square_columns':39,
            'optional_center_columns':9,'sos_identity_exact':True,
            'catalogue_sha256':hashlib.sha256(packet.read_bytes()).hexdigest(),
            'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
            'scope':'Finite analytic certificate catalogue only; no new direction exclusion'}
    (DEST/'exact_check.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report))


if __name__=='__main__': main()
