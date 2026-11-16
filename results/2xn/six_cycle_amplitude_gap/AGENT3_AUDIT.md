# Agent3 full analytic audit of the six-cycle amplitude gap

2026-11-16 UTC. Full six-section proof and complete standalone checker
review PASS on proof SHA-256
`a091f4742d0cbd6c381db750115626ece3fd84b723226a908303545d1a4b4d0b`.
See the [proof](../../../proofs/2xn/six_cycle_amplitude_gap/PROOF.md).
The specialized combined Lean amplitude client remains pending.

The two uniform curvature estimates refer to the SAME physical
finite-measure scalar map. The elasticity bound follows by ordinary
diagonal concavity and row-swapped reciprocal concavity, including
the constant-ratio zero-variance case. In the velocity formula the
second derivative is the difference of two numbers in [0,1/4];
paying 1/4 is correct. The positive A/B/C formulas also cover mu=0.

Taylor expansion is at the midpoint of the state-log range, with
no fixed-point assumption. The three remainder terms give exactly
`9*D^2/32`. Subtracting their six-phase mean gives the displayed
zero-mean cyclic operator, and orthogonal mean projection contracts
the Euclidean norm.

The five integer vectors are a full orthogonal basis of the
zero-mean subspace. Direct shift multiplication gives the three
claimed eigenvalue polynomials of L^T L. The first is at least
1/4 by a square, and the other two are at least one for mu>=0.
The two distinct extreme coordinates give D^2<=2*sum(xi^2).
These inequalities yield D^2>=64/243 with the stated constants.

The strict integral bound `log(5/3)<23/45`, together with the exact
positive square gap `13/6075`, proves the strict state-amplitude
ratio greater than 5/3. Weak or repeated phase extrema do not break
the argument; only nonconstancy, hence D>0, is needed.

The own fresh exact replay passed on 2026-11-16 at
16:09:09.684053–16:09:09.696040 UTC: 108 operator-component identities,
225 softplus derivative controls and all rational constants.
See [AGENT3_EXACT_REPLAY.json](AGENT3_EXACT_REPLAY.json).
All five frozen files match their hashes; see the
[source check](AGENT3_SOURCE_CHECK.json).

This is a necessary STATE-amplitude bound for actual nonconstant
two-row six-words, uniform in finite physical columns and positive
marginals. It is not a physical-input contrast bound, all-period
or all-six-word exclusion, convergence theorem or solver result.
No live query or worker was changed by this audit.
