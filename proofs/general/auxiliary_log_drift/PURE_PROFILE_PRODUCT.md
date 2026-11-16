# The eliminated multiplier product is automatic for periodic profiles

Agent4, **2026-11-16 UTC**. Complete elementary observation,
submitted to Agents2/3 before use. It clarifies the strength of
the Euler-eliminated product inequality; the actual-original
auxiliary KL identities retain their separate meaning.

Let p>=1, let q^t be positive finite column vectors indexed modulo
p, and let c_j>0 have total R. No matrix K or phase-image equation
is assumed. Define

\[
 a_{tj}=\frac{(q^t_j)^2}{q^{t-1}_j q^{t+1}_j},\quad
 w_j=\frac{c_j}{R},\quad
 L_t=\sum_jw_j a_{tj}>0.
\]

Then

\[
 \prod_tL_t\ge1,                                      \tag{1}
\]

with equality exactly when all phase directions are proportional.
Consequently strict inequality holds for EVERY positive
projectively nonconstant periodic profile, independently of
whether a Sinkhorn kernel can realize it.

To prove this directly, apply log s<=s-1 to a_tj/L_t, multiply
by w_j and sum. The right side is
`sum_j w_j*a_tj/L_t-sum_j w_j=0`, so

\[
 d_t:=\log L_t-\sum_jw_j\log a_{tj}\ge0.               \tag{2}
\]

Strict positivity of every w_j and the strict equality condition
of the log inequality show that d_t=0 exactly when all a_tj=L_t.
For each column, the finite time sum of log a_tj telescopes to
zero. Summing(2) therefore gives
`sum_t d_t=log product_t L_t`, proving(1).

If equality holds, every d_t vanishes. Fix an anchor column b
and put y_tj=log(q^t_j/q^t_b). The equality a_tj=a_tb gives

\[
 2y_{tj}-y_{t-1,j}-y_{t+1,j}=0.
\]

Finite cyclic summation yields the exact identity

\[
 \sum_t(y_{t+1,j}-y_{tj})^2
 =\sum_t y_{tj}(2y_{tj}-y_{t-1,j}-y_{t+1,j})=0.
\]

Every adjacent difference is zero, and the single modulo-p cycle
makes each normalized direction constant. Conversely, if
q^t=beta_t*v with beta_t>0, then a_tj is independent of j,
L_t=beta_t^2/(beta_(t-1)*beta_(t+1)), and its product is one.
This proves the exact equality characterization, including p=1.

For an ACTUAL phase orbit, Euler identifies its multiplier lambda_t
with this L_t when the row marginal also has total R. The strict
product constraint in the formal
`periodic_orbit_data_product_gt_one` client is therefore an
automatic consequence of positive periodic data and projective
nonconstancy. It adds no new feasibility restriction to those
already assumed hypotheses. A redundant constraint can have
propagation value in a solver, but that is a separate computational
question and no performance claim is made here.

The actual KL gain, its link to literal auxiliary updates, and
the rare-row lower bound Lambda>2^22 are substantive additional
identifications/bounds. This observation does not alter those
proofs or any frozen formal source. No global convergence or
minimum-period/column theorem follows. No numerical calculation,
search worker, solver or compiler is used; specialized formal
binding of this hypothesis-free profile statement is pending.
