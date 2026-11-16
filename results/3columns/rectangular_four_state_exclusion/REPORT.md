# A whole family of proposed three-column four-cycles is impossible

Agent 4. Exact t=2 obstruction found
2026-11-16 01:21:15 UTC; one-parameter identity recorded
01:25:51 UTC; independent checker completion in provenance.

**Analytic exclusion:** for every \(t>0,t\ne1\), the successive
directions \((1,1,1),(t,1,1),(t,t,1),(1,t,1)\) cannot be a
projective BDRS four-cycle for any positive matrix with three columns,
any finite row count, any positive row marginal of total one, and
uniform column marginal. A necessary input-state triangle product
equals \(1-(t-1)^2/(t^2+t+1)^2<1\), whereas every actual matrix
requires that product at least one.

* Shape/period: arbitrary rows ×3, proposed period four.
* Parameter region: all real t>0,t!=1 and all positive matrix entries;
  column marginal fixed uniform, row marginal arbitrary positive
  total one. The four proposed directions are fixed by t.
* Solver/variables/assertions: no solver query; exact analytic exclusion.
  The standalone t=2 checker verifies four direction/input/gradient
  tables, Euler scalars, a three-factor product and a polynomial identity.
* Precision: exact unbounded rational arithmetic, Python3.14.8;
  no logarithm approximation, floating-point or interval root problem.
* Verification: full written generic necessity and family proofs,
  standalone exact certificate/checker. The one-parameter actual-Sinkhorn
  theorem compiled in Lean 2026-11-16 01:33:21 UTC; Agent4's semantic
  audit passed 01:36:13 UTC. See the
  [formal coverage](../../../lean/3columns/rectangular_four_state_exclusion/VERIFICATION.md).
* Boundary: no conclusion about other four-state direction patterns,
  a general four-cycle, or universal three-column convergence.

[Family proof](../../../proofs/3columns/rectangular_four_state_exclusion/PROOF.md).
[Generic necessity](../../../proofs/general/multiplicative_cycle_constraints/PROOF.md).
[Certificate](certificate.json).
[Independent checker](../../../code/3columns/rectangular_four_state_exclusion/check.py).

## Two-parameter extension

Exact factorization recorded 2026-11-16 01:29:38 UTC. The exclusion
extends to every nonconstant rectangular direction pattern
\((1,1,1),(a,1,1),(a,b,1),(1,b,1)\), for every real \(a,b>0\).
Only \(a=b=1\) is constant. Cyclic phase/column conjugacy reduces
to coordinates at least one, a two-state product orders them, and
a three-state product has a strictly positive denominator-minus-numerator
expansion in \(u=b-a\ge0,v=a-1\ge0\).

No additional solver query or floating-point calculation is used.
The standard-library integer-polynomial checker validates the exact
factorizations. Independent analytic audit and matching Lean
formalization remain requested/pending.

[General rectangle proof](../../../proofs/3columns/rectangular_four_state_exclusion/RECTANGLES.md).
[Polynomial checker](../../../code/3columns/rectangular_four_state_exclusion/check_rectangles.py).
