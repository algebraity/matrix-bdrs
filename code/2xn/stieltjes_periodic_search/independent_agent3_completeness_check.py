#!/usr/bin/env python3
"""Exact controls for the independently read N=p coverage proof; no solver."""
from datetime import datetime, timezone
from fractions import Fraction as F
import hashlib
import json
from pathlib import Path


ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/2xn/stieltjes_periodic_search/AGENT3_FINITE_COMPLETENESS_CHECK.json"


def now():
    return datetime.now(timezone.utc).isoformat()


def nullvector(columns):
    """One nonzero rational null vector, via independent row reduction."""
    rows = [[column[i] for column in columns] for i in range(len(columns[0]))]
    width = len(columns)
    pivots = []
    for col in range(width):
        pivot = next((i for i in range(len(pivots), len(rows)) if rows[i][col]), None)
        if pivot is None:
            continue
        j = len(pivots)
        rows[j], rows[pivot] = rows[pivot], rows[j]
        scale = rows[j][col]
        rows[j] = [x / scale for x in rows[j]]
        for i in range(len(rows)):
            if i != j:
                scale = rows[i][col]
                rows[i] = [a - scale * b for a, b in zip(rows[i], rows[j])]
        pivots.append(col)
        if len(pivots) == len(rows):
            break
    free = next(i for i in range(width) if i not in pivots)
    answer = [F(0)] * width
    answer[free] = F(1)
    for i, pivot in enumerate(pivots):
        answer[pivot] = -rows[i][free]
    assert any(answer)
    assert all(sum(a * column[i] for a, column in zip(answer, columns)) == 0
               for i in range(len(columns[0])))
    return answer


def weighted(columns, weights):
    return [sum(w * column[i] for w, column in zip(weights, columns))
            for i in range(len(columns[0]))]


def evaluate(a, terms, x):
    return (a + sum(b * x / (x + t) for b, t in terms),
            sum(b * t / (x + t) ** 2 for b, t in terms))


def transition(a, terms, rho, x, y):
    value, derivative = evaluate(a, terms, x)
    base = value - x * derivative
    denominator = base + y * (derivative + rho)
    assert base > 0 and denominator > 0
    w = (value ** 2 + rho * x ** 2 * derivative + rho * y * base) / denominator
    assert w > 0
    assert (x - y) * (rho * x + w) * derivative == (w - value) * (value + rho * y)
    return w


def main():
    started = now()
    receipt = json.loads((ROOT / "results/2xn/stieltjes_periodic_search/FINITE_COMPLETENESS_SOURCE_CHECK.json").read_text())
    sources = {}
    for name, expected in receipt["source_hashes"].items():
        actual = hashlib.sha256((ROOT / name).read_bytes()).hexdigest()
        assert actual == expected, name
        sources[name] = actual

    # The arbitrary test word is not asserted to solve any cyclic equations.
    # Elimination preserves its entire response vector, whatever that vector is.
    p = 6
    x = [F(1), F(2), F(3, 2), F(5, 4), F(7, 4), F(3)]
    rho = F(5, 3)
    ratios = [F(i, 3) for i in range(1, 12)]
    columns = [[(1 + k * x[(t - 1) % p]) * (k * x[(t + 1) % p] - rho)
                / (1 + k * x[t]) ** 2 for t in range(p)] + [F(1)]
               for k in ratios]
    weights = [F(i, 66) for i in range(1, 12)]
    target = weighted(columns, weights)
    assert target[-1] == 1
    elimination_steps = 0
    while len(columns) > p + 1:
        h = nullvector(columns)
        assert sum(h) == 0 and any(a > 0 for a in h) and any(a < 0 for a in h)
        tau = min(c / a for c, a in zip(weights, h) if a > 0)
        updated = [c - tau * a for c, a in zip(weights, h)]
        assert all(c >= 0 for c in updated) and any(c == 0 for c in updated)
        keep = [i for i, c in enumerate(updated) if c > 0]
        columns = [columns[i] for i in keep]
        weights = [updated[i] for i in keep]
        assert weighted(columns, weights) == target
        elimination_steps += 1

    a = F(7, 5)
    terms = [(F(2, 3), F(1, 2)), (F(3, 4), F(5, 3)), (F(5, 7), F(9, 4))]
    copies = p - len(terms) + 1
    padded = [(terms[0][0] / copies, terms[0][1])] * copies + terms[1:]
    padded.sort(key=lambda bt: bt[1])
    assert len(padded) == p and all(b > 0 and t > 0 for b, t in padded)
    scale = F(7, 3)
    normalized = [(b / scale, t / scale) for b, t in padded]
    grid = [F(1, 7), F(2, 3), F(1), F(5, 4), F(3), F(11)]
    checks = 0
    for current in grid:
        assert evaluate(a, terms, current) == evaluate(a, padded, current)
        actual_v, actual_d = evaluate(a, padded, current)
        norm_v, norm_d = evaluate(a / scale, normalized, current / scale)
        assert norm_v == actual_v / scale and norm_d == actual_d
        for previous in grid:
            actual = transition(a, terms, rho, current, previous)
            assert actual == transition(a, padded, rho, current, previous)
            norm = transition(a / scale, normalized, rho, current / scale, previous / scale)
            assert norm == actual / scale
            checks += 1

    result = dict(status="PASS", started_utc=started, stopped_utc=now(),
                  arithmetic="Python Fraction; exact integers and rational arithmetic",
                  source_hashes=sources, solver=None, compiler=None, search_workers=0,
                  exact_controls=dict(response_dimension=p + 1, initial_columns=11,
                                      final_columns=len(columns), support_elimination_steps=elimination_steps,
                                      response_and_total_preserved=True,
                                      original_terms=len(terms), padded_terms=len(padded),
                                      rational_transition_padding_and_scaling_controls=checks),
                  control_scope="The support test word is arbitrary and is NOT asserted to be a periodic orbit; these are finite algebra controls for the separately read universal proof.",
                  analytic_scope="N=p mathematical-family coverage for positive finite-column nonconstant scalar p-words, including repeated phases; combined specialized Lean binding pending; no solver result or global convergence.")
    result["verifier_sha256"] = hashlib.sha256(Path(__file__).read_bytes()).hexdigest()
    OUT.write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc", "exact_controls")}))


if __name__ == "__main__":
    main()
