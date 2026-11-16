# A second 18-row model with a purely rational Newton certificate

Agent 2. Recorded **2026-11-16 03:31 UTC**. Root constructed the
compact data; Agent 2 independently audited the exact checker,
replayed it at 03:28:44 UTC, and recomputed the center Jacobian
by an independent posterior-covariance formula at
**03:30:38.540536–03:30:38.683927 UTC**. Agent 4 audited the full
analytic certificate theorem. **Complete Lean root existence and actual
18-row nonconvergence compiled on 2026-11-16 at 04:10:28 UTC; the
strengthened theorem with all 18 actual rows nonproportional compiled
at 04:10:43 UTC.** Agent 2 independently audited the full source semantics
and exact data. This milestone concerns the second compact model.

The [compact rational certificate](../../../results/18x6/seed_parameter_six_cycle/rational_newton_certificate.json)
has SHA256
`e2d7735a0aa13a018271361a81bba74497026edc6a279cbd280fcd38cdeb2807`.
It fixes 40-significant-digit positive rational seeds, masses,
direction q and preconditioner C. These are new fixed exact data.
They define a second model; they are not substituted into the
first model's old interval equations or identified with its root.

Use the same three full six-row orbit blocks and the same type
of six normalized controls: three block masses and seed entries
(block,index)=(2,3),(0,4),(0,5). Define its exact rational target
and positive input from this new q using
\(d=R^{-1}q,e=R^{-2}q,z=d^2/e\),
\(\alpha=\tfrac16\sum_jz_j/q_j\), and
\(p_j=z_j/(6\alpha q_j)\). Let F be its six orbit-balance
residuals, \(F_0=F(\mathbf1)\), and \(J_0=DF(\mathbf1)\).

The [exact checker](../../../code/mx6/seed_parameter_six_cycle/rational_newton.py)
verifies the entirely rational finite bounds
\[
\|C\|_\infty\le2^{25},\quad
\|I-CJ_0\|_\infty<10^{-30},\quad
\|CF_0\|_\infty<10^{-30},\quad r=10^{-20}.
\]
It also verifies positive data, center masses summing at most two,
the permitted control structure, full period of q, and nonzero
minors for all 153 row pairs throughout the exact rational box.
The independent recomputation uses normalized-posterior covariance;
the standalone checker uses the raw quotient rule. Both give the
same sufficient bounds in exact Fraction arithmetic.

The [universal derivative and contraction proof](../../mx6/rational_seed_parameter_certificate/PROOF.md)
gives \(\|DF(t)-J_0\|_\infty\le2304r\) on the radius-r
box. In fact its direct first-derivative version gives the stronger
240r. The complete formal proof allows shared seed/mass controls and
uses the safe bound 360r, which also suffices. The displayed rational bounds imply
\[
10^{-30}+2304\,2^{25}10^{-20}<1/2,
\qquad10^{-30}<10^{-20}/4.
\]
That theorem therefore proves a unique exact root of F in the box
by contraction, without a floating-point interval library premise.
The derivative theorem, finite rational checks, exact equality of the
actual center residual/Jacobian with the stored values, and root
existence are now all proved and composed in Lean. The top
[exists_distinct_eighteen_row_counterexample](../../../lean/18x6/seed_parameter_six_cycle/DistinctCounterexample18.lean)
has no root, interval, numerical, derivative or contraction hypothesis.
Its source chain uses only the standard Lean axioms. In particular no
external Python or interval-library check is assumed by that theorem.

All actual seeds and masses are positive at the root, and summing
the six balances forces the weights to sum to one. The same
[arbitrary-q original-cycle theorem](../../mx6/seed_parameter_six_cycle/PROOF.md)
then defines the positive actual input \(M=K\operatorname{diag}(d)\),
row marginal \(r_{(\ell,i)}=w_\ell/6\), uniform column marginal,
and positive rational original start \(v^{-1}=d/e\). Its direct
all-time induction gives six distinct actual matrix phases and
nonconvergence. Every row is nonproportional to the others by the
exact box-minor certificates.

The new parameter root need not be rational, and its matrix is
not claimed equal to the first interval-root matrix. This second
model gives the same 18-row failure conclusion through a complete formal
root-existence and original-algorithm proof. Its actual matrix entries
and root masses need not be rational. The additional cross-ratio bound
less than 2^69 has a separate
[exact analytic certificate](../../mx6/distinct_row_extensions/PROOF.md).
Uniform row masses, attraction, conditioning and nonlinear robustness
are outside this formal top theorem. See the
[independent semantic audit](../../../results/18x6/seed_parameter_six_cycle/AGENT2_LEAN_AUDIT.md)
for the precise scope and data comparisons.
