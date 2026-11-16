#!/usr/bin/env python3
"""Exact input/fixture audit of the strict witness query; no solver checks."""
import argparse
from collections import Counter
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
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


def plus(a, b):
    out = dict(a)
    for term, coefficient in b.items():
        out[term] = out.get(term, F(0)) + coefficient
        if not out[term]:
            del out[term]
    return out


def times(a, b):
    out = {}
    for left, av in a.items():
        for right, bv in b.items():
            powers = Counter(dict(left))
            powers.update(dict(right))
            term = tuple(sorted(powers.items()))
            out[term] = out.get(term, F(0)) + av * bv
    return {term: value for term, value in out.items() if value}


def polynomial(z3, expression):
    if z3.is_rational_value(expression):
        value = expression.as_fraction()
        return {(): value} if value else {}
    children = expression.children()
    op = expression.decl().kind()
    if op == z3.Z3_OP_UNINTERPRETED:
        assert not children
        return {((str(expression), 1),): F(1)}
    if op == z3.Z3_OP_TO_REAL:
        return polynomial(z3, children[0])
    if op == z3.Z3_OP_UMINUS:
        return {key: -value for key, value in polynomial(z3, children[0]).items()}
    if op == z3.Z3_OP_POWER:
        exponent = children[1].as_fraction()
        assert exponent.denominator == 1 and exponent >= 0
        out = {(): F(1)}
        for _ in range(int(exponent)):
            out = times(out, polynomial(z3, children[0]))
        return out
    assert op in (z3.Z3_OP_ADD, z3.Z3_OP_SUB, z3.Z3_OP_MUL)
    out = {(): F(1)} if op == z3.Z3_OP_MUL else {}
    for index, child in enumerate(children):
        value = polynomial(z3, child)
        if op == z3.Z3_OP_SUB and index:
            value = {key: -coefficient for key, coefficient in value.items()}
        out = times(out, value) if op == z3.Z3_OP_MUL else plus(out, value)
    return out


def clause(z3, expression):
    op = expression.decl().kind()
    assert op in (z3.Z3_OP_EQ, z3.Z3_OP_GT, z3.Z3_OP_LT)
    assert expression.num_args() == 2
    return op, plus(polynomial(z3, expression.arg(0)),
                    {key: -value for key, value in polynomial(z3, expression.arg(1)).items()})


def ldl(matrix):
    n = len(matrix)
    unit = [[F(i == j) for j in range(n)] for i in range(n)]
    diagonal = []
    assert all(matrix[i][j] == matrix[j][i] for i in range(n) for j in range(n))
    for j in range(n):
        pivot = matrix[j][j] - sum(unit[j][k] ** 2 * diagonal[k] for k in range(j))
        assert pivot > 0
        diagonal.append(pivot)
        for i in range(j + 1, n):
            unit[i][j] = (matrix[i][j] - sum(unit[i][k] * unit[j][k] * diagonal[k]
                                          for k in range(j))) / pivot
    assert all(matrix[i][j] == sum(unit[i][k] * diagonal[k] * unit[j][k]
                                   for k in range(n)) for i in range(n) for j in range(n))
    return unit, diagonal


def sign_at(poly, assignments, radicands):
    """Reduce square-root factors symbolically; no floating/algebraic approximations."""
    terms = {}
    for monomial, coefficient in poly.items():
        roots = Counter()
        for name, power in monomial:
            rational, radical = assignments[name]
            coefficient *= rational ** power
            if radical is not None:
                roots[radical] += power
        remaining = []
        for radical, power in sorted(roots.items()):
            assert radicands[radical] > 0
            coefficient *= radicands[radical] ** (power // 2)
            if power % 2:
                remaining.append(radical)
        key = tuple(remaining)
        terms[key] = terms.get(key, F(0)) + coefficient
    terms = {key: coefficient for key, coefficient in terms.items() if coefficient}
    assert len(terms) <= 1, terms
    if not terms:
        return 0
    value = next(iter(terms.values()))
    return 1 if value > 0 else -1


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--out', type=Path, required=True)
    args = ap.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
    import z3
    builder_path = Path('code/2xn/strict_hermite_periodic_search/build.py')
    backend_path = Path('code/general/solver_backend_compare_cnf.py')
    input_path = Path('.work/backend-queries-20261116-1535/strict-hermite-p6.smt2')
    runtime = Path('.work/two-row-strict-hermite-p6-20261116-1535')
    expected = {
        str(builder_path): 'b27684cb9937946b155e0ea588b14f0531bc3af53fe8a6746711bf05161e843d',
        str(backend_path): '8988b584c388b97e2ab5efc7c53042341458054a27328be43d0b2ce344d6b881',
        str(input_path): '80bd8a418dbd2c13094ad5f669d33af0328d019ca5f17b8de00af17a3ec8f4ef',
    }
    assert all(sha(path) == value for path, value in expected.items())
    builder = load('strict_hermite_builder_a4', builder_path)
    backend = load('strict_hermite_backend_a4', backend_path)
    original, data = builder.build(z3, seed=17)
    raw = input_path.read_bytes()
    assert raw == original.sexpr().encode()
    parsed = z3.parse_smt2_string(raw.decode())
    assert len(data['variables']) == 88 and len(parsed) == 100
    assert data['order'] == [0, 5, 1, 4, 2, 3]
    canonical = [clause(z3, assertion) for assertion in parsed]
    assert canonical == [clause(z3, assertion) for assertion in original.assertions()]
    assert max(sum(power for _, power in monomial) for _, poly in canonical for monomial in poly) == 3
    counts = Counter(data['tags'])
    assert counts == dict(positive=19, word_order=5, divided_difference=15,
                          cholesky=49, phase_beta=6, phase_equation=6)
    positive_names = {str(a.arg(0)) for a, tag in zip(parsed, data['tags']) if tag == 'positive'}
    expected_positive = {'rho'} | {f'x_{i}' for i in range(1, 6)}
    expected_positive |= {f'LB_{i}_{i}' for i in range(7)} | {f'LH_{i}_{i}' for i in range(6)}
    assert positive_names == expected_positive
    native = backend.make_solver(z3, parsed, 'native_nlsat_cnf', 17)
    assert len(native.assertions()) == 100 and all(a.eq(b) for a, b in zip(parsed, native.assertions()))
    records = []
    poles = list(map(F, [1, 3, 11, 37, 131, 521, 2053]))
    raw_mass = list(map(F, [1, 2, 3, 5, 7, 11, 13]))
    masses = [value / sum(raw_mass) for value in raw_mass]
    for word, rho in [([1, 5, 27, 81, 9, 2], F(1, 3)),
                      ([1, 7, 31, 90, 12, 3], F(17))]:
        x = list(map(F, word))
        q = [sum(c / (s + value) for c, s in zip(masses, poles)) for value in x]
        derivative = [sum(c / (s + value) ** 2 for c, s in zip(masses, poles)) for value in x]
        order = [0, 5, 1, 4, 2, 3]
        gram0 = [[sum(c / ((s + x[i]) * (s + x[j])) for c, s in zip(masses, poles))
                  for j in order] for i in order]
        gram1 = [[sum(c * s / ((s + x[i]) * (s + x[j])) for c, s in zip(masses, poles))
                  for j in order] for i in order]
        B = [[F(1)] + [q[i] for i in order]] + [[q[i]] + gram0[a] for a, i in enumerate(order)]
        l_b, d_b = ldl(B)
        l_h, d_h = ldl(gram1)
        radicands = {('LB', i): value for i, value in enumerate(d_b)}
        radicands.update({('LH', i): value for i, value in enumerate(d_h)})
        assignments = {}
        for variable in data['variables']:
            name = str(variable)
            root = None
            if name == 'rho':
                value = rho
            elif name.startswith('x_'):
                value = x[int(name[2:])]
            elif name.startswith('Q_'):
                value = q[int(name[2:])]
            elif name.startswith('D_'):
                value = derivative[int(name[2:])]
            elif name.startswith('G0_'):
                _, a, b = name.split('_')
                value = gram0[int(a)][int(b)]
            elif name.startswith('beta_'):
                i = int(name[5:])
                value = (x[i - 1] - x[i]) * (x[(i + 1) % 6] + rho * x[i])
            else:
                prefix, i, j = name.split('_')
                assert prefix in ('LB', 'LH')
                i, j = int(i), int(j)
                value = (l_b if prefix == 'LB' else l_h)[i][j]
                root = (prefix, j)
            assignments[name] = value, root
        failed = []
        for index, (op, poly) in enumerate(canonical):
            sign = sign_at(poly, assignments, radicands)
            accepted = sign == 0 if op == z3.Z3_OP_EQ else sign > 0 if op == z3.Z3_OP_GT else sign < 0
            if not accepted:
                failed.append(index)
                assert data['tags'][index] == 'phase_equation'
        assert failed == [89, 91, 93, 95, 97, 99]
        records.append(dict(word=word, rho=str(rho), poles=list(map(str, poles)),
                            column_masses=list(map(str, masses)),
                            exact_positive_Gram_and_all_nonphase_clauses=True,
                            only_false_indices=failed, radical_evaluation='Exact symbolic square reduction'))
    waiting = json.loads((runtime / 'status.json').read_text())
    sources = {str(path.resolve()): sha(path) for path in (backend_path, input_path)}
    assert waiting['stage'] == 'waiting_for_audit' and waiting['backend'] == 'native_nlsat_cnf' and waiting['seed'] == 17
    assert waiting['source_hashes'] == sources
    result = dict(status='PASS', started_utc=started, stopped_utc=datetime.now(timezone.utc).isoformat(),
                  source_hashes=sources, builder_sha256=sha(builder_path), auditor_sha256=sha(__file__),
                  before_use_proof_sha256=sha('proofs/2xn/strict_hermite_periodic_search/PROOF.md'),
                  strict_realization_proof_sha256=sha('proofs/2xn/strict_hermite_stieltjes_realization/PROOF.md'),
                  variables=88, assertions=100, maximum_polynomial_degree=3, clause_counts=dict(counts),
                  exact_input_builder_bytes=True, exact_commutative_polynomial_roundtrip=True,
                  exact_AST_forwarding=True, unrestricted_beta_and_offdiagonal_signs=True,
                  fixtures=records, solver_checks_run=0,
                  scope='Strict six-distinct-word/SPD sufficient witness encoding only. No periodic feasibility, verified UNSAT, singular completeness, global convergence, or physical counterexample claim.')
    assert not args.out.exists()
    args.out.parent.mkdir(parents=True, exist_ok=True)
    args.out.write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
