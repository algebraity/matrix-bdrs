#!/usr/bin/env python3
"""Read-only prelaunch: build/parse/forward ASTs and exact radical fixtures; zero checks."""
from collections import Counter
from dataclasses import dataclass
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, '/hdd/math/matrix-bdrs-verification/.work/deps')
import z3


def utc():
    return datetime.now(timezone.utc).isoformat()


def module(name, path):
    spec = importlib.util.spec_from_file_location(name, ROOT/path)
    result = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(result)
    return result


@dataclass(frozen=True)
class Radical:
    coefficient: F
    radicand: F


def multiply(a, b):
    if isinstance(a, F) and isinstance(b, F):
        return a*b
    if isinstance(a, F):
        return Radical(a*b.coefficient, b.radicand)
    if isinstance(b, F):
        return Radical(a.coefficient*b, a.radicand)
    assert a.radicand == b.radicand
    return a.coefficient*b.coefficient*a.radicand


def positive(value):
    if isinstance(value, F):
        return value > 0
    assert value.radicand > 0
    return value.coefficient > 0


def evaluate(expr, values):
    if z3.is_rational_value(expr):
        return F(expr.numerator_as_long(), expr.denominator_as_long())
    kind = expr.decl().kind()
    if kind == z3.Z3_OP_UNINTERPRETED:
        assert expr.num_args() == 0
        return values[str(expr)]
    args = [evaluate(a, values) for a in expr.children()]
    if kind == z3.Z3_OP_ADD:
        assert all(isinstance(a, F) for a in args)
        return sum(args, F(0))
    if kind == z3.Z3_OP_SUB:
        assert all(isinstance(a, F) for a in args)
        return args[0]-sum(args[1:], F(0))
    if kind == z3.Z3_OP_UMINUS:
        return -args[0] if isinstance(args[0], F) else Radical(-args[0].coefficient, args[0].radicand)
    if kind == z3.Z3_OP_MUL:
        result = F(1)
        for a in args:
            result = multiply(result, a)
        return result
    if kind == z3.Z3_OP_POWER:
        assert args[1].denominator == 1 and args[1] >= 0
        n = int(args[1])
        if isinstance(args[0], F):
            return args[0]**n
        assert n == 2
        return args[0].coefficient**2*args[0].radicand
    if kind == z3.Z3_OP_EQ:
        return args[0] == args[1]
    if kind in [z3.Z3_OP_GT, z3.Z3_OP_LT]:
        left, right = args if kind == z3.Z3_OP_GT else args[::-1]
        if isinstance(left, F) and isinstance(right, F):
            return left > right
        assert right == 0
        return positive(left)
    raise AssertionError((kind, expr))


def degree(expr):
    if z3.is_rational_value(expr):
        return 0
    kind = expr.decl().kind()
    if kind == z3.Z3_OP_UNINTERPRETED:
        return 1
    args = list(expr.children())
    if kind in [z3.Z3_OP_ADD, z3.Z3_OP_SUB, z3.Z3_OP_UMINUS,
                z3.Z3_OP_EQ, z3.Z3_OP_LT, z3.Z3_OP_GT, z3.Z3_OP_LE, z3.Z3_OP_GE]:
        return max(map(degree, args), default=0)
    if kind == z3.Z3_OP_MUL:
        return sum(map(degree, args))
    if kind == z3.Z3_OP_POWER:
        assert z3.is_rational_value(args[1]) and args[1].denominator_as_long() == 1
        return degree(args[0])*args[1].numerator_as_long()
    raise AssertionError((kind, expr))


def associative_form(expr):
    if z3.is_rational_value(expr):
        return ('rational', expr.numerator_as_long(), expr.denominator_as_long())
    kind = expr.decl().kind()
    if kind == z3.Z3_OP_UNINTERPRETED:
        return ('variable', str(expr))
    children = []
    def collect(node):
        if kind in [z3.Z3_OP_ADD, z3.Z3_OP_MUL] and node.decl().kind() == kind:
            for child in node.children():
                collect(child)
        else:
            children.append(associative_form(node))
    for child in expr.children():
        collect(child)
    return (kind, tuple(children))


def ldl(matrix):
    n = len(matrix)
    L = [[F(i == j) for j in range(n)] for i in range(n)]
    diagonal = []
    for j in range(n):
        pivot = matrix[j][j]-sum(L[j][h]**2*diagonal[h] for h in range(j))
        assert pivot > 0
        diagonal.append(pivot)
        for i in range(j+1, n):
            L[i][j] = (matrix[i][j]-sum(L[i][h]*L[j][h]*diagonal[h] for h in range(j)))/pivot
    assert all(matrix[i][j] == sum(L[i][h]*diagonal[h]*L[j][h] for h in range(n))
               for i in range(n) for j in range(n))
    return L, diagonal


def fixture(word, assertions, data):
    # Independent positive measure, not either coordinator fixture's assumed jets.
    poles = [F(1, 8), F(1, 3), F(1), F(2), F(7), F(23), F(101)]
    raw = list(map(F, [1, 2, 3, 5, 7, 11, 13]))
    masses = [a/sum(raw) for a in raw]
    rho = F(1)
    q = [sum(c/(s+x) for c, s in zip(masses, poles)) for x in word]
    d = [sum(c/(s+x)**2 for c, s in zip(masses, poles)) for x in word]
    order = data['order']
    G0 = [[d[i] if i == j else (q[i]-q[j])/(word[j]-word[i]) for j in order] for i in order]
    G1 = [[q[i]-word[i]*d[i] if i == j else (word[i]*q[i]-word[j]*q[j])/(word[i]-word[j])
           for j in order] for i in order]
    B = [[F(1)]+[q[i] for i in order]]+[[q[i]]+row for i, row in zip(order, G0)]
    values = {'rho': rho}
    values.update({f'x_{i}': word[i] for i in range(1, 6)})
    values.update({f'Q_{i}': q[i] for i in range(6)})
    values.update({f'D_{i}': d[i] for i in range(6)})
    for a in range(6):
        for b in range(a+1, 6):
            values[f'G0_{a}_{b}'] = G0[a][b]
    for prefix, matrix in [('LB', B), ('LH', G1)]:
        unit, diagonal = ldl(matrix)
        for i in range(len(matrix)):
            for j in range(i+1):
                values[f'{prefix}_{i}_{j}'] = Radical(unit[i][j], diagonal[j])
    for i in range(6):
        prev, cur, nex = word[(i-1) % 6], word[i], word[(i+1) % 6]
        values[f'beta_{i}'] = (prev-cur)*(nex+rho*cur)
    assert set(values) == {str(v) for v in data['variables']}
    results = [evaluate(a, values) for a in assertions]
    assert all(isinstance(v, bool) for v in results)
    false = [i for i, answer in enumerate(results) if not answer]
    expected = [i for i, tag in enumerate(data['tags']) if tag == 'phase_equation']
    assert false == expected
    return dict(word=list(map(str, word)), positive_poles=list(map(str, poles)),
                masses=list(map(str, masses)), assigned_variables=len(values),
                exact_rational_LDL_and_symbolic_radical_Cholesky=True,
                all_nonphase_assertions_true=True, only_false_indices=false,
                note='Noncyclic control; six intentionally false phase equations are not a witness.')


def main():
    started = utc()
    receipt = json.loads((ROOT/'results/2xn/strict_hermite_periodic_search/ROOT_PRELAUNCH.json').read_text())
    sha = lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
    sources = {
        receipt['builder']: receipt['builder_sha256'],
        receipt['before_use_proof']: receipt['proof_sha256'],
        'proofs/2xn/strict_hermite_stieltjes_realization/PROOF.md': receipt['strict_realization_proof_sha256'],
        receipt['backend_driver']: receipt['backend_driver_sha256'],
        receipt['input']: receipt['input_sha256'],
    }
    for p, expected in sources.items():
        assert sha(ROOT/p) == expected, p
    builder = module('agent3_strict_hermite_builder', receipt['builder'])
    solver, data = builder.build(z3, seed=receipt['seed'])
    assertions = list(solver.assertions())
    parsed = list(z3.parse_smt2_string((ROOT/receipt['input']).read_text()))
    assert len(assertions) == len(parsed) == 100 and len(data['variables']) == 88
    grouping_differences = sum(not a.eq(b) for a, b in zip(assertions, parsed))
    assert all(a.sexpr() == b.sexpr() for a, b in zip(assertions, parsed))
    assert all(associative_form(a) == associative_form(b) for a, b in zip(assertions, parsed))
    backend = module('agent3_strict_hermite_backend', receipt['backend_driver'])
    startup = json.loads((ROOT/receipt['runtime']/'status.json').read_text())
    forwarded = backend.make_solver(z3, parsed, startup['backend'], receipt['seed'])
    assert all(a.eq(b) for a, b in zip(parsed, forwarded.assertions()))
    assert len(forwarded.assertions()) == 100
    maximum_degree = max(map(degree, assertions))
    assert maximum_degree == 3
    fixtures = [fixture(list(map(F, w)), assertions, data)
                for w in [[1, 3, 10, 18, 6, 2], [1, 4, 16, 32, 8, 2]]]
    for p, expected in sources.items():
        assert sha(ROOT/p) == expected, p
    result = dict(status='PASS read-only prelaunch audit', started_utc=started, stopped_utc=utc(),
                  source_hashes=sources, source_files_checked=len(sources),
                  variables=len(data['variables']), assertions=len(assertions),
                  tags=dict(Counter(data['tags'])), maximum_polynomial_degree=maximum_degree,
                  regenerated_serialized_assertions_identical=True,
                  regenerated_input_associative_AST_identical=True,
                  raw_binary_nary_associative_grouping_differences=grouping_differences,
                  forwarded_backend_AST_identical=True,
                  solver_checks=0, solver_results=None, z3_version=z3.get_full_version(),
                  startup_stage_observed=startup['stage'], fixtures=fixtures,
                  verifier_sha256=sha(Path(__file__)),
                  scope='Sufficient strict-six-distinct-word/SPD witness model only. Independent physical-realization and exact premise certification required for SAT; no singular/repeated-state completeness or solver-result verification.')
    path = ROOT/'results/2xn/strict_hermite_periodic_search/AGENT3_PRELAUNCH.json'
    assert not path.exists()
    path.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: result[k] for k in ['status', 'started_utc', 'stopped_utc', 'variables',
                                          'assertions', 'tags', 'maximum_polynomial_degree',
                                          'solver_checks', 'startup_stage_observed']}, indent=2))


if __name__ == '__main__':
    main()
