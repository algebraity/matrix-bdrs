#!/usr/bin/env python3
"""Generate the exact Lean data for the attracting 33x6 six-cycle of cross-ratio below 2^48.

The data come from the frozen state certificate
results/33x6/attracting_low_cross_ratio_six_cycle/interval_certificate.json. The shooting
packet is regenerated in a temporary directory by the shared exporter, and the rational chart
for the attraction proof is computed from the exact approximating return matrix. Nothing here
is trusted by Lean: every identity and inequality on the generated numbers is checked by the
kernel.
"""

import argparse
from fractions import Fraction
from hashlib import sha256
import json
from math import ceil
from pathlib import Path
import re
import subprocess
import sys
from tempfile import TemporaryDirectory

import mpmath as mp

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "code/5x4/continuation_six_cycle"))
from generate_shooting_lean import integer_vector, invert_rational, lean_literal, matmul  # noqa: E402

EXPORTER = ROOT / "code/general/periodic_state_multiple_shooting/export.py"
CASE = "attracting_low_cross_ratio_six_cycle"
NAME = "ThirtyThreeSix"
SHAPE, PERIOD = (33, 6), 6
DIMENSION = SHAPE[1] - 1
STATE = 2 * DIMENSION
CONTROLS = DIMENSION * PERIOD
PHASE_DIGITS, DYADIC_BITS = 48, 96
DECIMAL = 10**44
STEP_TOLERANCE = Fraction(1, 10**23)
CROSS_UPPER, CROSS_LOWER = 48, 47
CHART_DIGITS = 40
CONJUGATE_BOUND = Fraction(4, 5)

BODY = """
def probNum (t : Times) (i : Rows) (j : Cols) : ℕ := kernelNum i j*inputNum t j
def probDen (t : Times) (i : Rows) : ℕ := ∑ j, probNum t i j

def K (i : Rows) (j : Cols) : ℝ := (kernelNum i j : ℝ)/kernelDen i
def r (i : Rows) : ℝ := (massNum i : ℝ)/massDen
def c (j : Cols) : ℝ := (columnNum j : ℝ)/columnDen
def center (t : Times) (j : Cols) : ℝ := (centerNum t j : ℝ)/centerDen t j
def centerInput (t : Times) (j : Cols) : ℝ := (inputNum t j : ℝ)/inputDen t
def P (t : Times) (i : Rows) (j : Cols) : ℝ := (probNum t i j : ℝ)/probDen t i
def Hmass (t : Times) (j : Cols) : ℝ := ∑ i, r i*P t i j
def W (t : Times) (j : Cols) (i : Rows) : ℝ := r i*P t i j/Hmass t j
def prefactor (t : Times) (j : Fin 3) : ℝ := (prefactorNum t j : ℝ)/prefactorDen t j
def A (t : Times) (j : Fin 3) : ℝ := prefactor t j*(Hmass t 3/Hmass t ⟨j.val, by omega⟩)
def Cmat (o h : Controls) : ℝ := (Cnum o h : ℝ)/L96
def Jhat (o h : Controls) : ℝ := (Jnum o h : ℝ)/(L96 : ℝ)^2
def Ehat (o h : Controls) : ℝ := (Enum o h : ℝ)/(L96 : ℝ)^3
def phase (h : Controls) : Times := ⟨h.val/3, by omega⟩
def column (h : Controls) : Fin 3 := ⟨h.val%3, by omega⟩
def slot (t : Times) (j : Fin 3) : Controls := ⟨3*t.val+j.val, by omega⟩
def cur (t : Times) (j : Cols) : Option Controls :=
  if hj : j.val < 3 then some (slot t ⟨j.val,hj⟩) else none
def prev (t : Times) (j : Cols) : Option Controls := cur (t-1) j
def next (h : Controls) : Option Controls := some (slot (phase h+1) (column h))
def model : BDRS.Shooting.Data Rows Cols Controls where
  p o := P (phase o)
  wa o := W (phase o) 3
  wb o := W (phase o) ⟨(column o).val, by omega⟩
  cur o := cur (phase o)
  prev o := prev (phase o)
  next := next
  A o := A (phase o) (column o)

end
end BDRS.NAME
"""


def norm(matrix):
    return max(sum(map(abs, row)) for row in matrix)


def matrix_data(matrix):
    width = len(matrix[0])
    numerators, denominator = integer_vector([entry for row in matrix for entry in row])
    return [numerators[i:i + width] for i in range(0, len(numerators), width)], denominator


def real_chart(numerators, denominator):
    """A rational basis of real eigenvectors and real/imaginary parts of complex pairs."""
    mp.mp.dps = 80
    a = mp.matrix([[mp.mpf(x) / denominator for x in row] for row in numerators])
    values, vectors = mp.eig(a)
    order = sorted(range(STATE), key=lambda k: (-abs(values[k]), mp.im(values[k])))
    columns, used = [], set()
    for k in order:
        if k in used:
            continue
        used.add(k)
        v = [vectors[i, k] for i in range(STATE)]
        if abs(mp.im(values[k])) < mp.mpf(10)**-40:
            parts = [[mp.re(x) for x in v]]
        else:
            partner = min((m for m in range(STATE) if m not in used),
                          key=lambda m: abs(values[m] - mp.conj(values[k])))
            used.add(partner)
            if mp.im(values[k]) < 0:
                v = [mp.conj(x) for x in v]
            parts = [[mp.re(x) for x in v], [mp.im(x) for x in v]]
        scale = max(max(abs(x) for x in part) for part in parts)
        for part in parts:
            columns.append([Fraction(mp.nstr(x / scale, CHART_DIGITS, min_fixed=-mp.inf, max_fixed=mp.inf))
                            for x in part])
    assert len(columns) == STATE
    print("Return multipliers", [mp.nstr(values[k], 8) for k in order])
    return [[columns[j][i] for j in range(STATE)] for i in range(STATE)]


def write_return_data(output, posteriors, weights, dyadic_scale):
    """Export integer step products and an exact rational similarity and inverse."""
    scale = dyadic_scale**2
    steps = []
    for p, w in zip(posteriors, weights, strict=True):
        moment = [[sum((row[j] - row[-1]) * probs[h] for probs, row in zip(p, w, strict=True))
                   for h in range(DIMENSION)] for j in range(DIMENSION)]
        steps.append([[2 * x for x in row] + [-x for x in row] for row in moment] +
                     [[scale * (k == i) for k in range(STATE)] for i in range(DIMENSION)])
    identity = [[int(i == j) for j in range(STATE)] for i in range(STATE)]
    prefixes = [identity]
    for step in steps:
        prefixes.append(matmul(step, prefixes[-1]))

    chart = real_chart(prefixes[-1], scale**PERIOD)
    inverse = invert_rational(chart)
    chart_num, chart_den = matrix_data(chart)
    inverse_num, inverse_den = matrix_data(inverse)
    conjugate = matmul(matmul(inverse_num, prefixes[-1]), chart_num)
    conjugate_den = inverse_den * scale**PERIOD * chart_den
    step_caps = [ceil(Fraction(norm(step), scale)) for step in steps]
    prefix_caps = [ceil(Fraction(norm(prefix), scale**i)) for i, prefix in enumerate(prefixes)]
    errors = [0]
    for i, step_cap in enumerate(step_caps):
        errors.append(ceil(prefix_caps[i] + (step_cap + STEP_TOLERANCE) * errors[-1]))
    chart_cap, inverse_cap = ceil(norm(chart)), ceil(Fraction(norm(inverse_num), inverse_den))
    conjugate_norm = Fraction(norm(conjugate), conjugate_den)
    total = conjugate_norm + inverse_cap * chart_cap * errors[-1] * STEP_TOLERANCE
    print("Chart caps", chart_cap, inverse_cap, "conjugate norm", float(conjugate_norm),
          "terminal error", errors[-1], "total", float(total))
    assert total < CONJUGATE_BOUND
    fields = [
        ("stepNum", f"Times → Fin {STATE} → Fin {STATE} → ℤ", steps),
        ("prefixNum", f"Fin {PERIOD + 1} → Fin {STATE} → Fin {STATE} → ℤ", prefixes),
        ("stepCap", "Times → ℕ", step_caps),
        ("prefixCap", f"Fin {PERIOD + 1} → ℕ", prefix_caps),
        ("prefixError", f"Fin {PERIOD + 1} → ℕ", errors),
        ("chartNum", f"Fin {STATE} → Fin {STATE} → ℤ", chart_num),
        ("chartDen", "ℤ", chart_den),
        ("invChartNum", f"Fin {STATE} → Fin {STATE} → ℤ", inverse_num),
        ("invChartDen", "ℤ", inverse_den),
        ("conjugateNum", f"Fin {STATE} → Fin {STATE} → ℤ", conjugate),
    ]
    header = f"""import {NAME}Data
import Mathlib.Analysis.Matrix.Normed

namespace BDRS.{NAME}

-- Generated by code/33x6/{CASE}/generate_lean.py.
"""
    output.write_text(header + "".join(
        f"\ndef {name} : {typ} := {lean_literal(values)}\n" for name, typ, values in fields
    ) + f"\nend BDRS.{NAME}\n")
    return {"chart_cap": chart_cap, "inverse_cap": inverse_cap,
            "conjugate_norm": str(conjugate_norm), "terminal_error": errors[-1]}


def write_defect_checks(output):
    """Check the preconditioner defect in blocks of rows over the nonzero Jacobian rows."""
    blocks = PERIOD
    parts = [f"""import {NAME}Data

namespace BDRS.{NAME}
open scoped BigOperators
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Generated by code/33x6/{CASE}/generate_lean.py.

def activeRow (h : Controls) (i : Fin {3 * DIMENSION}) : Controls :=
  slot (phase h + ⟨i.val/{DIMENSION}, by omega⟩ - 1) ⟨i.val%{DIMENSION}, by omega⟩

theorem activeRows_injective : ∀ h : Controls, Function.Injective (activeRow h) := by
  have hh : ∀ (h : Controls) (i j : Fin {3 * DIMENSION}), activeRow h i = activeRow h j → i = j := by
    decide +kernel
  exact fun h _ _ he => hh h _ _ he

theorem zero_outside_activeRows : ∀ h j : Controls,
    (∀ i : Fin {3 * DIMENSION}, activeRow h i ≠ j) → Jnum j h = 0 := by
  decide +kernel

def defectEntry (o h : Controls) : Prop :=
  Enum o h = (if o=h then (L96 : ℤ)^3 else 0)-∑ i : Fin {3 * DIMENSION}, Cnum o (activeRow h i)*Jnum (activeRow h i) h

def defectRow (b : Fin {blocks}) (i : Fin {DIMENSION}) : Controls := ⟨{DIMENSION}*b.val+i.val, by omega⟩

-- Check {DIMENSION} rows at a time to keep kernel reduction within the build memory limit.
"""]
    for b in range(blocks):
        parts.append(f"""private theorem defect_rows_{b} : ∀ i : Fin {DIMENSION}, ∀ h : Controls,
    defectEntry (defectRow ({b} : Fin {blocks}) i) h := by
  simp only [defectEntry]
  decide +kernel

""")
    parts.append(f"""theorem defect_rows (b : Fin {blocks}) : ∀ i : Fin {DIMENSION}, ∀ h : Controls,
    defectEntry (defectRow b i) h := by
  fin_cases b
""" + "".join(f"  · exact defect_rows_{b}\n" for b in range(blocks)) + f"\nend BDRS.{NAME}\n")
    output.write_text("".join(parts))


def cross_ratio_data(kernel):
    """Rows attaining the largest and smallest ratio K_ij/K_il for every column pair."""
    rows, columns = SHAPE
    max_row = [[max(range(rows), key=lambda i: kernel[i][j] / kernel[i][l]) for l in range(columns)]
               for j in range(columns)]
    min_row = [[min(range(rows), key=lambda i: kernel[i][j] / kernel[i][l]) for l in range(columns)]
               for j in range(columns)]
    ratios = {(j, l): (kernel[max_row[j][l]][j] * kernel[min_row[j][l]][l]) /
              (kernel[max_row[j][l]][l] * kernel[min_row[j][l]][j])
              for j in range(columns) for l in range(columns)}
    (j, l), largest = max(ratios.items(), key=lambda item: item[1])
    assert Fraction(2)**CROSS_LOWER < largest < Fraction(2)**CROSS_UPPER
    witness = (max_row[j][l], min_row[j][l], j, l)
    mp.mp.dps = 50
    print("Largest cross-ratio 2^" + mp.nstr(mp.log(mp.mpf(largest.numerator) / largest.denominator, 2), 12),
          "at rows, columns", witness)
    return max_row, min_row, witness, largest


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output-dir", type=Path, default=ROOT / "lean/33x6" / CASE)
    parser.add_argument("--packet", type=Path, help="reuse a shooting packet exported earlier")
    args = parser.parse_args()
    sys.set_int_max_str_digits(0)
    certificate_path = ROOT / "results/33x6" / CASE / "interval_certificate.json"
    raw = certificate_path.read_bytes()
    certificate = json.loads(raw)
    digest = sha256(raw).hexdigest()
    with TemporaryDirectory() as directory:
        packet_path = args.packet
        if packet_path is None:
            packet_path = Path(directory) / "shooting_packet.json"
            subprocess.run([sys.executable, str(EXPORTER), str(certificate_path), "--output",
                            str(packet_path), "--phase-digits", str(PHASE_DIGITS),
                            "--dyadic-bits", str(DYADIC_BITS)], check=True)
        packet = json.loads(packet_path.read_bytes())
    assert digest == packet["source_state_certificate_sha256"]
    assert tuple(certificate["shape"]) == SHAPE and certificate["period"] == PERIOD
    assert tuple(packet["shape"]) == SHAPE and packet["period"] == PERIOD
    assert all(packet[key] == certificate[key] for key in ("kernel", "row_marginals", "column_marginals"))
    assert packet["dyadic_scale"] == 2**DYADIC_BITS
    assert Fraction(packet["actual_max_center_defect"]) * 1000 < Fraction(1, DECIMAL)

    exact_kernel = [list(map(Fraction, row)) for row in certificate["kernel"]]
    kernel = [integer_vector(row) for row in exact_kernel]
    masses, mass_den = integer_vector(list(map(Fraction, certificate["row_marginals"])))
    columns, column_den = integer_vector(list(map(Fraction, certificate["column_marginals"])))
    centers = [list(map(Fraction, row)) for row in packet["phase_centers"]]
    state_center = list(map(Fraction, certificate["state_centers"]))
    state_radius = Fraction(certificate["normalized_state_radius"])
    shooting_radius = Fraction(1, 10**40)
    for center, state in zip(centers[0][:DIMENSION] + centers[-1][:DIMENSION], state_center, strict=True):
        assert state * (1 - state_radius) < center * (1 - shooting_radius)
        assert center * (1 + shooting_radius) < state * (1 + state_radius)

    phase_input, input_den, fine, weighted, prefactors = [], [], [], [], []
    fine_scale = 2**1152
    for t, center in enumerate(centers):
        inputs = [x**2 / y for x, y in zip(center, centers[t - 1], strict=True)]
        input_numerator, input_denominator = integer_vector(inputs)
        phase_input.append(input_numerator)
        input_den.append(input_denominator)
        posterior_numerators = [[k * z for k, z in zip(row, input_numerator, strict=True)]
                                for row, _ in kernel]
        rounded = []
        for row in posterior_numerators:
            den = sum(row)
            rounded.append([(2 * fine_scale * entry + den) // (2 * den) for entry in row])
        fine.append(rounded)
        weighted.append([sum(m * p for m, p in zip(masses, col, strict=True))
                         for col in zip(*rounded, strict=True)])
        nxt = centers[(t + 1) % PERIOD]
        prefactors.append([Fraction(columns[j], columns[-1]) * inputs[j] / inputs[-1] / nxt[j]
                           for j in range(DIMENSION)])

    coarse_scale = packet["dyadic_scale"]
    ps = packet["dyadic_row_posterior_numerators"]
    ws = packet["dyadic_column_posterior_numerators"]
    inverse = packet["dyadic_inverse_numerators"]
    jacobian = [[0] * CONTROLS for _ in range(CONTROLS)]
    for t in range(PERIOD):
        for j in range(DIMENSION):
            for h in range(DIMENSION):
                moment = sum((w[j] - w[-1]) * p[h] for w, p in zip(ws[t], ps[t], strict=True))
                row = jacobian[DIMENSION * t + j]
                row[DIMENSION * t + h] += 2 * moment
                row[DIMENSION * ((t - 1) % PERIOD) + h] -= moment
                row[DIMENSION * ((t + 1) % PERIOD) + h] -= (j == h) * coarse_scale**2
    defect = [
        [(o == h) * coarse_scale**3 - sum(inverse[o][k] * jacobian[k][h] for k in range(CONTROLS))
         for h in range(CONTROLS)]
        for o in range(CONTROLS)
    ]
    preconditioner_cap = ceil(Fraction(norm(inverse), coarse_scale))
    defect_norm = Fraction(norm(defect), coarse_scale**3)
    print("Preconditioner cap", preconditioner_cap, "defect norm", float(defect_norm))
    assert defect_norm < Fraction(1, 10**6)

    max_row, min_row, witness, largest = cross_ratio_data(exact_kernel)
    gap_column = 0
    gaps = sorted(centers[t][gap_column] for t in range(PERIOD))
    print("Smallest relative phase gap in column", gap_column,
          float(min((b - a) / b for a, b in zip(gaps, gaps[1:]))))

    fields = [
        ("kernelNum", "Rows → Cols → ℕ", [row for row, _ in kernel]),
        ("kernelDen", "Rows → ℕ", [den for _, den in kernel]),
        ("massNum", "Rows → ℕ", masses),
        ("massDen", "ℕ", mass_den),
        ("columnNum", "Cols → ℕ", columns),
        ("columnDen", "ℕ", column_den),
        ("centerNum", "Times → Cols → ℕ", [[x.numerator for x in row] for row in centers]),
        ("centerDen", "Times → Cols → ℕ", [[x.denominator for x in row] for row in centers]),
        ("inputNum", "Times → Cols → ℕ", phase_input),
        ("inputDen", "Times → ℕ", input_den),
        ("p1152", "Times → Rows → Cols → ℕ", fine),
        ("L1152", "ℕ", fine_scale),
        ("Hhat", "Times → Cols → ℕ", weighted),
        ("prefactorNum", f"Times → Fin {DIMENSION} → ℕ", [[x.numerator for x in row] for row in prefactors]),
        ("prefactorDen", f"Times → Fin {DIMENSION} → ℕ", [[x.denominator for x in row] for row in prefactors]),
        ("p96", "Times → Rows → Cols → ℕ", ps),
        ("w96", "Times → Rows → Cols → ℕ", ws),
        ("L96", "ℕ", coarse_scale),
        ("slack96", "ℕ", 16),
        ("decimal", "ℕ", DECIMAL),
        ("maxRow", "Cols → Cols → Rows", max_row),
        ("minRow", "Cols → Cols → Rows", min_row),
        ("Cnum", "Controls → Controls → ℤ", inverse),
        ("Jnum", "Controls → Controls → ℤ", jacobian),
        ("Enum", "Controls → Controls → ℤ", defect),
    ]
    header = f"""import ShootingRoot
import Cycle

namespace BDRS.{NAME}
open scoped BigOperators
noncomputable section
abbrev Rows := Fin {SHAPE[0]}
abbrev Cols := Fin {SHAPE[1]}
abbrev Times := Fin {PERIOD}
abbrev Controls := Fin {CONTROLS}

-- Generated by code/33x6/{CASE}/generate_lean.py
-- from the state certificate SHA256 {digest}.
"""
    definitions = "".join(f"\ndef {name} : {typ} := {lean_literal(value)}\n"
                          for name, typ, value in fields)
    args.output_dir.mkdir(parents=True, exist_ok=True)
    body = re.sub(r"(?<!\^)\b3\b", str(DIMENSION), BODY).replace("NAME", NAME)
    (args.output_dir / f"{NAME}Data.lean").write_text(header + definitions + body)
    write_defect_checks(args.output_dir / f"{NAME}DefectChecks.lean")
    summary = write_return_data(args.output_dir / f"{NAME}ReturnData.lean", ps, ws, coarse_scale)
    summary.update({"certificate_sha256": digest, "preconditioner_cap": preconditioner_cap,
                    "defect_norm": float(defect_norm), "cross_ratio_witness": witness,
                    "largest_cross_ratio_log2": float(mp.log(mp.mpf(largest.numerator) / largest.denominator, 2))})
    print(json.dumps(summary, indent=1))


if __name__ == "__main__":
    main()
