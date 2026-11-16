#!/usr/bin/env python3
"""Raw-quotient binding of the exact row-deletion response observations."""
from datetime import datetime, timezone
from fractions import Fraction as F
from pathlib import Path
import argparse
import hashlib
import json
import sys

sys.set_int_max_str_digits(0)
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('--out', type=Path, required=True)
args = parser.parse_args()
started = datetime.now(timezone.utc).isoformat()
cases = {
    '7x6': ('9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8',
            [(1, 0, 5, 0), (3, 2, 1, 2), (5, 4, 3, 0)]),
    '12x5': ('00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e',
             [(t, 1, None, None) for t in range(6)]),
}
records = []
for case, (sha, targets) in cases.items():
    path = Path('results')/case/'compact_state_six_cycle/shooting_packet.json'
    assert hashlib.sha256(path.read_bytes()).hexdigest() == sha
    data = json.loads(path.read_text())
    K = [[F(x) for x in row] for row in data['kernel']]
    r = list(map(F, data['row_marginals']))
    q = [[F(x) for x in row] for row in data['phase_centers']]
    m, n = data['shape']; radius = F(data['normalized_shooting_radius'])
    tau = ((1+radius)/(1-radius))**3
    count = 0; envelopes = []
    for t, i, big, small in targets:
        z = [q[t][j]**2/q[(t-1) % 6][j] for j in range(n)]
        L = [sum(K[l][j]*z[j] for j in range(n)) for l in range(m)]
        D = [sum(r[l]*K[l][j]/L[l] for l in range(m)) for j in range(n)]
        w = [r[i]*K[i][j]/(L[i]*D[j]) for j in range(n)]
        assert min(w) > 0 and max(w) < 1
        for theta in [F(0), F(1, 2), F(1)]:
            changed = [mass*(1-theta if l == i else 1)/(1-theta*r[i])
                       for l, mass in enumerate(r)]
            assert sum(changed) == 1
            assert all(mass > 0 for l, mass in enumerate(changed) if l != i)
            Dnew = [sum(changed[l]*K[l][j]/L[l] for l in range(m)) for j in range(n)]
            for j in range(n):
                assert D[j]/Dnew[j] == (1-theta*r[i])/(1-theta*w[j])
                count += 1
        if case == '7x6':
            low = w[big]/tau; high = min(F(1), w[small]*tau)
            assert low > F(1023, 1024) and high <= F(1, 1024)
            response_lower = (1-high)/(1-low)
            assert response_lower > 1023
            envelopes.append({'phase':t, 'row':i, 'ratio_lower':str(response_lower),
                              'strictly_above':1023})
        else:
            beta = max(w)*tau
            assert beta <= F(31, 512)
            assert 1/(1-beta) <= F(512, 481) < F(16, 15)
            envelopes.append({'phase':t, 'row':i, 'ratio_upper':'512/481',
                              'strictly_below':'16/15'})
    records.append({'source':case,'source_sha256':sha,
                    'raw_response_identities_checked':count,'whole_cube_envelopes':envelopes})

out = {'status':'PASS','started_utc':started,'stopped_utc':datetime.now(timezone.utc).isoformat(),
       'checker_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
       'records':records,'arithmetic':'Exact Fractions and positive integer comparisons; no logarithmic evaluation',
       'scope':'Binding of the separately proved same-input attenuation/deletion formula and phase posterior bounds; no endpoint/deletion-success assertion'}
args.out.parent.mkdir(parents=True, exist_ok=True)
args.out.write_text(json.dumps(out,indent=2)+'\n')
print(json.dumps({'status':out['status'],'started_utc':out['started_utc'],
                  'stopped_utc':out['stopped_utc'],'checker_sha256':out['checker_sha256'],
                  'response_identities':sum(x['raw_response_identities_checked'] for x in records)}))
