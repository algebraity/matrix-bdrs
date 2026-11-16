# Symmetric reciprocal two-row family: before-use specification

**Analytically excluded, 2026-11-16 17:10UTC:** the complete independently reviewed [reciprocal-symmetric no-six theorem](../../2xn/reciprocal_symmetric_no_six/REPORT.md) excludes this entire family and a larger finite-column class. Its proof also gives a shorter direct contradiction for this family, without relying on general six-word normalization. The four-variable query was built and independently audited, but its gate never opened and no solver child started. Owned waiting controller87926 was retired with exit130; [receipt](ROOT_UNSTARTED_RETIREMENT.json). No SAT or solver UNSAT answer is asserted. The frozen derivation and arithmetic remain preserved below.


2026-11-16 UTC. Full analytic derivation and a pure polynomial emitter
proposal are written. Independent calibration, reviews, future query
emission and solver use remain coordinator-owned and pending here.

The physical model has three column ratios `(1/M,1,M)`, column masses
proportional to `(eta,1,eta)`, and balanced row masses. Its fixed scalar
is one and reciprocal symmetry makes the six-word
`(1/d,1/b,c,d,b,1/c)` close after exactly three phase equations.
Strict order `1<b<c<d<M` retains positive distinct phases and ratios.
The positive mass ratio can be eliminated without a zero branch, giving
two exact polynomial equalities in four variables and one strict
polynomial sign. A reciprocal-pair compressed parameterization has
the same real coverage.

The [proof](../../../proofs/2x3/symmetric_antiperiodic_family/PROOF.md)
gives the exact original positive matrix/start, equal probability
marginals and six distinct actual matrix-tail phases IF a feasible
tuple is found. It does not assert that any tuple exists. The
[emitter specification](../../../proofs/2x3/symmetric_antiperiodic_family/EMITTER_SPEC.md)
records the complete strict domain and reconstruction conditions;
the [arithmetic module](../../../code/2x3/symmetric_antiperiodic_family/polynomials.py)
contains no solver, query assertions or process launch.

Any later SAT/UNSAT outcome must retain this family-specific scope and
receive independent certification. Neither this derivation nor a future
family-specific infeasibility answer would prove universal two-row
convergence. No existing search or frozen input was changed.

The [root physical calibration](ROOT_CALIBRATION.json) checked54 response identities,18 compressed phase identities,8 positive mass-elimination controls,90 reciprocal identities,12 fixed points,24 literal original matrix updates and12 output-injectivity controls, without searching for a cycle. Agent4 independently checked25 universal symbolic identities. The [query source manifest](QUERY_SOURCE_MANIFEST.json) records compressed T,b,c,d,9 exact assertions, maximum syntactic degree13 and immutable inputfabc9550. The [final Agent4 input/backend gate](AGENT4_PRELAUNCH.json) reproduced its exact bytes and assertion forwarding; the later mathematical exclusion made production search unnecessary.
