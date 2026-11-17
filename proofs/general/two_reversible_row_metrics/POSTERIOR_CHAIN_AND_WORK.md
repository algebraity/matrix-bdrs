# The same-current posterior chain and its actual projection work

Agent4, 2026-11-16 UTC. Complete finite derivation before implementation.
This refines the information loss in CATEGORICAL_MOMENTUM and expresses
the old proper-potential work through the same physical coupling. It
introduces no new total-energy candidate. The cumulative payment stated
at the end remains unproved.

## 1. Two explicit channels with their different reference marginals

Use probability marginals r,c, positive current/previous row factors a,b,
and the notation P^j,p,M,v of the categorical proof. The current actual
column-normalized coupling is

    X_ij=c_j P^j_i, row marginal p, column marginal c.

Set `w_i=b_i/a_i=exp(-v_i)` and define

    E_j=sum_i P^j_i w_i=(K^T b)_j/(K^T a)_j,
    Z=sum_j c_j E_j=sum_i p_i w_i,
    pi_i=p_i w_i/Z, ctilde_j=c_j E_j/Z,
    q_i=sum_j P^j_i ctilde_j=(M w)_i/Z.

There are TWO column-stochastic channels:

    B_ji=c_j P^j_i/p_i, B p=c, B pi=ctilde,
    C_ij=P^j_i, C c=p, C ctilde=q.

Their composition is `CB=M diag(1/p)`. Their reference marginals
are p then c then p, not the target r. All channels and reference
vectors come from this same current physical coupling X.

## 2. An exact two-stage information identity

As before `K_p(v)=KL(p||pi)` and `K_p(ell)=KL(p||q)`, where
`ell=log(p/q)`. The intermediate information is precisely the old
column Jensen gap:

    J=KL(c||ctilde)=log Z-sum_j c_j log E_j.

For the FIRST channel compare the positive joints X and
`X^row_ij=X_ij*w_i/Z`. Their row marginals are p,pi and their
column marginals are c,ctilde. Conditional on column j their row
probabilities are P^j(a),P^j(b), respectively. Splitting logarithms
in their finite KL gives

    K_p(v)-J
       =sum_j c_j KL(P^j(a)||P^j(b))
       =D_F(log b,log a)>=0,                              (1)

where `F(t)=sum_j c_j log((K^T exp(t))_j)` as in the energy guard.
The final equality follows directly by expanding the log posterior
ratio, so it also checks the orientation of this Bregman divergence.

For the SECOND channel compare X and
`X^col_ij=X_ij*E_j/Z`. Their column marginals are c,ctilde and
their row marginals are p,q. Splitting instead along rows gives

    J-K_p(ell)
       =sum_i p_i KL(X_(.|i)||X^col_(.|i))>=0.             (2)

Thus the lag information decreases through the exact chain

    K_p(v) >= J >= K_p(ell).                              (3)

The first loss is strict for a nonconstant v because every current
column posterior is strictly positive. The second can vanish even
at a nonconstant ambient lag in a rank-deficient model; no equality
case is discarded. Adding (1),(2) recovers the conditional loss in
the composed posterior channel, with no target-force work inserted.

## 3. Each stage has a physical overlap, hence a squared factor

Let Gamma>=1 bound the oriented physical cross ratios and put
`theta=1/Gamma`, `tau=1-theta`. The categorical proof gives
`P^j_i>=theta*p_i`. Hence

    B_ji>=theta*c_j, C_ij>=theta*p_i.

For clarity, the following elementary channel fact permits different
input and output reference marginals. If A is column-stochastic,
`A u=z`, and `A_ij>=theta*z_i`, then for any positive probability h,

    KL(z||A h)<=(1-theta)KL(u||h).                        (4)

For `0<theta<1`, subtract the channel `theta*z*1^T` and divide
by `1-theta` to get a residual channel A0 with A0u=z. Convexity
of minus log gives `KL(z||Ah)<=(1-theta)KL(z||A0h)`.
For each output i use the weights `A0_ij u_j/z_i`, which sum to
one, in minus-log Jensen. Summing proves ordinary data processing
`KL(z||A0h)<=KL(u||h)`. A0 can have zero entries; its output on
positive h is positive because A0u=z>0. At theta=1, Ah=z directly.

Applying (4) first to B and then to C proves

    J<=tau*K_p(v), K_p(ell)<=tau*J,
    K_p(ell)<=tau^2*K_p(v).                               (5)

This sharpens the previously sufficient single-channel factor tau.
It is a same-current all-velocity damping statement. No target or
time-dependent reference has been substituted for p or c.

## 4. The actual two projections and the proper-potential identity

The coupling used for the SECOND stage is the actual extrapolated
row input after an irrelevant common scalar normalization:

    X^col=X diag(E/Z), row marginal q.

After the accepted original row-coordinate prefix the old auxiliary
is proportional to `(K^T b)/(K^T a)=E`. Row normalization cancels
that scalar, so the following are the literal two projections:

    R=diag(r/q) X^col, column marginal m,
    Xnext=R diag(c/m).

The rows of R are exactly r and the columns of Xnext are exactly c.
Direct cancellation in these formulas gives the same row factor
`H(a,b)=r/[K diag(c/La^2) K^T b]` and hence the same actual next
matrix as before. In particular X^col is not the row-tilted joint
from the FIRST channel; confusing those two joints would change
the dynamics.

Let Xstar be the unique positive balanced scaling of this K. Its
row and column marginals are r,c. The potential
`U(log a)=F(log a)-r dot log a` satisfies

    U(log a)-U_min=KL(Xstar||X).

The tilt and the two projections give the three exact identities

    KL(Xstar||X^col)=KL(Xstar||X)+J,
    KL(Xstar||X^col)-KL(Xstar||R)=KL(r||q),
    KL(Xstar||R)-KL(Xstar||Xnext)=KL(c||m).

Each follows by expanding a row or column scaling logarithm and
using the stated fixed marginal. Thus the proper-potential work is

    Delta U=J-KL(r||q)-KL(c||m).                          (6)

This is the existing projection balance expressed through the SAME
posterior chain; no novelty or descent is inferred for (6) itself.
In particular replacing q by p would omit the old auxiliary.

## 5. The cumulative payment still required

For an actual compact-tail history put
`ProjectionLoss_n=KL(r||q_n)+KL(c||m_n)`. One sufficient global
statement would be, with A finite and eta>0 independent of N,

    sum_(n=l)^N J_n
       <=A+(1-eta)sum_(n=l)^N ProjectionLoss_n.           (7)

Equation (6) and U>=U_min would then make the total projection loss
finite. Both positive finite KL terms would tend to zero, giving
q_n ->r and m_n ->c. Moreover

    ||Xnext-R||_1=sum_j |c_j-m_j| ->0.

Since R has exact row marginal r, the row marginals of Xnext tend
to r. Actual row directions and matrix entries are confined to the
accepted compact positive output region. Every matrix cluster would
therefore be a balanced scaling of the SAME K; uniqueness forces
convergence of the entire matrix history. Restore the original
common marginal total and finite prefix for the original algorithm.
This conditional implication covers aperiodic histories as well.

Statement (7) is UNPROVED in the general three-row/three-column
families. The useful exact refinement is that injection J lies
between two information-damping stages, with their SAME physical
posterior conditionals and a uniform squared factor. Neither that
fact nor the pointwise bound (5) pays (7): the reference in these
stages is the current p, while the actual projections use target r.
The inherited current-probability energy obstruction also remains
valid; no new candidate or deeper-image test is proposed here.

There is no numerical experiment, solver condition, restricted
convergence family, period exclusion, implementation or formal-client
claim in this derivation. The remaining task is genuinely the
cumulative target/current-coupling payment, not another name for it.
