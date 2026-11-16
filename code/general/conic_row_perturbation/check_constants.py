#!/usr/bin/env python3
"""Exact coefficient arithmetic for the analytic conic-row perturbation proof.

This does not certify a new numerical root. Universal inequalities are
proved in the accompanying text; only their rational constants and the
existing compact source margins are reconstructed here.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def main():
    start = datetime.now(timezone.utc).isoformat()
    cap = Q(1, 100)
    assert (1 - cap)**2 / (1 + cap) > Q(1, 2)
    assert (1 + cap)**2 / (1 - cap) < 2
    assert 3 / (1 - cap) < 4
    assert 2 * 4 * 8 == 64
    assert 8 * 2 + Q(3, 2) * 8 * 4 == 64
    assert 8 * 2 == 16 and 64 * 2 + 8 * 64 == 640
    assert Q(640, 256) == Q(5, 2)
    assert Q(1, 4) + Q(5, 2) * cap == Q(11, 40)
    assert Q(1, 16) + Q(16, 256) == Q(1, 8)
    assert Q(1, 8) + Q(11, 40) == Q(2, 5) < 1
    assert Q(1, 8) / (1 - Q(11, 40)) == Q(5, 29)
    sources = {}
    for shape, bound in (("12x5", 128), ("9x6", 256)):
        path = ROOT / "results" / shape / "compact_state_six_cycle/AGENT4_DYADIC_CENTER_PACKET.json"
        source = json.loads(path.read_text())
        assert Q(source["norm_bound"]) == bound
        assert Q(source["normalized_radius"]) == Q(1, 10**20)
        assert Q(source["center_displacement_bound"]) <= Q(source["normalized_radius"]) / 16
        formal_contraction = Q(1, 10**6) + bound * source["unknowns"] * (
            Q(1, 10**10) + 8000 * Q(source["normalized_radius"]))
        assert Q(source["contraction_upper_from_loose_bounds"]) <= formal_contraction <= Q(1, 4)
        sources[shape] = {"packet_sha256": hashlib.sha256(path.read_bytes()).hexdigest(),
            "norm_bound": bound, "source_contraction": str(formal_contraction),
            "packet_contraction": source["contraction_upper_from_loose_bounds"],
            "formal_entry_count_factor": source["unknowns"],
            "source_radius": source["normalized_radius"], "source_displacement": source["center_displacement_bound"]}
    proof = ROOT / "proofs/general/conic_row_perturbation/PROOF.md"
    output = {"status": "PASS", "started_utc": start,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shape": "arbitrary finite positive conic-row extension with a certified phase solver",
        "period": "arbitrary positive period", "solver": None,
        "solver_variables": 0, "solver_assertions": 0,
        "arithmetic": "Exact Fraction proof-constant and source-margin arithmetic",
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "proof_sha256": hashlib.sha256(proof.read_bytes()).hexdigest(),
        "source_checks": sources, "output_change_constant": 16, "jacobian_row_change_constant": 640,
        "explicit_mass_denominator_factor": 256, "new_contraction_bound": "11/40",
        "new_cube_image_radius_fraction": "2/5", "new_root_distance_radius_fraction": "5/29",
        "scope": "Arithmetic support for the universal analytic proof; no new root packet, IFT, stability or actual-M openness claim"}
    folder = ROOT / "results/general/conic_row_perturbation"
    folder.mkdir(parents=True, exist_ok=True)
    (folder / "EXACT_CONSTANT_CHECK.json").write_text(json.dumps(output, indent=2) + "\n")
    print(json.dumps(output))


if __name__ == "__main__":
    main()
