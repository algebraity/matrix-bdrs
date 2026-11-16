# Independent twelve-row stable-space certificate audit

Agent 4. Full source/semantic audit and directed-interval replays passed
**2026-11-16 07:03–07:04 UTC**. Size **12×6**, period **6**; six
root parameters and 21 Riccati variables. No SMT solver was used (zero
solver variables/assertions). Precision is **250 decimal digits** using
directed mpmath 1.4.1 intervals; recentering guidance uses 180 digits and
is not a correctness premise.

## 1. The physical root is the original interval model

This result concerns only the original interval certificate
`17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f`.
It does not concern the separately rounded compact `93f6fc...` model.
The saved refined parameter certificate has SHA256
`242c6864df2317d28fd4e0e3c2e07e539c62a439636c681ebd4098b5e20f8236`;
the stable-graph certificate has SHA256
`ba0a901b5772b0a34e4a3952d3f5348b7edc6827b6005e2487f133b4c6f7feda`.

The original normalized six-control cube has radius `10^-30` and its
unique positive physical root was already independently certified.
The refinement multiplies only the six free physical seed/mass centers
by the saved positive rational recentering coordinates. Fixed entries,
q, z, target, alpha, the original input column factor, auxiliary start
and column marginals remain exactly equal. Each new radius-`10^-100`
control interval, mapped through its recentering multiplier, lies
strictly inside the corresponding original control interval. Thus a
root in the refinement is the same physical root by old-box uniqueness.

The standalone raw-quotient root checker passed on the **saved** refined
certificate at **07:03:25.024458–07:03:25.073436 UTC**, including all 66
row distinctions. See [AGENT4_PARAMETER_REPLAY.json](AGENT4_PARAMETER_REPLAY.json).
The additional [direct saved-data replay](../../../code/12x6/nondegenerate_cycle/independent_replay.py)
checks every physical recentering identity and containment inequality
with exact Fraction arithmetic. It does not rerun approximate Newton
guidance or eigenvector selection. Its interval graph replay passed at
**07:04:45.551529–07:04:45.771021 UTC**; full hashes and exact dyadic
upper bounds are in [AGENT4_GRAPH_REPLAY.json](AGENT4_GRAPH_REPLAY.json).

## 2. Phase derivatives and coordinate conventions

I read the entire twelve-row checker and its eighteen-row parameter/
monodromy helper, plus the shared matrix, directed-endpoint and phase
Jacobian code. The quotient-rule root replay is independent of the
posterior derivatives used for numerical guidance.

For fixed positive K,r, the log-Sinkhorn derivative is correctly
constructed as

`T_jh = z_h/D_j · sum_i K_ij r_i K_ih/(Kz)_i²`.

Subtracting its last output row gives the last-coordinate-zero gauge.
The phase derivative in **current-first** order is
`[[2J,-J],[I,0]]`, and monodromy multiplies the six chronological phase
derivatives on the left. Its initial K-relative current/previous
directions are `R^-1 q, R^-2 q`. Passing to the actual input
`M=K diag(R^-1 q)` is a log translation, so it preserves this derivative
and sets the actual current direction to zero. The valid auxiliary
start is the already certified ratio of those two directions.

## 3. A seven-dimensional invariant graph

The exact coordinate permutation takes free coordinates
`[0,1,2,3,4,5,8]` and dependent coordinates `[6,7,9]` in the original
ten-dimensional current-first order. In this order write monodromy as
`[[A11,A12],[A21,A22]]`, with free dimension seven. The graph equation
for a real 3×7 matrix H is

`A21+A22 H-H(A11+A12 H)=0`.

Its derivative on an increment E is `U E-E G`, where
`G=A11+A12 H` and `U=A22-H A12`. The checker’s row-major 21×21
derivative has precisely these coefficients, including both rectangular
dimensions. Its preconditioned derivative defect is below one half and
its displacement plus defect times `10^-70` is strictly below that
radius. The square preconditioner is invertible because its product
with the derivative has defect below one. The resulting contraction
therefore proves an exact invariant graph for each enclosed actual
monodromy, not merely an approximate graph.

The directed bounds prove `||G^4||∞<1/2` and `||U^-4||∞<1/2`.
For the inverse, `||I-U Cu||∞<1/2` proves U invertible; the Neumann
estimate encloses `U^-1-Cu` within
`||Cu||∞ eta/(1-eta)`. Expanding the fourth power of the resulting
entrywise enclosure is safe despite its dependencies.

These power bounds give exactly seven stable and three unstable
dimensions. For example, with beta=9/10 and either B=G or B=U^-1,
`max_{0≤j<4} beta^-j ||B^j x||∞` is an adapted norm in which B contracts
by at most beta, since `||B^4||∞<1/2<beta^4`. In triangular graph
coordinates the invariant unstable complement is obtained from the
convergent series `L=sum_{j≥0} G^j A12 U^-(j+1)`, which solves
`G L+A12=L U`. Thus these are stable/unstable subspaces of the full
monodromy, not just a quotient eigenvalue interpretation.

All five current coordinates are free graph coordinates. Their stable
projection is surjective with the exact right inverse obtained by
setting the remaining two free coordinates to zero. No approximate
singular-value or eigenvector rank estimate is used.

## 4. Scope

The canonical checker also passed independently at
**07:03:19.253983–07:03:19.509539 UTC**. The saved-data replay above
additionally ties its graph computation directly to the stored refined
root, avoiding any dependence on recomputed recentering guidance.

The linear hypotheses of the fully written
[stable-chart and initial-slice theorem](../../../proofs/general/cycle_persistence_transversality/PROOF.md)
are satisfied, including stable dimension at least five and onto current
projection. No invertibility of the entire monodromy is required.
The concrete nonlinear actual-matrix application and its full Lean
formalization retain their own statuses. The graph certificate alone
does not assert attracting cycles, open sets of bad starts, or any
stability property of the separate compact twelve-row root.
