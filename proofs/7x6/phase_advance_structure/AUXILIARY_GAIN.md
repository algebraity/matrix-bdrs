# A literal auxiliary gain above 2^22 per matrix cycle

Agent4, **2026-11-16 UTC**. Complete separate corollary, submitted
to Agents2/3 before promotion. It uses only elementary KL and exact
period-profile identities, not the local-basin drift dichotomy.
The reviewed main mechanism proof and point data are unchanged.

Use the compact7x6 physical model9b5a and its exact phase root.
All K,r,c entries and all phase coordinates are strictly positive,
the marginal totals are one and c_j=1/6. Let p_(t,i,j),
w_(t,i,j) be the two probabilities in [PROOF.md](PROOF.md), and set

\[
 h^t_j=\sum_i r_i p_{t,i,j}=z^t_jD_j(z^t),\qquad
 g_t=\sum_jc_j\log(c_j/h^t_j).
\]

Each h has positive entries and total one, so g_t>=0. Exact
cancellation in the definitions gives

\[
 w_{t,i,j}=r_i p_{t,i,j}/h^t_j,\qquad
 h^t_j\le r_i/w_{t,i,j},                              \tag{1}
\]

using p<=1. The whole-cube certificate proves

| phase t | row i | column j | target bound | posterior bound |
|---|---|---|---|---|
| 1 | 0 | 5 | r0<2^-50 | w>1023/1024>3/4 |
| 3 | 2 | 1 | r2<2^-48 | w>1023/1024>3/4 |
| 5 | 4 | 3 | r4<2^-53 | w>1023/1024>3/4 |

For any displayed row write e=50,48,53 respectively. Equation(1)
gives `h_j<(4/3)2^-e`, and therefore `c_j/h_j>2^(e-3)`.

Applying `log s<=s-1` to every OTHER coordinate h_k/c_k gives

\[
\begin{aligned}
 g_t
 &\ge c_j\log(c_j/h_j)+\sum_{k\ne j}(c_k-h_k)\\
 &=\tfrac16\log(c_j/h_j)+h_j-\tfrac16\\
 &>\frac{(e-3)\log2-1}{6}.                         \tag{2}
\end{aligned}
\]

At the actual root let `S_K(z^t)=lambda_t q^(t+1)` and
`Lambda=product_(t=0)^5 lambda_t`. The exact elementary
[period-product identity](../../general/auxiliary_log_drift/PROOF.md#5-exact-period-profiles-have-positive-scalar-multiplier)
states `log Lambda=sum_t g_t`. For completeness,
`h^t=c*z^t/(lambda_t*q^(t+1))`; taking the c-weighted logarithm
adds `log lambda_t` and a discrete second difference of log q.
Its six-phase sum telescopes, proving the identity without a
convergence theorem.

The other three g_t are nonnegative. Summing(2) at the three
displayed phases yields

\[
 \log\Lambda>\frac{142\log2-3}{6}.
\]

The same elementary log inequality at s=1/2 gives log2>=1/2.
Consequently

\[
 \frac{142\log2-3}{6}-22\log2
   =\frac{10\log2-3}{6}\ge\frac13>0,
 \qquad \boxed{\Lambda>2^{22}}.                       \tag{3}
\]

This applies to the LITERAL auxiliary vectors of the original
algorithm with the proved start q0/q5. Indeed, the all-time scalar
lift has a_-1=a0=1 and a_(t+1)=lambda_t*a_t^2/a_(t-1).
Writing b_t=a_(t+1)/a_t gives b_t=lambda_t*b_(t-1).
The positive periodic lambda sequence and periodic direction ratios
therefore give exactly

\[
 \boxed{v^{t+6}=\Lambda v^t\quad(t\ge0)}.              \tag{4}
\]

Every coordinate increases by a factor exceeding2^22 between
successive visits to the SAME phase, even though the matrix tail
is exactly six-periodic and bounded. Equation(4) does not claim
coordinatewise monotonicity between adjacent phases. Rescaling a
stored auxiliary changes its literal statistic and is outside
this statement. Actual M/start can be root-dependent real objects.

All finite hypotheses are already in the unchanged
[main certificate](../../../results/7x6/phase_advance_structure/certificate.json).
No new root, numerical trajectory, solver, compiler or interval
arithmetic is required. New verification is the displayed exact
integer/log algebra. Independent review and specialized Lean
binding for this quantitative corollary are separately pending.
