# A bounded fixed-target conditional-information budget on the actual history

Agent4, 2026-11-17 UTC. Complete finite proof BEFORE use. This uses
the SAME physical positive full-column-rank m-by-3 kernel, probability
targets and mirror Psi of [ENTROPIC_COLUMN_WORK](ENTROPIC_COLUMN_WORK.md).
It proves a global posterior-ratio bound and an actual finite-block
target-correlation budget, without presuming any total loss finite.
It does not pay the remaining secant-metric transport or establish
general three-column convergence. No implementation or experiment is
introduced.

## 1. Literal fixed-row conditionals and one physical cross-ratio bound

Fix K>0 and r_i>0 with sum r=1. For a positive column input z put

    m_i(z)=sum_j Kij*z_j,
    A_ij(z)=r_i*Kij*z_j/m_i(z),
    p_j(z)=sum_i A_ij(z),
    pi_(i|j)(z)=[r_i*Kij/m_i(z)]/
                              [sum_k r_k*Kkj/m_k(z)].

The rows of A are r, its columns are p, and each pi(.|j) is a
positive row probability vector. Common scaling of z cancels.
Choose ANY finite Gamma>=1 bounding all oriented physical cross ratios:

    Kih*Kkl <= Gamma*Kil*Kkh, all rows i,k and columns h,l.

Such Gamma exists for each fixed finite positive K. It is unchanged
by positive row/column gauges. For ANY two positive inputs z,z',
positive termwise summation gives

    m_i(z)*m_k(z')<=Gamma*m_k(z)*m_i(z').                 (1)

Indeed expand both products over h,l and apply the stated coefficient
inequality to every term z_h*z'_l. Thus if t_i=m_i(z)/m_i(z'),
then Gamma^-1<=t_i/t_k<=Gamma for every pair of rows.

At each column j the EXACT posterior likelihood ratio is

    pi_(i|j)(z)/pi_(i|j)(z')
       =1/[sum_k pi_(k|j)(z')*(t_i/t_k)].                (2)

All weights in the denominator are probabilities. Equations (1)--(2)
therefore prove the uniform, symmetric, all-input bound

    Gamma^-1<=pi_(i|j)(z)/pi_(i|j)(z')<=Gamma.           (3)

No intermediate marginal lower bound, compact-tail prefix or row/column
rank condition is needed for this posterior comparison itself. We
retain the established full-column-rank setting below so the same
strict mirror chart and original convergence question are in force.

## 2. The SAME mirror divergence is bounded globally

For every positive probability vector p let bareLog(p)=gradFstar(p)
in the fixed mean-zero log plane. The earlier finite coercivity proof
derives this global bare input, with column marginal exactly p.
Write Pi^p=A(exp(bareLog(p))) and pi^p for its column conditionals.
The accepted exact chain rule is

    D_Psi(p,q)=sum_j p_j KL(pi^p(.|j)||pi^q(.|j)).       (4)

By (3), every log likelihood ratio in each conditional KL is at
most log Gamma. Nonnegativity is ordinary finite KL nonnegativity.
Summing the unit conditional masses and then sum p=1 gives

    0<=D_Psi(p,q)<=log Gamma, for ALL positive p,q.       (5)

In particular, for the FIXED prescribed positive column target c,
put

    P(p)=D_Psi(c,p).

Then 0<=P(p)<=log Gamma globally. It is conditional information
of the fixed balanced row coupling Pi^c relative to the moving
coupling Pi^p, with the fixed COLUMN weights c_j. It is not the
reverse divergence D_Psi(p,c), or an ordinary current-column
marginal error. No assumed stationarity of the dynamics is used
to define Pi^c: its existence is the earlier convex-dual construction.

## 3. Exact first difference and a paid finite-block correlation

Let p_n be the actual intermediate marginals from ENTROPIC_COLUMN_WORK,
and x_n=gradPsi(p_n) the actual mean-zero cumulative output logs.
Define

    v_(n+1)=x_(n+1)-x_n,
    P_n=P(p_n).

For any adjacent pair p=p_n,w=p_(n+1), direct expansion of the
THREE fixed divergences, with their stated orientations, gives

    P_(n+1)-P_n
       =D_Psi(p_n,p_(n+1))+v_(n+1) dot(p_n-c).          (6)

For clarity, the expansion is

    D_Psi(c,w)-D_Psi(c,p)
      =Psi(p)-Psi(w)+gradPsi(w) dot(w-p)
                     +(gradPsi(w)-gradPsi(p)) dot(p-c).

Its first three terms are D_Psi(p,w). Every paired difference has
zero total, so adding a constant to a raw log representative does
not change these dot products.

Summing (6) over any finite block l<=n<=N proves EXACTLY

    sum_n v_(n+1) dot(p_n-c)
       =P_(N+1)-P_l-sum_n D_Psi(p_n,p_(n+1)).          (7)

Using the GLOBAL bound (5) gives the CLOSED signed budget

    -log Gamma-sum_n D_Psi(p_n,p_(n+1))
       <=sum_n v_(n+1) dot(p_n-c)
       <=log Gamma-sum_n D_Psi(p_n,p_(n+1)).            (8)

This is an actual bounded-endpoint target-correlation estimate. It
does not assume the sign of any individual correlation or that any
sum on either side stays bounded separately as N grows.

## 4. The actual second-difference identity and its unspent terms

Now use the physical mirror recurrence, not merely adjacent data:

    v_(n+1)=v_n-gradH(p_(n+1)),
    H(p)=KL(p||c).

Subtract (6) at n-1 from (6) at n. The exact symmetric identity
v_n dot(p_n-p_(n-1))=D_Psi(p_n,p_(n-1))+D_Psi(p_(n-1),p_n)
then gives

    P_(n+1)-2P_n+P_(n-1)
      =D_Psi(p_n,p_(n+1))+D_Psi(p_n,p_(n-1))
                         -gradH(p_(n+1)) dot(p_n-c).    (9)

For w=p_(n+1), direct probability logarithms give

    gradH(w) dot(p_n-c)
                  =H(p_n)+KL(c||w)-KL(p_n||w).

Thus (9) is equivalently

    Delta^2 P_n
      =D_Psi(p_n,p_(n+1))+D_Psi(p_n,p_(n-1))
           +KL(p_n||p_(n+1))-H(p_n)-KL(c||p_(n+1)).    (10)

Its finite-block sum has an endpoint error with absolute value at
most 2log Gamma, since

    sum_n Delta^2 P_n
       =(P_(N+1)-P_N)-(P_l-P_(l-1)).

The two conditional kinetic terms on the right of (10) are positive
and have NOT been paid cumulatively. Rearranging this identity does
not justify dropping them or assert summability of target entropy.
In particular it supplies no bound on the positive secant-metric
transport term in LOGMEAN_RESERVE_IN_ENTROPIC_WORK.

## 5. Honest original prefix, totals and remaining obligation

For the canonical original seeds Q0=1/v_initial,Q1=ones, the first
literal matrix output uses bare input Q1^2/Q0. In the indexing of
ENTROPIC_COLUMN_WORK, its intermediate marginal is p_2. Therefore
(6)--(8) apply for l>=2; (9)--(10), using all three adjacent actual
marginals and the mirror recurrence, apply for l>=3. No hypothetical
initial inverse-mirror state or both-produced compact prefix is needed
for the global posterior or endpoint bound.

All p,r,c here are probabilities obtained by dividing the ORIGINAL
equal-total marginals by their original common mass. This does not
alter the cumulative-column recurrence. The bounds are stated per
unit mass; any unnormalized joint information is multiplied by that
original mass. No original matrix, auxiliary or target is changed.

The newly closed statement is (8), plus its explicit uniform physical
endpoint constant. The remaining general three-column problem still
requires a genuine payment for the actual injection/secant transport.
Neither this bounded signed correlation nor the positive conditional
reserve can be counted as a second copy of an already present loss.
No pointwise decrease of a new energy, global convergence theorem,
specialized code, numerical check, compiler or solver is claimed.
