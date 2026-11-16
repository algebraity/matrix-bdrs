# Scalar energy and map-to-energy verification

The inherited `ImplicitEnergy.lean` and new `ScalarBridge.lean` use Lean
4.35.0 (commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc) and the read-only
mathlib dependency tree under `/hdd/math/machine-proofs-omfg`.
Run `bash code/general/lean/check.sh` from the current repository root.
All new build artifacts stay in `.work/lean`.

`ImplicitEnergy.lean` was copied without mathematical modification from the
verification session and freshly checked at 2026-11-16 00:58:04 UTC.
It formalizes the implicit scalar energy argument assuming a strong convex
potential and proves that a continuous strongly monotone residual on an
open convex interval has the necessary integral potential.

The new `scalar_orbit_converges` in `ScalarBridge.lean` assumes only a real
map σ which is continuous, strictly increasing, has bounded image, and obeys
σ(b)−σ(a)≤κ(b−a) for a≤b with 0<κ<1. It proves existence of a fixed point
and convergence of every sequence x(n+2)=σ(2x(n+1)−x(n)). It constructs
the inverse residual, its continuous primitive, strong convexity, and the
image domain rather than assuming those properties. No endpoint derivatives
or endpoint integrability are assumed.

This is a full formalization of the generic scalar theorem. The finite-sum
two-column Sinkhorn slope and positivity calculations and the application of
this scalar theorem to them remain a separate step. This file is therefore
not yet certification of universal mx2 BDRS convergence.

Every successful axiom report lists only `propext`, `Classical.choice`,
and `Quot.sound`. Failed exploratory runs are recorded in the agent ledger;
they do not count as verification. No `sorry` or custom axioms occur in the
accepted sources.
