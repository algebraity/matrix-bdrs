#!/usr/bin/env python3
"""Parse every compact12 formal literal and compare to independent exact data.

This checks source data and mathematical identities, not Lean compilation.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import re
import sys

sys.set_int_max_str_digits(0)
ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'results/12x6/seed_parameter_six_cycle'
LEAN = ROOT / 'lean/12x6/seed_parameter_six_cycle'


def utc():
    return datetime.now(timezone.utc).isoformat()


def literal(file, name):
    source = (LEAN / (file + '.lean')).read_text()
    found = re.search(r'^def ' + re.escape(name) + r' .*? := (.*)$', source, re.M)
    assert found, (file, name)
    expr = found.group(1)
    ts = re.findall(r'!\[|\[|\]|,|\(|\)|/|none|some|-|\d+', expr)
    pos = 0
    def parse():
        nonlocal pos
        t = ts[pos]; pos += 1
        if t in ('![', '['):
            a = []
            while ts[pos] != ']':
                a.append(parse())
                if ts[pos] == ',': pos += 1
            pos += 1
            return a
        if t == '(':
            v = parse(); assert ts[pos] == ')'; pos += 1
            return v
        if t == 'none': return None
        if t == 'some': return int(parse())
        sign = 1
        if t == '-':
            sign = -1; t = ts[pos]; pos += 1
        num = sign * int(t)
        if pos < len(ts) and ts[pos] == '/':
            pos += 1; den = int(ts[pos]); pos += 1
            return Q(num, den)
        return Q(num)
    value = parse()
    assert pos == len(ts), (file, name, len(ts)-pos)
    return value


def main():
    start = utc()
    d = json.loads((OUT/'rational_newton_certificate.json').read_text())
    arrays = json.loads((OUT/'rational_center_data.json').read_text())
    rows = json.loads((OUT/'rational_row_data.json').read_text())['rows']
    seeds = [list(map(Q,a)) for a in d['seed_centers']]
    weights,q = [list(map(Q,d[k])) for k in ('weight_centers','q')]
    z = [q[(j+1)%6]**2/q[(j+2)%6] for j in range(6)]
    alpha = sum(z[j]/q[j] for j in range(6))/6
    target = [z[j]/(6*alpha*q[j]) for j in range(6)]
    D = q[1:]+q[:1]; E = q[2:]+q[:2]
    expected = {'qdata':q, 'periods':[Q(3),Q(3)], 'seedCenter':seeds,
                'seedControl':[[None]*6,[None,5,4,3,None,2]],
                'weightCenter':weights, 'weightControl':[1,0],
                'radius':Q(1,10**20), 'savedZ':z, 'savedAlpha':alpha,
                'savedTarget':target, 'savedColumnFactor':D,
                'savedInitialV':[a/b for a,b in zip(D,E)]}
    for name,value in expected.items():
        assert literal('RationalNewton12',name) == value, name
    P = [[list(map(Q,rows[b*6+s]['probabilities'])) for s in range(6)] for b in range(2)]
    assert literal('PosteriorTable12','centerPTable') == P
    C = [list(map(Q,r)) for r in arrays['C']]
    J = [list(map(Q,r)) for r in arrays['J0']]
    F = list(map(Q,arrays['F0']))
    for name,value in [('C',C),('J₀',J),('F₀',F)]:
        assert literal('CenterPacket12',name) == value, name
    invC = literal('CenterPacket12','D')
    assert all(sum(invC[i][k]*C[k][j] for k in range(6)) == Q(i==j)
               for i in range(6) for j in range(6))
    assert literal('MinorCertificate12','seedCenterQ') == seeds
    assert literal('MinorCertificate12','rowOffset') == [0,6]
    columns = literal('MinorCertificate12','minorColumn')
    actual = [[seed[(j-s)%6] for j in range(6)] for seed in seeds for s in range(6)]
    radius = Q(1,10**20)
    count = 0
    for i in range(12):
        for k in range(12):
            if i == k: continue
            j = int(columns[i][k]); assert 0 <= j < 6
            a,b = actual[i][j]*actual[k][0], actual[i][0]*actual[k][j]
            assert a*(1+radius)**2 < b*(1-radius)**2 or b*(1+radius)**2 < a*(1-radius)**2
            count += 1
    files = {str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest()
             for p in sorted(LEAN.glob('*.lean'))}
    out = {'status':'PASS: every formal literal matches independently reconstructed exact compact12 data',
           'started_utc':start,'stopped_utc':utc(),'arithmetic':'Exact Python Fraction, custom source parser',
           'posterior_entries':72,'F0_entries':6,'J0_entries':36,'C_entries':36,
           'inverse_entries':36,'exact_inverse_identities':36,'ordered_minor_gaps':count,
           'model_sha256':hashlib.sha256((OUT/'rational_newton_certificate.json').read_bytes()).hexdigest(),
           'source_snapshot':files,
           'scope':'Independent literal and semantic data audit; full Lean compilation/status reported separately'}
    (OUT/'AGENT2_LEAN_LITERAL_AUDIT.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps({k:v for k,v in out.items() if k != 'source_snapshot'}))


if __name__ == '__main__': main()
