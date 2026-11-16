#!/usr/bin/env python3
"""Independent integer SOS source-to-packet audit, with explicit orbit mapping."""
import ast
from datetime import datetime,timezone
from fractions import Fraction as Q
import hashlib,json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
DEST=ROOT/'results/5columns/square_profile_8_7_0_4'
LEAN=ROOT/'lean/5columns/square_profile_8_7_0_4'

def utc():return datetime.now(timezone.utc).isoformat()
def value(expr):
    def read(a):
        if isinstance(a,ast.List):return [read(x) for x in a.elts]
        if isinstance(a,ast.Constant) and type(a.value)is int:return Q(a.value)
        if isinstance(a,ast.UnaryOp) and isinstance(a.op,ast.USub):return -read(a.operand)
        if isinstance(a,ast.BinOp) and isinstance(a.op,ast.Div):return read(a.left)/read(a.right)
        raise ValueError(ast.dump(a))
    return read(ast.parse(expr.replace('![','['),mode='eval').body)
def literal(source,name):
    expr=re.search(r'^def '+re.escape(name)+r' .*? := (.*)$',source,re.M)
    assert expr,name
    return value(expr.group(1))
def orbit(e):return {tuple(e[(j+k)%4] for j in range(4))+(e[4],) for k in range(4)}
def main():
    start=utc();d=json.loads((DEST/'integer_witness.json').read_text())
    src=(LEAN/'IntegerProfile5.lean').read_text();msrc=(LEAN/'IntegerMarginals5.lean').read_text()
    for name,key in [('q','q'),('c','c'),('Z','Z'),('Y','separator')]:
        assert literal(src,name)==list(map(Q,d[key])),name
    assert literal(src,'z')==[16384,Q(1,16),1,512,1]
    core=(ROOT/'lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean').read_text()
    ex=value(re.search(r'def exponents .*? :=\s*(.*?)\ndef multiplicity',core,re.S).group(1))
    mult=literal(core,'multiplicity');alpha=literal(src,'alpha')
    packet={min(orbit(tuple(x['exponents']))):x['weight'] for x in d['monomial_orbits']}
    assert len(ex)==len(mult)==len(alpha)==len(packet)==20
    for e,div,w in zip(ex,mult,alpha):
        assert w==packet[min(orbit(tuple(e)))]
        assert div==Q(4,len(orbit(tuple(e))))
    assert literal(src,'weights')==[x['weight'] for x in d['squares']]
    assert literal(src,'beta')==[x['beta'] for x in d['squares']]
    assert literal(src,'left')==[x['pair'][0] for x in d['squares']]
    assert literal(src,'right')==[x['pair'][1] for x in d['squares']]
    assert literal(msrc,'threshold')==Q(12288,181825)
    Z,Y,q=[literal(src,n) for n in ['Z','Y','q']]
    constant=Y[4]*Z[4]/q[4]
    slope=sum(Y[j]*Z[j]/q[j] for j in range(4))-4*constant
    assert constant==Q(12288,128) and slope==Q(-181825,128)
    out={'status':'PASS: every integer-profile literal and closed marginal threshold matches exact packet',
         'started_utc':start,'stopped_utc':utc(),'arithmetic':'Restricted AST exact Fraction parser and explicit exponent-orbit matching',
         'monomial_weights':20,'raw_square_weights':7,'threshold':'12288/181825',
         'source_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in LEAN.glob('*.lean')},
         'witness_sha256':hashlib.sha256((DEST/'integer_witness.json').read_bytes()).hexdigest(),
         'scope':'Source-data/semantic audit; compilation and full import manifests reported separately'}
    (DEST/'AGENT2_LEAN_DATA_AUDIT.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k!='source_sha256'}))
if __name__=='__main__':main()
