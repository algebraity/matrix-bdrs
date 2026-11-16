#!/usr/bin/env python3
"""Agent2 raw-quotient/integer-selector audit, without project imports."""
from datetime import datetime, timezone
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path
import json
import sys
sys.set_int_max_str_digits(0)

ROOT = Path(__file__).resolve().parents[3]
CERT_SHA = 'f3dfba0d9d64a68955641d42a4c734ebf2fcedc35dd5c359c8b56612cb7fdb3d'


def now():
    return datetime.now(timezone.utc).isoformat(timespec='microseconds')


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def audit_source(item):
    folder = ROOT/'results'/item['shape']/'compact_state_six_cycle'
    packet, manifest = folder/'shooting_packet.json', folder/'LEAN_SOURCE_MANIFEST.json'
    assert digest(packet) == item['shooting_sha256']
    assert digest(manifest) == item['manifest_sha256']
    for name, h in json.loads(manifest.read_text())['files'].items():
        assert digest(ROOT/name) == h
    data = json.loads(packet.read_text())
    k = [list(map(Q, row)) for row in data['kernel']]
    r, c = list(map(Q,data['row_marginals'])), list(map(Q,data['column_marginals']))
    s = [list(map(Q,row)) for row in data['phase_centers']]
    m, n = data['shape']; p = data['period']; w = n-1; dim = p*w
    assert m == len(r) and n == len(c) and p == 6
    assert min(r) > 0 and sum(r) == 1 and c == [Q(1,n)]*n
    rad = Q(data['normalized_shooting_radius'])
    assert rad == Q(1,10**20)
    scale = int(data['dyadic_scale']); assert scale == 2**64
    pint, wint, cint = (data[x] for x in ['dyadic_row_posterior_numerators',
        'dyadic_column_posterior_numerators','dyadic_inverse_numerators'])
    pint = [[[int(v) for v in row] for row in time] for time in pint]
    wint = [[[int(v) for v in row] for row in time] for time in wint]
    cint = [[int(v) for v in row] for row in cint]
    cnorm = Q(max(sum(abs(v) for v in row) for row in cint),scale)
    assert cnorm == Q(item['C_norm']) and 1 <= cnorm <= item['published_cap']
    eps = Q(1,2**48)
    pp, ww, aa, raw_coeffs = [], [], [], []
    for t in range(p):
        z = [s[t][j]**2/s[(t-1)%p][j] for j in range(n)]
        ld = [sum(k[i][j]*z[j] for j in range(n)) for i in range(m)]
        # Raw quotients, rather than reconstructing W by the stored H=z*D tables.
        v = [[k[i][j]/ld[i] for j in range(n)] for i in range(m)]
        den = [sum(r[i]*v[i][j] for i in range(m)) for j in range(n)]
        prob = [[v[i][j]*z[j] for j in range(n)] for i in range(m)]
        post = [[r[i]*v[i][j]/den[j] for j in range(n)] for i in range(m)]
        aval = [(c[j]/c[-1])*den[-1]/(den[j]*s[(t+1)%p][j]) for j in range(w)]
        assert prob == [list(map(Q,row)) for row in data['row_posteriors'][t]]
        assert post == [list(map(Q,row)) for row in data['column_posteriors'][t]]
        assert aval == list(map(Q,data['one_step_center_ratios'][t]))
        assert all(min(row)>0 and sum(row)==1 for row in prob)
        assert all(sum(post[i][j] for i in range(m))==1 for j in range(n))
        for i in range(m):
            for j in range(n):
                assert 0 <= pint[t][i][j] <= scale and 0 <= wint[t][i][j] <= scale
                assert abs(Q(pint[t][i][j],scale)-prob[i][j]) <= eps
                assert abs(Q(wint[t][i][j],scale)-post[i][j]) <= eps
        pp.append(prob); ww.append(post); aa.append(aval); raw_coeffs.append(v)
    delta = max(abs(a-1) for row in aa for a in row)
    assert delta <= Q(1,10**38) and min(a for row in aa for a in row)>0
    # Every matrix position uses generic current/previous/next selectors.
    jnum = []
    for out in range(dim):
        t,j = divmod(out,w)
        row = []
        for control in range(dim):
            phase,h = divmod(control,w)
            selector = 2*(phase==t)-(phase==(t-1)%p)
            v = sum((wint[t][i][j]-wint[t][i][-1])*selector*pint[t][i][h]
                    for i in range(m))
            if phase==(t+1)%p and h==j:
                v -= scale**2
            row.append(v)
        jnum.append(row)
    enorm = max(sum(abs((scale**3 if i==h else 0)-sum(cint[i][j]*jnum[j][h]
                for j in range(dim))) for h in range(dim)) for i in range(dim))
    assert Q(enorm,scale**3) == Q(item['dyadic_defect_upper']) <= Q(1,10**6)
    entry = 4*delta+2*m*(2+2*n)*eps
    assert entry == Q(item['center_entry_error_upper']) < Q(1,10**10)
    kap = Q(1,10**6)+cnorm*dim*(Q(1,10**10)+8000*rad)
    eta = cnorm*delta
    assert kap == Q(item['source_induced_contraction_upper']) <= Q(1,4)
    assert eta == Q(item['source_center_displacement_upper']) <= rad/16
    for t in range(p):
        for u in range(t):
            assert (s[t][0]*(1+rad)<s[u][0]*(1-rad)
                    or s[u][0]*(1+rad)<s[t][0]*(1-rad))
    minimum = min(r)
    assert minimum == Q(item['source_minimum_row_mass'])
    threshold = 256*cnorm/(rad*minimum)
    # Verify the exact ceiling by two integer inequalities, not a ceil helper.
    n0 = int(item['effective_threshold'])
    assert (n0-1)*threshold.denominator < threshold.numerator <= n0*threshold.denominator
    tolerance = rad/(256*cnorm)
    assert tolerance == Q(item['relative_mass_tolerance'])
    # All oriented cross-ratios, with unreduced integer products and cross multiplication.
    best_num,best_den = 1,1
    for i in range(m):
        for h in range(m):
            for j in range(n):
                for l in range(n):
                    a,b,vv,d = k[i][j],k[h][l],k[i][l],k[h][j]
                    num = a.numerator*b.numerator*vv.denominator*d.denominator
                    den = a.denominator*b.denominator*vv.numerator*d.numerator
                    if num*best_den > best_num*den:
                        best_num,best_den = num,den
    gamma = Q(best_num,best_den)
    assert gamma == Q(item['exact_source_crossratio']) < 2**item['strict_crossratio_power2_upper']
    return dict(k=k,r=r,c=c,s=s,p=pp,post=ww,a=aa,v=raw_coeffs,dim=dim,
                radius=rad,cnorm=cnorm,n0=n0,tolerance=tolerance,eta=eta,kap=kap)


def audit_counts(selection, source):
    r,c,s = source['r'],source['c'],source['s']
    m,n,p = len(r),len(c),len(s); w=n-1
    for case in selection['count_cases']:
        total = int(case['N'])
        # Integer numerator/remainder division without Fraction floor evaluation.
        quotient_remainder = [divmod(total*x.numerator,x.denominator) for x in r]
        remaining = total-sum(q for q,_ in quotient_remainder)
        counts = [q+int(i<remaining) for i,(q,_) in enumerate(quotient_remainder)]
        assert counts == list(map(int,case['counts'])) and min(counts)>0 and sum(counts)==total
        rp = [Q(v,total) for v in counts]
        error = max(abs(rp[i]/r[i]-1) for i in range(m))
        assert error == Q(case['maximum_relative_row_error']) <= source['tolerance']
        assert all(abs(rp[i]-r[i]) <= Q(1,total) for i in range(m))
        maxvalue,maxjac = Q(0),Q(0)
        for t in range(p):
            raw = source['v'][t]
            den = [sum(r[i]*raw[i][j] for i in range(m)) for j in range(n)]
            newden = [sum(rp[i]*raw[i][j] for i in range(m)) for j in range(n)]
            newa = [(c[j]/c[-1])*newden[-1]/(newden[j]*s[(t+1)%p][j]) for j in range(w)]
            for j in range(w):
                maxvalue = max(maxvalue,abs(newa[j]-source['a'][t][j]))
                rowdiff = Q(0)
                for h in range(w):
                    old = (sum(r[i]*raw[i][j]*source['p'][t][i][h] for i in range(m))/den[j]
                           -sum(r[i]*raw[i][-1]*source['p'][t][i][h] for i in range(m))/den[-1])
                    new = (sum(rp[i]*raw[i][j]*source['p'][t][i][h] for i in range(m))/newden[j]
                           -sum(rp[i]*raw[i][-1]*source['p'][t][i][h] for i in range(m))/newden[-1])
                    rowdiff += 3*abs(newa[j]*new-source['a'][t][j]*old)
                maxjac = max(maxjac,rowdiff)
        assert maxvalue == Q(case['actual_center_value_difference']) <= 16*error
        assert maxjac == Q(case['actual_center_jacobian_difference']) <= 640*error
        eta,kap = source['eta']+16*source['cnorm']*error, source['kap']+640*source['cnorm']*error
        assert eta == Q(case['center_displacement_upper']) <= source['radius']/8
        assert kap == Q(case['induced_contraction_upper']) <= Q(11,40)
        assert eta/(1-kap) == Q(case['new_root_displacement_upper']) <= 5*source['radius']/29


def main():
    started = now()
    certfile = ROOT/'results/general/multiplicative_row_mass_perturbation/source_and_count_certificate.json'
    assert digest(certfile) == CERT_SHA
    cert = json.loads(certfile.read_text())
    expected = {'11x5','12x5','10x5','9x5','8x5','10x6','9x6','8x6','7x6'}
    assert {s['shape'] for s in cert['sources']} == expected
    sources = {}
    for item in cert['sources']:
        sources[item['shape']] = audit_source(item)
    for selection in cert['selected_width_applications']:
        n=selection['columns']
        best=min((s for name,s in sources.items() if len(s['c'])==n),key=lambda s:s['n0'])
        assert best['n0']==int(selection['threshold'])
        assert sources[selection['source_shape']] is best
        audit_counts(selection,best)
        application = ROOT/f'results/mx{n}/effective_uniform_row_failure/parameters.json'
        data=json.loads(application.read_text())
        assert data['source_count_certificate_sha256']==CERT_SHA
        assert data['source_and_threshold']['effective_threshold']==selection['threshold']
        assert data['source_and_threshold']['shape']==selection['source_shape']
    record={'agent':'Agent2','started':started,'stopped':now(),'status':'PASS independent raw-quotient and integer-selector reconstruction',
            'certificate_sha256':CERT_SHA,'checker_sha256':digest(Path(__file__)),
            'source_count':len(sources),'selected_count_cases':sum(len(s['count_cases']) for s in cert['selected_width_applications']),
            'arithmetic':'Exact integers and Fraction; no project or production imports',
            'different_method':'Raw K/rowDen gradient calibration; dense generic selectors for Jhat; integer ceiling inequalities/divmod counts; unreduced all-oriented contrast comparisons; direct raw derivative changes',
            'thresholds':{str(s['columns']):s['threshold'] for s in cert['selected_width_applications']},
            'scope':'Finite premises and count packet only; universal all-N theorem and qualitative distinct extension use the separately fully reviewed analytic proofs. No new numerical root or actual-M openness.'}
    out=ROOT/'results/general/multiplicative_row_mass_perturbation/AGENT2_INDEPENDENT_REPLAY.json'
    out.write_text(json.dumps(record,indent=2)+'\n')
    print(json.dumps(record,indent=2),flush=True)


if __name__=='__main__':
    main()
