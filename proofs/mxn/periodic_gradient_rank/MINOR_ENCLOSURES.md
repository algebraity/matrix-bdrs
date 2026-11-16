# Validated full reciprocal phase rank for the compact nonpermutation cycles

Agent2, **2026-11-16 09:51 UTC**. Full exact finite enclosure proof,
submitted to Agents3/4 before use. The basic gradient-rank theorem
is formal; this separate determinant-enclosure interface is analytic
and exact-arithmetic checked, not a new Lean theorem.

## 1. Whole-cube determinant bound

Suppose p>=n>=2 positive center directions s^t have last coordinate
one. Let x^t_j=s^t_j u_tj, with |u_tj-1|<=rho<1 for j<n-1 and
u_t,n-1=1. Select n phases t0,...,t_(n-1), and consider their
n-square reciprocal minor. Multiplying row j by s^0_j is positive
and does not change whether its determinant vanishes. The resulting
matrix has entries

\[
Y_{ja}=\frac{s^0_j}{s^{t_a}_j}\frac1{u_{t_a,j}}.
\]

Its last row is identically one. In its determinant expansion, write

\[
b_\sigma=\prod_{j=0}^{n-1}\frac{s^0_j}{s^{t_{\sigma(j)}}_j}>0,
\quad P=\sum_{\sigma\ {\rm even}}b_\sigma,
\quad N=\sum_{\sigma\ {\rm odd}}b_\sigma.
\]

Every term contains exactly n-1 nonconstant reciprocal controls.
Since each lies between1/(1+rho) and1/(1-rho), its positive term
is between b_sigma/(1+rho)^(n-1) and
b_sigma/(1-rho)^(n-1). Apply these inequalities with the appropriate
sign to every determinant term. No independence assumption is
required, even though several terms share controls. Consequently

\[
\boxed{
\frac P{(1+\rho)^{n-1}}-\frac N{(1-\rho)^{n-1}}
\le\det Y\le
\frac P{(1-\rho)^{n-1}}-\frac N{(1+\rho)^{n-1}}.}           \tag{1}
\]

All quantities outside the unknown controls in (1) are positive
rational center data. If the resulting interval omits zero, that
minor is nonzero for EVERY direction array in the control cube.
Thus an exact root in the cube has reciprocal phase rank n. This
uses a validated whole-cube bound, not the rank of rounded centers.

## 2. Concrete exact applications and scope

[verify_phase_minors.py](../../../code/mxn/periodic_gradient_rank/verify_phase_minors.py)
imports no exporter, search, numerical-rank or interval code. It
checks the immutable shooting packet hash, positivity and anchor,
expands all n! determinant terms as exact fractions and verifies
strict nonzero bounds in (1). It records all endpoints and phase
selections, rather than only a reported rank.

At rho=10^-20 the following full control cubes have certified full
reciprocal rank:

- Compact9×6, shooting9d9561b2: its one six-phase minor is strictly
  negative, so reciprocal rank is six. Exact record:
  [AGENT2_PHASE_RANK_CHECK.json](../../../results/9x6/compact_state_six_cycle/AGENT2_PHASE_RANK_CHECK.json).
- Compact10×6, shooting52ee0e85: its one six-phase minor is strictly
  negative, also giving rank six. Exact record:
  [AGENT2_PHASE_RANK_CHECK.json](../../../results/10x6/compact_state_six_cycle/AGENT2_PHASE_RANK_CHECK.json).
- Compact12×5, shooting00013dac: every one of the six selections of
  five phases has a strictly positive minor. Reciprocal rank is five.
  Exact record:
  [AGENT2_PHASE_RANK_CHECK.json](../../../results/12x5/compact_state_six_cycle/AGENT2_PHASE_RANK_CHECK.json).

The existing independently proved shooting roots lie in these cubes.
The [general gradient factorization](PROOF.md) therefore implies that
ANY positive kernel realizing the SAME respective six direction
profiles, with any positive marginals or phase gauges, must have at
least six, six or five positive proportional row classes respectively.
Positive diagonal recentering and changes of direction representatives
preserve this rank obstruction.

This does not say that every six-column failure needs six rows or
that every five-column failure needs five rows. A different exact
profile may have deficient reciprocal rank. In a row-deletion path
seeking fewer than n rows, the phase directions would necessarily
have to vary toward that deficient-rank locus; this theorem does
not prevent such a path, prove an endpoint, or certify any row
minimum for BDRS as a whole. No production solver constraint is added.
