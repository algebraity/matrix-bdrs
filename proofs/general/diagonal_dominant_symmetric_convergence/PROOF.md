# Global convergence for every finite positive J+bI

Agent2 and Coordinator, 2026-11-17 UTC. Complete mathematical proof
BEFORE specialized implementation, evaluation or use. The finite
trace-versus-entropy inequality is proved separately in
[TRACE_ENTROPY_INEQUALITY.md](TRACE_ENTROPY_INEQUALITY.md).
Here its quantities are bound to ONE actual history, with all raw
scales retained until they cancel. No work, eventual-entry, velocity,
rank, contrast or local-basin premise is assumed.

Let N>=1 be finite, b>=0, and K=J+bI, where J is the all-one N-by-N
matrix. For EVERY positive original auxiliary, and both ORIGINAL
uniform target vectors (C/N,...,C/N), C>0, the actual original
matrix iteration converges to

    Mstar=C/[N(N+b)] * K.                              (1)

Its positive row/column factors can be chosen as C/[N(N+b)] and1.
Both original margins are C/N. The conclusion also holds from every
positive cumulative pair. For b>0 the kernel is full rank, and there
is no upper bound on b or its cross-ratio. The rank-one b=0 and
one-label cases are included. General nonsymmetric kernels are not
covered by this theorem.

## 1. Literal ordinary response and arbitrary positive pairs

For a positive vector x define, coordinatewise,

    S_K(x)=1/[K*(1/(K*x))].

The transpose equals K because K is symmetric. With both targets
C/N, their common factor cancels from the ordinary column response,
giving exactly S_K. It is positive, continuous and homogeneous of
degree one on the entire positive cone. Also

    S_K(ones)=ones, K*ones=(N+b)*ones.

Fix ANY positive cumulative seeds Q0,Q1 and run the actual recurrence

    x_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(x_n), n>=1.       (2)

Every quantity remains positive. The first produced profile is Q2;
Q0 and Q1 are not assumed to be produced or to have a special form.
For n>=2 introduce the CANONICAL previous row factor

    w_n=1/(K*x_(n-1)), W_n=sum_i w_n,i,
    p_n=w_n/W_n.

Then p_n is a positive probability vector and, exactly,

    Q_n=1/(K*w_n)=1/[W_n*(ones+b*p_n)].              (3)

This uses the actual earlier bare input. There is no inversion of a
possibly degenerate kernel or choice of a fictitious predecessor.

The one-label case is immediate: S_K(x)=x, directions are constant,
and the sole original matrix entry equals its prescribed target
after the first step. Below assume N>=2; the letter n indexes time.

## 2. The SAME raw delayed trace and a nonnegative storage

For n>=2 define the actual multiplicative velocity and delayed trace

    R_n,i=Q_n,i/Q_(n-1),i,
    A_n=sum_i 1/[w_n,i*Q_(n-1),i]
       =sum_i (K*x_(n-1))_i/Q_(n-1),i,
    Gamma_n=log A_n-(1/N)*sum_i log R_n,i.             (4)

All denominators are positive. A_n is the previous actual row
denominator divided by the previous cumulative profile, rather than
an independently chosen reference trace.

Put p=p_n. Equations(3),(4) give

    A_n=sum_i R_n,i*(b+1/p_i).                       (5)

Arithmetic-geometric mean in these N positive summands implies

    Gamma_n>=log N+(1/N)*sum_i log(b+1/p_i).

The scalar function f(t)=log(b+1/t), t>0, is strictly convex:

    f''(t)=1/t^2-b^2/(1+b*t)^2>0.

Jensen on sum p_i=1 therefore proves the SHARP bound

    Gamma_n>=log[N(N+b)].                            (6)

Equality requires p uniform and then all R_n,i equal; by(3) this
means that BOTH Q_n and Q_(n-1) have uniform direction. Conversely
that projective fixed pair gives equality. Thus

    E_n=Gamma_n-log[N(N+b)]>=0                       (7)

is a literal nonnegative actual storage. It is not the old Jensen,
conditional-information or fixed-target quadratic energy.

Independent common rescalings Q_(n-1)->alpha*Q_(n-1), Q_n->beta*Q_n,
with w_n->w_n/beta, multiply both A_n and every R_n,i by beta/alpha.
They leave Gamma_n unchanged. This is only an exact projective
identity; no literal periodic scaling is imposed on the raw history.

## 3. Exact next-trace and entropy binding before normalization

At the SAME step n>=2 write w=w_n, W=W_n, x=x_n, Z=sum_i x_i,
and normalize only now:

    p=w/W, z=x/Z, S=N+b.

Both p,z are positive probability vectors. From (2),(3),
Q_(n-1)=Q_n^2/x, so the OLD trace is exactly

    A_n=sum_i x_i*(K*w)_i^2/w_i
       =W*Z*A,
    A=sum_i z_i*(1+b*p_i)^2/p_i.                     (8)

The NEXT trace is also literal:

    A_(n+1)=sum_i (K*x)_i/Q_n,i
           =W*Z*sum_i(K*p)_i*(K*z)_i
           =W*Z*B,
    B=N+2b+b^2*sum_i p_i*z_i.                        (9)

In the last equality BOTH p and z sum to one. The positive common
factor W*Z is identical in(8),(9) and cancels in their ratio.

Let nu be the raw column marginal of the actual row-normalized
intermediate at the CURRENT bare x, with raw row targets one:

    nu_i=x_i*[K*(1/(K*x))]_i
         =z_i*(V+b/(1+b*z_i)),
    V=sum_i 1/(1+b*z_i), sum_i nu_i=N.               (10)

Its fixed-uniform KL is k_n=-(1/N)*sum_i log nu_i>=0. The actual
ordinary response gives Q_(n+1),i=x_i/nu_i, and therefore

    R_(n+1),i/R_n,i=1/nu_i.                         (11)

Use(8),(9),(11) in the definition(4). The FULL exact drift is

    Gamma_(n+1)-Gamma_n
       =log(B/A)+(1/N)*sum_i log nu_i
       =-L_b(p_n,z_n), z_n=x_n/sum_i x_n,i,           (12)

where L_b is precisely the finite logarithmic loss in the companion
inequality. No entropy term, radial normalization or endpoint work
has been discarded. In particular nu is the SAME current marginal
as that determined by z_n in the finite inequality.

The companion proves for EVERY positive p,z that

    L_b(p,z)=log(A/B)-(1/N)*sum_i log nu_i>=0,          (13)

with equality if and only if p=z=ones/N. Its proof does not require
an actual-history relation between p,z. Thus it applies in full to
the actual quantities(8)--(10), including b=0. Equations(6),(12)
now show that Gamma_n decreases to a finite limit and

    L_b(p_n,z_n)->0.                                 (14)

This is an unconditional actual sign, not a conditional budget.

## 4. Honest positive compact tails and all-time direction convergence

Write B0=1+b. For ANY positive x with sum Z,

    Z<=(K*x)_i<=B0*Z,
    1/(B0*Z)<=1/(K*x)_i<=1/Z.

For the canonical previous row factor this implies, for EVERY n>=2,

    p_n,i>=1/(N*B0).                                (15)

Every ordinary output has ratios bounded by B0: if w>0 and W=sum w,
then its inverse components are W+b*w_i, lying between W and B0*W.
Consequently Q_n,i/Q_n,j lies in[1/B0,B0] for ALL n>=2.
After TWO honest outputs, n>=3, the actual extrapolated input obeys

    x_n,i/x_n,j
       =(Q_n,i/Q_n,j)^2*(Q_(n-1),j/Q_(n-1),i)
       in[1/B0^3,B0^3].

Thus its normalized probability vector satisfies

    z_n,i>=1/(N*B0^3), n>=3.                         (16)

Bounds(15),(16) place the actual (p_n,z_n) in a fixed compact
positive product of simplices, depending only on N,b. The loss L_b
is continuous on this compact set and has the SINGLE zero
(ones/N,ones/N). Its convergence to zero in(14) forces

    p_n->ones/N, z_n->ones/N.                        (17)

Indeed any contrary subsequence has a compact cluster point away
from that pair, where continuity and strict(13) give positive loss,
contradicting(14). This proves all-time convergence, not merely a
stationary or subsequential assertion.

Equation(3) now gives Q_n,i/Q_n,j->1 for every i,j. Equation(17)
also gives the actual bare input direction directly. All positive
cumulative starting pairs have therefore converged projectively to
the unique uniform fixed direction. Neither eventual slow velocity
nor future entry into a local basin has been assumed.

At b=0 the same proof remains valid without a kernel inverse; more
simply, S_J has constant direction and two outputs settle both
directions. No full-rank hypothesis was used. The theorem does not
claim a rate uniform as b tends to infinity.

## 5. The unchanged original input, auxiliary and both original margins

Return to the original positive matrix K and positive auxiliary v,
with ORIGINAL targets r_i=c_j=C/N, C>0. Its canonical cumulative
seeds are Q0=1/v,Q1=ones. They are one allowed positive pair in(2).
For the kth original matrix update, k>=0, the exact unchanged-input
reconstruction is

    M_(k+1),ij=(C/N)*Kij*Q_(k+2),j/(K*x_(k+1))_i,
    x_(k+1)=Q_(k+1)^2/Q_k.                           (18)

This is the usual literal row projection followed by the literal
column projection, or the same cumulative original reconstruction;
the first input x1=v verifies its initialization directly.

Normalize x_(k+1) by any one of its coordinates, obtaining xhat->ones
by(17). Homogeneity gives Q_(k+2)=x_(k+1),anchor*S_K(xhat), so the
raw common scale cancels EXACTLY from(18). Continuity and
S_K(ones)=ones then yield

    M_(k+1),ij -> (C/N)*Kij/(N+b),

which is(1). The row and column sums of K are N+b, so BOTH limiting
original margins equal C/N. The original K and auxiliary v have
been retained throughout. Positive factors are the explicit constant
row factor C/[N(N+b)] and column factor1. No finite positive scaling
of a different support, transposed iteration or invented initial pair
is substituted for the original problem.

## 6. Exact gauges, the remaining symmetric circulant edge, and scope

There is also an immediate SAME-original positive gauge corollary.
For fixed positive d_i,e_j put H_ij=d_i*Kij*e_j and retain both
uniform ORIGINAL margins C/N. Direct cancellation of its row gauge
and column denominator gives, for EVERY positive input x,

    S_H(x)=e^-1*S_K(e*x).

Thus U_n=e*Q_n satisfies exactly(2), because e*(Q_n^2/Q_(n-1))
equals U_n^2/U_(n-1). Its initial pair is arbitrary positive;
it need not be canonical for K. The all-pair result just proved
therefore applies. Reconstructing the SAME original H gives limit

    Mstar_ij=C/[N(N+b)]*Kij
            =[C/(N(N+b)*d_i)]*H_ij*(1/e_j),

with positive factors and BOTH individual margins C/N. No symmetry
of the gauged original H is required. This is an exact conjugacy,
not a perturbation or neighborhood assertion.

For three labels and0<t<=1 the diagonal-dominant symmetric circulant

    I+tP+tP^2=(1-t)I+tJ=t*(J+bI), b=(1-t)/t>=0,

is included. Its SAME original limit is
C/[3(1+2t)]*(I+tP+tP^2), from every positive original auxiliary
and every common original mass C>0. This closes the entire s=t edge,
including t=1, rather than only a small-contrast or near-identity
portion. For b>0 in any dimension the eigenvalues are N+b and b,
so this also gives full-rank positive examples at unbounded contrast.

The proof does not establish convergence for arbitrary positive
semidefinite matrices, interior chiral circulants, all nonsymmetric
positive3x3, or unrestricted3xn/mx3. No solver, numerical or symbolic
coefficient evaluation, interval certificate, specialized code or Lean
closure was used or is claimed here. Independent complete source and
actual-history reviews precede promotion of this analytic result.
