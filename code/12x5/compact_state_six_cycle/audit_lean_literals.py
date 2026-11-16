#!/usr/bin/env python3
"""Parse every literal array in CompactFiveData independently of its emitter."""
import ast
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / "results/12x5/compact_state_six_cycle"


def leaf_count(value):
    return sum(map(leaf_count, value)) if isinstance(value, list) else 1


def main():
    sys.set_int_max_str_digits(0)
    started = datetime.now(timezone.utc).isoformat()
    path = ROOT / "lean/12x5/compact_state_six_cycle/CompactFiveData.lean"
    raw = path.read_bytes()
    text = raw.decode()
    rp, cp = OUT / "AGENT4_ROUNDING512_PACKET.json", OUT / "AGENT4_DYADIC_CENTER_PACKET.json"
    rounding, center = json.loads(rp.read_bytes()), json.loads(cp.read_bytes())
    mappings = {
        "kernelNum": "row_kernel_numerators", "kernelDen": "row_kernel_denominators",
        "massNum": "row_probability_numerators", "massDen": "row_probability_denominator",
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
    expected = {name: rounding[key] for name, key in mappings.items()}
    expected.update(Cnum=center["preconditioner_numerators"],
                    Jnum=center["jacobian_numerators"], Enum=center["defect_numerators"])
    counts = {}
    for name, value in expected.items():
        match = re.search(r"(?m)^def " + re.escape(name) + r"\s*:[^\n]*?:=\s*", text)
        assert match, name
        end = text.find("\n\ndef ", match.end())
        assert end > 0
        rhs = text[match.end():end].strip().replace("![", "[")
        parsed = ast.literal_eval(rhs)
        assert parsed == value, name
        counts[name] = leaf_count(value)
    assert all(x >= 1 for phase in rounding["posterior_512_numerators"] for row in phase for x in row)
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(),
        "source_sha256": hashlib.sha256(raw).hexdigest(),
        "rounding_packet_sha256": hashlib.sha256(rp.read_bytes()).hexdigest(),
        "center_packet_sha256": hashlib.sha256(cp.read_bytes()).hexdigest(),
        "checker_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "definitions_checked": len(counts), "integer_literals_checked": sum(counts.values()),
        "counts": counts, "all_p512_positive": True,
        "method": "Independent regex boundary extraction plus safe Python literal AST; no Lean emitter imports",
        "scope": "Exact literal array binding only; compilation, mathematical model/root semantics and final actual-original wrapper have separate audits",
    }
    (OUT / "AGENT2_LEAN_LITERAL_CHECK.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps({k: result[k] for k in ("status", "started_utc", "stopped_utc",
          "definitions_checked", "integer_literals_checked", "source_sha256", "checker_sha256")}))


if __name__ == "__main__":
    main()
