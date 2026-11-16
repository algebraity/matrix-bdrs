#!/usr/bin/env python3
"""Certify the interval18 cycle's transverse stable graph.

The parameter root is first enclosed more tightly in the same model.
Every monodromy in that box has a stable graph with identity current
projection, five contracting and five expanding modes. Nonlinear stable
manifold/persistence statements are a separate analytic application.
"""
import argparse
from fractions import Fraction as Q
import hashlib
import importlib.util
import json
from pathlib import Path
import sys

import mpmath as mm
from mpmath import mp, iv

ROOT = Path(__file__).resolve().parents[3]


def module(name, path):
    spec = importlib.util.spec_from_file_location(name, path)
    value = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(value)
    return value


replay = module("seed_replay", ROOT / "code/mx6/seed_parameter_six_cycle/check.py")
old = module("stable_tools", ROOT / "code/24x6/nondegenerate_cycle/check_stable_graph.py")
sys.path.insert(0, str(ROOT / "code/general"))
generator = module("seed_generator", ROOT / "code/general/certify_seed_parameter_cycle.py")


def encode(value):
    if isinstance(value, Q):
        return str(value)
    if isinstance(value, list):
        return [encode(v) for v in value]
    if isinstance(value, dict):
        return {k: encode(v) for k, v in value.items()}
    return value


def point(q, context=iv):
    q = Q(q)
    return context.mpf(q.numerator) / context.mpf(q.denominator)


def norm(A):
    return old.norm_upper(A)


def imatrix(A):
    return [[point(v) for v in row] for row in A]


def parameter_box(data, radius_exponent):
    # Recenter only the six FREE physical parameters. This is a change of
    # coordinates within the same fixed model, not a rounded new kernel.
    seeds0 = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights0, z0, p0 = [list(map(Q, data[key])) for key in ("weight_centers", "z", "target")]
    t = [mp.mpf(1)] * 6
    for _ in range(10):
        F, J, _, _ = generator.evaluate(mp, seeds0, weights0, z0, p0, data["controls"], t)
        if max(abs(v) for v in F) < mp.mpf("1e-160"):
            break
        correction = mp.lu_solve(mp.matrix(J), mp.matrix(F))
        t = [a - b for a, b in zip(t, correction)]
    center = [Q(mp.nstr(value, 170)) for value in t]
    old_radius = Q(data["normalized_parameter_radius"])
    assert all(1 - old_radius < value < 1 + old_radius for value in center)
    data = dict(data)
    data["seed_centers"] = [list(map(str, seed)) for seed in seeds0]
    data["weight_centers"] = list(map(str, weights0))
    for (kind, block, index), value in zip(data["controls"], center):
        if kind == "seed":
            data["seed_centers"][block][index] = str(seeds0[block][index] * value)
        else:
            data["weight_centers"][block] = str(weights0[block] * value)
    seeds = [list(map(Q, seed)) for seed in data["seed_centers"]]
    weights, z, p = [list(map(Q, data[key])) for key in ("weight_centers", "z", "target")]
    C = [list(map(Q, row)) for row in data["rational_preconditioner"]]
    radius = Q(1, 10 ** radius_exponent)
    assert all(1 - old_radius < value * (1 - radius) and value * (1 + radius) < 1 + old_radius
               for value in center)
    X = [iv.mpf(["0." + "9" * radius_exponent, "1." + "0" * (radius_exponent - 1) + "1"])] * 6
    F0, _, _, _ = replay.system(seeds, weights, z, p, data["controls"], [iv.mpf(1)] * 6)
    _, J, seed_box, mass_box = replay.system(seeds, weights, z, p, data["controls"], X)
    error = [[iv.mpf(i == j) - sum(point(C[i][k]) * J[k][j] for k in range(6))
              for j in range(6)] for i in range(6)]
    eta = norm(error)
    assert eta < Q(1, 2)
    delta = iv.mpf([f"-1e-{radius_exponent}", f"1e-{radius_exponent}"])
    image = []
    for i in range(6):
        value = 1 - sum(point(C[i][j]) * F0[j] for j in range(6)) + sum(error[i][j] * delta for j in range(6))
        lo, hi = map(replay.dyadic, value._mpi_)
        assert 1 - radius < lo <= hi < 1 + radius
        image.append([lo, hi])
    refined = dict(data)
    refined.update({"normalized_parameter_radius": radius, "krawczyk_image": image,
                    "contraction_upper": eta, "source_normalized_control_center": center,
                    "refinement": "Same fixed model under free-parameter recentering; contained in original unique-root box"})
    return refined, seed_box, mass_box


def monodromy(seed_box, mass_box, q):
    K = [[seed[(j - i) % len(seed)] for j in range(6)]
         for seed in seed_box for i in range(len(seed))]
    r = [weight / len(seed) for seed, weight in zip(seed_box, mass_box) for _ in seed]
    phases = old.core.phase_jacobians(K, r, [iv.mpf(1) / 6] * 6, q,
                                    point, lambda x: 1 / x, iv.mpf(1), iv.mpf(0))
    A = [[iv.mpf(i == j) for j in range(10)] for i in range(10)]
    for phase in phases:
        A = old.mul(phase, A)
    return A


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--write", action="store_true")
    ap.add_argument("--source", type=Path,
                    default=ROOT / "results/18x6/seed_parameter_six_cycle/interval_certificate.json")
    ap.add_argument("--out", type=Path, default=ROOT / "results/18x6/nondegenerate_cycle")
    args = ap.parse_args()
    started = replay.utc()
    iv.dps, mp.dps = 250, 180
    source = args.source
    data = json.loads(source.read_text())
    if "z" not in data:
        q = list(map(Q, data["q"]))
        d, e = q[1:] + q[:1], q[2:] + q[:2]
        z = [a * a / b for a, b in zip(d, e)]
        ratios = [a / b for a, b in zip(z, q)]
        rows = sum(map(len, data["seed_centers"]))
        data.update({"z": list(map(str, z)), "target": [str(v / sum(ratios)) for v in ratios],
                     "alpha": str(sum(ratios) / 6), "shape": [rows, 6], "period": 6,
                     "initial_column_factor": list(map(str, d)),
                     "initial_v": [str(a / b) for a, b in zip(d, e)],
                     "column_marginals": ["1/6"] * 6})
    refined, seed_box, mass_box = parameter_box(data, 100)
    A = monodromy(seed_box, mass_box, list(map(Q, data["q"])))
    A11, A12, A21, A22 = [old.block(A, i, j) for i, j in ((0, 0), (0, 5), (5, 0), (5, 5))]
    outdir = args.out
    outdir.mkdir(parents=True, exist_ok=True)
    certificate_path = outdir / "stable_graph_certificate.json"
    if args.write:
        # Midpoints only choose rational preconditioners; interval checks below prove them.
        Am = mp.matrix([[point((old.endpoint(v, False) + old.endpoint(v)) / 2, mp) for v in row] for row in A])
        eigenvalues, vectors = mp.eig(Am, left=False, right=True)
        stable = [i for i, value in enumerate(eigenvalues) if abs(value) < 1]
        assert len(stable) == 5
        current = mp.matrix([[vectors[i, j] for j in stable] for i in range(5)])
        previous = mp.matrix([[vectors[i + 5, j] for j in stable] for i in range(5)])
        Hguide = previous * current ** -1
        assert max(abs(mp.im(v)) for v in Hguide) < mp.mpf("1e-150")
        H0 = [[Q(mp.nstr(mp.re(Hguide[i, j]), 160)) for j in range(5)] for i in range(5)]
        Hm = mp.matrix([[point(v, mp) for v in row] for row in H0])
        Gm, Um = Am[:5, :5] + Am[:5, 5:] * Hm, Am[5:, 5:] - Hm * Am[:5, 5:]
        derivative = mp.matrix(25)
        for i in range(5):
            for j in range(5):
                for a in range(5):
                    for b in range(5):
                        derivative[5 * i + j, 5 * a + b] = (Um[i, a] if j == b else 0) - (Gm[b, j] if i == a else 0)
        def quantize(matrix):
            return [[Q(mp.nstr(matrix[i, j], 150)) for j in range(matrix.cols)] for i in range(matrix.rows)]
        C, Cu = quantize(derivative ** -1), quantize(Um ** -1)
        inputs = {"H0": H0, "radius": Q(1, 10 ** 70), "riccati_preconditioner": C,
                  "quotient_inverse_preconditioner": Cu, "inverse_power": 13,
                  "interval_decimal_digits": 250, "parameter_radius_exponent": 100}
    else:
        stored = json.loads(certificate_path.read_text())
        inputs = stored["inputs"]
        H0 = [list(map(Q, row)) for row in inputs["H0"]]
        C = [list(map(Q, row)) for row in inputs["riccati_preconditioner"]]
        Cu = [list(map(Q, row)) for row in inputs["quotient_inverse_preconditioner"]]
    radius = Q(inputs["radius"])
    Hp = imatrix(H0)
    Hb = [[point(v) + iv.mpf([-1, 1]) * point(radius) for v in row] for row in H0]
    def G(H): return old.add(A11, old.mul(A12, H))
    def U(H): return old.sub(A22, old.mul(H, A12))
    Gb, Ub = G(Hb), U(Hb)
    F0 = old.sub(old.add(A21, old.mul(A22, Hp)), old.mul(Hp, G(Hp)))
    DF = [[(Ub[i][a] if j == b else iv.mpf(0)) - (Gb[b][j] if i == a else iv.mpf(0))
           for a in range(5) for b in range(5)] for i in range(5) for j in range(5)]
    identity25 = [[iv.mpf(i == j) for j in range(25)] for i in range(25)]
    eta = norm(old.sub(identity25, old.mul(imatrix(C), DF)))
    residual = norm(old.mul(imatrix(C), [[v] for row in F0 for v in row]))
    assert eta < Q(1, 2) and residual + eta * radius < radius
    stable_norm = norm(Gb)
    assert stable_norm < Q(1, 20)
    identity5 = [[iv.mpf(i == j) for j in range(5)] for i in range(5)]
    eta_u = norm(old.sub(identity5, old.mul(Ub, imatrix(Cu))))
    assert eta_u < Q(1, 2)
    inverse_error = norm(imatrix(Cu)) * eta_u / (1 - eta_u)
    inverse_box = [[point(v) + iv.mpf([-1, 1]) * point(inverse_error) for v in row] for row in Cu]
    power = identity5
    for _ in range(inputs["inverse_power"]):
        power = old.mul(inverse_box, power)
    inverse_power_norm = norm(power)
    assert inverse_power_norm < Q(1, 2)
    result = {"started_utc": started, "stopped_utc": replay.utc(), "shape": [18, 6], "period": 6,
              "inputs": inputs, "bounds": {"riccati_derivative_norm": eta,
              "riccati_preconditioned_residual": residual, "stable_forward_norm": stable_norm,
              "unstable_inverse_residual": eta_u, "unstable_inverse_error": inverse_error,
              "unstable_inverse_power_norm": inverse_power_norm},
              "source_parameter_certificate_sha256": hashlib.sha256(source.read_bytes()).hexdigest(),
              "mpmath_version": mm.__version__, "interval_decimal_digits": 250,
              "conclusion": "Five stable/five unstable modes; stable graph previous=H*current has identity current projection",
              "scope": "Linear hyperbolicity and transversality certified; nonlinear actual-M persistence is a separate analytic theorem"}
    if args.write:
        certificate_path.write_text(json.dumps(encode(result), indent=2) + "\n")
        (outdir / "parameter_certificate.json").write_text(json.dumps(encode(refined), indent=2) + "\n")
    else:
        assert result["source_parameter_certificate_sha256"] == stored["source_parameter_certificate_sha256"]
    print(json.dumps({"status": "PASS", "shape": [18, 6], "interval_decimal_digits": 250,
                      "stable_forward_norm_less": "1/20", "unstable_inverse_power": inputs["inverse_power"],
                      "unstable_inverse_power_norm_less": "1/2", "started_utc": started,
                      "stopped_utc": result["stopped_utc"], "scope": result["scope"]}), flush=True)


if __name__ == "__main__":
    main()
