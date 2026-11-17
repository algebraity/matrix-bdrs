# A chord-force Lyapunov function for every positive two-row model

Agent2, 2026-11-16 UTC. Complete analytic proof before specialized
implementation. This retains the SAME globally extended column curve,
physical diagonal, moment-matched reflection and original input/start.
Its potential and kinetic are BOTH different from the old implicit
arc energy. The old inward counterguard remains valid for that old
energy. No numerical sign, new experiment, period exclusion or solver
verdict is used here. Independent mathematical and formal gates are
separate.

## 1. Exact model, global arc and the fixed physical inverse range

Let a finite nonempty set of columns have k_j,c_j>0 and let rho>0.
For this scalar analysis normalize the c masses to sum one. The actual
two-row recurrence is

    F(x,y)=rho * sum_j c_j(1+k_j*y)/(1+k_j*x)^2
                    /sum_j c_j*k_j(1+k_j*y)/(1+k_j*x)^2.       (1)

For an original positive matrix, k_j=K_0j/K_1j and rho=r_0/r_1.
The normalization of c cancels from (1). The unchanged original
row-ratio reduction supplies precisely this history after its finite
initialization prefix, with arbitrary positive original auxiliary start.

If all k_j coincide, F is constant. Its actual matrix history is
therefore constant after the corresponding finite profile prefix and
converges to its positive balanced scaling. Hence assume l=min k_j,
b=max k_j and l<b. Put Delta=b-l and beta_j=(k_j-l)/Delta. There
are positive masses at both beta=0 and beta=1. In the global endpoint
coordinate w in R set

    L_j(w)=1-beta_j+beta_j*exp(w)>0,
    P_j(w)=beta_j*exp(w)/L_j(w),
    p(w)=sum c_j P_j(w), V(w)=Var_c(P(w))>0,
    h'(w)=sqrt(V(w)).                                      (2)

The [global reflection proof](PROOF.md) proves that h is a smooth
increasing bijection R->R. For the positive physical row ratio x,

    w=log[(1+b*x)/(1+l*x)]

and c_j/L_j(w) is the SAME column-factor profile as
c_j/(1+k_j*x), up to one common positive scalar. The extended column
curve remains positive for every real w; no replacement kernel occurs.

Write q=h(w). The same ordinary diagonal, extended through these
positive columns, is a smooth increasing bijection

    D:R->J,                                                (3)

where J is the bounded open arc interval corresponding to the full
positive row range (rho/b,rho/l). In particular its inverse Dinv is
defined and smooth at EVERY q in J. The exact range and compact-tail
argument are proved in the [inverse-domain companion](IMPLICIT_ENERGY_TARGET.md).
The unique fixed point q_star lies in J, and

    D(q)>q below q_star,  D(q)<q above q_star.               (4)

Indeed the positive fixed row ratio uniquely solves
sum c_j*k_j*x/(1+k_j*x)=rho/(1+rho). Every extended fixed point
is a positive physical output, so there is no further fixed point.

For any current and lag arc states q,r in R, let R=E(q,r) be the
SAME matched reflected input from the global proof. Then the actual
output is s=D(R), and

    E(q,q)=q,  -partial_r E(q,r)=a_lag>0,
    R=q+theta(q,r)*(q-r),  0<theta<=1.                      (5)

Only the non-strict attenuation in (5) is needed below. Thus the
two-class and repeated-ratio cases are included without any strict
rich-support premise. All actual pairs enter one fixed compact
subinterval J0 of J after the unchanged finite original prefix.

## 2. The centered column-log curve and its positive tangent kernel

Let Z(w) be the vector with components log L_j(w), centered by its
c-weighted mean. Use the c inner product <f,g>_c=sum c_j f_j g_j
on centered vectors and write

    X(q)=Z(h_inverse(q)), T(q)=X'(q).

The derivative of log L_j is P_j. Therefore

    T_j(h(w))=(P_j(w)-p(w))/sqrt(V(w)),
    <T(q),T(q)>_c=1,
    K(q,r)=<T(q),T(r)>_c
           =Cov_c(P(hinv q),P(hinv r))/sqrt(V(hinv q)V(hinv r)). (6)

For every finite q,r, K(q,r)>0. To see this, expand covariance
as sum_(i<j)c_i c_j(P_i(q)-P_j(q))(P_i(r)-P_j(r)). Every
term is nonnegative since both probability vectors have the same
beta order, and the positive endpoint masses give a strictly
positive term. Finite Cauchy gives K<=1. In particular X is
injective: for a<b,

    <X(b)-X(a),T(a)>_c=integral_a^b K(z,a) dz>0.             (7)

We use two further SAME-kernel facts. The full correlation proof in
[CORRELATION_AND_EXCURSION_WORK](CORRELATION_AND_EXCURSION_WORK.md)
shows that, for fixed r,

    z -> K(z,r) is nonincreasing for z>=r
                    and nondecreasing for z<=r.             (8)

This is weak monotonicity; two-class equality causes no exception.
Its finite proof differentiates correlation, identifies the sign
as a cross-Gram determinant, and expands that determinant into
positive squared Vandermondes. No monotonicity of an arbitrary
unrelated covariance kernel is being assumed.

The second fact, proved next, is the two-by-two total positivity

    K(u1,v1)K(u2,v2)>=K(u1,v2)K(u2,v1)
          whenever u1<=u2 and v1<=v2.                      (9)

## 3. Complete finite proof of the kernel inequality (9)

It suffices to prove (9) for the unnormalized covariance kernel,
since each row and column is multiplied by a positive reciprocal
arc speed in (6). Equality of either two input parameters is
immediate, so suppose u1<u2 and v1<v2. Introduce their endpoint
preimages w_i=h_inverse(u_i), z_i=h_inverse(v_i); thus w1<w2
and z1<z2. Form the cross-moment matrix with row functions
(1,P(w1),P(w2)) and column functions (1,P(z1),P(z2)). Its
upper-left entry is 1. Subtracting its mean outer products from
the remaining two rows and columns shows that its determinant
is exactly

    Cov(P(w1),P(z1))*Cov(P(w2),P(z2))
       -Cov(P(w1),P(z2))*Cov(P(w2),P(z1)).                  (10)

Expand the finite determinant multilinearly, grouping distinct
unordered triples of support indices. The result is the sum of
c_i c_j c_k times the product of the two three-support evaluation
determinants. This elementary cross-Gram expansion follows by
expanding the six determinant terms; terms with repeated support
indices cancel. Columns can be grouped by equal beta first, so
we may order each surviving triple by beta.

Both evaluation determinants have the SAME nonpositive sign.
For example, put Q=P(w2), sigma=exp(w2-w1)>1. Pointwise,

    P(w1)=f(Q), f(Q)=Q/[sigma-(sigma-1)Q].

All denominators are positive on [0,1]. Its second divided
difference at three distinct ordered Q values is

    sigma*(sigma-1)/product_n[sigma-(sigma-1)Q_n]>0.

Hence det[1,f(Q),Q] is strictly NEGATIVE: it is the negative
of that positive divided difference times the positive Q
Vandermonde. Repeated support values give zero determinants.
The same reasoning applies to (z1,z2), with sigma=exp(z2-z1).
Thus every product in
the cross-Gram expansion is nonnegative. This proves (10)>=0
and therefore (9). If three distinct classes are present and
both parameter inequalities are strict, the determinant is
strictly positive, but this strictness is not needed below.

## 4. Two global derivative bounds from the SAME physical model

The covariance square gap in the global reflection proof gives
the sharpened lag derivative estimate

    a_lag<=K(R,r).                                          (11)

To check the normalization, in its affine t chart the derivative
is Cov_tilt(u_R,u_lag)/sqrt(G(R)G(lag)). The positive square
gap bounds that numerator by Cov_c(u_R,u_lag). Multiplying u
by exp(w) gives P and cancels in correlation, so the latter
normalized covariance is exactly K(R,r). The diagonal limit
has both sides 1 and is included. In particular no strict
three-class loss is required in (11).

There is also one uniform kappa in (0,1), depending only on the
fixed positive model, such that

    D'(R)*K(R,D(R))<=kappa   for every R in R.               (12)

Here is its precise physical derivation. Put A=l+b*rho,
B=b*(1+rho), C=l*(1+rho), D0=b+l*rho, so
AD0-BC=rho*(b-l)^2>0. The actual endpoint-Hilbert diagonal is

    S(w)=log[(A*exp(Z0(w))+B)/(C*exp(Z0(w))+D0)],
    Z0(w)=w-logit(p(w)), Z0'=V/[p(1-p)].

For n=exp Z0, let chi=n(AD0-BC)/[(An+B)(Cn+D0)]. As already
derived in the correlation proof,

    0<chi<=kappa=(sqrt(AD0)-sqrt(BC))
                         /(sqrt(AD0)+sqrt(BC))<1.

The exact chain rule in arc gives, with s=D(R),

    D'(R)*K(R,s)
        =chi*Cov_c(P(R),P(s))/[p(R)(1-p(R))].

For any P,Q in [0,1], Cov(P,Q)<=p(1-p), where p=E P:
(P-p)Q<=(1-p)P pointwise and averaging proves the bound.
This proves (12). Notice its direction: it bounds D' TIMES
the correlation, not D' alone. The diagonal arc can expand;
the proof does not discard that possibility.

## 5. The matching chord force, potential and exact speed derivative

Define a NEW force on the actual inverse range J by

    gX(s)=<X(Dinv(s))-X(s),T(s)>_c,
    VX(q)=integral_(q_star)^q gX(s) ds,
    EX(q,r)=VX(q)+||X(q)-X(r)||_c^2/2.                      (13)

Every term is smooth at finite points of its stated domain. By
(6),(7), gX has the sign of Dinv(s)-s. Thus it is strictly
negative below q_star, strictly positive above, and zero only
there. Consequently VX>=0, with its unique zero q_star, and
EX>=0 with its unique zero the fixed pair. It is bounded and
continuous on every compact J0 squared. VX is NOT assumed
convex. Unlike the old implicit arc force Dinv(s)-s, it is
the T(s) projection of the ambient column-log CHORD.

Fix q in J, vary incoming speed v>=0, and set

    r(v)=q-v, R(v)=E(q,r(v)), s(v)=D(R(v)),
    Fq(v)=EX(s(v),q)-EX(q,r(v)).

Only speed intervals for which r(v) is in J are used. They
include the segment from zero to every actual positive speed
because J is an interval. From (5), R>=q, R-q<=v,
R'=a_lag>0 and s'=D'a_lag. Differentiating (13) EXACTLY gives

    Fq'(v)=s' * <X(R)-X(q),T(s)>_c
                        -<X(q)-X(r),T(r)>_c
       =D'a_lag*integral_q^R K(z,s) dz
                        -integral_r^q K(z,r) dz.           (14)

Indeed the derivative of the outgoing potential plus kinetic
is gX(s)+<X(s)-X(q),T(s)>=<X(R)-X(q),T(s)>.
This equality is the reason BOTH parts in (13) must change
together. It would be wrong to retain the old arc potential
while changing only the kinetic.

Suppose s>=q. Then r<=q<=s and, for every z in [q,R],
we have z<=R. Applying (9) to rows z,R and columns r,s,
then (11),(12), gives

    D'a_lag*K(z,s)
        <=kappa*K(R,r)*K(z,s)/K(R,s)
        <=kappa*K(z,r).                                    (15)

All divisors here are strictly positive. NO condition that s
lie between R and r is needed. This is the extra ordered
two-point inequality absent from the old arc-energy argument.

For fixed r, monotonicity (8) on [r,infinity), together with
R-q<=q-r, gives

    integral_q^R K(z,r) dz
       <=(R-q)*K(q,r)
       <=(q-r)*K(q,r)
       <=integral_r^q K(z,r) dz.

Substituting in (14),(15) proves the GLOBAL nonturn speed law

    Fq'(v)<=-(1-kappa)*integral_r^q K(z,r) dz<0
         whenever v>0 and s(v)>=q.                         (16)

This includes same-side inward moves, outward moves and
fixed-point crossings. It is not a small-velocity statement.

## 6. Every actual step strictly decreases EX off the fixed pair

First consider from rest, r=q, R=q, s=D(q). If q<q_star,
then q<s. For every z in [q,s], monotonicity of Dinv gives
Dinv(z)<=Dinv(s)=q. Positivity of the tangent kernel implies

    gX(z)<=<X(q)-X(z),T(z)>_c.

After integration,

    VX(s)-VX(q)<=-||X(s)-X(q)||_c^2/2.

The inequality is STRICT when s!=q: at each interior z<s,
Dinv(z)<q, and the missing integral of the positive kernel
is strictly positive. Thus Fq(0)<0 for q<q_star. If q>q_star,
integrate instead over [s,q], using Dinv(z)>=q there, to
obtain the same strict rest loss. At q=q_star, Fq(0)=0.

Now let v=q-r>0. If the actual outgoing step is a turn or
rest, s<=q, its matched input satisfies R>q. For z in [s,q],
Dinv(z)>=R>q. Therefore

    gX(z)>=<X(q)-X(z),T(z)>_c,
    VX(q)-VX(s)>=||X(q)-X(s)||_c^2/2.

It follows that

    EX(s,q)-EX(q,r)<=-||X(q)-X(r)||_c^2/2<0.                (17)

Injectivity of X proves the last strictness. The case s=q is
the same exact incoming-kinetic loss.

If instead v>0 and s>q, there are two exhaustive cases.
When q<=q_star, s(v')>=D(q)>=q for every v' between zero
and v. Integrate (16) over that interval. Its right side is
strictly negative for v'>0, and the from-rest starting value
is nonpositive. Hence Fq(v)<0.
When q>q_star, the starting output D(q)<q while the actual
output exceeds q. By continuity and strict increase of s(v')
there is a unique v0 in (0,v) with s(v0)=q. At that speed

    Fq(v0)=-||X(q)-X(q-v0)||_c^2/2<0.

For v'>=v0 the output is at least q, so integrate (16) from
v0 to v. Again Fq(v)<0. No global surjectivity in the lag
argument or extension of its range is assumed in finding v0;
the given finite actual speed supplies the upper IVT endpoint.

All negative incoming velocities are covered by reversing the
ARC COORDINATE, not by assuming reciprocal symmetry of the
physical model. Namely replace q by -q, X(q) by X(-q),
D(q) by -D(-q), and E(q,r) by -E(-q,-r). The new unit
tangent is -T(-q), so its kernel is K(-q,-r). Both order
reversals preserve TP2, positivity and monotonicity toward
the fixed first argument. Bounds (11),(12), inverse ordering
and reflection attenuation are unchanged. Its force is
-gX(-q), potential is VX(-q), and chord norms are unchanged.
The positive-velocity proof therefore applies verbatim.

Combining the cases proves

    EX(D(E(q,r)),q)<EX(q,r)
       for every q,r in J except (q_star,q_star).            (18)

At the fixed pair there is equality. In particular the proof
does not merely exclude a bounded list of periods or assume
all recurrent sets are periodic.

## 7. Strict compact Lyapunov descent gives all-time convergence

After the unchanged finite prefix every actual pair lies in
the fixed compact J0 squared contained in J squared. The
continuous nonnegative EX decreases, so its values have a
finite limit. The continuous loss

    L(q,r)=EX(q,r)-EX(D(E(q,r)),q)

is strictly positive off the fixed pair by (18). Consecutive
energy values have the same limit, hence L(q_n,q_(n-1))->0.
Every subsequential pair limit in the compact box must be the
fixed pair, since otherwise continuity would give a positive
limiting loss. Compactness then forces the ENTIRE pair history
to converge to (q_star,q_star). This argument includes all
aperiodic histories and requires no finite period bound,
return-time hypothesis or unproved cumulative payment.

The chart and h are increasing continuous bijections on the
actual positive row region. Thus every positive scalar history
of (1) converges to its unique positive fixed row ratio x_star.
This includes arbitrary positive initial scalar states; every
original auxiliary start already supplies one such history
through the frozen exact reduction.

## 8. SAME original matrix, original target total and positive factors

Restore the ORIGINAL prescribed column masses c_j and row
masses r_0,r_1, whose common total is C. The scalar proof used
c_j/C and rho=r_0/r_1; this changes neither (1) nor x_star.
At its fixed point,

    sum_j c_j*k_j*x_star/(1+k_j*x_star)=r_0.

The actual column-normalized matrix profile of the SAME
original two-row K is

    M_0j(x)=c_j*k_j*x/(1+k_j*x),
    M_1j(x)=c_j/(1+k_j*x).

Its column sums are exactly the ORIGINAL c, and continuity
plus scalar convergence proves convergence of the actual
matrix tail to M(x_star). The displayed fixed-point equation
gives row sum r_0; equal totals give the other row sum r_1.
This limit is the positive diagonal scaling of the ORIGINAL
input K with explicit positive factors

    a=(x_star,1),
    b_j=c_j/[K_1j*(1+k_j*x_star)],
    M(x_star)=diag(a)*K*diag(b).

The accepted exact original row-ratio/profile bridge retains
the same input and arbitrary positive auxiliary vector. No
literal auxiliary scalar limit, transposed algorithm, changed
row targets, independent reference kernel or identification
of distinct certified numerical models is used. Constant
ratios, including one column, were handled at the outset.

Thus the analytic conclusion is convergence for EVERY strictly
positive two-row finite-column matrix, every positive equal-total
pair of marginals and every positive original auxiliary start.
The existing all-start theorem for at most two columns is
separate and remains valid; this proof does not silently obtain
one orientation by transposing the other algorithm.

The decisive new ingredients are TP2 of the SAME tangent
covariance kernel and the matching projected-CHORD potential.
The old arc-potential obstruction, direct E_G obstructions,
Jensen/conditional-energy obstructions and their exact scopes
are not contradicted. A specialized checker and complete
Lean/original binding are independent gates, not asserted by
the analytic proof itself.
