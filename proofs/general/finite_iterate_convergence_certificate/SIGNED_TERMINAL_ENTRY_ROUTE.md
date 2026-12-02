# A full signed-state entry certificate into the explicit local basin

Agent4, 2026-11-17 UTC. Complete derivation BEFORE a separate entry
checker or any entry-cover run. This uses the byte-identical canonical
[local terminal proof](LOCAL_TERMINAL_BOX.md), SHA256 `bd63fc71...`,
and the reviewed [signed chart](SIGNED_RESIDUAL_CHART.md) and
[centered signed enclosure](CENTERED_SIGNED_STATE_ENCLOSURE.md).
No old return-Jacobian schema, implementation or result is changed.

## 1. The exact fixed target, local theorem and signed absorber

Use the literal matrix K_d and independent diagonal increments from
the signed-chart proof, with uniform ORIGINAL targets
r=c=(C/3,C/3,C/3), C>0, and anchor column2. Define exact rationals

    delta0=2^(-15), T=10001/10000, I=[1/T,T].

For every fixed d in [0,delta0]^3, the local theorem proves that the
positive-profile pair box I^4 is invariant. In its anchored logarithmic
coordinates the actual two-step pair map is a contraction with factor
at most15/16. Every pair entering this box therefore converges to its
unique one-step fixed pair. The common factor C/3 cancels in the column
map, so the probability-target local proof applies to every original C.
The fixed point need not be computed.

Choose a positive rational delta<=delta0. The signed chart is

    q(x,e)=(1/x,1/s,1), s=(x+1)/2+e.

The previous chart pair is (y,f), with t=(y+1)/2+f. Its true global
absorber is the FULL four-dimensional rectangle

    B_delta=([1/10,10] x [-delta,delta])^2.

It is convex, compact, inside x,s,y,t>0, forward invariant, and absorbs
EVERY positive pair after two updates. The source box is the entire
seven-input product [0,delta]^3 x B_delta. All three parameters remain
independent and all four state coordinates remain covered.

## 2. An exact rational terminal test

For a valid enclosure Y of a current signed pair, form interval
enclosures of the FOUR actual functions

    x, s=(x+1)/2+e, y, t=(y+1)/2+f.                 (1)

Accept terminal membership only when EACH entire enclosure is contained
in the exact rational interval I. Since I is invariant under reciprocal,

    z in I if and only if 1/z in I,

this proves that the entire current/previous positive-profile enclosure
belongs to the literal local box I^4. This is sufficient even when
the affine functions in (1) are enclosed without exploiting correlations.
They are not replaced by state midpoints or tested individually at a
sampled parameter.

At dyadic scale S=2^p, if [l/S,u/S] encloses one function in (1), the
membership conditions are the EXACT integer comparisons

    10001*l >= 10000*S, 10000*u <= 10001*S.          (2)

Do not test containment in an outward-rounded enlargement of I; that
would admit values outside the proved local basin. Signed e,f are not
themselves required to lie in I or to be positive.

## 3. The per-cell finite prefix, including every possible entry stage

A recipe declares an integer N>=0. For a source cell, retain the WHOLE
parameter cell P and initialize its four signed-state intervals. At
stages j=0,1,...,N, test (1),(2) on the current enclosure. A successful
test certifies that ALL actual states from that cell are in the common
local basin by time j, for their SAME fixed parameters.

If j<N and no test succeeded, advance one state using the reviewed
literal small-eta rational graph and centered signed enclosure. The
full OLD ordinary DG on the full OLD physical rectangle is still used
for that stage's mean-value enclosure. Retain all its mandatory x,s,y,t
and reciprocal guards, whole uncertain-P center evaluation, valid
natural/centered/global-range intersections and OLD-current bottom copy.
No state point or parameter midpoint is substituted.

There is NO derivative RETURN product in this variant. In particular
there is no row-norm threshold for D(G^M), no log-Jacobian factor and no
new local contraction norm to infer from a computed trajectory. The
already-proved local theorem pays every subsequent iterate. To reach
stage N the checker needs N state updates, not the N-1 updates sufficient
for an N-factor derivative-product checker.

A leaf may use its first SUCCESSFUL ENCLOSURE test. Its recorded j is
an upper bound on the actual entry time for every point of the cell;
it need not equal any individual orbit's first hitting time. Different
leaves may have different j<=N. Failed guards, empty intersections or
no successful test by N leave the cell unresolved. They are never
evidence of nonconvergence and never allow omitting an intermediate stage.

## 4. Full closed coverage implies the all-history original conclusion

Use the same deterministic weighted ABSOLUTE-width closed binary cover
of all seven inputs as in the signed proof. Each fixed split scale is
positive rational; compare weighted widths exactly, use fixed tie order,
and split at the exact rational midpoint into BOTH closed children.
The children cover their parent, including the midpoint.

An accepted leaf is removed only after a valid terminal test at some
j<=N. PASS requires the entire finite binary tree to be resolved into
accepted leaves, with the full-tree accounting checks. An unresolved
node at a depth, node, time, denominator or precision limit yields
INCONCLUSIVE. Traversal digests are diagnostic, not a substitute for
reconstructing every tested leaf and every prefix.

Fix an actual parameter and initial state in B_delta. A full cover puts
it in an accepted leaf, whose prefix reaches I^4 by its recorded time.
Local invariance and attraction then give convergence of its ENTIRE
history, not just one residue class. Two-step global absorption includes
every positive initial pair, with a safe global entry bound N+2.

For every original auxiliary start v0>0 the exact cumulative seeds are
Q0=1/v0,Q1=1. Their anchored profile pair is among these arbitrary pairs.
At a fixed direction q*>0, the actual map satisfies S(q*)=lambda*q*.
With a*=r/(K_d q*), the matrix diag(a*)K_d diag(q*) has row sums r and
column sums c/lambda. Equality of ORIGINAL totals gives lambda=1. The
limit therefore has both original marginals and positive factors of
the SAME original K_d.

The actual matrix output at a bare positive extrapolation z is

    diag(r/(K_d z)) K_d diag(S(z)).                 (3)

It is continuous and unchanged by common scaling of z. Profile-pair
convergence proves convergence of these SAME original outputs. Literal
auxiliary or cumulative scalar convergence is neither needed nor claimed.

## 5. Completeness at the base uses a FIXED compact state box

This is an existence theorem for SOME finite N and positive delta; it
does not prove global convergence for delta0 itself. First fix the thick
box B_bar=B_delta0, independently of any eventual smaller delta. It is
invariant for every parameter in [0,delta0]^3 and has uniform positive
chart bounds. At d=0 the completed rank-two all-pairs theorem applies
to every point of B_bar, and its balanced fixed profile is (1,1,1).

Let a=log T. At d=0 the center drift in the local proof is exactly zero.
Its derivative bound therefore also makes every smaller centered log
pair cube of radius 0<b<=a invariant: the new top norm is at most
(15/16)b and the old current is copied. In particular the open cube
of radius a/2 is invariant and contains the base fixed pair.

Every base state from B_bar eventually enters that smaller cube.
Continuity makes entry at its particular finite time valid on an open
neighborhood of the starting state. A finite cover of compact B_bar
gives a common entry time N: points entering earlier stay inside the
invariant smaller cube until time N. Thus the four inverse-profile
functions in (1) at that time are all in [exp(-a/2),exp(a/2)], strictly
inside I, uniformly over B_bar.

The finite map G_d^N is jointly continuous in (d,state) on the fixed
compact parameter/state domain. Hence some positive delta1<=delta0
keeps ALL time-N images of [0,delta1]^3 x B_bar strictly inside the
terminal inequalities, with one uniform positive margin. Only now
restrict starting states to B_delta for delta<=delta1. A dyadic choice
delta=2^(-k), k>=15, loses no existence. This compact argument controls
the whole parameter box; it never deletes the two residual directions.

## 6. Finite interval refinement detects entry, with a separate schema

Fix N and a sufficiently small positive delta from Section5. The finite
literal state graph, including all N possible state advances, has uniform
strong consistency as full input mesh and 2^(-p) tend to zero. Actual
prefixes remain in the positive absorber. All natural and extra center
guards eventually pass uniformly; valid centered intersections only
tighten the natural state enclosure. Affine evaluation of (1) preserves
consistency. For sufficiently fine mesh and precision, its time-N
intervals lie inside the exact I, because the true images have a strict
uniform margin there. Thus a sufficiently refined complete finite tree
accepts every leaf by time N, even if earlier tests were inconclusive.

Fairly varying N, positive dyadic delta<=delta0, precision, full-cover
depth and operational budgets consequently finds SOME such entry
certificate. This is a semidecision completeness statement. A finite
unsuccessful recipe remains INCONCLUSIVE. The proof does not supply
numerical N, a global positive radius, a cover size or an efficiency bound.

The implementation needs its own ENTRY method/schema and source packet.
It must pin the unchanged local theorem, both signed state proofs,
delta<=delta0, literal I and exact tests (2), all seven source bounds,
current-first order, stage-zero through stage-N semantics, whole-P
centering, mandatory guards, fixed split scales/ties and full coverage.
Independent exact controls must test both terminal boundaries and values
just outside them, signed uncertain-parameter state prefixes, OLD-current
copying, entry at different certified times and unresolved-cover semantics.
Source/input pins must be authenticated before and after execution.

No entry graph/checker, arithmetic control, state evaluation, numerical
trajectory, successful cover or positive GLOBAL delta has been run or
produced here. All old return-product sources and results remain held.
The explicit2^(-15) remains a LOCAL-basin parameter bound until a full
accepted entry certificate supplies its own stated global parameter box.
