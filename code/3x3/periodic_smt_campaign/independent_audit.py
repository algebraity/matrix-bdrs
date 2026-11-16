#!/usr/bin/env python3
"""Finite source/configuration audit; never calls a solver check method."""
from pathlib import Path
from fractions import Fraction as F
from datetime import datetime, timezone
from collections import Counter
import argparse
import gc
import hashlib
import importlib.util
import json
import sys


def digest(p):
    return hashlib.sha256(Path(p).read_bytes()).hexdigest()


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('runtime', type=Path)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    start = datetime.now(timezone.utc).isoformat()
    base = Path('code/3x3/periodic_smt_campaign')
    expected = {
        'query.py': '6d4128e2d2e1406d1ad82fb1a74180983a9b01509fffb7e42cf2df11bfa34019',
        'worker.py': '78b0f17a9f5dccae35d6d551d37b9e82ffbd5fcd263877329d0e53896fa709f0',
        'launch.py': 'c174cae7dcac6b8f62e03fc84e2387d77135b4786dea5dc996182d144c0acc78',
    }
    for name, value in expected.items():
        assert digest(base/name) == value
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    spec = importlib.util.spec_from_file_location('exact_audited_campaign_query', base/'query.py')
    query = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(query)
    configs = [json.loads(p.read_text()) for p in sorted((args.runtime/'configs').glob('*.json'))]
    assert len(configs) == 20
    assert Counter(c['period'] for c in configs) == {4: 4, 5: 4, 6: 10, 8: 1, 12: 1}
    builds = []
    for cfg in configs:
        solver, data = query.build(z3, cfg)
        builds.append(dict(worker=cfg['worker'], period=cfg['period'], family=cfg['family'],
            encoding=cfg['encoding'], variables=len(data['variables']),
            assertions=len(solver.assertions()), cut_assertions=data['cut_assertions']))
        del solver, data
        gc.collect()
    statuses = [json.loads(p.read_text()) for p in sorted(args.runtime.glob('worker_*/status.json'))]
    assert len(statuses) == 20 and all(s['stage'] == 'waiting_for_source_audit' for s in statuses)
    sources = {}
    for status in statuses:
        for name, value in status['source_hashes'].items():
            assert digest(name) == value == expected[Path(name).name]
            assert sources.get(name, value) == value
            sources[name] = value
    launch_key = str(Path(next(k for k in sources if k.endswith('worker.py'))).with_name('launch.py'))
    sources[launch_key] = expected['launch.py']

    # A non-rank-one fixed ray with NONUNIT phase zero in canonical gauge.
    # It is the diagonal image of a positive matrix with equal row/column sums.
    cases = [
        ('general', [[F(1)]*3, [F(1), F(1,6), F(2,9)],
                      [F(1), F(3,4), F(1,6)]], [F(1,3),F(2,3),F(1)],
         [F(1,3)]*3, None),
        ('column_dominant', [[F(1)]*3, [F(4),F(1),F(1)],
                              [F(1),F(4),F(1)]], [F(1)]*3,
         [F(7,18),F(7,18),F(2,9)], F(4,7)),
    ]
    fixed_checks = []
    for family, K, q, c, T in cases:
        r = [F(1,3)]*3
        rowden = [sum(K[i][j]*q[j] for j in range(3)) for i in range(3)]
        inv = [r[i]/rowden[i] for i in range(3)]
        den = [sum(K[i][j]*inv[i] for i in range(3)) for j in range(3)]
        for encoding in ('cubic', 'factored', 'cleared'):
            for nonconstant in (False, True):
                cfg = dict(configs[0], period=6, family=family, encoding=encoding,
                    uniform_rows=True, uniform_columns=(family == 'general'),
                    matrix_exponent=None, orbit_exponent=None, mass_floor_exponent=None,
                    rank_two=False, pair_product_cuts=False)
                solver, data = query.build(z3, cfg, include_cuts=False,
                                           require_nonconstant=nonconstant)
                subs = []
                for var in data['variables']:
                    name = str(var)
                    if name in ('a','b','c','d'):
                        value = dict(a=K[1][1],b=K[1][2],c=K[2][1],d=K[2][2])[name]
                    elif name == 'L': value = F(4)
                    elif name == 'T': value = T
                    elif name.startswith('w'): value = c[int(name[1:])]
                    else:
                        kind, time, j = name.split('_')
                        j = int(j)
                        value = q[j] if kind in ('q','z') else inv[j] if kind == 'u' else den[j]
                        assert kind in ('q','z','u','D')
                    subs.append((var,z3.RealVal(f'{value.numerator}/{value.denominator}')))
                evaluated = [z3.simplify(z3.substitute(a,*subs)) for a in solver.assertions()]
                assert all(z3.is_true(x) or z3.is_false(x) for x in evaluated)
                rejected = sum(z3.is_false(x) for x in evaluated)
                assert rejected == int(nonconstant)
                fixed_checks.append(dict(family=family,encoding=encoding,
                    nonconstant_required=nonconstant,false_assertions=rejected))
    for name, value in expected.items():
        assert digest(base/name) == value
    result = dict(status='PASS',started_utc=start,
        stopped_utc=datetime.now(timezone.utc).isoformat(),source_hashes=sources,
        checker_sha256=digest(__file__),z3_version=z3.get_full_version(),
        configurations_built=builds,waiting_workers=len(statuses),
        exact_fixed_ray_checks=fixed_checks,solver_checks_run=0,
        scope='Complete three-source semantic audit accompanies these finite checks. '
              'All20 frozen configs built; twelve exact fixed-ray substitutions checked. '
              'No solver search, checked UNSAT proof or new formal query-client claim.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps({k:result[k] for k in ('status','started_utc','stopped_utc',
        'source_hashes','waiting_workers','solver_checks_run')},indent=2))


if __name__ == '__main__':
    main()
