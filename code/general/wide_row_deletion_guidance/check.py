"""Raw high-precision Jacobian and wide-start guidance calibration.

No endpoint, interval inclusion, rank certificate, SAT or UNSAT is asserted.
"""

import argparse
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path

import mpmath as mp

import wide_model as model


def utc():
    return datetime.now(timezone.utc).isoformat()


def number(value):
    q = Q(value)
    return mp.mpf(q.numerator)/q.denominator


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--source', type=Path, required=True)
    parser.add_argument('--dps', type=int, default=220)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert args.dps >= 180 and not args.output.exists()
    started = utc()
    mp.mp.dps = args.dps
    raw_checker = model.GENERAL/'periodic_row_deletion_guidance/check_jacobian.py'
    spec = importlib.util.spec_from_file_location('independent_raw_deletion', raw_checker)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    source_bytes = args.source.read_bytes()
    data = json.loads(source_bytes)
    base = [[number(v) for v in row] for row in data['kernel']]
    r0 = list(map(number, data['row_marginals']))
    c = list(map(number, data['column_marginals']))
    m, n = data['shape']
    assert (m, n) == (7, 5) and data['period'] == 6
    removed = 2
    group = [i for i in range(m) if i != removed]
    values = [mp.log(number(v)) for v in data['state_centers']]
    values += [mp.log(r0[i]/r0[group[-1]]) for i in group[:-1]]
    values += [mp.mpf(0)]*((n-1)*len(group))
    initial_size = max(map(abs, values))
    assert initial_size > 1024 and initial_size < 8192
    records = []
    count = 0
    worst = mp.mpf(0)
    for t in (mp.mpf(0), mp.mpf(1)):
        background = [mp.mpf(0) if i in group else (1-t)*r0[i] for i in range(m)]
        point = [x+mp.mpf((k % 5)-2)/1000 for k, x in enumerate(values)]
        error, residual, jacobian, _, r, K = model.evaluate(base, c, group, background, point)
        direct = module.raw_residual(base, c, group, background, point)
        assert max(abs(residual[i]-direct[i]) for i in range(2*(n-1))) < mp.mpf('1e-170')
        assert abs(sum(r)-1) < mp.mpf('1e-200')
        assert r[removed] == background[removed]
        assert all(r[i] > 0 for i in group)
        assert all(K[i][-1] == base[i][-1] for i in range(m))
        for axis in range(len(point)):
            for output in range(2*(n-1)):
                def scalar(value):
                    trial = point[:]
                    trial[axis] = value
                    return module.raw_residual(base, c, group, background, trial)[output]
                actual = mp.diff(scalar, point[axis])
                scaled = abs(actual-jacobian[output, axis])/(1+abs(actual))
                assert scaled < mp.mpf('1e-170'), (t, axis, output, scaled)
                worst = max(worst, scaled)
                count += 1
        records.append({'parameter': str(t), 'variables': len(point),
                        'equations': 2*(n-1), 'raw_residual': str(error),
                        'entries_checked': 2*(n-1)*len(point)})
        print(json.dumps({'event': 'raw_case_pass', **records[-1]}), flush=True)
    background = [mp.mpf(0) if i in group else r0[i] for i in range(m)]
    old = model.correct(base, c, group, background, values[:], mp.mpf('1e-170'), 1024)
    assert old[0] is None and old[3] == 'initial coordinate guard'
    new = model.correct(base, c, group, background, values[:], mp.mpf('1e-170'), 8192)
    assert new[0] is not None and new[1] < mp.mpf('1e-170'), new[1:]
    fixed = model.correct_fixed(base, r0, c, values[:8], mp.mpf('1e-170'), 8192)
    assert fixed[0] is not None and fixed[1] < mp.mpf('1e-170'), fixed[1:]
    paths = [Path(__file__), Path(model.__file__), Path(__file__).with_name('run.py'),
             Path(model.full.__file__), Path(model.fixed.__file__),
             model.GENERAL/'minimum_norm_qr.py', raw_checker]
    result = {'status': 'PASS finite guidance calibration',
              'started_utc': started, 'stopped_utc': utc(),
              'decimal_digits': args.dps, 'mpmath_version': mp.__version__,
              'source_certificate_sha256': hashlib.sha256(source_bytes).hexdigest(),
              'initial_max_log_coordinate': str(initial_size),
              'cases': records, 'raw_derivatives_checked': count,
              'worst_scaled_derivative_error': str(worst),
              'old_1024_guard_rejects_source': True,
              'wide_8192_start_correction': {'residual': str(new[1]), 'iterations': new[2]},
              'wide_8192_fixed_source_correction': {'residual': str(fixed[1]), 'iterations': fixed[2]},
              'hashes': {str(p): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
              'scope': 'Finite raw/QR code calibration only; source retains7rows. '
                       'No six-row endpoint, rank enclosure, interval certificate or exclusion.'}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps(result), flush=True)


if __name__ == '__main__':
    main()
