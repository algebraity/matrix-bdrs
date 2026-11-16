#!/usr/bin/env python3
"""Independent complete polynomial binding of the nine compact-tail modules.

Parses Lean literal/Horner expressions through a restrictive exact AST.
Raw numerator coefficients are rebuilt by Agent4's pinned convolution
arithmetic, independently of the production formulas or generator.
"""
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[3]
DEST = ROOT / "results/5columns/parametric_quartic_tail"
LEAN = ROOT / "lean/5columns/parametric_quartic_tail"
HELPER = Path(__file__).with_name("audit.py")
assert hashlib.sha256(HELPER.read_bytes()).hexdigest() == "7c876c726ecd399ba415863d7c07dd5d33de48f6308871355b31051f9dc45d46"
spec = importlib.util.spec_from_file_location("agent4_pinned_polynomials", HELPER)
ops = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ops)


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def parse_expression(expression, environment=None):
    environment = {"t": {1: Q(1)}, "u": {1: Q(1)}} | (environment or {})

    def evaluate(node):
        if isinstance(node, ast.Expression):
            return evaluate(node.body)
        if isinstance(node, ast.Constant) and type(node.value) is int:
            return {0: Q(node.value)} if node.value else {}
        if isinstance(node, ast.Name):
            return environment[node.id]
        if isinstance(node, ast.List):
            return [evaluate(item) for item in node.elts]
        if isinstance(node, ast.UnaryOp) and isinstance(node.op, ast.USub):
            return ops.factor(-1, evaluate(node.operand))
        if isinstance(node, ast.BinOp):
            left, right = evaluate(node.left), evaluate(node.right)
            if isinstance(node.op, ast.Add):
                return ops.plus(left, right)
            if isinstance(node.op, ast.Sub):
                return ops.plus(left, ops.factor(-1, right))
            if isinstance(node.op, ast.Mult):
                return ops.times(left, right)
            if isinstance(node.op, ast.Div):
                assert len(right) == 1
                degree, coefficient = next(iter(right.items()))
                return {d - degree: c / coefficient for d, c in left.items()}
            if isinstance(node.op, ast.Pow):
                assert not right or set(right) == {0}
                exponent = right.get(0, Q(0))
                assert exponent.denominator == 1 and exponent >= 0
                return ops.power(left, int(exponent))
        raise AssertionError(ast.dump(node))

    return evaluate(ast.parse(expression.replace("![", "[").replace("^", "**"), mode="eval"))


def definition(path, name):
    text = path.read_text()
    match = re.search(r"(?m)^def " + re.escape(name) + r"\b[^\n]*:=\s*", text)
    assert match, (path, name)
    remainder = text[match.end():]
    if remainder.startswith("!["):
        depth = 0
        for h, char in enumerate(remainder):
            depth += int(char == "[") - int(char == "]")
            if char == "]" and depth == 0:
                return parse_expression(remainder[:h + 1])
        raise AssertionError("unclosed vector")
    return parse_expression(remainder.splitlines()[0])


def main():
    started = datetime.now(timezone.utc).isoformat()
    packet = DEST / "compact_certificate.json"
    d = json.loads(packet.read_text())
    assert sha(packet) == "cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad"
    data_path, raw_path, geometry_path = [LEAN / name for name in
                                         ("CompactData5.lean", "CompactRaw5.lean", "ParametricGeometry5.lean")]
    V, Z = definition(data_path, "V"), definition(geometry_path, "Z")
    expected_V = [{h: Q(c) for h, c in enumerate(row) if c} for row in d["separator_coefficients_ascending"]]
    assert V == expected_V
    assert Z == [{degree: Q(c)} for c, degree in d["scaled_input_monomials"]]
    A = definition(data_path, "A")
    T = definition(data_path, "targetNumerator")
    assert A == {h: Q(c) for h, c in enumerate(d["uniform_moving_polynomial_ascending"]) if c}
    assert T == {h: Q(c) for h, c in enumerate(d["target_numerator_polynomial_ascending"]) if c}
    assert definition(geometry_path, "D") == {h: Q(c) for h, c in enumerate(d["target_denominator_polynomial_ascending"]) if c}
    assert definition(data_path, "shiftedA") == ops.translated(A, 4096)
    assert definition(data_path, "negativeTargetShifted") == ops.translated(ops.factor(-1, T), 4096)
    q, z = definition(geometry_path, "q"), definition(geometry_path, "z")
    assert q == [{1: Q(2)}, {1: Q(1)}, {0: Q(1)}, {1: Q(1, 8)}, {0: Q(1)}]
    assert z == [{2: Q(1)}, {-1: Q(8)}, {1: Q(1, 128)}, {1: Q(4)}, {0: Q(1)}]
    assert all(Z[j] == ops.times({1: Q(128)}, z[j]) for j in range(5))
    forms = []
    for phase in range(4):
        forms.append({tuple(int(h == ((j - phase) % 4 if j < 4 else 4)) for h in range(5)): Z[j]
                      for j in range(5)})
    coefficients = {}
    for phase in range(4):
        weighted = {tuple(int(h == ((j - phase) % 4 if j < 4 else 4)) for h in range(5)): ops.times(Z[j], V[j])
                    for j in range(5)}
        term = weighted
        for other in range(4):
            if other != phase:
                term = ops.seed_times(term, forms[other])
        coefficients = ops.seed_plus(coefficients, term)
    assert len(coefficients) == 70
    basis_path = ROOT / "lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean"
    basis_raw = definition(basis_path, "exponents")
    exponents = [tuple(int(p.get(0, 0)) for p in row) for row in basis_raw]
    assert len(exponents) == 20 and exponents[9] == (1, 1, 1, 1, 0)
    unshifted = definition(raw_path, "unshiftedCoefficients")
    shifted = definition(data_path, "shiftedCoefficients")
    assert len(unshifted) == len(shifted) == 20
    assert unshifted[9] == shifted[9] == {} and coefficients[exponents[9]] != {}
    checked_positions = 0
    for k, e in enumerate(exponents):
        if k == 9:
            continue
        assert unshifted[k] == coefficients[e]
        assert shifted[k] == ops.translated(unshifted[k], 4096)
        assert shifted[k].get(0, 0) > 0 and all(c >= 0 for c in shifted[k].values())
        orbit = {e}
        moving = ops.rotate(e)
        while moving != e:
            orbit.add(moving)
            moving = ops.rotate(moving)
        checked_positions += len(orbit) * (max(unshifted[k]) + 1)
    assert checked_positions == 727
    # Check every repeated explicit polynomial in the per-index proof files.
    ids = set(range(20)) - {9}
    collect_text = (LEAN / "CompactPolynomialCases5.lean").read_text()
    translation_text = (LEAN / "CompactTranslationCases5.lean").read_text()
    signs_text = (LEAN / "CompactSigns5.lean").read_text()
    assert {int(k) for k in re.findall(r"(?m)^lemma collect_(\d+)", collect_text)} == ids
    assert {int(k) for k in re.findall(r"(?m)^lemma translate_(\d+)", translation_text)} == ids
    assert {int(k) for k in re.findall(r"(?m)^lemma positive_(\d+)", signs_text)} == ids
    environments = {f"V{j}": V[j] for j in range(5)} | {f"Z{j}": Z[j] for j in range(5)}
    for k in ids:
        block = re.search(r"(?m)^lemma collect_" + str(k) + r"\b(.*?)(?=\n#print)", collect_text, re.S).group(1)
        line = next(line.strip()[7:] for line in block.splitlines() if line.strip().startswith("change "))
        left, right = line.split("=", 1)
        left = re.sub(r"\(\(V t\) (\d)\)", r"V\1", left)
        left = re.sub(r"\(\(Z t\) (\d)\)", r"Z\1", left)
        left = re.sub(r"\(V t\) (\d)", r"V\1", left)
        left = re.sub(r"\(Z t\) (\d)", r"Z\1", left)
        assert parse_expression(left, environments) == parse_expression(right) == unshifted[k]
        block = re.search(r"(?m)^lemma translate_" + str(k) + r"\b(.*?)(?=\n#print)", translation_text, re.S).group(1)
        line = next(line.strip()[7:] for line in block.splitlines() if line.strip().startswith("change "))
        left, right = line.split("=", 1)
        assert parse_expression(left) == parse_expression(right) == shifted[k]
        block = re.search(r"(?m)^lemma positive_" + str(k) + r"\b(.*?)(?=\n\n)", signs_text, re.S).group(1)
        line = next(line.strip()[11:] for line in block.splitlines() if line.strip().startswith("change 0 < "))
        assert parse_expression(line) == shifted[k]
    assert "(hk : k≠9)" in (LEAN / "CompactCollect5.lean").read_text()
    assert "(hk : k≠9)" in signs_text
    manifests = {}
    for folder in ("cyclic_quartic_square_cone", "square_profile_8_7_0_4", "parametric_quartic_tail"):
        path = ROOT / "results/5columns" / folder / "LEAN_SOURCE_MANIFEST.json"
        manifest = json.loads(path.read_text())
        assert all(sha(ROOT / filename) == digest for filename, digest in manifest["files"].items())
        manifests[folder] = {"sha256": sha(path), "files": len(manifest["files"]),
                             "modules": len(manifest["dependency_order"]), "all_files_match": True}
    record = {"status": "PASS", "started_utc": started,
              "stopped_utc": datetime.now(timezone.utc).isoformat(),
              "arithmetic": "Exact Fraction Laurent/Horner AST evaluation plus independent sparse numerator convolution",
              "columns": 5, "period": 4, "real_region": "t>=4096",
              "noncentral_orbit_polynomials": 19, "translated_weighted_positions": 727,
              "per_case_collect_translation_sign_literals_each_checked": 19,
              "central_zero_placeholders_guarded_and_not_used_as_actual_coefficient": True,
              "V_Z_geometry_uniform_target_literals_all_match": True,
              "manifests": manifests, "solver": None, "solver_variables": 0, "solver_assertions": 0,
              "hashes": {str(path.relative_to(ROOT)): sha(path) for path in
                         [packet, HELPER, basis_path, *sorted(LEAN.glob("*.lean")), Path(__file__)]},
              "scope": "Complete compact-tail polynomial literal/identity and frozen hash audit. Semantic review and independent full Lean rebuild statuses recorded separately."}
    (DEST / "AGENT4_LEAN_POLYNOMIAL_REPLAY.json").write_text(json.dumps(record, indent=2) + "\n")
    print(json.dumps({k: v for k, v in record.items() if k != "hashes"}))


if __name__ == "__main__":
    main()
