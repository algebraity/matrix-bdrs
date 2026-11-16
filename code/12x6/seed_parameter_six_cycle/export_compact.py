#!/usr/bin/env python3
"""Exact finite data for a separate compact rational-center twelve-row model.

The interval model remains frozen. This rounds fixed data to40 significant
digits and uses the existing generic Hessian/Banach certificate interface.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "code/mx6/seed_parameter_six_cycle"))
import rational_newton as generic


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check-only", action="store_true")
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    started = generic.utc()
    dest = ROOT / "results/12x6/seed_parameter_six_cycle"
    source = dest / "interval_certificate.json"
    model = dest / "rational_newton_certificate.json"
    if args.check_only:
        data = json.loads(model.read_text())
    else:
        assert not model.exists(), "Preserve frozen finite data; check with --check-only"
        interval = json.loads(source.read_text())
        data = {"seed_centers": [[generic.rounded(Q(v)) for v in seed] for seed in interval["seed_centers"]],
                "weight_centers": [generic.rounded(Q(v)) for v in interval["weight_centers"]],
                "q": [generic.rounded(Q(v)) for v in interval["q"]], "controls": interval["controls"],
                "rational_preconditioner": [[generic.rounded(Q(v)) for v in row] for row in interval["rational_preconditioner"]],
                "preconditioner_norm_bound": Q(2**47),
                "center_jacobian_error_bound": Q(1,10**30), "center_displacement_bound": Q(1,10**30),
                "normalized_parameter_radius": Q(1,10**20), "entrywise_hessian_bound":64,
                "center_decimal_significant_digits":40,
                "source_interval_certificate_sha256":hashlib.sha256(source.read_bytes()).hexdigest(),
                "source_script_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
        checked = generic.verify(data)
        data.update({"generated_utc":generic.utc(), "verification":checked})
        model.write_text(json.dumps(generic.encode(data),indent=2)+"\n")
    checked = generic.verify(data)
    assert checked["shape"] == [12,6] and checked["row_pairs_separated"] == 66
    seeds = [list(map(Q,seed)) for seed in data["seed_centers"]]
    weights,q = [list(map(Q,data[key])) for key in ("weight_centers","q")]
    F,J = generic.center_system(seeds,weights,q,data["controls"])
    arrays_path = dest / "rational_center_data.json"
    arrays = {"certificate_sha256":hashlib.sha256(model.read_bytes()).hexdigest(),
              "source_script_sha256":hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
              "generated_utc":generic.utc(),"normalized_control_center":[1]*6,
              "F0":F,"J0":J,"C":data["rational_preconditioner"],"controls":data["controls"],
              "arithmetic":"Exact Python Fraction arrays; full formal identity replay separate"}
    if args.check_only:
        saved=json.loads(arrays_path.read_text())
        assert F==list(map(Q,saved["F0"])) and J==[list(map(Q,row)) for row in saved["J0"]]
        assert saved["certificate_sha256"]==arrays["certificate_sha256"]
    else:
        arrays_path.write_text(json.dumps(generic.encode(arrays),indent=2)+"\n")
    z = [q[(j+1)%6]**2/q[(j+2)%6] for j in range(6)]
    target=[zj/qj for zj,qj in zip(z,q)];target=[v/sum(target) for v in target]
    seed_control={(b,h):k for k,(kind,b,h) in enumerate(data["controls"]) if kind=="seed"}
    mass_control={b:k for k,(kind,b,h) in enumerate(data["controls"]) if kind=="weight"}
    rows=[]
    for b,seed in enumerate(seeds):
        for shift in range(6):
            raw=[seed[(j-shift)%6]*z[j] for j in range(6)]
            probabilities=[v/sum(raw) for v in raw]
            assert min(probabilities)>0 and sum(probabilities)==1
            rows.append({"block":b,"shift":shift,"mass_center":weights[b]/6,
                         "mass_control":mass_control.get(b),"probabilities":probabilities,
                         "cell_controls":[seed_control.get((b,(j-shift)%6)) for j in range(6)]})
    RF=[sum(row["mass_center"]*row["probabilities"][j] for row in rows)-target[j] for j in range(6)]
    RJ=[[Q(0)]*6 for _ in range(6)]
    for row in rows:
        for h in range(6):
            selected=sum(v for v,tag in zip(row["probabilities"],row["cell_controls"]) if tag==h)
            for j in range(6):
                dpi=row["probabilities"][j]*(Q(row["cell_controls"][j]==h)-selected)
                RJ[j][h]+=row["mass_center"]*(dpi+(row["probabilities"][j] if row["mass_control"]==h else 0))
    assert RF==F and RJ==J
    row_path=dest/"rational_row_data.json"
    row_data={"model_sha256":hashlib.sha256(model.read_bytes()).hexdigest(),
              "center_arrays_sha256":hashlib.sha256(arrays_path.read_bytes()).hexdigest(),
              "generated_utc":generic.utc(),"rows":rows,"target":target,
              "function":"sum_rows mass(t)*pi_j*t_tag / sum_l(pi_l*t_tag_l) - target_j; absent tags multiply by1",
              "row_probability_sums_exactly_one":True,"exact_F0_J0_match":True}
    if args.check_only:
        saved=json.loads(row_path.read_text());assert saved["rows"]==generic.encode(rows)
        assert saved["model_sha256"]==row_data["model_sha256"]
    else:
        row_path.write_text(json.dumps(generic.encode(row_data),indent=2)+"\n")
    print(json.dumps({"status":"PASS","started_utc":started,"stopped_utc":generic.utc(),
                      "shape":[12,6],"row_pairs_separated":66,"preconditioner_norm_bound":str(2**47),
                      "normalized_parameter_radius":"1e-20","files":[str(p.relative_to(ROOT)) for p in (model,arrays_path,row_path)],
                      "scope":"Separate compact40-digit rational-center model; finite premises and exact normalized rows only, full Lean proof pending"}),flush=True)


if __name__=="__main__":main()
