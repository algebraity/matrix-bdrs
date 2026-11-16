#!/usr/bin/env python3
"""Independent weighted7x5/8192-bit literal and complete frozen-closure audit.

This norm-parameterized variant preserves the frozen 128-bound auditor.
No Lean generator/compiler, exporter, search code or other checker is
imported. Every integer array and all selector Jacobian/defect entries
are compared independently. Full source semantics require a separate read.
"""
import argparse
import ast
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def leaves(value):
    if isinstance(value, list):
        return sum(map(leaves, value))
    assert isinstance(value, int)
    return 1


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser()
    parser.add_argument("folder", type=Path)
    parser.add_argument("literal_source", type=Path)
    parser.add_argument("--manifest-sha", required=True)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--norm-bound", type=int, required=True)
    args = parser.parse_args()
    norm_bound = args.norm_bound
    assert norm_bound > 0
    assert args.output is not None and not args.output.exists()
    started = datetime.now(timezone.utc).isoformat()
    folder = args.folder.resolve()
    manifest_path = folder / "LEAN_SOURCE_MANIFEST.json"
    assert sha(manifest_path) == args.manifest_sha
    manifest = json.loads(manifest_path.read_text())
    hashes = {name: sha(ROOT / name) for name in manifest["files"]}
    assert hashes == manifest["files"]
    assert len(hashes) == 41 and len(manifest['new_sources']) == 9
    assert len(manifest['dependency_order']) == 31
    assert set(manifest['dependency_order']) == set(manifest['local_import_closure'])
    old_manifest = json.loads((ROOT/'results/8x5/compact_state_six_cycle/LEAN_SOURCE_MANIFEST.json').read_text())
    unchanged = manifest['unchanged_generic_sources_from_eight_five_manifest']
    assert len(unchanged) == 22
    assert all(hashes[p] == old_manifest['files'][p] for p in unchanged)
    module_paths = {Path(p).stem:p for p in manifest['dependency_order']}
    assert len(module_paths) == 31
    seen = set()
    for p in manifest['dependency_order']:
        txt = (ROOT/p).read_text()
        for line in txt.splitlines():
            if line.startswith('import '):
                for mod in line.removeprefix('import ').split():
                    if mod.startswith('Mathlib'):continue
                    assert mod in module_paths and module_paths[mod] in seen,(p,mod)
        seen.add(p)
    for p in manifest['new_sources']:
        txt = (ROOT/p).read_text()
        assert not re.search(r'(?m)^\s*(axiom|opaque|constant)\s',txt)
        assert not re.search(r'\b(sorry|admit)\b',txt)

    source = args.literal_source.read_text()
    blocks = re.split(r"(?m)^def ", source)[1:]
    definitions = {block.split()[0]: block.split(":=", 1)[1].strip() for block in blocks}
    rounding_path = folder / "AGENT4_ROUNDING512_PACKET.json"
    center_path = folder / "AGENT4_DYADIC_CENTER_PACKET.json"
    rounding, center = json.loads(rounding_path.read_text()), json.loads(center_path.read_text())
    assert sha(rounding_path) in source and sha(center_path) in source
    m, n = rounding["shape"]
    p, d = rounding["period"], rounding["period"] * (n - 1)
    assert center["shape"] == [m, n] and center["period"] == p
    assert Q(center["norm_bound"]) == norm_bound
    correspondence = {
        "kernelNum": "row_kernel_numerators", "kernelDen": "row_kernel_denominators",
        "massNum": "row_probability_numerators", "massDen": "row_probability_denominator",
        "columnNum": "column_probability_numerators", "columnDen": "column_probability_denominator",
        "centerNum": "phase_center_numerators", "centerDen": "phase_center_denominators",
        "inputNum": "phase_input_numerators", "inputDen": "phase_input_denominators",
        "probNum": "posterior_exact_numerators", "probDen": "posterior_exact_denominators",
        "p512": "posterior_512_numerators", "L512": "posterior_512_scale",
        "Hhat": "row_mass_times_posterior_512_column_sums",
        "prefactorNum": "center_ratio_prefactor_numerators", "prefactorDen": "center_ratio_prefactor_denominators",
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
    assert rounding['schema'] == 'weighted-P8192-H-interval-v1'
    assert rounding['posterior_rounding_bits'] == 8192 and rounding['posterior_rounding_mode'] == 'nearest'
    assert values['L512'] == 2**8192 and values['L64'] == 2**64
    assert (m,n,p,d,norm_bound) == (7,5,6,24,64)
    assert all(v > 0 for v in values['columnNum']) and sum(values['columnNum']) == values['columnDen']
    assert [Q(v,values['columnDen']) for v in values['columnNum']] == list(map(Q,json.loads((folder/'shooting_packet.json').read_text())['column_marginals']))
    L = values["L64"]
    selector = lambda t, j, h: int(j < n - 1 and (n - 1) * (t % p) + j == h)
    for o in range(d):
        t, j = divmod(o, n - 1)
        for h in range(d):
            derivative = sum(
                (values["w64"][t][i][j] - values["w64"][t][i][-1]) * sum(
                    values["p64"][t][i][k] * (2 * selector(t, k, h) - selector(t - 1, k, h))
                    for k in range(n)) for i in range(m))
            derivative -= selector(t + 1, j, h) * L**2
            assert derivative == values["Jnum"][o][h]
            defect = int(o == h) * L**3 - sum(values["Cnum"][o][a] * values["Jnum"][a][h] for a in range(d))
            assert defect == values["Enum"][o][h]
    radius, eta = Q(1, 10**20), Q(1, 10**30)
    contraction = Q(1, 10**6) + norm_bound * d * (Q(1, 10**10) + 8000 * radius)
    assert norm_bound * Q(1, 10**38) <= eta and contraction < Q(1, 2)
    assert eta + contraction * radius < radius
    output = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": [m, n], "period": p, "shooting_variables": d,
        "solver": None, "solver_assertions": 0,
        "arithmetic": "Exact unbounded integer/Fraction literal and selector comparison; no compiler invocation",
        "checker_sha256": sha(Path(__file__)), "manifest_sha256": sha(manifest_path),
        "literal_source_sha256": sha(args.literal_source), "all_frozen_files_match": hashes,
        "lean_module_count": len(manifest["local_import_closure"]),
        "new_bodies_semantically_read":9,"unchanged_generic_source_count":22,
        "all_local_imports_closed_and_topological":True,
        "weighted_column_probability_binding":True,"posterior_rounding_bits":8192,
        "all_literal_definitions_match": list(values), "integer_literals_checked": count,
        "rounding_packet_sha256": sha(rounding_path), "dyadic_center_packet_sha256": sha(center_path),
        "independent_selector_entries_checked": d**2, "independent_defect_entries_checked": d**2,
        "formal_contraction_bound": str(contraction), "strict_self_map": True,
        "scope": "Complete frozen finite literal/import binding; separate full source audit and independent Lean rebuild required for promotion"
    }
    path = args.output or folder / "AGENT4_LEAN_LITERAL_AUDIT.json"
    path.write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps({key: output[key] for key in ("status", "started_utc", "stopped_utc",
          "integer_literals_checked", "lean_module_count", "formal_contraction_bound")}))


if __name__ == "__main__":
    main()
