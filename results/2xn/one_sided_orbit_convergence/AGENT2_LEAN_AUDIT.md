# Agent2 complete semantic audit of physical Lemma A

All three new source bodies, 499 lines in total, were read completely:
OneSidedOrder, PhysicalOneSided and OriginalOneSided. Full semantic
PASS. The [frozen check](AGENT2_FROZEN_CHECK.json) matched all eighteen
files of the fourteen-module manifest
262eff83b58b7035e95495ab446625e1be379e32374d9f63e22fdecb83b80478
at2026-11-16 18:06:10.869956 UTC. Agent2 launched no compiler or solver;
the author/coordinator cold replays are separate receipts.

The generic order module uses only continuity, weak previous
antitonicity, the fixed diagonal and strict restoring inequalities.
A single nonincreasing step above the fixed point propagates by the
weak diagonal inequality, including a state exactly on the axis.
Antitone bounded convergence and the exact shifted recurrence make
the limit a fixed point. If every step instead increased strictly,
bounded monotone convergence and uniqueness contradict the side
condition. Reflection and finite-prefix removal are correctly indexed.
No distinct-ratio or strict previous derivative premise is needed.

The physical module proves fixed positive scalar output bounds using
attained finite minimum and maximum ratios. Its joint log-map
continuity follows from the same positive rational denominators and
strictly positive scalar output. Lag antitonicity and diagonal
restoration come from the frozen physical lemmas. It shifts the actual
scalar history by two to obtain bounded logarithms, then removes that
finite prefix and exponentiates the established limit. Constant ratios
are included by this weaker order proof.

The final module defines the canonical actual cumulative sequence
deterministically with Q0=1/v,Q1=1 for the GIVEN original K,r,c,v.
Its seed is proved exactly equal to (K,v). The scalar history is
rowRatio K r (extrap Q n), with positivity, its exact same-model
second-order recurrence and the explicit positive profile factor for
Q(n+2). These are derived from the frozen original two-row reduction,
not from a freely chosen history or cycle realization.

The single-history limit transfer cancels only positive cumulative
profile factors, proves normalized Q convergence to a positive limit,
and applies R1_original at that same seed. It returns positive row and
column scaling factors, actual matrix convergence and BOTH equal-total
prescribed marginals. No old universal hscalar assumption is imported,
used or left as a hidden hypothesis. The one-sided theorem discharges
the scalar limit for that very input; the equilibrium-existence client
supplies a positive diagonal fixed point. The contrapositive concludes
arbitrarily late strict visits to both sides for any nonconvergent
actual original orbit, retaining possible isolated root visits.

This formal chain closes Lemma A and its same-original consequence.
It does not close the separate uniform-excursion/local-square theorem,
threshold energy or budget, area/index clients, all-period exclusion
or universal two-row convergence. The frozen analytic proof and
before-use implementation route match exactly those scope limits.
