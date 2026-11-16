#!/usr/bin/env python3
"""Independently parse all concrete shooting integer arrays from Lean.

No emitter is imported or executed. A safe Python literal parser reads
only explicitly named numeric definitions, which are compared to the
separately audited exact JSON packets.
"""
import argparse
import ast
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import sys


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def leaves(value):
    return sum(map(leaves, value)) if isinstance(value, list) else 1


def main():
    sys.set_int_max_str_digits(0)
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path)
    parser.add_argument("folder", type=Path)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    rp, cp = args.folder/"AGENT4_ROUNDING512_PACKET.json", args.folder/"AGENT4_DYADIC_CENTER_PACKET.json"
    rounding, center = json.loads(rp.read_text()), json.loads(cp.read_text())
    assert rounding["shape"] == center["shape"] and rounding["period"] == center["period"]
    assert rounding["shooting_packet_sha256"] == center["shooting_packet_sha256"]
    mapping = {
        "kernelNum":"row_kernel_numerators", "kernelDen":"row_kernel_denominators",
        "massNum":"row_probability_numerators", "massDen":"row_probability_denominator",
        "columnNum":"column_probability_numerators", "columnDen":"column_probability_denominator",
        "centerNum":"phase_center_numerators", "centerDen":"phase_center_denominators",
        "inputNum":"phase_input_numerators", "inputDen":"phase_input_denominators",
        "probNum":"posterior_exact_numerators", "probDen":"posterior_exact_denominators",
        "p512":"posterior_512_numerators", "L512":"posterior_512_scale",
        "Hhat":"row_mass_times_posterior_512_column_sums",
        "prefactorNum":"center_ratio_prefactor_numerators", "prefactorDen":"center_ratio_prefactor_denominators",
        "p64":"posterior_64_row_numerators", "w64":"posterior_64_column_numerators",
        "L64":"posterior_64_scale", "slack64":"posterior_64_error_integer_slack",
        "decimal":"center_ratio_defect_denominator",
    }
    expected = {name:rounding[key] for name,key in mapping.items()}
    expected.update(Cnum=center["preconditioner_numerators"], Jnum=center["jacobian_numerators"], Enum=center["defect_numerators"])
    text = args.source.read_text()
    counts = {}
    for name,value in expected.items():
        start = re.search(r"(?m)^def "+re.escape(name)+r"\s*:[^\n]*?:=\s*", text)
        assert start, name
        end = text.find("\n\ndef ",start.end())
        assert end > start.end(), name
        actual = ast.literal_eval(text[start.end():end].strip().replace("![","["))
        assert actual == value, name
        counts[name] = leaves(value)
    assert all(k >= 1 for phase in rounding["posterior_512_numerators"] for row in phase for k in row)
    result = {"status":"PASS","started_utc":started,"stopped_utc":datetime.now(timezone.utc).isoformat(),
        "shape":rounding["shape"],"period":rounding["period"],"source_sha256":sha(args.source),
        "rounding_packet_sha256":sha(rp),"center_packet_sha256":sha(cp),"checker_sha256":sha(Path(__file__)),
        "definitions_checked":len(counts),"integer_literals_checked":sum(counts.values()),"counts":counts,
        "all_p512_positive":True,"posterior_rounding_bits":rounding["posterior_rounding_bits"],"arithmetic":"Unbounded integer arrays; independent regex and safe literal AST",
        "scope":"Exact numeric binding only; final theorem scope, model semantics and compilation separately audited"}
    args.output.write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps({k:result[k] for k in ("status","started_utc","stopped_utc","source_sha256",
          "definitions_checked","integer_literals_checked","checker_sha256")}))


if __name__ == "__main__":
    main()
