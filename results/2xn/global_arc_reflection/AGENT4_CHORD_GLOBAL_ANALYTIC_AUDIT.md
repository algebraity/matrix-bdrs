# Agent4 full analytic audit of the chord-force global proof

**PASS**, 2026-11-16T22:28:23.678317+00:00. Read every part of all eight sections of
[CHORD_ENERGY_GLOBAL_CONVERGENCE.md](../../../proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md).
Final proof SHA256: `5b53d553d7bbe857000ea9549ea763da257b8036d7d6a3d7cdced8189f31d85e`.
This is an independent mathematical/source read. No new checker,
compiler, solver, trajectory, quadrature or numerical energy evaluation
was run by Agent4. A specialized finite checker and a complete new
Lean/original-input binding remain independent gates.

## Exact model and physical domains

The column-mass normalization cancels from the literal two-row F.
The endpoint chart is that of the SAME original physical column
profile. The nonconstant-ratio branch has strictly positive endpoint
masses and arc speed everywhere; the one-class branch is separately
constant after the accepted profile prefix. The extended diagonal's
range J is the physical positive-output interval in arc coordinates.
Consequently Dinv is defined along every integration path actually
used. The actual compact-tail assertion can be obtained by first
putting both scalar states in the fixed positive interval and then
applying F to its closed square: continuity and strict positive weights
put that entire image in a compact subinterval of the open range.
A further output places both states in that compact interval. Thus
arbitrary starts do not require a uniformly separated initial pair.

## Unit tangent kernel and finite TP2 argument

The centered column-log derivative divided by the actual arc speed has
unit c-norm. Its cross inner product is exactly the SAME endpoint
Pearson covariance, positive because the endpoint pair contributes
strictly to the finite covariance sum. The positive-kernel integral
also proves injectivity of X, so a nonzero incoming scalar displacement
has a strictly positive chord norm.

The TP2 proof is correct. With total mass one, the determinant of the
cross-moment matrix for row functions (1,P(u1),P(u2)) and column
functions (1,P(v1),P(v2)) is exactly the determinant of the 2-by-2
cross-covariance matrix. Finite Cauchy--Binet gives products of the
three-support evaluation determinants. For each strictly ordered
parameter pair the Mobius change f(Q)=Q/[sigma-(sigma-1)Q] has positive
second divided difference `sigma*(sigma-1)/product(denominators)`.
The evaluation determinant with rows (1,f(Q),Q) is therefore negative
on an increasing distinct support triple. Both factors have that same
sign, so every summand is nonnegative. Repeats and fewer than three
support classes give zero determinants safely. Positive speed factors
preserve the inequality under normalization. No unproved total
positivity assertion for arbitrary covariance kernels is imported.

The previously audited weak correlation monotonicity is sufficient;
its strict rich-support version is not needed.

## Coupled derivatives and the new force

Both derivative estimates use the SAME kernel. The global sharpened
reflection bound is a_lag<=K(R,r). The actual diagonal identity and
finite probability covariance bound give D'(R)K(R,D(R))<=kappa<1.
This is not a claim that D' alone is at most one. The coarser rate from
the frozen directional formal package would also suffice for this
argument. The new force is the tangent projection of the full column
chord from s to Dinv(s); it is not the old arc force Dinv(s)-s. Its
sign is strictly restoring because K is positive. Its integrated
potential is therefore nonnegative with only the physical fixed-point
zero. Together with the chord kinetic this produces a nonnegative
continuous pair quantity, zero only at the fixed pair.

The exact fixed-current derivative (14) checks: differentiation of
potential plus outgoing chord kinetic leaves the chord X(R)-X(q),
while the incoming chord derivative has tangent T(r) and a minus sign.
Keeping the old potential here would not permit that cancellation.

## The global nonturn payment

For positive incoming velocity and s>=q, the ordering required by TP2
is exactly z<=R and r<=s for z in [q,R]. It does not require s to lie
between R and r. Positivity of all kernel factors permits division by
K(R,s). Multiplying TP2 by the SAME reflection/diagonal bounds gives
D'a_lag K(z,s)<=kappa K(z,r). Weak monotonicity away from r and
R-q<=q-r then compare the new and old kernel integrals. This yields a
strictly negative speed derivative for every positive speed in the
nonturn region, including same-side inward moves. The old inward
implicit-energy counterexample does not invalidate this different
matched potential and kinetic.

## Turns, rest and both velocity orientations

For a turn s<=q, Dinv(z)>=R>=q along [s,q]. The resulting force
integral pays exactly at least half the outgoing chord square, leaving
the strictly negative incoming chord kinetic. The rest argument uses
the reverse inverse inequality below the fixed point; strictness comes
from the positive kernel on interior points. At the fixed pair there
is equality. If q is above the fixed point and the actual output is
above q, only the actual finite speed and continuity/strict monotonicity
are used to find the intermediate threshold with output q. No onto
property of the reflected lag map is assumed. All speed-path lags
remain in J because J is an interval.

Reversing the arc coordinate reverses both kernel orders and preserves
TP2, the correlation monotonicity, the derivative bounds and chord
norms. The transformed force is -gX(-q) and potential VX(-q), as stated.
No reciprocal symmetry of the physical measure or target marginals is
used to cover negative incoming velocities.

## All-time and original-input completion

Strict continuous pair descent on a fixed compact J0 squared forces
all pair cluster points to be the fixed pair: the consecutive energy
values have one limit, so their continuous positive loss tends to
zero. This handles aperiodic histories directly, without a maximum
period, finite-return hypothesis or previously unproved cumulative
projection-payment inequality.

The row-ratio/profile bridge preserves the SAME original K and
arbitrary auxiliary start. The final normalization restores the
original common marginal total C. The fixed equation gives row sum
r0; equal totals give r1, and both column sums are exactly original c.
The stated positive diagonal factors reconstruct the limit on the
original K. No transposition of the dynamics, auxiliary scalar limit,
changed row target or different physical model is used.

## Conclusion and limits of this audit

The complete analytic proof establishes convergence for all strictly
positive finite two-row matrices, all positive equal-total marginals
and all positive original auxiliary starts, subject only to the
explicit accepted exact-reduction/global-arc dependencies cited in the
paper. No balance, contrast, support-count, small-step or symmetry
restriction remains. The old two-column theorem is separate. This
read does not establish a specialized checker result, a completed new
formal chain, a convergence rate, or a general three-row/three-column
extension. The latter has a surface rather than a totally ordered
curve; no such extension is inferred here.

## Final coordinate-notation revision

At 2026-11-16T22:30:39.402619+00:00, read the entire diff from the preserved initial582a proof. The revision explicitly uses the endpoint preimages w_i=h_inverse(u_i), z_i=h_inverse(v_i) in the finite TP2 covariance/difference formulas and their exponential ratios. It does not change the analytic argument. All eight-section checks above apply to final5b53d553; the initial audit/receipt bytes are preserved in `.work/agent4-chord-global-audit-initial-582a`. Final analytic status remains **PASS**.
