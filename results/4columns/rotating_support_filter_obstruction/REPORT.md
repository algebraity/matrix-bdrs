# Four-column rotating data pass all current finite support/order constraints

Status: **exact independently audited necessary-data obstruction**;
full Lean certification remains pending. There
is no matrix witness or periodic BDRS failure claim.

Use uniform c=1/4, total row mass one and q=(2^14,2^13,1,2^9).
The [exact certificate](certificate.json) supplies the inferred
gradient, Euler normalization, transition scalar and common
potential assignment for its four rotated phases.

* Check start/stop: **2026-11-16 03:26:07.254001–03:26:07.256395 UTC**.
* Shape/period: arbitrary row count x4, prescribed rotating period4;
  only necessary finite data, with exact parameter values above.
* Solver: none, zero solver variables and assertions.
* Arithmetic: Python3.14.8 unbounded rational arithmetic; all log
  expressions are exact rational multiples of positive log2.
  Interval precision is not used.
* All12 ordered output-log supports and optimized concavity
  supports pass strictly; all48 strict gradient-component tests
  and all20 elementary multiplicative cycles pass. All24 full
  permutations are checked. Input-log supports also pass.

The [full proof](../../../proofs/general/rotating_support_filter_obstruction/PROOF.md)
also shows exactly why the earlier single-transposition argument
does not extend to the half rotation's two exchanged pairs.
Both pair contributions are nonzero and their weighted sums have
the required signs. No equality forces either pair to disappear.

Reproduce with
`python code/general/rotating_support_filter_obstruction/check.py`.
The [check summary](exact_check.json) records the finite counts.
This proves that those finite inequality families alone cannot
settle universal rotating-four-cycle exclusion. The special
positive log-linear row representation and actual existence remain open.

Agent2's full independent analytic audit and exact checker replay
pass at **03:33:09 UTC**. Section8 of the full proof further
gives the explicit region
`abs(log(q'_j)-log(q_j))<=1/1000` for every coordinate: all
stated finite filters pass throughout this box. The rational
margin/constant checks replayed at
**03:33:09.944800–03:33:09.947310 UTC**. Agent2 independently
audited the complete extension and replayed its checker at
**03:42:45 UTC**, passing. Full Lean certification remains pending.
