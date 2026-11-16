# Independent free-block-mass wrapper audit

Agent 4. Complete wrapper source read at **2026-11-16 07:36 UTC**;
uniform-endpoint delta read at **07:38 UTC**. Source/model/derivative
audit **PASS**. Numerical guidance only; no five-column endpoint is
asserted. No corrector, solver or continuation was run by this auditor.

The old active wrapper is archived as `0f307449...`; the new optional
uniform-column endpoint is a separate archived runtime `336ea1f1...`.
The base evaluator `c315427f...` is unchanged. Its full audit is
[AGENT4_SOURCE_AUDIT.md](AGENT4_SOURCE_AUDIT.md).

## 1. Positive block masses and exact theta forcing

With `x=exp(theta)`, the masses are `w0=x/(1+x)` and `w1=1/(1+x)`.
Both are positive and sum to one. The first six row masses are `w0/6`
and the next six are `w1/6`. Their derivatives are exactly `r_i*w1`
and `-r_i*w0`, respectively; the derivatives sum to zero. Using w1
directly avoids cancellation in `1-w0`.

Holding the state fixed, `D'_j=sum_i dr_i K_ij/(Kz)_i`. Therefore the
normalized output log derivative is
`-D'_j/D_j+D'_last/D_last`. Only the following-coordinate block gets
this direct forcing. Propagating `V_next=L V+forcing` from zero through
six chronological steps gives the full theta derivative of the sixth
iterate. The state derivative is the same monodromy minus identity as
before. Thus the six-column periodic system has ten rows and eleven
columns, with no omitted indirect dependence through earlier states.

An additional exact check is available. If `P0_j` is the posterior
probability of the first row block in D_j, then
`D'_j/D_j=P0_j-w0`. Thus the direct forcing is exactly
`P0_last-P0_j`, with absolute value strictly below one in the positive
model. This agrees with the source formula and is not an extra solver
assumption or a numerical equality test.

The minimum-norm Newton correction `J^T (J J^T)^-1 residual` solves
the linearized equation when J has full row rank. Failure or poor
conditioning remains numerical guidance; no root-existence assertion
is based on this inverse. The phase-gap check has the same limited
guidance meaning as the base corrector.

## 2. Preparation, resume and endpoint freezing

The wrapper requires exactly two positive length-six blocks. Its fixed
kernel is the same row-normalized rational center kernel as the base
driver. A frozen fixed-mass checkpoint supplies ten state coordinates
and its continuation parameter, with matching source hash and merge
pair. The initial theta is the log of the source mass ratio, exactly
matching the old normalized block masses. It does not attempt to
interpret an eleven-coordinate free-mass checkpoint as an old state.

At an endpoint, both numerical mass values are converted to positive
rationals and renormalized by their exact rational sum. The printed row
probabilities are those frozen masses divided by six, so their total
is exactly one. The compressed rational kernel and column marginal
then undergo a fresh **fixed-mass eight-state** correction, with a
separate six-direction gap check, before any candidate is emitted.
The free-theta orbit before this freezing is not presumed to solve the
new fixed rational model. A future root certificate must use exactly
the printed frozen data.

## 3. Optional uniform five-column marginal

In runtime `336ea1f1...`, the four unmerged column masses are
`a(t)=1/6+t/30` and the merging pair each have
`b(t)=1/6-t/15`. For `0<=t<=1`, these lie in `[1/6,1/5]` and
`[1/10,1/6]`, respectively, and `4a(t)+2b(t)=1` identically.
At t=1 the merged mass is `2b=1/5`, equal to each unmerged mass.
The endpoint therefore supplies exact `c5=(1/5,1/5,1/5,1/5,1/5)`.

The initial correction and every target-parameter correction receive
this c(t). The original fixed-column-marginal branch still receives
uniform six-column c and produces `(1/6,1/6,1/6,1/6,1/3)` on merging.
The state/weight evaluator is unchanged. The continuation parameter is
external and fixed during a correction, so its changing c does not
add a state or theta derivative. New uniform-endpoint paths start at
t=0, avoiding a claim that an old fixed-c checkpoint is already an
orbit of a different c(t).

This audit uses exact derivative algebra and source review, with no
floating-point conclusion. Runtime guidance precision is 140 decimal
digits; the numerical models have 11 controls/10 equations before
freezing and 8/8 after compression. There is no SMT query or proof
(zero solver assertions), no uniform-row claim and no conclusion about
five-column convergence from unsuccessful paths.

The source-generation and affine-marginal identities were additionally
checked without executing a corrector; see
[AGENT4_FREE_MASS_SOURCE_CHECK.json](AGENT4_FREE_MASS_SOURCE_CHECK.json).
Its exact AST comparison confirms that `masses`, `system` and `correct`
are identical in the archived old and current optional-uniform runtimes.
