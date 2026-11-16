#!/usr/bin/env python3
"""Compare frozen Lean literals and selectors against independently audited packets.

No generator, production checker, search module, or Lean compiler is imported.
The semantic audit is recorded separately; this script checks every literal,
the full import-manifest hashes, and the integer center derivative product.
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
FOLDER = ROOT / "results/12x5/compact_state_six_cycle"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def leaves(value):
    if isinstance(value, list):
        return sum(leaves(entry) for entry in value)
    assert isinstance(value, int)
    return 1


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    manifest_path = FOLDER / "LEAN_SOURCE_MANIFEST.json"
    assert sha(manifest_path) == "d0a30016b257e6b33629774afbe95e4a8bf16dde804364d13ed85f15e5b33ed6"
    manifest = json.loads(manifest_path.read_text())
    hashes = {name: sha(ROOT / name) for name in manifest["files"]}
    assert hashes == manifest["files"] and len(hashes) == 38
    path = ROOT / "lean/12x5/compact_state_six_cycle/CompactFiveData.lean"
    source = path.read_text()
    blocks = re.split(r"(?m)^def ", source)[1:]
    definitions = {block.split()[0]: block.split(":=", 1)[1].strip() for block in blocks}
    rounding_path = FOLDER / "AGENT4_ROUNDING512_PACKET.json"
    center_path = FOLDER / "AGENT4_DYADIC_CENTER_PACKET.json"
    assert sha(rounding_path) == "fe1e9013a113bcf9b93c319ff24047a51e7c4e7d9cbbbee0901bd089ef9117ba"
    assert sha(center_path) == "64625b66e437515ab192e65f677b010d7cc1cc78f180fdd314f8cfdec96ef575"
    rounding = json.loads(rounding_path.read_text())
    center = json.loads(center_path.read_text())
    correspondence = {
        "kernelNum": "row_kernel_numerators", "kernelDen": "row_kernel_denominators",
        "massNum": "row_probability_numerators", "massDen": "row_probability_denominator",
        "centerNum": "phase_center_numerators", "centerDen": "phase_center_denominators",
        "inputNum": "phase_input_numerators", "inputDen": "phase_input_denominators",
        "probNum": "posterior_exact_numerators", "probDen": "posterior_exact_denominators",
        "p512": "posterior_512_numerators", "L512": "posterior_512_scale",
        "Hhat": "row_mass_times_posterior_512_column_sums",
        "prefactorNum": "center_ratio_prefactor_numerators",
        "prefactorDen": "center_ratio_prefactor_denominators",
        "p64": "posterior_64_row_numerators", "w64": "posterior_64_column_numerators",
        "L64": "posterior_64_scale", "slack64": "posterior_64_error_integer_slack",
        "decimal": "center_ratio_defect_denominator",
    }
    values, count = {}, 0
    for name, key in correspondence.items():
        values[name] = ast.literal_eval(definitions[name].replace("![", "["))
        assert values[name] == rounding[key], name
        count += leaves(values[name])
    for name, key in (("Cnum", "preconditioner_numerators"),
                      ("Jnum", "jacobian_numerators"), ("Enum", "defect_numerators")):
        values[name] = ast.literal_eval(definitions[name].replace("![", "["))
        assert values[name] == center[key], name
        count += leaves(values[name])

    # Direct selector evaluation, distinct from the phase-block expression used
    # by the independent packet exporter. The anchor selectors are absent.
    scale = values["L64"]
    selector = lambda t, j, h: int(j < 4 and 4 * (t % 6) + j == h)
    for o in range(24):
        t, j = divmod(o, 4)
        for h in range(24):
            derivative = sum(
                (values["w64"][t][i][j] - values["w64"][t][i][4]) * sum(
                    values["p64"][t][i][k] *
                    (2 * selector(t, k, h) - selector(t - 1, k, h))
                    for k in range(5)) for i in range(12))
            derivative -= selector(t + 1, j, h) * scale**2
            assert derivative == values["Jnum"][o][h]
            defect = int(o == h) * scale**3 - sum(
                values["Cnum"][o][a] * values["Jnum"][a][h] for a in range(24))
            assert defect == values["Enum"][o][h]
    # The formal entry bound pays the full twenty-four-column row sum.
    radius, eta = Q(1, 10**20), Q(1, 10**30)
    contraction = Q(1, 10**6) + 128 * 24 * (Q(1, 10**10) + 8000 * radius)
    assert contraction == Q(63828137, 48828125000000)
    assert 128 * Q(1, 10**38) <= eta
    assert contraction < Q(1, 2) and eta + contraction * radius < radius
    output = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [12, 5], "period": 6, "shooting_variables": 24,
        "solver": None, "solver_assertions": 0,
        "arithmetic": "Exact unbounded integer and Fraction arithmetic; no compiler invocation",
        "checker_sha256": sha(Path(__file__)), "manifest_sha256": sha(manifest_path),
        "all_frozen_files_match": hashes, "lean_module_count": 31,
        "all_literal_definitions_match": list(values), "integer_literals_checked": count,
        "rounding_packet_sha256": sha(rounding_path), "dyadic_center_packet_sha256": sha(center_path),
        "independent_selector_entries_checked": 576, "independent_defect_entries_checked": 576,
        "formal_contraction_bound": str(contraction), "strict_self_map": True,
        "scope": "Full frozen-literal/import binding. Semantic source audit and independently rebuilt Lean top are separate records; no new numerical root or stability conclusion."
    }
    out = FOLDER / "AGENT4_LEAN_LITERAL_AUDIT.json"
    out.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({key: output[key] for key in ("status", "started_utc", "stopped_utc",
          "integer_literals_checked", "lean_module_count", "formal_contraction_bound")}))


if __name__ == "__main__":
    main()
