#!/usr/bin/env python3
"""Produce the integer Taylor-model tables for the Lean basin replay."""

import argparse
from fractions import Fraction as Q
from pathlib import Path
import json

from check_basin import CASE, WORKSPACE
from check_taylor_basin import Basin, PHASES, UNIT, linear_combination, orthant_mass


def vec(items):
    return "![" + ", ".join(map(str, items)) + "]"


def poly(model):
    terms = sorted(model.poly.items(), key=lambda item:
                   sum(p*16**i for i, p in enumerate(item[0])))
    return "[" + ",\n ".join(
        "(⟨" + ", ".join(map(str, powers)) + "⟩, " + str(coefficient) + ")"
        for powers, coefficient in terms) + "]"


# Parse the generated coefficients as data to keep Lean elaboration memory bounded.
POLYNOMIAL_DECODER = """private def decodePolynomial (s : String) : Poly :=
  (s.splitOn " ").filterMap fun token =>
    match token.splitOn ":" with
    | [key, coeff] => do
      let k ← key.toNat?
      let c ← coeff.toInt?
      some (⟨k%16,k/16%16,k/256%16,k/4096%16⟩,c)
    | _ => none

"""


def packed_poly(model):
    terms = sorted((sum(p*16**i for i, p in enumerate(powers)), coefficient)
                   for powers, coefficient in model.poly.items())
    if len(terms) <= 4:
        return poly(model)
    return 'decodePolynomial "' + " ".join(f"{key}:{c}" for key, c in terms) + '"'


def model_literal(model):
    return f"⟨{packed_poly(model)}, {model.error}⟩"


def write_tables(output, radius, degree, periods, tactic):
    packet = json.loads((CASE/"shooting.json").read_bytes())
    verified = json.loads((CASE/"verified.json").read_bytes())
    chart = [list(map(Q, row)) for row in verified["similarity_basis"]]
    basin = Basin(packet, chart, periods)
    steps = periods*PHASES
    bound, polys, errors, defects, _ = basin.contraction(radius, degree, record=True)
    assert bound < UNIT*radius
    terminal = [linear_combination(row, polys[-1]) for row in basin.inverse]

    preamble = ("import ReducedFourThreeTaylorStep\n\n"
                "namespace BDRS.ReducedFourThree\nopen Taylor\n"
                "set_option maxHeartbeats 0\nset_option maxRecDepth 200000\n\n")
    metadata = (f"def basinPeriods : ℕ := {periods}\n"
                f"def basinDegree : ℕ := {degree}\n"
                f"def basinRadiusNum : ℤ := {radius.numerator}\n"
                f"def basinRadiusDen : ℤ := {radius.denominator}\n"
                f"def basinBoundNum : ℤ := {bound}\n\n")
    cap_tables = "".join(
        f"def {name} : Fin {steps+1} → State → ℤ := ![\n  "
        + ",\n  ".join(vec(row) for row in table) + "]\n\n"
        for name, table in (("taylorErrors", errors), ("taylorDefects", defects)))
    metadata += cap_tables
    metadata += "def terminalPolynomial : State → Model := ![\n  " + ",\n  ".join(
        model_literal(m) for m in terminal) + "]\n\n"
    metadata += "def terminalOrthantCap : State → ℤ := " + vec(
        orthant_mass(m.poly) for m in terminal) + "\n\n"
    end = "end BDRS.ReducedFourThree\n"
    (output/"ReducedFourThreeTaylorNumbers.lean").write_text(preamble + POLYNOMIAL_DECODER + metadata + end)
    for start in range(0, steps+1, 4):
        text = preamble + POLYNOMIAL_DECODER
        for phase in range(start, min(start+4, steps+1)):
            text += f"def taylorPoly{phase} : State → Poly := ![\n  "
            text += ",\n  ".join(packed_poly(m) for m in polys[phase]) + "]\n\n"
            if phase < steps:
                cap = max(m.mass+e for m, e in zip(polys[phase], errors[phase], strict=True))
                slack = (256*64*cap+UNIT-1)//UNIT
                err = [d-slack if j < 2 else 0 for j, d in enumerate(defects[phase+1])]
                text += f"def taylorLocalError{phase} : State → ℤ := {vec(err)}\n\n"
        (output/f"ReducedFourThreeTaylorPolys{start//4}.lean").write_text(text + end)
    for start in range(0, steps, 4):
        group = start//4
        text = ("import ReducedFourThreeTaylorNumbers\n"
                f"import ReducedFourThreeTaylorPolys{group}\n")
        if start+4 <= steps:
            text += f"import ReducedFourThreeTaylorPolys{group+1}\n"
        text += ("\nnamespace BDRS.ReducedFourThree\nopen Taylor\n"
                 "set_option maxHeartbeats 0\nset_option maxRecDepth 200000\n\n")
        for phase in range(start, min(start+4, steps)):
            text += (f"theorem taylor_phase_{phase} : ∀ i : State,\n"
                     f"    phaseModel basinDegree {phase%PHASES} (fun j => ⟨taylorPoly{phase} j,taylorErrors {phase} j⟩) i =\n"
                     f"      some ⟨taylorPoly{phase+1} i,taylorLocalError{phase} i⟩ := by\n"
                     f"  {tactic}\n\n")
        (output/f"ReducedFourThreeTaylorCheck{group}.lean").write_text(text + end)

    imports = "".join(f"import ReducedFourThreeTaylorCheck{i}\n" for i in range((steps+3)//4))
    text = (imports + "import ReducedFourThreeTaylorBasinCore\n\n"
            "namespace BDRS.ReducedFourThree\nopen Taylor\n"
            "set_option maxHeartbeats 0\nset_option maxRecDepth 200000\n\n"
            "def taylorData : TaylorBasinData where\n"
            "  periods := basinPeriods\n"
            "  radiusNum := basinRadiusNum\n"
            "  radiusDen := basinRadiusDen\n"
            "  degree := basinDegree\n"
            "  poly := " + vec(f"taylorPoly{i}" for i in range(steps+1)) + "\n"
            "  phaseError := taylorErrors\n"
            "  defect := taylorDefects\n"
            "  stepError := " + vec(f"taylorLocalError{i}" for i in range(steps)) + "\n"
            "  terminal := terminalPolynomial\n"
            "  orthantCap := terminalOrthantCap\n"
            "  bound := basinBoundNum\n\n"
            "theorem taylorData_checked : taylorData.Checked := by\n"
            "  constructor\n"
            "  case phase =>\n"
            "    intro t\n"
            "    fin_cases t\n")
    text += "".join(f"    · exact taylor_phase_{i}\n" for i in range(steps))
    if tactic == "native_decide":
        for field in ("stepDefect", "error", "phaseCap", "terminalCheck", "orthants", "terminalBound"):
            if field == "error":
                text += "  case error =>\n    intro n\n    fin_cases n <;> native_decide\n"
            else:
                text += f"  case {field} => native_decide\n"
    text += "  all_goals decide +kernel\n\n"
    (output/"ReducedFourThreeTaylorData.lean").write_text(text + end)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--radius", type=Q, required=True)
    parser.add_argument("--degree", type=int, required=True)
    parser.add_argument("--output", type=Path, default=WORKSPACE /
                        "lean/4x3/reduced_cross_ratio_twenty_two_cycle")
    parser.add_argument("--periods", type=int, default=1)
    parser.add_argument("--native-phase-checks", action="store_true")
    args = parser.parse_args()
    write_tables(args.output, args.radius, args.degree, args.periods,
                 "native_decide" if args.native_phase_checks else "decide +kernel")


if __name__ == "__main__":
    main()
