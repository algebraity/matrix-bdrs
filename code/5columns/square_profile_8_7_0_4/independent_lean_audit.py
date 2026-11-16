#!/usr/bin/env python3
"""Bind the integer SOS Lean literals to the independently audited packet.

Only a restrictive exact AST evaluator is used.  Monomial coefficients
are matched by full cyclic exponent orbit, not by catalogue row number.
"""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/square_profile_8_7_0_4"
SOURCE = ROOT / "lean/5columns/square_profile_8_7_0_4/IntegerProfile5.lean"
BASIS = ROOT / "lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean"
PERM = ROOT / "lean/5columns/partial_rotation_polynomial_separator/PartialRotation5.lean"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def exact(node):
    if isinstance(node, ast.Expression):
        return exact(node.body)
    if isinstance(node, ast.Constant) and type(node.value) is int:
        return Q(node.value)
    if isinstance(node, ast.List):
        return [exact(item) for item in node.elts]
    if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
        return -exact(node.operand)
    if isinstance(node, ast.BinOp) and isinstance(node.op, ast.Div):
        return exact(node.left) / exact(node.right)
    raise AssertionError(ast.dump(node))


def literal(path, name):
    text = path.read_text()
    match = re.search(r"(?m)^def " + re.escape(name) + r"\s*:[^\n]*:=\s*", text)
    assert match, (path, name)
    expression = text[match.end():]
    assert expression.startswith("![")
    depth = 0
    for h, char in enumerate(expression):
        depth += int(char == "[") - int(char == "]")
        if char == "]" and depth == 0:
            return exact(ast.parse(expression[:h + 1].replace("![", "["), mode="eval"))
    raise AssertionError("unterminated literal")


def orbit(e):
    return {tuple(e[(j - k) % 4] for j in range(4)) + (e[4],) for k in range(4)}


def main():
    started = datetime.now(timezone.utc).isoformat()
    packet = DEST / "integer_witness.json"
    d = json.loads(packet.read_text())
    assert sha(packet) == "19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d"
    for name, key in (("q", "q"), ("c", "c"), ("Z", "Z"), ("Y", "separator")):
        assert literal(SOURCE, name) == list(map(Q, d[key]))
    q, z = literal(SOURCE, "q"), literal(SOURCE, "z")
    assert z == [q[1]**2/q[2], q[2]**2/q[3], q[3]**2/q[0], q[0]**2/q[1], q[4]]
    assert literal(SOURCE, "Z") == [16 * value for value in z]
    exponents = literal(BASIS, "exponents")
    multiplicities = literal(BASIS, "multiplicity")
    alpha = literal(SOURCE, "alpha")
    packet_monomials = {min(orbit(tuple(term["exponents"]))): term["weight"] for term in d["monomial_orbits"]}
    assert len(exponents) == len(multiplicities) == len(alpha) == len(packet_monomials) == 20
    for e, repeated, coefficient in zip(exponents, multiplicities, alpha):
        assert len(e) == 5 and all(v.denominator == 1 and v >= 0 for v in e) and sum(e) == 4
        assert repeated == Q(4, len(orbit(e)))
        assert coefficient == packet_monomials[min(orbit(e))] > 0
    assert literal(SOURCE, "weights") == [Q(term["weight"]) for term in d["squares"]]
    assert literal(SOURCE, "beta") == [list(map(Q, term["beta"])) for term in d["squares"]]
    assert literal(SOURCE, "left") == [Q(term["pair"][0]) for term in d["squares"]]
    assert literal(SOURCE, "right") == [Q(term["pair"][1]) for term in d["squares"]]
    idx, back = literal(PERM, "idx"), literal(PERM, "back")
    assert idx == [[Q((j - k) % 4 if j < 4 else 4) for j in range(5)] for k in range(4)]
    assert back == [[Q((j + k) % 4 if j < 4 else 4) for j in range(5)] for k in range(4)]
    phase = lambda vector, k, j: vector[int(back[k % 4][j])]
    for k in range(4):
        for j in range(5):
            assert phase(z, k, j) == phase(q, k + 1, j)**2 / phase(q, k + 2, j)
    result = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "arithmetic": "Restrictive exact AST parser and Fraction cyclic exponent matching",
              "columns": 5, "period": 4, "monomial_weights": 20,
              "raw_square_weights": 7, "square_exponent_entries": 35,
              "all_orbit_multiplicities_match_distinct_orbits": True,
              "phase_recurrence_coordinate_identities": 20,
              "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(p.relative_to(ROOT)): sha(p) for p in
                         (packet, SOURCE, BASIS, PERM,
                          ROOT / "lean/5columns/cyclic_quartic_square_cone/SquareCone5.lean", Path(__file__))},
              "scope": "Complete literal match and phase convention audit; semantic review and frozen-source full compilation/rebuild are separate statuses."}
    (DEST / "AGENT4_LEAN_LITERAL_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result))


if __name__ == "__main__":
    main()
