#!/usr/bin/env python3
"""Read-only audit of exported removal evaluators; no corrector is called.

Reference values and logarithmic derivatives use exact Fraction forward
algebra and the raw quotient rule, independent of posterior covariance.
"""
import hashlib
import importlib.util
import json
from datetime import datetime, timezone
from fractions import Fraction as Q
from pathlib import Path
import sys
sys.dont_write_bytecode = True
from types import SimpleNamespace
import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
SOURCE = ROOT / "code/general/remove_six_row_blocks_flexible.py"
DEST = ROOT / "results/mx6/row_block_removal"
sys.path.insert(0, str(ROOT / "code/general"))
spec = importlib.util.spec_from_file_location("production_flexible_removal", SOURCE)
production = importlib.util.module_from_spec(spec)
spec.loader.exec_module(production)


class Dual:
    def __init__(self, value, derivative=None):
        self.value = Q(value)
        self.derivative = {} if derivative is None else {k: Q(v) for k, v in derivative.items() if v}

    @staticmethod
    def lift(other):
        return other if isinstance(other, Dual) else Dual(other)

    def __add__(self, other):
        other = self.lift(other)
        keys = self.derivative.keys() | other.derivative.keys()
        return Dual(self.value + other.value,
                    {k: self.derivative.get(k, 0) + other.derivative.get(k, 0) for k in keys})

    __radd__ = __add__

    def __neg__(self):
        return Dual(-self.value, {k: -v for k, v in self.derivative.items()})

    def __sub__(self, other):
        return self + (-self.lift(other))

    def __rsub__(self, other):
        return self.lift(other) + (-self)

    def __mul__(self, other):
        other = self.lift(other)
        keys = self.derivative.keys() | other.derivative.keys()
        return Dual(self.value * other.value,
                    {k: self.derivative.get(k, 0) * other.value + self.value * other.derivative.get(k, 0)
                     for k in keys})

    __rmul__ = __mul__

    def __truediv__(self, other):
        other = self.lift(other)
        assert other.value != 0
        keys = self.derivative.keys() | other.derivative.keys()
        return Dual(self.value / other.value,
                    {k: (self.derivative.get(k, 0) * other.value - self.value * other.derivative.get(k, 0))
                     / (other.value * other.value) for k in keys})


def number(q):
    return mp.mpf(q.numerator) / q.denominator


def rational_source(data):
    seeds = [[Q(v) for v in row] for row in data["seed_centers"]]
    seeds = [[v / row[0] for v in row] for row in seeds]
    return seeds, list(map(Q, data["weight_centers"])), list(map(Q, data["q"]))


def raw_reference(seeds0, masses0, q0, kept, controls, current_seeds, current_masses, q, parameter, anchor):
    seed_count = 6 * len(kept)
    nvars = seed_count + len(controls)
    kept_position = {i: k for k, i in enumerate(kept)}
    q_dual = [Dual(value) for value in q]
    for h, j in enumerate(controls):
        q_dual[j] = Dual(q[j], {seed_count + h: q[j]})
    z = [q_dual[(j + 1) % 6] * q_dual[(j + 1) % 6] / q_dual[(j + 2) % 6] for j in range(6)]
    raw = [z[j] / q_dual[j] for j in range(6)]
    target = [value / sum(raw) for value in raw]
    z0 = [q0[(j + 1) % 6] ** 2 / q0[(j + 2) % 6] for j in range(6)]
    ratios0 = [z0[j] / q0[j] for j in range(6)]
    scale = [v / sum(ratios0) for v in ratios0]
    total = [Dual(0) for _ in range(6)]
    for i in range(3):
        if i in kept_position:
            position = kept_position[i]
            seed = [Dual(1)] + [Dual(current_seeds[i][j], {6 * position + j - 1: current_seeds[i][j]})
                                for j in range(1, 6)]
            mass = Dual(current_masses[i], {6 * position + 5: current_masses[i]})
        else:
            seed = [Dual(v) for v in seeds0[i]]
            mass = Dual((1 - parameter) * masses0[i])
        response = [Dual(0) for _ in range(6)]
        for rotation in range(6):
            row = [seed[(j - rotation) % 6] * z[j] for j in range(6)]
            denominator = sum(row)
            for j in range(6):
                response[j] += row[j] / denominator / 6
        assert sum(v.value for v in response) == 1
        for j in range(6):
            total[j] += mass * response[j]
    residual = [(total[j] - target[j]) / scale[j] for j in range(6)]
    if anchor is not None:
        residual.append(sum(q_dual) / anchor - 1)
    return residual, nvars


def main():
    started = datetime.now(timezone.utc).isoformat(timespec="microseconds")
    mp.mp.dps = 180
    source_path = ROOT / "results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json"
    data = json.loads(source_path.read_text())
    seeds0, masses0, q0 = rational_source(data)
    checked_jacobian, checked_residual, cases = 0, 0, []
    maximum_error = mp.mpf(0)
    for kept in ([0], [0, 1], [0, 2], [1, 2]):
        for controls in ([0, 1, 2, 3], [0, 1, 2, 3, 5]):
            config, _ = production.prepare(data, kept, controls)
            anchor = sum(q0) if len(controls) == 5 else None
            config["anchor"] = number(anchor) if anchor is not None else None
            for perturbed in (False, True):
                seeds = [row[:] for row in seeds0]
                masses, q = masses0[:], q0[:]
                if perturbed:
                    for i in kept:
                        seeds[i] = [Q(1)] + [seeds[i][j] * Q(j + 3, j + 2) for j in range(1, 6)]
                        masses[i] *= Q(i + 5, i + 4)
                    for h, j in enumerate(controls):
                        q[j] *= Q(h + 5, h + 4)
                variables = []
                for i in kept:
                    variables += [mp.log(number(v)) for v in seeds[i][1:]] + [mp.log(number(masses[i]))]
                variables += [mp.log(number(q[j])) for j in controls]
                for parameter in (Q(0), Q(1, 3), Q(1)):
                    _, residual, jacobian = production.evaluate(config, variables, number(parameter))
                    reference, nvars = raw_reference(seeds0, masses0, q0, kept, controls,
                                                     seeds, masses, q, parameter, anchor)
                    assert jacobian.rows == len(reference) and jacobian.cols == nvars
                    for row, dual in enumerate(reference):
                        exact = number(dual.value)
                        error = abs(residual[row] - exact) / max(1, abs(exact))
                        maximum_error = max(maximum_error, error)
                        assert error < mp.mpf("1e-130")
                        checked_residual += 1
                        for column in range(nvars):
                            exact = number(dual.derivative.get(column, Q(0)))
                            error = abs(jacobian[row, column] - exact) / max(1, abs(exact))
                            maximum_error = max(maximum_error, error)
                            assert error < mp.mpf("1e-130")
                            checked_jacobian += 1
                    cases.append({"kept": kept, "controls": controls, "parameter": str(parameter),
                                  "perturbed": perturbed, "equations": len(reference), "variables": nvars})

    # All actual stopped old traces use the same seed/mass log layout.
    resume_checks = []
    for path in sorted((ROOT / ".work/orbits").glob("remove18-keep-*.jsonl")):
        with path.open() as trace_file:
            start = json.loads(trace_file.readline())
        if start.get("q_controls") != [0, 1, 3]:
            continue
        records = [json.loads(line) for line in path.read_text().splitlines() if line.strip()]
        assert records[-1]["event"] == "stop"
        assert start["checker_sha256"] == "3b46555fe55934f11648b45af0b002039eaf94b4c5f44a9cdb51f870c9a5d918"
        old_source = Path(start["source"])
        if not old_source.is_absolute():
            old_source = ROOT / old_source
        source_hash = hashlib.sha256(old_source.read_bytes()).hexdigest()
        assert source_hash == start["source_sha256"]
        old_data = json.loads(old_source.read_text())
        checkpoint = next(row for row in reversed(records) if row["event"] == "progress")
        old_values = list(map(mp.mpf, checkpoint["log_variables"]))
        for controls in ([0, 1, 2, 3], [0, 1, 2, 3, 5]):
            config, initial = production.prepare(old_data, start["retained_source_blocks"], controls)
            updated, parameter, returned_start = production.resume(config, initial, path, source_hash)
            old_q = config["q"][:]
            seed_count = config["seed_count"]
            for j, v in zip(start["q_controls"], old_values[seed_count:]):
                old_q[j] = mp.exp(v)
            new_q = production.profile(config, updated)
            assert updated[:seed_count] == old_values[:seed_count]
            assert all(abs(a - b) / max(1, abs(a)) < mp.mpf("1e-160") for a, b in zip(old_q, new_q))
            assert parameter == mp.mpf(checkpoint["parameter"]) and returned_start == start
            if len(controls) == 5:
                old_anchor = returned_start.get("profile_sum_anchor")
                config["anchor"] = mp.mpf(old_anchor) if old_anchor else mp.mpf(str(sum(new_q)))
                assert config["anchor"] > 6
            else:
                assert config["q"][5] != 1
            resume_checks.append({"trace": str(path.relative_to(ROOT)), "controls": controls,
                                  "parameter": str(parameter), "trace_sha256": hashlib.sha256(path.read_bytes()).hexdigest()})
    assert len(resume_checks) == 8
    files = [SOURCE, ROOT / "code/general/remove_six_row_blocks.py",
             ROOT / "code/general/six_column_uniform_row_search.py",
             ROOT / "code/general/six_column_shape_continuation.py", source_path]
    result = {
        "status": "PASS", "started_utc": started,
        "stopped_utc": datetime.now(timezone.utc).isoformat(timespec="microseconds"),
        "shapes": [[6, 6], [12, 6]], "period": 6, "cases": len(cases),
        "checked_residual_entries": checked_residual, "checked_jacobian_entries": checked_jacobian,
        "precision_decimal_digits": mp.mp.dps, "comparison_relative_plus_absolute_tolerance": "1e-130",
        "maximum_relative_plus_absolute_error": str(maximum_error),
        "reference": "Exact Fraction raw row-quotient forward algebra with logarithmic variable seeds",
        "parameters": ["0", "1/3", "1"], "actual_resume_mappings_checked": resume_checks,
        "sha256": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in files},
        "auditor_sha256": hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
        "solver": "none; read-only evaluator audit", "solver_variables": 0, "solver_assertions": 0,
        "verification": "Residual/Jacobian and stopped-trace resume audit PASS; no corrector or continuation worker called",
        "scope": "Numerical guidance code only; no endpoint, orbit, exclusion or convergence theorem",
    }
    DEST.mkdir(parents=True, exist_ok=True)
    (DEST / "AGENT4_FLEXIBLE_REPLAY.json").write_text(json.dumps(result, indent=2) + "\n")
    print(json.dumps(result), flush=True)


if __name__ == "__main__":
    main()
