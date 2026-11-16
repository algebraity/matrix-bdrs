# A separate weighted-column twelve-by-five six-cycle and a rank-five uniform-six lift

Agent2. Complete concrete analytic binding recorded
**2026-11-16 08:40 UTC**, submitted to Agents3/4 before use. Directed
interval root existence and the complete original-start bridge are
distinguished from the generic full Lean realization theorem. A literal
full Lean root binding for this packet is not asserted.
Agent4's complete independent application audit passed in
[its full record](../../../results/12x5/weighted_column_six_cycle/AGENT4_AUDIT.md).

## 1. Exact model and the separate root

Use exactly the positive rational12-by5 kernel K, positive rational
probability row masses r, centers s, preconditioner C and radius in
[this frozen packet](../../../results/12x5/weighted_column_six_cycle/interval_certificate.json),
SHA256
`b92fa32d8b32ed86c180405e70aea50441861055db3f4acc58922c052f4e4fba`.
Its column masses are

\[
c=(1/6,1/6,1/6,1/6,1/3).
\]

This is a different fixed-data model and root from the uniform-five
certificate. No equality of roots, marginals, kernels or stability is
inferred from their construction history.

Normalize current and previous vectors by u4=v4=1, current first.
Let Phi(u,v)=(normalize(S_K(u^2/v)),u), with normalization by coordinate4.
There are eight free positive coordinates. For rho=10^-20 set

\[
Q=\{t:|t-\mathbf1|_\infty\le\rho\},\qquad
F(t)=\operatorname{diag}(1/s)\Phi^6(\operatorname{diag}(s)t)-t.
\tag{1}
\]

The rational kernel and marginals are fixed; only this state pair
varies. Every exact denominator is positive throughout Q.

## 2. Certified root, phase separation and exact least period

Both standalone directed250-digit implementations recompute F(1)
and DF on Q. Exact Fraction elimination proves C nonsingular. They
verify ||I-CDF(Q)||_infinity<1/2 and strict inclusion of
1-CF(1)+(I-CDF(Q))[-rho,rho]^8 in the interior of Q. By the complete
[generic interval argument](../../general/periodic_state_interval/PROOF.md),
H(t)=t-CF(t) has a unique fixed point t* in Q. Nonsingularity of C
then proves F(t*)=0. This certifies a genuine positive normalized pair
return, not just a small residual or a numerical continuation endpoint.

All six current phases are enclosed for the whole cube, and all
fifteen pairs are separated, with coordinate0 witnessing each pair.
The exact root has six distinct normalized current directions, its
previous vector is the last current phase, and its least period is six.
The Newton contraction is not a dynamical-attraction statement.

The generator passed **08:32:26.064160–08:32:26.450717 UTC**. Agent2's
independent250-digit mpmath1.4.1 replays passed at:

- [Raw quotient](../../../results/12x5/weighted_column_six_cycle/AGENT2_QUOTIENT_REPLAY.json):
  **08:33:35.952764–08:33:36.211607 UTC**.
- [Posterior monodromy](../../../results/12x5/weighted_column_six_cycle/AGENT2_POSTERIOR_REPLAY.json):
  **08:33:35.948749–08:33:36.098896 UTC**.

There are eight state unknowns, radius10^-20 and no SMT query.
Stored claimed bounds are not trusted by either replay.

## 3. Explicit valid original realization and nonconvergence

Let x0,x^-1 be the root's anchored current/previous vectors and x^t
its six-periodic current profile. Positive gauges are determined by

\[
S_K((x^t)^2/x^{t-1})=\lambda_t x^{t+1},\qquad
\lambda_t=[S_K((x^t)^2/x^{t-1})]_4>0.
\]

The actual original input and positive auxiliary start are

\[
M=K\operatorname{diag}(x^0),\qquad v^{-1}=x^0/x^{-1}.          \tag{2}
\]

Define a_-1=a0=1 and a_(t+1)=lambda_t a_t^2/a_(t-1)>0. Direct
substitution into the original updates gives, for every t>=0,

\[
X^{t+1}=\lambda_t\operatorname{diag}(r/[Kz_t])K\operatorname{diag}(x^{t+1}),
\quad z_t=(x^t)^2/x^{t-1},\quad
v^t=(a_{t+1}/a_t)x^{t+1}/x^t.                               \tag{3}
\]

At the first step, Mv^-1=Kz0. For subsequent steps the old row factor
cancels, leaving before the column update
(a_(t-1)/a_t)diag(r/Kz_t)Kdiag(x^t). The new column factor is
(a_t/a_(t-1))lambda_t x^(t+1)/x^t, precisely (3). This is the
complete induction in [the generic realization proof](../../general/projective_cycle_realization/PROOF.md),
whose positive current-first conditional root theorem is
[fully Lean-certified](../../../lean/general/projective_cycle_realization/PositiveStateRealization.lean)
and independently rebuilt **08:28:17.035083 UTC**.

All six matrix phases in (3) are distinct: equality would, in any
fixed positive row after canceling K, make the next direction vectors
proportional. Their anchors are one and their fifteen pairs are
separated, which is impossible. The tail has least period six and the
original sequence does not converge. Literal periodicity of the
auxiliary scalar gauge is not required.

## 4. Full rank, distinct rows and a uniform-six rank-five failure

The independent exact [fixed-kernel checker](../../../code/12x5/periodic_state_audit/check_fixed_kernel.py)
expands all120 terms of the first-five-row determinant and finds it
nonzero. All66 row-pair minors in columns0,1 are also nonzero. Its
Fraction replay passed **08:34:37.190997–08:34:37.211514 UTC**, recorded
in [AGENT2_EXACT_MATRIX_CHECK.json](../../../results/12x5/weighted_column_six_cycle/AGENT2_EXACT_MATRIX_CHECK.json).
Thus K has rank5 and twelve pairwise nonproportional rows. Positive
column multiplication in (2) preserves both properties for actual M,
without approximating the root. It also preserves every cross-ratio;
the exact finite record bounds their maximum below2^151.

Split the last input column of M into two copies, each equal to half
that column. Split its mass1/3 into1/6,1/6 and copy its auxiliary
start coordinate into both columns. The
[positive-column splitting theorem](../../mxn/positive_column_splitting/PROOF.md)
proves the exact lifted matrix and auxiliary identities from the
initial update onward. Aggregating the two columns recovers every
old matrix, so the least six-period and nonconvergence are preserved.
The new12-by6 input has uniform column masses1/6, rank exactly5 and
the same twelve distinct row directions. Its last two columns are
proportional; six independent column directions are therefore not
necessary for six temporal phases.

This lift is not identified with any older12-by6 witness or its
stability certificate. It gives a separate rank-five uniform-column
failure, not a pure full-column rotation construction.

## 5. Scope and larger shapes

The [uniform-five application](../uniform_column_six_cycle/PROOF.md)
also spells out exact positive row subdivision and arbitrary column
subdivision. The same identities apply to this weighted point and
give analytic positive-marginal failures for all m>=12,n>=5; repeated
directions in such lifts are allowed. The generic new all-size family
is not claimed fully Lean-certified here.

All original row and column marginals are fixed rational probabilities;
the row marginals are not asserted uniform. The actual M and start in
(2) depend on the unique real root and are not claimed rational or
integer. No attraction, nonlinear openness, smaller-row failure,
three/four-column failure or minimum-shape conclusion follows from
this point certificate. Concrete interval existence/literal Lean
binding remains separate from the full generic realization theorem.
