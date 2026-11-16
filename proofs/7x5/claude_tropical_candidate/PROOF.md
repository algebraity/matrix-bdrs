# Certification plan for the supplied tropical seven-by-five candidate

Coordinator, 2026-11-16 UTC. Written before the concrete directed-interval
certificate is generated. The supplied decimal-log data are numerical
guidance. No statement below asserts that a concrete certificate has
already passed.

## 1. A separate exact positive physical model

Start with the supplied seed4_1 decimal strings X, log_r, log_c and log_v.
Subtract each row maximum from X before exponentiating; positive row
scaling does not change the projective Sinkhorn map. Independently scale
r and c to positive probability vectors. Common scalings of either
marginal only rescale the Sinkhorn output, so its direction is unchanged.
Use high-precision exponentials as guidance and round to exact positive
rational entries. Normalize the rounded marginals by their EXACT rational
sums. The resulting rational matrix K and probability marginals r,c,
not the unrounded exponentials, define the model to be certified.

The numerical incoming projective pair is current q=1 and previous
q=exp(-log_v), with the final coordinate fixed to one. This is the
cumulative representation of original input exp(X) and auxiliary
exp(log_v), after the row gauge. The normalized approximate pair is only
a starting point for Newton refinement of the newly fixed rational model.
No persistence assertion under rounding is needed: root existence for
that exact model is checked separately.

## 2. The eight-dimensional exact periodic equation

For positive K,r,c define S(z)=c/[K^T(r/(Kz))]. For normalized current
and previous positive five-vectors, their next current direction is
S(current^2/previous), normalized to final coordinate one. The next
previous direction is the old current. This is a smooth rational map
P on eight positive free coordinates, with strictly positive denominators.

Let a be a positive rational eight-coordinate center and write the state
as a*u coordinatewise, where u lies in the rational closed box
U=[1-epsilon,1+epsilon]^8 with0<epsilon<1. Define

    F(u)=P^6(a*u)/a-u.

All divisions are componentwise. The actual state center, radius and
rational preconditioner C are supplied in the concrete certificate.
The exact quotient-rule derivative of this same rational map is the
one evaluated by the standalone replay checker.

If directed interval arithmetic proves C is nonsingular over Q,

    sup_U ||I-C*DF||_infinity < 1/2,
    (Id-C*F)(U) is strictly inside U,

then the contraction mapping theorem on U gives a unique fixed point
of Id-CF. Nonsingularity of C makes it a zero of F. This is an exact
positive period-six point of the normalized pair map. Positivity of
every intermediate state and all denominators is checked on U, not
inferred from the numerical orbit.

The reusable [general proof](../../general/periodic_state_interval/PROOF.md)
and [direct quotient-rule checker](../../../code/general/periodic_state_interval/check.py)
provide the mathematical and executable conditions. No solver proof,
floating-point sign or uncertified tropical limit supplies root existence.

## 3. Phase separation and a valid original failure

The same interval replay encloses the six normalized current directions
and proves, for every unordered pair of phases, a strictly separated
coordinate. Consequently these six directions are distinct and the
periodic direction word has least period six.

For the exact current and previous root vectors construct

    M_ij=K_ij*current_root_j,
    v_j=current_root_j/previous_root_j.

All entries and auxiliary values are strictly positive, and both
marginal totals are one. The existing complete positive projective-cycle
realization takes this exact pair to every original BDRS update. Positive
common scalar gauges in the cumulative recurrence cancel from the matrix
updates. Equal actual matrices would force proportional cumulative column
factors, since K is strictly positive; the separated directions therefore
give six distinct matrix-tail phases. The original matrix sequence does
not converge. No reachability premise or equality at update zero is needed.
See the [original realization](../../general/projective_cycle_realization/PROOF.md).

Thus an independently replayed concrete positive root/phase certificate
would establish a genuine seven-by-five failure. A separate exact fixed
matrix audit can prove rank five and pairwise nonproportional rows; those
structural properties are not needed for the initial nonconvergence
conclusion. A complete specialized Lean binding, if later supplied, must
bind this exact rational model and root certificate rather than a different
seven-row witness.

## 4. Current scope

Every supplied source is frozen and hash-recorded without modifying
Claude's files. Numerical multi-precision residuals and conditioning are
guidance only. Until the directed root certificate, independent replay
and original-start binding pass, the supplied example remains a candidate.
No stability, openness, reduced contrast, six-by-five example or global
convergence result follows from this plan.
