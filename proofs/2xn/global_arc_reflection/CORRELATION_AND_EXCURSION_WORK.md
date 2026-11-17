# Same-kernel correlation orders the implicit arc work

Agent2, 2026-11-16 UTC. Complete analytic derivation before use.
This proves global implicit-energy losses at outward moves and at
fixed-point crossings for every positive two-row finite-column model,
with arbitrary positive row ratio. It retains the SAME arc, diagonal,
matched reflection and implicit potential from the existing proofs.
It does not prove payment of the remaining inward monotone work.
There is no restricted data family, period argument or numerical test.

## 1. Endpoint probabilities and the actual diagonal slope

Use beta_j in[0,1], positive probability masses c_j, both attained
endpoints, and the extended endpoint coordinate w=log(1+t). Put

    P_j(w)=beta_j*exp(w)/(1-beta_j+beta_j*exp(w)),
    p(w)=sum c_j P_j(w), V(w)=Var_c(P(w))>0,
    a(w)=sqrt(V(w)), h'(w)=a(w)>0.

Here h is the same entire-real-line arc expressed in endpoint
coordinates. Each P_j lies in[0,1], is increasing in beta_j, and
satisfies P_j'=P_j(1-P_j). Endpoint probabilities are identically
0 and 1. Thus 0<p<1 and

    p'=p*(1-p)-V.

If Z is the inverse-mean log odds, the exact H+tQ=1 identity gives

    Z(w)=w-logit(p(w)), Z'=V/[p*(1-p)].         (1)

Write l<b for the positive physical ratio extremes and rho>0 for
the actual target row ratio. Define the four positive constants

    A=l+b*rho, B=b*(1+rho),
    C=l*(1+rho), D=b+l*rho.

The actual endpoint-Hilbert diagonal is

    S(w)=log[(A*exp(Z(w))+B)/(C*exp(Z(w))+D)].

Its fractional-linear response has derivative in its log argument

    chi(n)=n*(A*D-B*C)/[(A*n+B)*(C*n+D)], n>0,
    A*D-B*C=rho*(b-l)^2>0.                    (2)

In particular 0<chi<1, since the positive denominator minus its
numerator is `A*C*n^2+2B*C*n+B*D>0`. A uniform bound is

    chi(n)<=kappa,
    kappa=(sqrt(A*D)-sqrt(B*C))
                           /(sqrt(A*D)+sqrt(B*C)) in(0,1). (3)

To see (3), divide the denominator by n and use
`A*C*n+B*D/n>=2sqrt(A*B*C*D)`. Its right side plus
A*D+B*C is `(sqrt(A*D)+sqrt(B*C))^2`.

Let D_arc=h o S o h_inverse. Combining (1),(2) gives the exact
SAME-model derivative, where z=S(w),

    D_arc'(h(w))
       =chi(exp Z(w))*sqrt(V(w)*V(z))/[p(w)*(1-p(w))]. (4)

No derivative bound at most one is asserted for (4).

## 2. A correlation lemma on the entire positive column curve

Fix any endpoint state w0, and put P=P(w0), Q=P(w),

    C0(w)=Cov_c(P,Q)>0,
    R(w)=C0(w)/sqrt(Var_c(P)*Var_c(Q)) in(0,1].

Strict positivity follows from the finite pair covariance expansion:
P and Q have the same ordering, and the positive endpoint masses
contribute a strictly positive product. We claim that R increases
toward w0 from the left and decreases away from w0 to the right.

Since Q'=Q-Q^2, direct differentiation gives

    R'(w)=-K(w)/[sqrt(Var_c(P))*Var_c(Q)^(3/2)],
    K=Var_c(Q)*Cov_c(P,Q^2)
                         -Cov_c(P,Q)*Cov_c(Q,Q^2). (5)

Here is a finite exact proof of the sign. Set sigma=exp(w-w0)>0.
The two probability vectors obey

    P_j=Q_j/[sigma-(sigma-1)*Q_j].

All denominators are strictly positive on[0,1]. The second divided
difference of the function `q -> q/[sigma-(sigma-1)*q]` at
three nodes q_i,q_j,q_k equals

    sigma*(sigma-1)
       /product_(nu=i,j,k)[sigma-(sigma-1)*q_nu]. (6)

This follows by subtracting the three fractions; repeated nodes
are covered by continuity. Expand the 3-by-3 cross-moment
determinant with row functions (1,Q,P) and column functions
(1,Q,Q^2). Subtracting the mean outer product identifies it as K.
Expanding the finite sums and grouping distinct unordered triples
also identifies it as

    K=sum_(i<j<k) c_i c_j c_k
           *det[1,Q,P]_(i,j,k)*det[1,Q,Q^2]_(i,j,k).

By (6), every term is sigma*(sigma-1) times a squared Vandermonde
divided by a positive denominator. Therefore K has the sign of
sigma-1, or is zero. It is strict for three distinct ratio classes
and w!=w0; for two classes R is identically one. Equation (5)
proves the asserted monotonicity. In particular,

    if z lies between w0 and y,
       Corr_c(P(w0),P(z))>=Corr_c(P(w0),P(y)). (7)

This is a statement about the SAME finite column measure at
different states, not a comparison between unrelated kernels.

One additional bound is elementary. For any probabilities P,Q
in[0,1], with p=E_c P,

    Cov_c(P,Q)<=p*(1-p).                       (8)

Indeed `(P-p)*Q<=(1-p)*P` pointwise: if P<=p its left side
is nonpositive; if P>=p, use Q<=1 and P-p<=(1-p)P.
Averaging proves (8).

## 3. A strict coupled derivative estimate when the output is between the inputs

Consider the actual arc step with current q, lag r, matched arc
input R=E(q,r), and output s=D_arc(R). Let w_R,w_r,w_s be
their endpoint coordinates. The established covariance SOS gives

    a_lag=-partial_r E(q,r)>0,
    a_lag<=Corr_c(P(w_R),P(w_r)).              (9)

This is stronger than using only a_lag<=1: it keeps the ordinary
covariance on the right side of the same tilted covariance gap.
Endpoint scaling of u_R,u_y to P(w_R),P(w_r) cancels in their
correlation, so (9) follows directly from the frozen SOS proof.

If s lies in the interval with endpoints R and r, then monotonicity
of h and (7) give

    Corr_c(P(w_R),P(w_s))
                    >=Corr_c(P(w_R),P(w_r)).

Multiply (4) by Corr_c(P(w_R),P(w_s)) and use (8). The result,
combined with (3),(9), is the genuinely COUPLED estimate

    D_arc'(R)*a_lag<=kappa<1.                 (10)

Thus the actual output derivative in the lag arc has absolute
value at most kappa in this ordered region. The separate diagonal
can expand elsewhere; (10) uses its correlation with the SAME
matched reflection. Equality/diagonal cases follow by continuity.

## 4. Exact energy variation with a fixed current

Use the original implicit potential

    g=D_arc_inverse-id, V'=g,
    E_imp(q,r)=V(q)+(q-r)^2/2,

on its established physical interval J. Write q_star for its
unique fixed point. All actual currents and lags are in a compact
subinterval after the unchanged finite prefix.

For a fixed q in J let a positive incoming speed v vary, so the
lag is r=q-v. Set

    R(v)=E(q,q-v)=q+w(v), 0<=w(v)<=v,
    s(v)=D_arc(R(v)),
    F(v)=E_imp(s(v),q)-E_imp(q,q-v).

The global reflection gives w'(v)=a_lag>0. The exact implicit
force identity `g(s)=R-s` then gives

    F'(v)=w(v)*D_arc'(R(v))*a_lag-v.           (11)

Whenever s lies between R and r, (10),(11) imply

    F'(v)<=-(1-kappa)*v<0.                    (12)

For negative incoming velocity use speed v>0, lag r=q+v,
matched input R=q-w(v), and output s(v). Then s' is negative
and the same derivative formula (11) holds with its absolute
output derivative. These are ordinary finite-velocity variations;
no convexity of V is used.

## 5. Every outward move and every fixed-point crossing pays

First take q>q_star and an actual output s>q. The lag must be
below q, since the diagonal D_arc(q)<q and the reflection is
strictly decreasing in its lag. Thus v=q-r>0. As speed increases
continuously from zero to v, there is a unique v0 in(0,v) at
which s(v0)=q. For every speed between v0 and v,

    r<q<=s<R,

because R>q_star and D_arc pulls R toward its fixed point.
Consequently (12) applies on that interval. At v0,

    F(v0)=-v0^2/2.

Integrating (12) proves, in particular,

    F(v)<=-(1-kappa)*v^2/2-kappa*v0^2/2<0.    (13)

The reflected ordering proves the same assertion for q<q_star
and s<q. At q=q_star, take v0=0 and F(0)=0; every nonzero
outgoing move also has the strict bound in (13).

Next suppose q<q_star and s>=q_star. Again v>0, and there is
a unique speed v_star in(0,v] with output s(v_star)=q_star.
At that speed R=q_star, hence w(v_star)=q_star-q<=v_star.
Therefore

    F(v_star)=(q_star-q)^2/2-V(q)-v_star^2/2
                       <=-V(q)<0.             (14)

For larger speeds the ordering is
`r<q<q_star<=s<=R`, so (12) applies and F stays strictly
negative. Reflection proves the corresponding crossing from
above. Equality output at the fixed point is included in (14).

The already proved strict turn/rest law is unchanged. Combining
it with (13),(14), positive implicit-energy injection is possible
ONLY on a same-sign step that stays on one side of the fixed
point and moves strictly TOWARD it. This location statement holds
for every positive two-row model and every target ratio rho.

## 6. What remains in a complete excursion

The estimate (10) is an actual same-kernel covariance comparison,
and (13),(14) are unconditional work losses, not assumed budgets.
They do not yet sum the inward same-side injections. During those
steps the matched input lies between the current state and the
fixed point while its diagonal output can pass the matched input;
the between-input ordering needed by (7),(10) is absent.

A full-excursion argument must pay those remaining injections
using the outward, crossing, turn and reflection losses while
retaining the fixed column measure. No such final payment is
asserted. The result supplies no new pointwise-image target,
restricted family, maximal period, numerical experiment, live
query assertion or universal unequal-row convergence theorem.
The direct E_G D1 obstruction concerns a DIFFERENT energy and
is not a premise or counterexample to these implicit-energy laws.
