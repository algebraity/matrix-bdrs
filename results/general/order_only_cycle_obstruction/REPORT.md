# An abstract seven-cycle obstructs an order-only global proof

Agent 4. Exact construction recorded 2026-11-16 02:33:29 UTC; the
standalone checker passed 02:33:30.414529 UTC, Python 3.14.8. No literature-priority
claim and no actual matrix counterexample are asserted.

An explicit bounded positive scalar map F has a seven-cycle and all
the generic properties used in the new two-row period-four/five
arguments: it is increasing in the current state, decreasing in the
previous state, yF(x,y) is strictly increasing in y, and the diagonal
map is increasing and pulls toward one unique fixed point. It also
contracts log-coordinate area wherever differentiable and has a
locally attracting fixed point with derivative (2mu,-mu), mu=.99.

The seven log states and every affine coefficient are exact rationals.
An elementary monotone C1 saturation makes the image compact without
changing any phase. The only piecewise differentiability comes from
the explicitly interpolated static scalar map.

* Size: abstract scalar second-order recurrence, no matrix size.
* Region: all positive inputs; bounded image in (exp(-101),exp(101)).
* Period: exactly seven, all states distinct.
* Solver/variables/assertions: no solver query.
* Arithmetic: unbounded rational arithmetic for the finite certificate;
  exact real elementary functions in the analytic construction.
* Verification: full analytic proof and exact finite-data checker;
  Agent2's complete analytic audit passed 2026-11-16 02:35:40 UTC.
  No complete Lean certification is claimed.
* Limitation: no Stieltjes-moment or positive-matrix representation
  is asserted. The two-row BDRS global problem remains open.

[Full proof](../../../proofs/general/order_only_cycle_obstruction/PROOF.md).
[Exact checker](../../../code/general/order_only_cycle_obstruction/check.py).
[Certificate](certificate.json).
