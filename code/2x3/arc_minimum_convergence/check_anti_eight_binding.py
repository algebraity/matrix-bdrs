"""Check literal applicability of the new convergence theorem to one old query.

No solver check, runtime mutation, numerical root, quadrature or orbit search.
The complete preceding analytic note supplies the universal implication.
"""

import argparse
from datetime import datetime, timezone
from hashlib import sha256
import importlib.util
import json
from pathlib import Path

import sympy as S
import z3


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--output', type=Path, required=True)
    args = parser.parse_args()
    assert not args.output.exists(), 'Preserve existing receipts.'
    started = datetime.now(timezone.utc).isoformat()
    root = Path(__file__).resolve().parents[3]
    manifest_path = root / '.work/symmetric-eight-p8-20261116-1722/manifest.json'
    input_path = root / '.work/symmetric-eight-p8-20261116-1722/input.smt2'
    assert digest(manifest_path) == 'b036cb8a1493fd9666255ed80d475b9242b7b5cf4b697deef8b31977aee1c6fa'
    manifest = json.loads(manifest_path.read_text())
    assert len(manifest['jobs']) == 1
    job = manifest['jobs'][0]
    assert Path(job['input']) == input_path
    assert digest(input_path) == job['input_sha256'] == '89d63ab334fd97e11b9d5d4f341a2513ed5a88a628d8b1fdfe9937941237cdc8'
    frozen_hashes = manifest['source_hashes']
    for path, expected in frozen_hashes.items():
        assert digest(Path(path)) == expected, path

    builder_path = root / 'code/2x3/symmetric_antiperiodic_eight/build.py'
    spec = importlib.util.spec_from_file_location('frozen_anti_eight_binding_builder', builder_path)
    builder = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(builder)
    container, terms = builder.build(z3, seed=job['seed'])
    # The builder creates an assertion container only. Its check method is
    # never called. Equality below is literal bytes, not a solver result.
    emitted = container.sexpr().encode()
    assert emitted == input_path.read_bytes(), 'Pinned builder no longer emits the literal frozen query.'
    assert [str(v) for v in terms['variables']] == ['T', 'd', 'a', 'q', 'p']
    assert len(container.assertions()) == job['assertions'] == 13
    assert job['variables'] == 5

    eta, k, gauge = S.symbols('eta k gauge', positive=True)
    universal = {
        'outer column mass conventions coincide':
            1/(2+1/eta)-eta/(1+2*eta),
        'middle column mass conventions coincide':
            (1/eta)/(2+1/eta)-1/(1+2*eta),
        'query column masses sum to one':
            (2*eta+1)/(1+2*eta)-1,
        'positive original column scaling preserves physical ratio':
            k*gauge/gauge-k,
    }
    for name, identity in universal.items():
        assert S.cancel(identity) == 0, name

    paths = [
        'proofs/2x3/arc_minimum_convergence/ANTI_EIGHT_APPLICABILITY.md',
        'proofs/2x3/arc_minimum_convergence/PROOF.md',
        'proofs/2x3/symmetric_antiperiodic_eight/PROOF.md',
        'proofs/2x3/symmetric_antiperiodic_eight/EMITTER_SPEC.md',
        'code/2x3/arc_minimum_convergence/check_anti_eight_binding.py',
        'code/2x3/symmetric_antiperiodic_eight/build.py',
        'code/2x3/symmetric_antiperiodic_eight/polynomials.py',
    ]
    result = {
        'status': 'PASS literal frozen anti-eight query applicability controls',
        'started_utc': started,
        'stopped_utc': datetime.now(timezone.utc).isoformat(),
        'query_manifest_sha256': digest(manifest_path),
        'query_input_sha256': digest(input_path),
        'all_manifest_source_hashes_match': True,
        'literal_regenerated_input_bytes_equal': True,
        'variables': 5, 'assertions': 13,
        'symbolic_identities': list(universal),
        'mass_map': 'eta_theorem=1/eta_query>0',
        'same_original_input': 'K_input=K*diag(phi(a))',
        'same_original_auxiliary_start': 'phi(a)/phi(1/d)',
        'solver_check_calls': 0,
        'solver_verdict': None,
        'z3_version_used_only_for_arithmetic_emission': z3.get_version_string(),
        'sympy_version': S.__version__,
        'source_hashes': {p: digest(root/p) for p in paths},
        'scope': 'Literal applicability of complete analytic all-start convergence to the specified physical query. Full specialized Lean and independent semantic review remain separate before retirement. No runtime file is written and no solver UNSAT verdict is claimed.',
    }
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2)+'\n')
    print(json.dumps({k: v for k, v in result.items() if k != 'source_hashes'}, indent=2))


if __name__ == '__main__':
    main()
