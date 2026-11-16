#!/usr/bin/env python3
"""Export an exact row-probability form of the compact18 root function."""
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
spec = importlib.util.spec_from_file_location("rational_root", Path(__file__).with_name("rational_newton.py"))
root = importlib.util.module_from_spec(spec)
spec.loader.exec_module(root)


def main():
    sys.set_int_max_str_digits(0)
    source = ROOT / "results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json"
    data = json.loads(source.read_text())
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights, q = [list(map(Q, data[key])) for key in ("weight_centers", "q")]
    controls = data["controls"]
    z = [q[(j + 1) % 6] ** 2 / q[(j + 2) % 6] for j in range(6)]
    ratios = [z[j] / q[j] for j in range(6)]
    target = [v / sum(ratios) for v in ratios]
    seed_control = {(b, h): index for index, (kind, b, h) in enumerate(controls) if kind == "seed"}
    mass_control = {b: index for index, (kind, b, h) in enumerate(controls) if kind == "weight"}
    rows = []
    for b, seed in enumerate(seeds):
        for shift in range(len(seed)):
            raw = [seed[(j - shift) % len(seed)] * z[j] for j in range(6)]
            probabilities = [v / sum(raw) for v in raw]
            assert min(probabilities) > 0 and sum(probabilities) == 1
            rows.append({"block": b, "shift": shift, "mass_center": weights[b] / len(seed),
                         "mass_control": mass_control.get(b), "probabilities": probabilities,
                         "cell_controls": [seed_control.get((b, (j - shift) % len(seed))) for j in range(6)]})
    F = [sum(row["mass_center"] * row["probabilities"][j] for row in rows) - target[j] for j in range(6)]
    J = [[Q(0)] * 6 for _ in range(6)]
    for row in rows:
        for h in range(6):
            selected_mass = sum(v for v, tag in zip(row["probabilities"], row["cell_controls"]) if tag == h)
            for j in range(6):
                probability_derivative = row["probabilities"][j] * (Q(row["cell_controls"][j] == h) - selected_mass)
                J[j][h] += row["mass_center"] * (probability_derivative
                              + (row["probabilities"][j] if row["mass_control"] == h else 0))
    expectedF, expectedJ = root.center_system(seeds, weights, q, controls)
    assert F == expectedF and J == expectedJ
    arrays_path = source.with_name("rational_center_data.json")
    arrays = json.loads(arrays_path.read_text())
    assert F == list(map(Q, arrays["F0"])) and J == [list(map(Q, row)) for row in arrays["J0"]]
    output = {"model_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "center_arrays_sha256": hashlib.sha256(arrays_path.read_bytes()).hexdigest(),
              "generated_utc": root.utc(), "rows": rows, "target": target,
              "function": "sum_rows mass(t)*pi_j*t_tag / sum_l(pi_l*t_tag_l) - target_j; absent tags multiply by1",
              "row_probability_sums_exactly_one": True,
              "exact_F0_J0_match": True}
    out = source.with_name("rational_row_data.json")
    out.write_text(json.dumps(root.encode(output), indent=2) + "\n")
    print(json.dumps({"status": "PASS", "row_count": len(rows), "output": str(out),
                      "size_bytes": out.stat().st_size, "sha256": hashlib.sha256(out.read_bytes()).hexdigest()}))


if __name__ == "__main__":
    main()
