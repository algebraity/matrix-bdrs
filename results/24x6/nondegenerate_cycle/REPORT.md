# Nondegenerate transverse saddle six-cycle

Exact modular and directed-interval checks pass for the frozen certified
24x6 cycle. Full Lean certification of this stability result is pending.

* Shape/period: 24x6, period six, ten projective state coordinates.
* Parameters: exactly [the certified witness](../rotating_six_cycle/witness.json),
  SHA256 `22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12`.
* First modular check: 2026-11-16 01:18:28.026585–01:18:28.056408 UTC.
  Strengthened frozen check: 01:22:57.153339–01:22:57.183478 UTC.
* First stable-graph check: 01:21:10 UTC. Frozen strengthened check:
  01:22:57.208812–01:22:58.146359 UTC.
* Solver/version/SMT variables/assertions: no SMT solver. Python 3.14.8;
  exact Fraction arithmetic and `mpmath.iv` 1.4.1 at 120 decimal digits.
* Arithmetic: exact rational reduction modulo the checked prime 65521;
  directed rational-endpoint interval enclosures for a 25-variable Riccati
  equation, with entry box radius `10^-60`.
* Modular result: `det(I-A)=21996`, `det(A)=46798` modulo 65521; both
  are nonzero, with every intermediate rational denominator invertible.
* Interval result: unique real invariant graph `previous=H current`;
  stable forward norm below `1/20`; complementary twelfth inverse-power
  norm below `1/2`. Exactly five stable and five unstable directions, and
  the stable projection onto current coordinates is invertible.

[Proof and semantic scope](../../../proofs/24x6/nondegenerate_cycle/PROOF.md),
[modular certificate](certificate.json),
[stable-graph interval certificate](stable_graph_certificate.json).

Standalone recheck (no saved numerical guidance required):

```sh
python code/24x6/nondegenerate_cycle/check.py
python code/24x6/nondegenerate_cycle/check_stable_graph.py
```

Source:
[modular and derivative checker](../../../code/24x6/nondegenerate_cycle/check.py),
[directed interval graph checker](../../../code/24x6/nondegenerate_cycle/check_stable_graph.py).
Independent analytic and source audits by Agents 2 and 4 are in their
[provenance records](../../general/provenance/RESEARCH_LOG.md).

The nonlinear parameter/stable-chart argument is
[a separate analytic theorem](../../../proofs/general/cycle_persistence_transversality/PROOF.md).
Its completion and audit are required for the claim that every nearby
actual input matrix has a nonconverging positive initialization. Merely
persisting a projective orbit would leave an initialization gap.
No attracting cycle or open set of nonconverging initializations is claimed.
