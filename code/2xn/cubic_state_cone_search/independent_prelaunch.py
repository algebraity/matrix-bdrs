#!/usr/bin/env python3
"""Independent exact necessary-cone input audit; never calls solver.check()."""
import argparse
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
from itertools import product
import json
from pathlib import Path
import sys


def sha(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()


def load(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    builder_path = Path('code/2xn/cubic_state_cone_search/build.py')
    backend_path = Path('code/general/solver_backend_compare_cnf.py')
    input_path = Path('.work/backend-queries-20261116-1553/cubic-state-p6.smt2')
    runtime = Path('.work/two-row-cubic-state-p6-20261116-1553')
    expected = {
        str(builder_path): 'ebe5a8072b9ae5edb7448007a2be8d12c6760884022204320b7dea56bcb1ce6e',
        str(backend_path): '8988b584c388b97e2ab5efc7c53042341458054a27328be43d0b2ce344d6b881',
        str(input_path): '35da684dd434065e9ee7af48438c9c6b019960de577ac431c438d144fa751167',
    }
    assert all(sha(path) == digest for path, digest in expected.items())
    helper_path = Path('code/2xn/strict_hermite_periodic_search/independent_prelaunch.py')
    assert sha(helper_path) == '9a979d26c904b214a80158965a5ec1d501b5d2abff5b091d407acaeaffe3ac4b'
    helper = load('a4_cone_polynomial', helper_path)
    sturm_path = Path('code/2xn/cubic_crossing_test/independent_sturm_audit.py')
    assert sha(sturm_path) == 'b03dc370df20ab67d1a2365993fb13cad5aa3132bbb20a2f6fe63998cb856bc6'
    sturm = load('a4_cone_sturm', sturm_path)
    builder = load('a4_cone_builder', builder_path)
    backend = load('a4_cone_backend', backend_path)
    original, data = builder.build(z3, seed=17)
    raw = input_path.read_bytes()
    assert raw == original.sexpr().encode()
    parsed = z3.parse_smt2_string(raw.decode())
    assert [str(v) for v in data['variables']] == ['b', 'c', 'd', 'e', 'f', 'rho']
    assert len(parsed) == 30 and len(data['phase_pairs']) == 15

    def canonical(expression):
        op = expression.decl().kind()
        if op in (z3.Z3_OP_OR, z3.Z3_OP_AND, z3.Z3_OP_NOT):
            return op, tuple(canonical(c) for c in expression.children())
        assert op in (z3.Z3_OP_EQ, z3.Z3_OP_DISTINCT, z3.Z3_OP_GT,
                      z3.Z3_OP_LT, z3.Z3_OP_GE, z3.Z3_OP_LE)
        assert expression.num_args() == 2
        poly = helper.plus(helper.polynomial(z3, expression.arg(0)),
                           {term: -value for term, value in helper.polynomial(z3, expression.arg(1)).items()})
        return op, tuple(sorted(poly.items()))

    assert [canonical(a) for a in original.assertions()] == [canonical(a) for a in parsed]

    def degree(expression):
        op = expression.decl().kind()
        if op in (z3.Z3_OP_AND, z3.Z3_OP_OR, z3.Z3_OP_NOT):
            return max(map(degree, expression.children()))
        _, terms = canonical(expression)
        return max([sum(power for _, power in monomial) for monomial, _ in terms] + [0])

    assert max(map(degree, parsed)) <= 14
    native = backend.make_solver(z3, parsed, 'native_nlsat_cnf', 17)
    assert len(native.assertions()) == 30 and all(a.eq(b) for a, b in zip(parsed, native.assertions()))
    k = z3.Real('independent_k')
    for record in data['phase_pairs']:
        t, u = record['phases']
        y, x, z = [data['states'][i % 6] for i in (t - 1, t, t + 1)]
        v, other, w = [data['states'][i % 6] for i in (u - 1, u, u + 1)]
        left = (1 + k * y) * (k * z - data['rho']) * (1 + k * other) ** 2
        right = (1 + k * v) * (k * w - data['rho']) * (1 + k * x) ** 2
        claimed = k * sum(c * k ** j for j, c in enumerate(record['coefficients']))
        assert helper.polynomial(z3, left - right) == helper.polynomial(z3, claimed)
    for coefficients in product(range(-3, 4), repeat=4):
        expected_truth = not any(coefficients) or sturm.positive_odd_roots(list(map(F, coefficients))) > 0
        assertion = builder.crosses_or_zero(z3, list(map(z3.RealVal, coefficients)))
        value = z3.simplify(assertion)
        assert z3.is_true(value) == expected_truth and (z3.is_true(value) or z3.is_false(value))
    fixtures = []
    for word in [[1, 5, 27, 81, 9, 2], [1, 7, 31, 90, 12, 3], [1, 2, 6, 6, 3, 1]]:
        for rho in [F(1, 512), F(1)]:
            substitutions = [(variable, z3.RealVal(str(value))) for variable, value in
                             zip(data['variables'], list(map(F, word[1:])) + [rho])]
            answers = [z3.simplify(z3.substitute(a, *substitutions)) for a in parsed]
            assert all(z3.is_true(a) or z3.is_false(a) for a in answers)
            assert all(z3.is_true(a) for a in answers[:12])
            rejected_pairs = [list(data['phase_pairs'][i]['phases'])
                              for i, value in enumerate(answers[15:]) if z3.is_false(value)]
            assert rejected_pairs
            fixtures.append(dict(word=word, rho=str(rho),
                                 permitted_endpoint_repeats=word[0] == word[5] and word[2] == word[3],
                                 positivity_and_weak_endpoint_order_pass=True,
                                 rejected_phase_pairs=rejected_pairs,
                                 scope='Abstract nonphysical controls only'))
    status = json.loads((runtime / 'status.json').read_text())
    sources = {str(path.resolve()): sha(path) for path in (backend_path, input_path)}
    assert status['stage'] == 'waiting_for_audit' and status['backend'] == 'native_nlsat_cnf' and status['seed'] == 17
    assert status['source_hashes'] == sources
    result = dict(status='PASS', started_utc=started, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  source_hashes=sources, builder_sha256=sha(builder_path), auditor_sha256=sha(__file__),
                  before_use_proof_sha256=sha('proofs/2xn/cubic_state_cone_search/PROOF.md'),
                  variables=6, assertions=30, polynomial_degree_upper_bound=14,
                  exact_input_builder_bytes=True, exact_polynomial_roundtrip=True,
                  exact_AST_forwarding=True, symbolic_pair_clearing_identities=15,
                  independent_Sturm_boolean_controls=2401, fixtures=fixtures,
                  solver_checks_run=0,
                  scope='Necessary normalized physical-six-word cone only; SAT is an abstract survivor, not a physical cycle. UNSAT remains unverified without checked proof and formal query binding.')
    assert not args.out.exists()
    args.out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
