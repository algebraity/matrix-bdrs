#!/usr/bin/env python3
"""Compare QR and normal corrections against exact rational references.

Manufactured nearly dependent systems have an explicit minimum-norm answer.
Optional actual period-Jacobian snapshots are evaluated at the deletion
endpoint, then their binary numerical entries are frozen as exact rationals.
An independent Fraction Gram elimination supplies the reference; neither
finite comparison is an orbit, rank bound for a parameter box, or UNSAT proof.
"""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

import mpmath as mp

GENERAL = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(GENERAL))
from minimum_norm_qr import minimum_norm_step
import periodic_row_kernel_controls_generic as model


def utc():
    return datetime.now(timezone.utc).isoformat()


def rational(x):
    sign, mantissa, exponent, _ = x._mpf_
    return Q((-1) ** sign * mantissa) * Q(2) ** exponent


def fraction_reference(a, f):
    m, n = len(a), len(a[0])
    g = [[sum(a[i][k] * a[j][k] for k in range(n)) for j in range(m)] + [f[i]]
         for i in range(m)]
    for j in range(m):
        pivot = next((i for i in range(j, m) if g[i][j]), None)
        if pivot is None:
            raise ZeroDivisionError("Frozen rational Jacobian lacks full row rank")
        g[j], g[pivot] = g[pivot], g[j]
        divisor = g[j][j]
        g[j] = [x / divisor for x in g[j]]
        for i in range(m):
            if i != j:
                scale = g[i][j]
                g[i] = [x - scale * y for x, y in zip(g[i], g[j])]
    y = [g[i][-1] for i in range(m)]
    answer = [sum(a[i][j] * y[i] for i in range(m)) for j in range(n)]
    assert all(sum(row[j] * answer[j] for j in range(n)) == value for row, value in zip(a, f))
    return answer


def decimal_bound(value, maximum):
    if value == 0:
        return {"exact_zero": True}
    good = [k for k in range(maximum + 1) if value < Q(1, 10**k)]
    return {"strictly_below_10_to_minus": max(good) if good else None}


def compare(jacobian, residual, dps, explicit=None):
    a = [[rational(jacobian[i, j]) for j in range(jacobian.cols)] for i in range(jacobian.rows)]
    f = [rational(x) for x in residual]
    ref = fraction_reference(a, f)
    if explicit is not None:
        # The rounded binary input need not retain the exact manufactured
        # answer. Compare the algorithm with its actual frozen input, and
        # separately expose the input perturbation relative to that answer.
        perturbation = max(abs(x-y) for x,y in zip(ref,explicit))/(1+max(map(abs,explicit)))
    else:
        perturbation = None
    result = {"rows":jacobian.rows,"columns":jacobian.cols,"exact_frozen_input_full_row_rank":True}
    for name, method in (("qr", lambda: minimum_norm_step(jacobian,residual)),
                         ("normal", lambda: jacobian.T*mp.lu_solve(jacobian*jacobian.T,residual))):
        try:
            answer = list(map(rational, method()))
            error = max(abs(x-y) for x,y in zip(answer,ref))/(1+max(map(abs,ref)))
            defect = max(abs(sum(row[j]*answer[j] for j in range(len(answer)))-v)
                         for row,v in zip(a,f))/(1+max(map(abs,f)))
            result[name] = {"status":"STEP_COMPUTED","scaled_max_error":decimal_bound(error,dps+20),
                            "scaled_constraint_defect":decimal_bound(defect,dps+20)}
        except (ZeroDivisionError,ValueError) as exc:
            result[name] = {"status":"NUMERICAL_FAILURE","reason":str(exc)}
    if perturbation is not None:
        result['manufactured_input_rounding_effect'] = decimal_bound(perturbation,dps+20)
    return result


def manufactured(dps):
    cases = []
    for exponent in (0,20,60,90):
        eps = Q(1,10**exponent)
        u, w = list(map(Q,[1,2,3,4,5])),list(map(Q,[2,-1,0,0,0]))
        exact = [x+3*y for x,y in zip(u,w)]
        a = [u,[x+eps*y for x,y in zip(u,w)]]
        f = [sum(x*y for x,y in zip(row,exact)) for row in a]
        j = mp.matrix([[mp.mpf(x.numerator)/x.denominator for x in row] for row in a])
        residual = mp.matrix([mp.mpf(x.numerator)/x.denominator for x in f])
        result = compare(j,residual,dps,explicit=exact)
        result['near_dependence_decimal_exponent'] = exponent
        assert result['qr']['status'] == 'STEP_COMPUTED'
        bound = result['qr']['scaled_max_error']
        assert bound.get('exact_zero') or bound['strictly_below_10_to_minus'] >= dps-exponent-12
        cases.append(result)
    return cases


def trace_snapshot(path,dps):
    raw = path.read_bytes()
    if not raw.endswith(b'\n'):
        raw = raw[:raw.rfind(b'\n')+1]
    rows = [json.loads(line) for line in raw.splitlines()]
    first = rows[0]
    progress = [r for r in rows if r.get('event') == 'progress'][-1]
    source = Path(first['source'])
    source_raw = source.read_bytes()
    assert hashlib.sha256(source_raw).hexdigest() == first['source_sha256']
    data = json.loads(source_raw)
    m,n = data['shape']
    group = first['retained_rows']
    assert first['source_shape'] == [m,n] and first['endpoint_shape'] == [len(group),n]
    assert data['period'] == first['period'] == 6
    assert len(set(group)) == len(group) and 2 <= len(group) < m
    base = [[mp.mpf(Q(x).numerator)/Q(x).denominator for x in row] for row in data['kernel']]
    c = [mp.mpf(Q(x).numerator)/Q(x).denominator for x in data['column_marginals']]
    values = list(map(mp.mpf,progress['log_variables']))
    assert len(values) == n*len(group)+2*n-3
    error,f,j,_,_,_ = model.evaluate(base,c,group,[mp.mpf(0)]*m,values)
    result = compare(j,f,dps)
    result.update({'trace':str(path),'trace_snapshot_sha256':hashlib.sha256(raw).hexdigest(),
                   'source_certificate_sha256':first['source_sha256'],'source_shape':[m,n],
                   'last_progress_utc':progress['time_utc'],'last_progress_parameter':progress['parameter'],
                   'evaluation_parameter':'1','evaluation_residual':str(error),
                   'scope':'Exact rational linear algebra reference for frozen numerical J/F at the deletion endpoint; no nonlinear correction or endpoint certification'})
    return result


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--dps',type=int,default=150)
    parser.add_argument('--trace',type=Path,action='append',default=[])
    parser.add_argument('--output',type=Path,required=True)
    args = parser.parse_args()
    assert args.dps >= 120
    mp.mp.dps = args.dps
    started = utc()
    result = {'status':'PASS','started_utc':started,'decimal_digits':args.dps,'mpmath_version':mp.__version__,
              'manufactured':manufactured(args.dps),'actual_trace_snapshots':[trace_snapshot(p,args.dps) for p in args.trace],
              'scope':'Finite linear algebra comparison only; no periodic endpoint, rank box theorem, UNSAT or universal solver-performance claim'}
    result['stopped_utc'] = utc()
    result['source_hashes'] = {str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in
                              (Path(__file__),GENERAL/'minimum_norm_qr.py',GENERAL/'periodic_row_kernel_controls_generic.py',GENERAL/'merge_six_columns.py')}
    args.output.parent.mkdir(parents=True,exist_ok=True)
    args.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result),flush=True)


if __name__ == '__main__':
    main()
