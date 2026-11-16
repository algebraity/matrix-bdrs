# Five-column rotating data pass all current finite support/order constraints

Status: **exact independently audited necessary-data obstruction**;
full Lean certification remains pending. There
is no matrix witness or periodic BDRS failure claim.

Use uniform c=1/5, total row mass one and
q=(2^28,2^26,1,2^18,2^18). The [exact certificate](certificate.json)
supplies the inferred gradient, Euler normalization, transition
scalar and common potential assignment for the five rotations.
The profile has full cyclic period five despite the repeated entry.

* Check start/stop: **2026-11-16 03:26:07.257101–03:26:07.265437 UTC**.
* Shape/period: arbitrary row count x5, prescribed rotating period5;
  only necessary finite data, at the exact parameters above.
* Solver: none, zero solver variables and assertions.
* Arithmetic: Python3.14.8 unbounded rationals; logarithms are
  exact rational multiples of positive log2. No interval precision.
* All20 ordered output-log and optimized concavity supports pass
  strictly. All100 strict gradient-component tests and84 elementary
  multiplicative cycles pass; all120 full permutations are checked.
  Input-log supports also pass.

The [complete proof](../../../proofs/general/rotating_support_filter_obstruction/PROOF.md)
provides exact sign tables and abstract interpolants. Reproduce
with `python code/general/rotating_support_filter_obstruction/check.py`.
The [check summary](exact_check.json) gives the finite counts.

The output-log, gradient-order and concavity finite filters together
therefore cannot establish universal rotating-five-cycle exclusion.
The special positive log-linear row representation could still
exclude this profile. Actual rotating-five-cycle existence remains open.

Agent2's full independent analytic audit and exact checker replay
pass at **03:33:09 UTC**. Section8 additionally shows all the
stated filters pass throughout
`abs(log(q'_j)-log(q_j))<=1/1000` in every coordinate. The
exact rational margin/constant checks replayed at
**03:33:09.948036–03:33:09.956727 UTC**. Agent2 independently
audited the complete extension and replayed its checker at
**03:42:45 UTC**, passing. Full Lean certification remains pending.
