"""Generate the module that assembles the kernel-checked certificate and states the final theorem."""
import json
import re
import sys
from pathlib import Path

CHARTS = [('Bn', 'false', '(-1)'), ('Bp', 'false', '(1)'), ('An', 'true', '(-1)'), ('Ap', 'true', '(1)')]


def main():
    cert_dir = Path(sys.argv[1])
    out = Path(sys.argv[2])
    data = (cert_dir / 'CertData.lean').read_text()
    summary = json.load(open(cert_dir / 'plan_summary.json'))
    modules = [m for m, _ in summary['modules']]
    lines = ['import CR43Cover', 'import CR43Main', 'import CertData']
    lines += [f'import {m}' for m in sorted(modules)]
    lines += ['', '/-!', '# The certified scalar inequality and the convergence theorem', '',
              'The plan trees and deferred cell lists are checked by the kernel here; the deferred cells',
              'are checked by the kernel in the certificate modules. Together they give `ScalarIneq`, and',
              'with it convergence of BDRS for every positive matrix whose cross-ratios are at most 43.',
              '-/', '', 'namespace BDRS.CR43.Checker', 'set_option maxRecDepth 100000', '']
    for name, fa, sg in CHARTS:
        chunks = sorted(set(re.findall(rf'def (cells{name}_\d+) :', data)), key=lambda s: int(s.split('_')[1]))
        lines.append(f'theorem planOK{name} : coverPlan {fa} {sg} plan{name} root = true := by decide +kernel')
        lines.append('')
        lines.append(f'theorem deferred{name} : deferred plan{name} root = cells{name} := by decide +kernel')
        lines.append('')
        if chunks:
            hyps = ', '.join(f'chunk{name}_{c.split("_")[1]}' for c in chunks)
            lines.append(f'theorem cellsOK{name} : cells{name}.all (cover {fa} {sg} 80) = true := by')
            lines.append(f'  simp only [cells{name}, List.all_append, {hyps}, Bool.and_self]')
        else:
            lines.append(f'theorem cellsOK{name} : cells{name}.all (cover {fa} {sg} 80) = true := by')
            lines.append(f'  simp [cells{name}]')
        lines.append('')
        lines.append(f'def cert{name} : ChartCert {fa} {sg} :=')
        lines.append(f'  ⟨plan{name}, cells{name}, planOK{name}, deferred{name}, cellsOK{name}⟩')
        lines.append('')
    lines += ['/-- The scalar velocity inequality, certified by kernel-checked interval arithmetic. -/',
              'theorem scalarIneq_certified : BDRS.CR43.ScalarIneq :=',
              '  scalar_of_cert certBn certBp certAn certAp', '',
              'end BDRS.CR43.Checker', '',
              'namespace BDRS.CR43',
              'open Filter',
              'open scoped BigOperators Topology', '',
              '/-- BDRS converges for every positive matrix whose cross-ratios are all at most 43, for all',
              'positive marginals with equal totals and every positive start. -/',
              'theorem cross_ratio_43_bdrs_converges {I J : Type*} [Fintype I] [Fintype J] [Nonempty I]',
              '    [Nonempty J] {K : I → J → ℝ} {r : I → ℝ} {c v : J → ℝ} (hK : ∀ i j, 0 < K i j)',
              '    (hr : ∀ i, 0 < r i) (hc : ∀ j, 0 < c j) (hmass : ∑ i, r i = ∑ j, c j) (hv : ∀ j, 0 < v j)',
              '    (hcross : ∀ i l j h, K i j * K l h ≤ 43 * (K i h * K l j)) :',
              '    ∃ a : I → ℝ, ∃ b : J → ℝ,',
              '      (∀ i, 0 < a i) ∧ (∀ j, 0 < b j) ∧',
              '      Tendsto (fun n => ((BDRS.Cycle.bdrsStep r c)^[n] (K, v)).1) atTop',
              '        (𝓝 (fun i j => a i * K i j * b j)) ∧',
              '      (∀ i, ∑ j, a i * K i j * b j = r i) ∧ (∀ j, ∑ i, a i * K i j * b j = c j) :=',
              '  cross_ratio_43_converges_of_scalar Checker.scalarIneq_certified hK hr hc hmass hv hcross', '',
              '#print axioms cross_ratio_43_bdrs_converges', '',
              'end BDRS.CR43']
    out.write_text('\n'.join(lines) + '\n')


if __name__ == '__main__':
    main()
