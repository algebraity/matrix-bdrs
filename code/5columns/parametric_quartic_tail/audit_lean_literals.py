#!/usr/bin/env python3
"""Independent625-polynomial replay of the final compact-tail formal literals."""
import ast
from datetime import datetime,timezone
import hashlib,itertools,json,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[3]
LEAN=ROOT/'lean/5columns/parametric_quartic_tail'
OUT=ROOT/'results/5columns/parametric_quartic_tail'

def utc():return datetime.now(timezone.utc).isoformat()
def trim(a):
    while len(a)>1 and a[-1]==0:a.pop()
    return a
def add(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)
def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)
def scale(a,x):return trim([x*c for c in a])
def power(a,n):
    p=[1]
    for _ in range(n):p=mul(p,a)
    return p
def translate(p):
    q=[0]
    for c in reversed(p):q=add(mul(q,[4096,1]),[c])
    return q

def expression(text):
    def get(node):
        if isinstance(node,ast.List):return [get(x) for x in node.elts]
        if isinstance(node,ast.Constant) and type(node.value)is int:return [node.value]
        if isinstance(node,ast.Name) and node.id in ('t','u'):return [0,1]
        if isinstance(node,ast.UnaryOp) and isinstance(node.op,ast.USub):return scale(get(node.operand),-1)
        if isinstance(node,ast.BinOp):
            a,b=get(node.left),get(node.right)
            if isinstance(node.op,ast.Add):return add(a,b)
            if isinstance(node.op,ast.Sub):return add(a,scale(b,-1))
            if isinstance(node.op,ast.Mult):return mul(a,b)
            if isinstance(node.op,ast.Pow):assert len(b)==1 and b[0]>=0;return power(a,b[0])
        raise ValueError(ast.dump(node))
    return get(ast.parse(text.replace('![','[').replace('^','**'),mode='eval').body)
def literal(file,name):
    source=(LEAN/(file+'.lean')).read_text()
    m=re.search(r'^def '+re.escape(name)+r' .*?:=\s*(.*?)(?=\n(?:def |lemma |theorem |end\b|#)|\Z)',source,re.M|re.S)
    assert m,(file,name)
    return expression(m.group(1).strip())

def main():
    start=utc()
    V=literal('CompactData5','V');Z=literal('ParametricGeometry5','Z')
    assert V==[[-192],[8000,1920,1],[-523456],[896,128],[320]]
    assert Z==[[0,0,0,128],[1024],[0,0,1],[0,0,512],[0,128]]
    P={}
    for cols in itertools.product(range(5),repeat=4):
        m=[0]*5;prod=[1];ysum=[0]
        for k,j in enumerate(cols):
            m[(j-k)%4 if j<4 else 4]+=1;prod=mul(prod,Z[j]);ysum=add(ysum,V[j])
        key=tuple(m);P[key]=add(P.get(key,[0]),mul(prod,ysum))
    assert len(P)==70
    core=(ROOT/'lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean').read_text()
    extext=re.search(r'def exponents .*? :=\s*(.*?)\ndef multiplicity',core,re.S).group(1)
    ex=[[v[0] for v in a] for a in expression(extext)]
    raw=literal('CompactRaw5','unshiftedCoefficients');shifted=literal('CompactData5','shiftedCoefficients')
    assert len(raw)==len(shifted)==len(ex)==20 and raw[9]==shifted[9]==[0]
    for k,m in enumerate(ex):
        if k==9:continue
        assert raw[k]==P[tuple(m)],k
        assert shifted[k]==translate(P[tuple(m)]),k
        assert shifted[k][0]>0 and min(shifted[k])>=0,k
    # The central placeholder is deliberately not asserted equal to its actual coefficient.
    assert P[tuple(ex[9])]!=[0]
    positions=0
    for m,p in P.items():
        if m==(1,1,1,1,0):continue
        shifted_p=translate(p);assert shifted_p[0]>0 and min(shifted_p)>=0
        positions+=len(shifted_p)
    assert positions==727
    A=[0]
    for j in range(4):A=add(A,mul(V[j],Z[j]))
    assert A==literal('CompactData5','A')==[8192000,1966080,-63680,40960]
    assert translate(A)==literal('CompactData5','shiftedA')
    numerators=[[0,0,0,64],[1024],[0,0,0,1],[0,0,4096],[0,0,256]]
    T=[0]
    for a,b in zip(V,numerators):T=add(T,mul(a,b))
    assert T==literal('CompactData5','targetNumerator')==[8192000,1966080,3752960,-11456]
    assert translate(scale(T,-1))==literal('CompactData5','negativeTargetShifted')
    assert all(c>0 for c in translate(A)) and all(c>0 for c in translate(scale(T,-1)))
    uniform=[0]
    for m,p in P.items():
        if not m[4]:uniform=add(uniform,p)
    S=literal('ParametricGeometry5','S')
    assert uniform==scale(mul(power(S,3),A),4)
    assert literal('ParametricGeometry5','D')==[1024,0,4352,65]
    indices=set(range(20))-{9}
    for file,prefix in [('CompactPolynomialCases5','collect'),('CompactTranslationCases5','translate')]:
        text=(LEAN/(file+'.lean')).read_text()
        assert {int(v) for v in re.findall(r'^lemma '+prefix+r'_(\d+) ',text,re.M)}==indices
    manifest=OUT/'LEAN_SOURCE_MANIFEST.json';record=json.loads(manifest.read_text())
    for p,h in record['files'].items():assert hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h,p
    out={'status':'PASS: independent formal polynomial-literal/shift/geometry audit',
         'started_utc':start,'stopped_utc':utc(),'arithmetic':'Unbounded integer polynomials; restricted AST source parser; raw625 expansion and Horner translation',
         'formal_noncentral_orbit_polynomials':19,'formal_central_placeholder_deliberately_ignored':True,
         'raw_positive_noncentral_monomial_polynomials':69,'translated_positions_checked':positions,
         'manifest_files_checked':len(record['files']),
         'manifest_sha256':hashlib.sha256(manifest.read_bytes()).hexdigest(),
         'compact_certificate_sha256':hashlib.sha256((OUT/'compact_certificate.json').read_bytes()).hexdigest(),
         'auditor_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
         'scope':'Full data/semantic audit of compact real t>=4096 five-column and invariant marginal strip formal chain; other certificates and four/six/open corollaries separate'}
    (OUT/'AGENT2_LEAN_DATA_AUDIT.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))
if __name__=='__main__':main()
