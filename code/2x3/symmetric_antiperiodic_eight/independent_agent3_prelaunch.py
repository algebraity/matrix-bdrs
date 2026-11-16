#!/usr/bin/env python3
"""Independent exact polynomial/input gate; every solver check is prohibited."""
from pathlib import Path
from fractions import Fraction as F
import argparse
import datetime
import hashlib
import importlib.util
import json
import sys

ROOT = Path(__file__).resolve().parents[3]
N = 5


class P:
    def __init__(self, value=0):
        self.c = dict(value) if isinstance(value, dict) else ({(0,)*N: F(value)} if value else {})

    @staticmethod
    def coerce(value):
        return value if isinstance(value, P) else P(value)

    def __add__(self, other):
        out = dict(self.c)
        for e, c in self.coerce(other).c.items():
            out[e] = out.get(e, F(0)) + c
            if not out[e]:
                del out[e]
        return P(out)

    __radd__ = __add__

    def __neg__(self):
        return P({e: -c for e, c in self.c.items()})

    def __sub__(self, other):
        return self + -self.coerce(other)

    def __rsub__(self, other):
        return self.coerce(other) + -self

    def __mul__(self, other):
        out = {}
        for e, c in self.c.items():
            for f, d in self.coerce(other).c.items():
                key = tuple(i+j for i, j in zip(e, f))
                out[key] = out.get(key, F(0)) + c*d
        return P({e: c for e, c in out.items() if c})

    __rmul__ = __mul__

    def __pow__(self, n):
        assert isinstance(n, int) and n >= 0
        out = P(1)
        for _ in range(n):
            out = out*self
        return out


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def run(output):
    started = datetime.datetime.now(datetime.timezone.utc).isoformat()
    query_receipt = json.loads((ROOT/'results/2x3/symmetric_antiperiodic_eight/QUERY_SOURCE_MANIFEST.json').read_text())
    manifest_path = Path(query_receipt['manifest'])
    manifest = json.loads(manifest_path.read_text())
    assert sha(manifest_path) == 'b036cb8a1493fd9666255ed80d475b9242b7b5cf4b697deef8b31977aee1c6fa'
    assert len(manifest['jobs']) == 1 and manifest['budget_seconds'] == 14400
    job = manifest['jobs'][0]
    assert job['kind'] == 'smt2' and job['backend'] == 'native_nlsat_cnf' and job['seed'] == 17
    assert job['variables'] == 5 and job['assertions'] == 13
    before = {p: sha(p) for p in manifest['source_hashes']}
    assert before == manifest['source_hashes'] == query_receipt['files']
    raw = Path(job['input']).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == '89d63ab334fd97e11b9d5d4f341a2513ed5a88a628d8b1fdfe9937941237cdc8'
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    check_calls = 0

    def forbidden(*_args, **_kwargs):
        nonlocal check_calls
        check_calls += 1
        raise AssertionError('Prelaunch audit must never call a solver')

    saved = z3.Solver.check
    z3.Solver.check = forbidden
    try:
        builder = load('agent3_eight_builder', ROOT/'code/2x3/symmetric_antiperiodic_eight/build.py')
        original, data = builder.build(z3, 17)
        assert original.sexpr().encode() == raw
        assertions = list(z3.parse_smt2_string(raw.decode()))
        assert len(assertions) == 13
        # SMT serialization may regroup associative arithmetic nodes. Both
        # forms are checked below by exact rational coefficient convolution.
        variables = ['T', 'd', 'a', 'q', 'p']
        var_index = {v: i for i, v in enumerate(variables)}
        cache = {}

        def poly(expr):
            key = expr.get_id()
            if key in cache:
                return cache[key]
            if z3.is_rational_value(expr):
                result = P(F(expr.numerator_as_long(), expr.denominator_as_long()))
            elif z3.is_const(expr) and expr.decl().kind() == z3.Z3_OP_UNINTERPRETED:
                assert str(expr) in var_index and expr.sort().kind() == z3.Z3_REAL_SORT
                exponent = [0]*N
                exponent[var_index[str(expr)]] = 1
                result = P({tuple(exponent): F(1)})
            else:
                kind = expr.decl().kind()
                args = list(expr.children())
                if kind == z3.Z3_OP_ADD:
                    result = sum((poly(a) for a in args), P())
                elif kind == z3.Z3_OP_MUL:
                    result = P(1)
                    for a in args:
                        result = result*poly(a)
                elif kind == z3.Z3_OP_SUB:
                    result = poly(args[0])
                    for a in args[1:]:
                        result = result-poly(a)
                elif kind == z3.Z3_OP_UMINUS:
                    result = -poly(args[0])
                elif kind == z3.Z3_OP_POWER:
                    exponent = args[1]
                    assert z3.is_rational_value(exponent) and exponent.denominator_as_long() == 1
                    result = poly(args[0])**exponent.numerator_as_long()
                else:
                    raise AssertionError(('Nonpolynomial assertion arithmetic', expr))
            cache[key] = result
            return result

        T, d, a, q, p = [P({tuple(int(i == j) for i in range(N)): F(1)}) for j in range(N)]

        def phase(U, V, Y, R, Z, S):
            # Independently assembled homogeneous pair moments, without emitter imports.
            den = V*V+T*U*V+U*U
            ca = (T*T-2)*V*V+2*T*U*V+2*U*U
            cb = T*V*V+4*U*V+T*U*U
            cc = 2*V*V+2*T*U*V+(T*T-2)*U*U
            g = (Y+R)*(Z-S)*den*den
            h = (U+V)*(U+V)*(ca*Y*Z+cb*(Z*R-Y*S)-cc*R*S)
            return g, h

        pairs = [phase(1, d, 1, p, a, 1), phase(a, 1, 1, d, q, 1),
                 phase(q, 1, a, 1, p, 1), phase(p, 1, q, 1, d, 1)]
        g0, p0 = pairs[0]
        expected = [(d-1, z3.Z3_OP_GT), (d*a-1, z3.Z3_OP_GE), (a-1, z3.Z3_OP_LT),
                    (d*q-1, z3.Z3_OP_GE), (q-d, z3.Z3_OP_LE), (d*p-1, z3.Z3_OP_GE),
                    (p-d, z3.Z3_OP_LE), (T-2, z3.Z3_OP_GT), (T*d-d*d-1, z3.Z3_OP_GT),
                    (p0, z3.Z3_OP_GT)]
        expected.extend((g*p0-g0*h, z3.Z3_OP_EQ) for g, h in pairs[1:])
        degrees, counts = [], []
        for index, (expression, (wanted, kind)) in enumerate(zip(assertions, expected)):
            assert expression.decl().kind() == kind and expression.num_args() == 2
            expanded = poly(expression.arg(0))-poly(expression.arg(1))
            assert expanded.c == wanted.c
            original_expr = original.assertions()[index]
            assert original_expr.decl().kind() == kind
            assert (poly(original_expr.arg(0))-poly(original_expr.arg(1))).c == wanted.c
            degrees.append(max((sum(e) for e in expanded.c), default=0))
            counts.append(len(expanded.c))
        assert max(degrees) <= 13
        factory = load('agent3_eight_native_factory', Path(manifest['cnf_backend']))
        forwarded = factory.make_solver(z3, assertions, job['backend'], 17)
        assert len(forwarded.assertions()) == 13
        assert all(a.eq(b) for a, b in zip(assertions, forwarded.assertions()))
        assert check_calls == 0
    finally:
        z3.Solver.check = saved
    after = {p: sha(p) for p in manifest['source_hashes']}
    assert after == before
    status_path = Path(query_receipt['runtime'])/'status.json'
    status = json.loads(status_path.read_text())
    assert status['stage'] == 'waiting_for_audit' and status['actual_live_workers'] == 0
    record = dict(status='PASS', started_utc=started,
                  stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
                  manifest_sha256=sha(manifest_path), source_hashes=before,
                  source_and_input_hashes_unchanged=True, input_sha256=job['input_sha256'],
                  variable_order=variables, assertions=13,
                  independent_expanded_polynomial_coefficients_identical=True,
                  expanded_degrees=degrees, expanded_term_counts=counts,
                  backend=job['backend'], seed=17, budget_seconds=14400,
                  source_runner_one_uninterrupted_check_unchanged=True,
                  all_assertions_forwarded_AST_identically=True,
                  waiting_status_sha256=sha(status_path), solver_checks=0,
                  worker_launches=0, auditor_sha256=sha(__file__),
                  scope='Sufficient symmetric positive physical anti-eight family only. No feasible tuple, solver verdict, global convergence or builder-to-Lean parser theorem.')
    output.write_text(json.dumps(record, indent=2)+'\n')
    print(json.dumps({k: v for k, v in record.items() if k != 'source_hashes'}, indent=2))


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--output', type=Path, required=True)
    run(parser.parse_args().output)
