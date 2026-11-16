#!/usr/bin/env python3
"""Independently bind all compact12 Lean literals to the audited exact data.

Lean compilation and semantic review remain separate.  The arithmetic
parser accepts only integer/rational/list/option literal expressions.
"""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/12x6/seed_parameter_six_cycle"
LEAN = ROOT / "lean/12x6/seed_parameter_six_cycle"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def evaluate(node):
    if isinstance(node, ast.Expression):
        return evaluate(node.body)
    if isinstance(node, ast.Constant):
        assert node.value is None or type(node.value) is int
        return node.value if node.value is None else Q(node.value)
    if isinstance(node, ast.List):
        return [evaluate(item) for item in node.elts]
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return -evaluate(node.operand)
    if isinstance(node, ast.BinOp):
        left, right = evaluate(node.left), evaluate(node.right)
        if isinstance(node.op, ast.Div):
            return left / right
        if isinstance(node.op, ast.Pow):
            assert right.denominator == 1
            return left ** right.numerator
    raise AssertionError(ast.dump(node))


def literal(filename, name):
    text = (LEAN / filename).read_text()
    line = next(line for line in text.splitlines() if line.startswith("def " + name + " :"))
    value = line.split(":=", 1)[1].strip().replace("![", "[").replace("^", "**")
    value = re.sub(r"\bsome\s+(\d+)", r"\1", value)
    value = re.sub(r"\bnone\b", "None", value)
    return evaluate(ast.parse(value, mode="eval"))


def qtable(value):
    return [list(map(Q, row)) for row in value]


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    model_path, arrays_path, rows_path = [DEST / name for name in
                                         ("rational_newton_certificate.json", "rational_center_data.json",
                                          "rational_row_data.json")]
    model, arrays, rows = [json.loads(p.read_text()) for p in (model_path, arrays_path, rows_path)]
    assert sha(model_path) == "93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee"
    assert arrays["certificate_sha256"] == rows["model_sha256"] == sha(model_path)
    assert rows["center_arrays_sha256"] == sha(arrays_path)
    seeds, masses, q = qtable(model["seed_centers"]), list(map(Q, model["weight_centers"])), list(map(Q, model["q"]))
    assert literal("RationalNewton12.lean", "seedCenter") == seeds
    assert literal("MinorCertificate12.lean", "seedCenterQ") == seeds
    assert literal("RationalNewton12.lean", "weightCenter") == masses
    assert literal("RationalNewton12.lean", "qdata") == q
    assert literal("RationalNewton12.lean", "periods") == [3, 3]
    assert literal("RationalNewton12.lean", "seedControl") == [[None] * 6, [None, 5, 4, 3, None, 2]]
    assert literal("RationalNewton12.lean", "weightControl") == [1, 0]
    radius = Q(model["normalized_parameter_radius"])
    assert literal("RationalNewton12.lean", "radius") == literal("MinorCertificate12.lean", "radiusQ") == radius
    z = [q[(j + 1) % 6]**2 / q[(j + 2) % 6] for j in range(6)]
    alpha = sum(z[j] / q[j] for j in range(6)) / 6
    target = [z[j] / (6 * alpha * q[j]) for j in range(6)]
    assert literal("RationalNewton12.lean", "savedZ") == z
    assert literal("RationalNewton12.lean", "savedAlpha") == alpha
    assert literal("RationalNewton12.lean", "savedTarget") == target
    assert literal("RationalNewton12.lean", "savedColumnFactor") == [q[(j + 1) % 6] for j in range(6)]
    assert literal("RationalNewton12.lean", "savedInitialV") == [q[(j + 1) % 6] / q[(j + 2) % 6] for j in range(6)]
    posteriors = [[list(map(Q, rows["rows"][6 * b + s]["probabilities"])) for s in range(6)] for b in range(2)]
    assert literal("PosteriorTable12.lean", "centerPTable") == posteriors
    C = literal("CenterPacket12.lean", "C")
    D = literal("CenterPacket12.lean", "D")
    assert C == qtable(arrays["C"]) == qtable(model["rational_preconditioner"])
    assert literal("CenterPacket12.lean", "J₀") == qtable(arrays["J0"])
    assert literal("CenterPacket12.lean", "F₀") == list(map(Q, arrays["F0"]))
    assert all(sum(D[i][k] * C[k][j] for k in range(6)) == int(i == j)
               for i in range(6) for j in range(6))
    assert literal("MinorCertificate12.lean", "rowOffset") == [0, 6]
    columns = literal("MinorCertificate12.lean", "minorColumn")
    kernel = [[seeds[b][(j - s) % 6] for j in range(6)] for b in range(2) for s in range(6)]
    gaps = 0
    for i in range(12):
        for k in range(12):
            j = columns[i][k]
            assert j.denominator == 1 and 0 <= j < 6
            if i == k:
                continue
            j = int(j)
            a, b = kernel[i][j] * kernel[k][0], kernel[i][0] * kernel[k][j]
            assert a * (1 + radius)**2 < b * (1 - radius)**2 or b * (1 + radius)**2 < a * (1 - radius)**2
            gaps += 1
    assert gaps == 132
    record = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "method": "Independent restrictive Python AST evaluator of every Lean rational/list/option literal",
              "arithmetic": "Unbounded exact Fraction", "shape": [12, 6], "period": 6,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "posterior_entries": 72, "F0_entries": 6, "J0_entries": 36,
              "C_entries": 36, "inverse_entries": 36, "inverse_identities": 36,
              "ordered_uniform_minor_gaps": 132,
              "data_hashes": {str(p.relative_to(ROOT)): sha(p) for p in (model_path, arrays_path, rows_path)},
              "source_hashes": {str(p.relative_to(ROOT)): sha(p) for p in sorted(LEAN.glob("*.lean"))},
              "auditor_sha256": sha(Path(__file__)),
              "scope": "Literal data binding and independently checked arithmetic. Source semantics audited separately; compilation/final frozen manifest status is independent."}
    (DEST / "AGENT4_LEAN_LITERAL_REPLAY.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps(record))


if __name__ == "__main__":
    main()
