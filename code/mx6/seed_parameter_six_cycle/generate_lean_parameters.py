#!/usr/bin/env python3
"""Bind frozen interval certificate data to an exact Lean real-root implication.

This does not prove that the root exists. It proves the exact actual BDRS
consequence for any positive point solving the certificate's six equations.
"""
import argparse
from fractions import Fraction
import hashlib
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]


def real(value):
    q = Fraction(value)
    return str(q.numerator) if q.denominator == 1 else f"({q.numerator}/{q.denominator})"


def vector(values):
    return "![" + ",".join(values) + "]"


def dependent_vector(rows, codomain):
    term = "fun l => Fin.elim0 l"
    for row in reversed(rows):
        term = f"Fin.cases ({vector(row)} : Fin {len(row)} → {codomain}) ({term})"
    return term


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sizes", type=int, nargs="+", default=[18])
    parser.add_argument("--model", choices=["interval", "newton"], default="interval")
    args = parser.parse_args()
    for m in args.sizes:
        filename = "interval_certificate.json" if args.model == "interval" else "rational_newton_certificate.json"
        path = ROOT / f"results/{m}x6/seed_parameter_six_cycle/{filename}"
        raw = path.read_bytes()
        data = json.loads(raw)
        if args.model == "newton":
            qv = list(map(Fraction, data["q"]))
            d = [qv[(j + 1) % 6] for j in range(6)]
            e = [qv[(j + 2) % 6] for j in range(6)]
            zv = [a * a / b for a, b in zip(d, e)]
            av = sum(a / b for a, b in zip(zv, qv)) / 6
            data.update(shape=[sum(map(len, data["seed_centers"])), 6], z=list(map(str, zv)), alpha=str(av),
                        target=[str(a / (6 * av * b)) for a, b in zip(zv, qv)],
                        initial_column_factor=list(map(str, d)), initial_v=[str(a / b) for a, b in zip(d, e)])
        assert data["shape"] == [m, 6]
        seeds, weights, controls = data["seed_centers"], data["weight_centers"], data["controls"]
        count = len(seeds)
        assert count == len(weights) and len(controls) == 6
        assert sum(map(len, seeds)) == m
        period = [{1: 0, 2: 1, 3: 2, 6: 3}[len(seed)] for seed in seeds]
        seed_control = [["none"] * len(seed) for seed in seeds]
        weight_control = ["none"] * count
        for h, (kind, block, index) in enumerate(controls):
            if kind == "seed":
                assert seed_control[block][index] == "none"
                seed_control[block][index] = f"some {h}"
            else:
                assert kind == "weight" and weight_control[block] == "none"
                weight_control[block] = f"some {h}"
        ns = f"BDRS.SeedParameterCertificate{m}" if args.model == "interval" else f"BDRS.RationalNewtonCertificate{m}"
        module = f"Certificate{m}" if args.model == "interval" else f"RationalNewton{m}"
        lines = ["import OrbitCounterexample", "", f"namespace {ns}",
                 "open BDRS.Cycle BDRS.RealRotatingSix BDRS.OrbitBlocksSix",
                 "open scoped BigOperators Fin.NatCast", "noncomputable section",
                 "set_option maxHeartbeats 0", "set_option maxRecDepth 100000",
                 f"-- Exact data SHA256: {hashlib.sha256(raw).hexdigest()}",
                 f"def qdata : Fin 6 → ℝ := {vector(list(map(real, data['q'])))}",
                 f"def periods : Fin {count} → Fin 4 := {vector(list(map(str, period)))}",
                 "-- Six-entry storage repeats short seeds; actual orbits restrict to their declared length.",
                 f"def seedCenter : Fin {count} → Fin 6 → ℝ := " +
                 vector([vector([real(seed[j % len(seed)]) for j in range(6)]) for seed in seeds])]
        lines += [f"def seedControl : Fin {count} → Fin 6 → Option (Fin 6) := " +
                  vector([vector([row[j % len(row)] for j in range(6)]) for row in seed_control])]
        lines += [f"def weightCenter : Fin {count} → ℝ := {vector(list(map(real, weights)))}",
                  f"def weightControl : Fin {count} → Option (Fin 6) := {vector(weight_control)}",
                  "def seeds (t : Fin 6 → ℝ) (l : Fin " + str(count) + ") (j : Fin (periodLength (periods l))) : ℝ :=",
                  "  seedCenter l (j.val:Fin 6)*(match seedControl l (j.val:Fin 6) with | none => 1 | some h => t h)",
                  f"def weights (t : Fin 6 → ℝ) (l : Fin {count}) : ℝ :=",
                  "  weightCenter l*(match weightControl l with | none => 1 | some h => t h)",
                  "def residual (t : Fin 6 → ℝ) (j : Fin 6) : ℝ :=",
                  "  (∑ l, weights t l*response periods (seeds t) (z qdata) l j)-target qdata j",
                  f"def radius : ℝ := {real(data['normalized_parameter_radius'])}",
                  f"def savedZ : Fin 6 → ℝ := {vector(list(map(real, data['z'])))}",
                  f"def savedAlpha : ℝ := {real(data['alpha'])}",
                  f"def savedTarget : Fin 6 → ℝ := {vector(list(map(real, data['target'])))}",
                  f"def savedColumnFactor : Fin 6 → ℝ := {vector(list(map(real, data['initial_column_factor'])))}",
                  f"def savedInitialV : Fin 6 → ℝ := {vector(list(map(real, data['initial_v'])))}",
                  "", "lemma q_positive : ∀ j, 0<qdata j := by",
                  "  intro j; fin_cases j <;> norm_num [qdata]",
                  "lemma full_rotation : Function.Injective (fun k : Fin 6 => rot k qdata) := by",
                  "  apply rotation_injective_of_two_inequalities <;> norm_num [qdata]",
                  "lemma center_positive : ∀ l j, 0<seedCenter l j := by",
                  "  intro l j; fin_cases l <;> fin_cases j <;> norm_num [seedCenter]",
                  "lemma weight_center_positive : ∀ l, 0<weightCenter l := by",
                  "  intro l; fin_cases l <;> norm_num [weightCenter]",
                  "lemma weight_center_sum_le_two : (∑ l, weightCenter l)≤2 := by",
                  "  norm_num [weightCenter,Fin.sum_univ_succ]",
                  "lemma seeds_positive {t : Fin 6 → ℝ} (ht : ∀ h, 0<t h) : ∀ l j, 0<seeds t l j := by",
                  "  intro l j", "  unfold seeds", "  apply mul_pos (center_positive l (j.val:Fin 6))",
                  "  cases hctrl : seedControl l (j.val:Fin 6) with",
                  "  | none => simp [hctrl]",
                  "  | some h => simpa only [hctrl] using ht h",
                  "lemma weights_positive {t : Fin 6 → ℝ} (ht : ∀ h, 0<t h) : ∀ l, 0<weights t l := by",
                  "  intro l", "  unfold weights", "  apply mul_pos (weight_center_positive l)",
                  "  cases hctrl : weightControl l with",
                  "  | none => simp [hctrl]",
                  "  | some h => simpa only [hctrl] using ht h",
                  "lemma z_matches (j : Fin 6) : z qdata j=savedZ j := by",
                  "  fin_cases j <;> norm_num [z,qdata,savedZ]",
                  "lemma alpha_matches : alpha qdata=savedAlpha := by",
                  "  norm_num [alpha,z,qdata,savedAlpha,Fin.sum_univ_succ]",
                  "lemma target_matches (j : Fin 6) : target qdata j=savedTarget j := by",
                  "  unfold target; rw [z_matches,alpha_matches]",
                  "  fin_cases j <;> norm_num [qdata,savedZ,savedAlpha,savedTarget]",
                  "lemma initial_factor_matches (j : Fin 6) : Q qdata 1 j=savedColumnFactor j := by",
                  "  fin_cases j <;> norm_num [Q,qdata,savedColumnFactor]",
                  "lemma initial_v_matches (j : Fin 6) : initialV qdata j=savedInitialV j := by",
                  "  fin_cases j <;> norm_num [initialV,Q,qdata,savedInitialV]",
                  f"lemma row_count : Fintype.card (Rows periods)={m} := by",
                  "  rw [card_rows]; norm_num [periods,periodLength,Fin.sum_univ_succ]",
                  "lemma box_positive {t : Fin 6 → ℝ} (ht : ∀ h, |t h-1|≤radius) : ∀ h, 0<t h := by",
                  "  intro h; have hh := (abs_le.1 (ht h)).1; norm_num [radius] at hh; linarith",
                  "", "/-- Exact consequence of a real root of the frozen six parameter equations; root existence is separate. -/",
                  "theorem real_root_implies_counterexample (t : Fin 6 → ℝ) (ht : ∀ h, 0<t h)",
                  "    (hroot : ∀ j, residual t j=0) :",
                  "    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) := by",
                  "  apply positive_real_block_counterexample qdata periods (seeds t) (weights t)",
                  "    q_positive full_rotation (seeds_positive ht) (weights_positive ht)",
                  "  intro j; have h := hroot j; unfold residual at h; linarith",
                  "theorem root_in_box_implies_counterexample (t : Fin 6 → ℝ) (ht : ∀ h, |t h-1|≤radius)",
                  "    (hroot : ∀ j, residual t j=0) :",
                  "    CertifiedKernel qdata (kernel periods (seeds t)) (rowMass periods (weights t)) :=",
                  "  real_root_implies_counterexample t (box_positive ht) hroot",
                  "#print axioms real_root_implies_counterexample", "#print axioms root_in_box_implies_counterexample",
                  "end", f"end {ns}", ""]
        out = ROOT / f"lean/{m}x6/seed_parameter_six_cycle/{module}.lean"
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text("\n".join(lines))
        print(out.relative_to(ROOT))


if __name__ == "__main__":
    main()
