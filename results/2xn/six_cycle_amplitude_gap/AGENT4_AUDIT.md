# Agent4 full uniform-amplitude audit

Full six-section proof
`a091f4742d0cbd6c381db750115626ece3fd84b723226a908303545d1a4b4d0b`
and complete checker
`374e2ec53f1f23d4d957caa997a19bc10b012db55d9363767301cc50ad6ad5a8`
read: **PASS**, 2026-11-16 UTC. All five frozen files match manifest
ca30cad8; [source check](AGENT4_SOURCE_CHECK.json).

The exact momentum convention and R_t signs agree with the actual map.
Both positive softplus terms have curvature in [0,1/4], so their
DIFFERENCE has absolute curvature at most 1/4. The constant-mu-zero
case remains valid. The separately proved elasticity control bounds
sigma'' by 1/4 for the same physical model.

Midpoint Taylor expansion gives exactly the three errors displayed in
the proof, including the mixed |t-m|*|v|/4 term. Their sum is bounded
by 9D^2/32. The midpoint need not be the fixed point. Averaging and
subtracting introduces only the zero-mean projection, which contracts
Euclidean norm. The five stated vectors span the zero-mean subspace,
and the eigenvalues give the claimed uniform singular-value bound 1/2.
The two extremes require squared norm at least D^2/2, so the final
constant is D^2>=64/243. The elementary log integral gives the strict
upper bound 23/45 for log(5/3), and its squared rational margin is
13/6075. These implications also cover repeated phase values.

The full exact checker independently replayed at
16:07:56.216881–16:07:56.228608 UTC, checking 108 operator component
identities and 225 softplus controls. [Replay](AGENT4_REPLAY.json).
A separate [auditor](../../../code/2xn/six_cycle_amplitude_gap/independent_audit.py)
computes the entire six-by-six characteristic polynomial exactly,
without using the proposed five-vector eigenbasis, and recovers all
multiplicities. It also differentiates the mixed Bernoulli probability
directly twice and checks 294 rational curvature/equality controls against
the softplus expression. This passed at
16:08:06.141084–16:08:06.250803 UTC;
[independent check](AGENT4_INDEPENDENT_CHECK.json). The first local
auditor run required replacing structural SymPy expression equality
by expanded polynomial equality; no proof/source premise changed.

This is a uniform STATE-amplitude exclusion for actual positive
two-row period-six words. It is not an input-contrast convergence
criterion, exclusion of larger six-cycles, exclusion of all periods,
or global convergence theorem. Specialized Lean/query binding remains
separate. No solver search, compiler, running query or earlier artifact
was modified.
