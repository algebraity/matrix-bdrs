# Global convergence for 1*c^T+bI at matching original margins

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use,
implementation or evaluation. This is a separate weighted extension of
the completed [J+bI proof](../diagonal_dominant_symmetric_convergence/PROOF.md);
all bytes of that earlier packet remain unchanged. The weights are
arbitrary positive real numbers, not replicated rational labels.

On ANY nonempty finite set of labels let c_i>0, sum_i c_i=1, b>=0,
and define the strictly positive ORIGINAL kernel

    H_ij=c_j+b*1_(i=j).                              (1)

For BOTH ORIGINAL target vectors C*c, with ANY C>0, EVERY positive
original auxiliary gives matrix convergence to

    Mstar_ij=C*c_i*H_ij/(1+b).                       (2)

The factors C*c_i/(1+b) and1 are positive and BOTH original margins
are C*c. Every positive cumulative pair is covered. For b>0 the
kernel has full ordinary rank; it is generally nonsymmetric when c
is nonuniform. No smallness, contrast, work, entry, local-basin or
eventual-velocity premise is imposed. This does not assert convergence
for arbitrary independent targets or arbitrary positive kernels.

Write E_c f=sum_i c_i*f_i. Weighted means throughout this proof use
these FIXED target weights. They never use the current marginal as
weights.

## 1. Actual ordinary response and its normalized marginal ratio

For a positive input x put Z=E_c x. Then

    (H*x)_i=Z+b*x_i,
    wtilde_i=1/(H*x)_i, W=E_c wtilde.

The actual probability row-normalization uses row factor c_i*wtilde_i.
Its column denominator and probability column marginal are therefore

    D_j=[H^T*(c*wtilde)]_j=c_j*(W+b*wtilde_j),
    mu_j=x_j*D_j=c_j*rho_j,
    rho_j=x_j*(W+b/(Z+b*x_j)).                      (3)

Here mu is the probability marginal; rho is its ratio to the FIXED
target c. In particular E_c rho=1. The literal ordinary response at
both targets c is

    S_H(x)_j=c_j/D_j=1/(W+b*wtilde_j)=x_j/rho_j.     (4)

Multiplying BOTH target vectors by C cancels from(4). The transpose
in(3) is retained: H is not silently treated as a symmetric matrix.
The response is continuous, positive and homogeneous of degree one,
and S_H(ones)=ones because H*ones=(1+b)*ones.

Normalize z=x/Z, so E_c z=1. Equations(3) become

    m_i=1+b*z_i, V=E_c(1/m),
    rho_i=z_i*(V+b/m_i), E_c rho=1.                 (5)

All these formulas hold on the entire positive input cone, not only
on produced inputs. They include b=0 and a single label.

## 2. The complete weighted finite trace-versus-entropy inequality

Let p,z be ANY positive vectors with E_c p=E_c z=1. Set S=1+b and
use rho,V from(5). Define

    A=E_c[z*(1+b*p)^2/p],
    B=1+2b+b^2*E_c(z*p),
    G=exp(E_c log rho).

Then

    A/B>=G,                                         (6)

with equality if and only if p=z=ones. Here and below equality of
vectors means equality on every label, since every c_i is positive.

First, put t=E_c(z/p), q=E_c(z*p) and

    delta_z=1-(E_c sqrt z)^2
            =sum_(i<j)c_i*c_j*(sqrt z_i-sqrt z_j)^2.

Weighted Cauchy gives t>=1-delta_z and t*q>=1. Also
A=t+2b+b^2*q, B=1+2b+b^2*q. If t>=1 then A/B>=1. Otherwise
q>1 and B>=S^2. The negative numerator t-1 consequently gives

    A/B>=1-delta_z/S^2>0.                           (7)

Jensen on the convex reciprocal function gives V>=V0=1/S. Keep
THIS V fixed, determined by the original full z, and consider

    h(x)=x*sqrt(V+b/(1+b*x^2)), x>=0.

With v=(1+b*x^2)^-1 in(0,1],

    h'(x)=(V+b*v^2)/sqrt(V+b*v)>0.

Its square is increasing in V: differentiation has positive numerator
(V+b*v^2)*(V+2b*v-b*v^2). Put X=S*v and beta=b/S. The EXACT scalar
identity at V0 is

    S^2*(V0+b*v^2)^2-(V0+b*v)
      =beta*[2*(X-1/4)^2+7/8+beta*X^4]>=0.           (8)

Hence h'(x)>=1/S, strictly for b>0. At b=0 one has V=1 and h(x)=x.
At the actual coordinates h(sqrt z_i)=sqrt rho_i. Weighted pairwise
mean-value comparisons and the variance identity therefore yield

    delta_rho:=1-(E_c sqrt rho)^2
      =sum_(i<j)c_i*c_j*(sqrt rho_i-sqrt rho_j)^2
      >=delta_z/S^2.                                (9)

Weighted arithmetic-geometric mean on sqrt rho gives

    G<=(E_c sqrt rho)^2
      =1-delta_rho<=1-delta_z/S^2<=A/B.             (10)

This proves(6). If z is nonconstant, (9) is strict for b>0. For b=0,
rho=z and the weighted square-root AMGM is itself strict. If z is
constant it equals ones, rho=ones, and t=E_c(1/p)>=1 with equality
only at p=ones. This proves all equality cases, including a single
label, where the weighted mean conditions already force p=z=ones.

Thus the continuous finite loss

    L_b,c(p,z)=log(A/B)-E_c log rho>=0               (11)

has its SINGLE zero at p=z=ones. The entropy here is exactly
KL(c||mu)=-E_c log rho for the SAME mu=c*rho from(3).

## 3. A literal nonnegative weighted delayed storage on ONE history

Start with ANY positive cumulative pair Q0,Q1 and run the SAME map

    x_n=Q_n^2/Q_(n-1), Q_(n+1)=S_H(x_n), n>=1.

For n>=2 define the CANONICAL previous reciprocal row denominator

    wtilde_n=1/(H*x_(n-1)), W_n=E_c wtilde_n,
    p_n=wtilde_n/W_n.

The actual previous row factor is c*wtilde_n; it is not wtilde_n
alone. Equations(3),(4) imply exactly

    E_c p_n=1, Q_n=1/[W_n*(ones+b*p_n)].             (12)

Set R_n=Q_n/Q_(n-1) and define the literal weighted delayed trace

    A_n=E_c[1/(wtilde_n*Q_(n-1))]
       =E_c[(H*x_(n-1))/Q_(n-1)],
    Gamma_n=log A_n-E_c log R_n.                    (13)

All raw quantities are positive. From(12),

    A_n=E_c[R_n*(b+1/p_n)].

Weighted AMGM, followed by weighted Jensen for the strictly convex
function f(t)=log(b+1/t), proves

    Gamma_n>=E_c log(b+1/p_n)>=log(1+b).             (14)

The strict convexity follows from
f''(t)=1/t^2-b^2/(1+b*t)^2>0. Equality in(14) requires p_n=ones
and then all R_n equal, precisely the fixed projective pair in this
actual history. Thus Gamma_n-log(1+b) is an explicit nonnegative
storage. No inverse of H or dual marginal is used.

## 4. Exact weighted trace and KL drift, with common scales retained

At one actual step n>=2 put wtilde=wtilde_n, W=W_n, x=x_n,
Z=E_c x, p=wtilde/W and z=x/Z. The old trace is EXACTLY

    A_n=E_c[x*(W*(ones+b*p))^2/(W*p)]=W*Z*A.         (15)

The next trace is also literal:

    A_(n+1)=E_c[(H*x)/Q_n]
      =W*Z*E_c[(ones+b*z)*(ones+b*p)]=W*Z*B.         (16)

The positive factor W*Z is IDENTICAL in(15),(16). The actual current
ratio rho is(5), and Q_(n+1)=x_n/rho gives

    R_(n+1)/R_n=1/rho.

Consequently the FULL exact drift is

    Gamma_(n+1)-Gamma_n
       =log(B/A)+E_c log rho=-L_b,c(p_n,z_n),
    z_n=x_n/(E_c x_n).                              (17)

Equation(11) therefore gives a true strict actual loss at every
n>=2. Combined with the explicit bound(14), it implies
L_b,c(p_n,z_n)->0. No signed radial term or changing-weight error
has been omitted, and no future small-velocity premise remains.

## 5. Honest compact tails and full-time original convergence

Put cmin=min_i c_i>0 and B0=1+b/cmin. For any normalized positive
z with E_c z=1 one has z_i<=1/c_i<=1/cmin, hence

    1<=1+b*z_i<=B0.

Applied to the ACTUAL previous bare input, this gives
p_n,i>=1/B0 for n>=2. Also E_c p_n=1, so p_n,i<=1/c_i. From(12)
every produced Q has all coordinate ratios in[1/B0,B0]. Only after
TWO produced outputs, n>=3, this yields

    x_n,i/x_n,j in[1/B0^3,B0^3],
    z_n,i>=1/B0^3, z_n,i<=1/c_i.                    (18)

Thus actual (p_n,z_n) lie in a fixed positive compact product of
weighted-mean-one slices. The continuous loss(11) has its unique
zero at(ones,ones). Its limit zero in(17) forces p_n,z_n->ones by
the compact cluster-point contradiction. Equation(12) then gives
ALL-time Q direction convergence to ones, for every positive pair.
At b=0 this is also immediate from the constant-direction response.

For the SAME original H, positive original auxiliary v and ORIGINAL
targets C*c, the canonical seeds Q0=1/v,Q1=ones are one such pair.
The unchanged original matrix reconstruction is, for k>=0,

    M_(k+1),ij=C*c_i*H_ij*Q_(k+2),j/(H*x_(k+1))_i,
    x_(k+1)=Q_(k+1)^2/Q_k.                          (19)

Its first bare input is v. Normalize x_(k+1) by one coordinate;
it tends to ones. Exact homogeneity cancels its raw scale from(19),
and S_H(ones)=ones, H*ones=(1+b)*ones give limit(2).

The row sum of (2) is C*c_i. Its column sum is

    C/(1+b)*sum_i c_i*(c_j+b*1_(i=j))=C*c_j.

This proves BOTH ORIGINAL margins and explicit positive factors of
the SAME H for EVERY original positive auxiliary, with any common
original total C. A singleton label is included without change; the
sole matrix entry is simply C after the first original update.

## 6. Exact gauges, heterogeneous symmetric diagonals, and scope

For any positive row/column gauges d_i,e_j let Hprime=d*H*e and
retain the original margins C*c. The literal column response satisfies

    S_Hprime(x)=e^-1*S_H(e*x).

Extrapolation commutes with U_n=e*Q_n, so the all-pair result applies
to the honest positive seeds U0=e/v,U1=e of every SAME-original
Hprime history. Its limit is (2), with factors

    C*c_i/[(1+b)*d_i] and1/e_j

of Hprime and BOTH margins C*c. This is an exact conjugacy, not
a perturbation or a change to the user's prescribed iteration.

As a concrete symmetric consequence, take ANY beta_i>0 and set

    K=J+diag(beta_i), T=sum_i 1/beta_i,
    c_i=1/(T*beta_i), b=1/T.

Then K*diag(c)=1*c^T+bI=H. Thus the SAME original K at BOTH margins
C*c has fixed column direction c and limit

    Mstar_ij=C/(1+b)*c_i*Kij*c_j,

with positive factors and both original margins C*c. This includes
arbitrary unequal diagonal enhancements at their matching targets;
it does not assert the result for their arbitrary other targets.

The uniform earlier theorem is recovered with c_i=1/N and weighted
b equal to the earlier parameter divided by N: H=(J+b_uniform I)/N.
Common input-matrix scaling cancels in the actual column map, giving
exactly the earlier uniform limit. This identifies the parameter
conventions without altering any earlier frozen proof.

This is an unconditional all-history positive family, not a new
conditional terminal or an energy-sign experiment. For b>0 its
eigenvalues are 1+b and b, so full ordinary rank is derived. No
specialized code, computation, solver, numerical or symbolic
coefficient program, or Lean certification is supplied. Arbitrary
positive3x3/3xn/mx3 and interior chiral-circulant convergence remain
open; complete independent source/history reviews precede use.
