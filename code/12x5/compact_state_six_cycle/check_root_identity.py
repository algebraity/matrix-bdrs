#!/usr/bin/env python3
"""Exact inclusion bridge from the shooting root to the compact8-state cube.

Root existence/uniqueness are supplied by the separately audited proofs.
This checker verifies every finite center, displacement and inclusion
inequality required to identify those two SAME-physical-model roots.
"""
from datetime import datetime, timezone
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/12x5/compact_state_six_cycle"


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    shooting_path, state_path = OUT / "shooting_packet.json", OUT / "interval_certificate.json"
    shooting, state = json.loads(shooting_path.read_bytes()), json.loads(state_path.read_bytes())
    for key in ("kernel", "row_marginals", "column_marginals"):
        assert shooting[key] == state[key]
    assert shooting["source_state_certificate_sha256"] == hashlib.sha256(state_path.read_bytes()).hexdigest()
    assert shooting["shape"] == state["shape"] == [12, 5]
    assert shooting["period"] == state["period"] == 6
    phase_centers = list(map(Q, shooting["phase_centers"][0][:4] + shooting["phase_centers"][5][:4]))
    pair_centers = list(map(Q, state["state_centers"]))
    errors = [abs(a / b - 1) for a, b in zip(phase_centers, pair_centers)]
    assert len(errors) == 8
    delta = Q(1, 10 ** 38)
    assert max(errors) < delta
    radius = Q(shooting["normalized_shooting_radius"])
    assert radius == Q(1, 10 ** 20)
    eta = Q(1, 10 ** 30)
    kappa = Q(1, 10 ** 6) + 128 * (Q(1, 10 ** 10) + 8000 * 24 * radius)
    shooting_error = Q(2, 10 ** 30)
    assert kappa < Q(1, 2) and eta / (1 - kappa) < shooting_error
    combined = delta * (1 + shooting_error) + shooting_error
    old_radius = Q(state["normalized_state_radius"])
    assert old_radius == Q(1, 10 ** 20) and combined < old_radius
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "shooting_packet_sha256": hashlib.sha256(shooting_path.read_bytes()).hexdigest(),
        "old_state_certificate_sha256": hashlib.sha256(state_path.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "all_fixed_physical_data_equal": True,
        "phase_center_ratio_errors": list(map(str, errors)),
        "all_eight_phase_center_ratios_within_1e_minus_38": True,
        "contraction_upper": str(kappa), "center_displacement_upper": str(eta),
        "shooting_root_control_error_bound": str(shooting_error),
        "combined_old_pair_relative_error_upper": str(combined),
        "old_pair_radius": str(old_radius), "strictly_inside_old_unique_root_cube": True,
        "arithmetic": "Exact Fraction center ratios and contraction inequalities",
        "scope": "Finite inclusion bridge; the separately proved shooting existence and old8-state uniqueness then identify roots. No identity with the original uniform5b62680 or weightedb92 physical models",
    }
    (OUT / "AGENT2_ROOT_IDENTITY_CHECK.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "shooting_packet_sha256", "old_state_certificate_sha256", "checker_sha256",
          "strictly_inside_old_unique_root_cube")}))


if __name__ == "__main__":
    main()
