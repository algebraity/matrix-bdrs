# Global convergence for weighted diagonal-complement kernels

Coordinator, 2026-11-17 UTC. Complete analytic derivation BEFORE any
new implementation or use. Independent full mathematical and
same-original reviews are pending. No numerical, symbolic coefficient,
solver, interval or orbit experiment is used. This is a separate
extension of the completed complementary-three-state synchronization
argument, not a change to any frozen proof or Lean source.

## 1. Model, exact response and statement

Let I be finite nonempty, N=card I, c_i>0, sum_i c_i=1, and

    0<=a<min_i c_i, H_ij=c_j-a*1_(i=j), S=1-a>0.

Both ORIGINAL target vectors are C*c for any C>0. We prove convergence
for every positive original auxiliary and, more strongly, for EVERY
positive initial cumulative pair. The exact same-original limit is

    Mstar_ij=C*c_i*H_ij/S.                              (1)

It has positive factors C*c_i/S and ones, and BOTH original margins
C*c. The rank-one endpoint a=0 is included; a>0 has full ordinary
rank. The statement is not convergence of arbitrary positive matrices,
arbitrary independent target vectors or all rank-three matrices.

For a positive input x, normalize z=x/(sum c_i*x_i). Thus sum c_i*z_i=1.
Put

    d_i=1-a*z_i, V=sum_i c_i/d_i.

The strict inequality a<c_i gives a*z_i<1, so d_i>0. Literal row and
TRANSPOSE column calculation gives, at normalized z,

    H*z=d,
    H^T[(C*c)/d]_j=C*c_j*(V-a/d_j),
    ordinary(z)_j=1/(V-a/d_j).                          (2)

Indeed V-a/d_j=(c_j-a)/d_j+sum_(i!=j)c_i/d_i>0. Both C and c_j
cancel exactly. The map is homogeneous on the whole positive cone.
Also ordinary(ones)=ones, H*ones=S*ones, and H^T*c=S*c.

Use the actual zero-based recurrence

    Q_(n+2)=ordinary(Q_(n+1)^2/Q_n), n>=0, Q0,Q1>0.     (3)

The SAME original positive auxiliary v gives Q0=1/v,Q1=ones.
When a=0 every ordinary output is constant, and the conclusion is
immediate. Hence Sections2--7 assume a>0 and N>=3 unless stated.

## 2. Every chosen coordinate pair has one universal response envelope

For any i,j, equation(2) preserves the sign of log(z_i/z_j) EXACTLY.
For example z_i>z_j gives d_i<d_j, hence V-a/d_i<V-a/d_j and a
strictly larger ordinary output at i. Equality is preserved too.

We prove the full chosen-pair estimate

    |log(ordinary(z)_i/ordinary(z)_j)|<=Phi(|log(z_i/z_j)|),
    F(R)=R*(R+2)/(2R+1), Phi(t)=log F(exp t), t>=0.      (4)

It holds for EVERY chosen pair, without requiring that pair to remain
the smaller coordinates. This distinction is essential below.

Suppose z_i>=z_j. Since c_h>a,

    V>=a*sum_h(1/d_h), a*sum_h z_h<=1.

For fixed d_i<=d_j the ratio (V-a/d_j)/(V-a/d_i) decreases with V.
Consequently

    ordinary(z)_i/ordinary(z)_j
       <=[sum_h1/d_h-1/d_j]/[sum_h1/d_h-1/d_i].         (5)

All denominators are positive. Set k=1/a-sum z_h>=0 and
w_h=z_h+k/(N-1)>0. Then d_h=a*sum_(l!=h)w_l. Also

    1<=w_i/w_j<=z_i/z_j.

Write X=w_i>=Y=w_j, Z=sum_(h!=i,j)w_h>0. In(5), the remaining
reciprocal-row sum, after cancelling a, satisfies

    U=sum_(h!=i,j)1/(X+Y+Z-w_h)>=1/(X+Y+Z).

The ratio [1/(Y+Z)+U]/[1/(X+Z)+U] decreases with U. It is therefore
at most

    (X+Z)*(X+2Y+2Z)/[(Y+Z)*(2X+Y+2Z)]<=F(X/Y).        (6)

Here is the entire last algebraic comparison. Put R=X/Y>=1,t=Z/Y>=0
and cross multiply its positive denominators. Right minus left is

    (R-1)*t*[2R^2+3R+2+2(R+1)t]>=0.

Finally F is increasing for R>=1, since its derivative is
2(R^2+R+1)/(2R+1)^2>0. This proves(4), including the reversed-pair
case by swapping i,j and the equal case by exact sign preservation.

## 3. Every produced profile has all but one coordinates within 4/3

Because a*sum z_i<=1 and d_i=1-a*z_i, every two distinct coordinates
satisfy d_i+d_j>=1. Also 0<d_i<1.

Choose distinct labels i,j,k with d_i smallest, d_j second smallest
and d_k largest. Ties may be resolved arbitrarily. Thus ordinary(z)_j
is a second-largest output and ordinary(z)_k is a smallest output.
Since

    V>=a*(1/d_i+1/d_j+1/d_k),

the same decreasing-in-V comparison gives

    ordinary(z)_j/ordinary(z)_k
      <=d_k*(d_i+d_j)/[d_j*(d_i+d_k)]
      <=(d_i+d_j)/[d_j*(d_i+1)]
      <=2/(1+d_j)<=4/3.                               (7)

The second inequality uses d_k<=1 and monotonicity of t/(d_i+t).
For the third, after positive cross multiplication the required
difference has sign (d_j-1)*(d_j-d_i)<=0. The last follows from
d_i+d_j>=1 and d_i<=d_j, which give d_j>=1/2.

Thus, after excluding any one largest-output label, EVERY remaining
pair has absolute log gap at most

    h0=log(4/3).                                       (8)

This holds at every produced Q_n,n>=2, in every N>=3. It requires
neither a uniform c nor a permanently fixed largest label.

## 4. A fixed scalar norm synchronizes any one common small pair

The following scalar facts were proved in full in Sections2--4 of
the completed [complementary-three-state proof](../../3x3/symmetric_complement_convergence/PROOF.md).
Their construction is scalar and independent of the kernel and
number of labels. We record their exact content and how it applies.
Put

    r=11/16, rho=99/100, L=log(5/2), B0=11/5,
    A_lambda=[[2lambda,-lambda],[1,0]], A=A_r,
    P_r=[[1,-r],[-r,r]],
    N(v)=sup_(m>=0)rho^(-m)*|(A^m*v)_1|.

P_r is positive definite and A^T*P_r*A=r*P_r. The resulting N is a
finite norm. Direct powers and this identity give, for all0<=lambda<=r,

    N(A_lambda*v)<=rho*N(v),
    |v1|,|v2|<=h0 => N(v)<=B0*h0,
    |2v1-v2|<=(rho/r)*N(v).                            (9)

For precision, the endpoint A0 estimate uses
|(A^m*(0,1))_1|<=rho^(m+1); the m=0,1,2 cases are direct, and
m>=3 follows from r^(m+1)/(1-r)<=rho^(2m+2).
Convexity then treats A_lambda=(lambda/r)A+(1-lambda/r)A0.
The box estimate uses row sums33/16,275/128 for m=1,2; m>=3 uses
(49/5)*(r/rho^2)^m<B0^2. These are exactly the inequalities proved
in the cited source; no matrix-dependent norm is selected here.

The SAME source proves the exact strict entry and sector inequalities

    (rho/r)*B0*h0<319/350<73/80<L,
    0<=t<=L => Phi(t)<=r*t.                            (10)

For the sector, Phi is convex on t>=0 and
(15/8)^16<(5/2)^11, since134521003125<137438953472. For the entry
margin the positive log series gives h0<145/504 and
L>76926/84035>73/80. These constants are unevaluated exact rationals
and logarithms, not numerical tests.

Fix distinct labels i,j in an ACTUAL history and set
d_n=log(Q_n,i/Q_n,j). By(3),(4), exact sign preservation gives

    d_(n+1)=lambda_n*(2d_n-d_(n-1)), 0<=lambda_n<=r,    (11)

whenever |2d_n-d_(n-1)|<=L. A zero bare gap has zero output and may
take lambda_n=0. If at any time both |d_n|,|d_(n-1)|<=h0, then(9),(10)
put that bare gap inside L. Equation(9) preserves the SAME bound
at the next time, so induction proves

    N((d_(n+k),d_(n+k-1)))<=rho^k*B0*h0, k>=0.        (12)

In particular this ONE fixed pair synchronizes forever. It need not
remain the smaller pair at any later time.

There is also a derived local all-pair basin in EVERY dimension:
if ALL coordinate pairs at both current and previous profiles have
gaps at most h0, apply(12) to each of the finitely many pairs. The
whole centered-log pair then tends to zero. This basin is obtained
directly from(4),(9),(10), without assuming local entry or importing
a kernel-specific local derivative bound.

## 5. One such pair necessarily occurs in a finite produced prefix

For N>=4, choose at each of Q2,Q3 a set of N-1 labels excluding one
largest coordinate. Their intersection has at least N-2>=2 labels.
Any two distinct labels in this intersection have gaps at most h0
at BOTH times, by(7). They therefore synchronize by(12).

For N=3 use Q2,...,Q6 and choose any largest-coordinate label at each
of their five times. Suppose no adjacent two states have any common
pair whose gaps are both <=h0. Adjacent largest labels cannot agree,
as their other two labels would give such a pair by(7).

Nor can three consecutive largest labels have form A,B,A. Their
A-versus-B gaps obey d0>=0,d1<=0,d2>=0. Exact sign preservation in
(11) forces d2=0 and2d1-d0=0, hence d0=d1=0. This is already a
common small pair. With three labels, excluding adjacent repeats
and ABA forces the five-label word A,B,C,A,B, with distinct A,B,C.
For pair A,B we have d0>=0,d1<=0, not both zero. Thus d2<0.
The fourth label A gives d3>=0, which forces d4>0, contradicting
the fifth label B. All ties are covered by these weak inequalities
and the strict conclusion when the bare gap is nonzero.

Hence N=3 also supplies ONE fixed synchronized pair. This is a finite
prefix argument about actual labels, not an exclusion of a period
or an assumption that failure must be periodic.

## 6. Exact equal-pair merging preserves the entire weighted family

Let two labels i,j have equal coordinates in BOTH members of an
initial cumulative pair. Their extrapolation has equality too, and
equation(2) preserves it. Thus the equal-pair axis is invariant.

Collapse i,j into a single label *, and put

    cbar_*=c_i+c_j, cbar_h=c_h for other h.

These weights are positive, sum to1, and a<min cbar. For an input
constant on the merged pair, its weighted mean equals the cbar mean.
The two equal row denominators also agree. Consequently

    sum_h c_h/(mean_c x-a*x_h)
      =sum_g cbar_g/(mean_cbar xbar-a*xbar_g).

Substitution into the literal response(2), or its homogeneous
unnormalized version, proves exact ordinary-response conjugacy to

    Hbar_gh=cbar_h-a*1_(g=h), targets C*cbar.            (13)

No aggregate factor, changed a, scalar correction or target mismatch
is dropped. Therefore the lifted restricted cumulative recurrence
is EXACTLY the same family on N-1 labels, with arbitrary positive
grouped seeds.

## 7. Dimension induction gives whole-history convergence

Induct on N. The singleton case is projectively constant. The N=2
case is covered by the completed two-column all-positive-pair
implicit-energy theorem, at arbitrary positive equal-total targets.
For clarity, its scalar log response phi is strictly increasing
with derivative below1 when a>0; det H=-a(1-a) is nonzero. On its
open image interval, g=phi^(-1)-id is strictly increasing with zero
at0. The actual recurrence has

    v_new=v_old-g(t_new),
    [integral_0^t_new g+v_new^2/2]-[integral_0^t_old g+v_old^2/2]
         <=-g(t_new)^2/2.

Positive-kernel produced-output bounds place later outputs in a
compact subinterval of that image. This proves t_n->0 for every
positive pair, without a canonical-start restriction. The a=0
case was already separated in Section1.

Assume the theorem in dimension N-1 and fix ANY positive pair in
dimension N>=3. By Section5 some fixed coordinate pair synchronizes.
We now prove whole convergence, not only synchronization.

A strictly positive finite kernel has uniform finite output-ratio
bounds. Indeed its two column denominators are positive sums with
the SAME positive row factors, so their ratio lies between the
minimum and maximum of the corresponding positive column-entry
ratios. The positive fixed target ratio multiplies those bounds.
Thus all Q_n,n>=2 have bounded centered logarithms, independent of
the incoming pair for this fixed model. Both components of the
actual centered-log pair have a compact tail from n>=3.

Let Omega be its nonempty compact omega-limit set. The centered-log
pair update is continuous, so Omega is forward invariant. By(12),
both components of EVERY point in Omega have equal i,j coordinates
for the one synchronized pair.

Choose any X in Omega. Its entire forward orbit stays on this exact
axis and in Omega. By the exact merge(13) and the induction hypothesis,
that orbit converges to the zero centered-log pair. Closedness gives
zero in Omega. Hence the ACTUAL original history has a subsequence
of pair states tending to zero.

At some finite actual time, all coordinate gaps in BOTH components
are therefore <=h0. The derived all-pair basin at the end of Section4
now forces the WHOLE actual pair history to zero. This completes
the induction in every finite dimension. No supplied work budget,
future tail, stationary point, axis limit or local-entry premise remains.

## 8. Same-original limit, positive gauges and full-rank clients

For the SAME original H and auxiliary v, use the exact seeds
Q0=1/v,Q1=ones. The proved direction limit also gives convergence
of extrapolated directions to ones. The actual next matrix is

    diag[(C*c)/(H*x)]*H*diag[ordinary(x)].

This is continuous and homogeneous of degree zero in positive x.
At x=ones, equation(2) gives(1). Its row and column margins are
BOTH C*c because H*ones=S*ones and H^T*c=S*c. The displayed
positive factors belong to the SAME original H.

For Hprime=diag(d)*H*diag(e), d,e>0, the ordinary map satisfies on
the WHOLE positive cone

    ordinary_Hprime(x)=e^(-1)*ordinary_H(e*x).

Thus U_n=e*Qprime_n obeys the literal H recurrence from arbitrary
positive seeds; its canonical original seeds are U0=e/v,U1=e.
The SAME-original Hprime iteration has the SAME matrix limit(1),
with positive factors C*c_i/(S*d_i) and1/e_j, and BOTH margins C*c.

For a>0 put P_ij=c_j. Since P^2=P and H=P-aI, its explicit inverse is

    H^(-1)=-(1/a)I+[1/(a*(1-a))]P.

Direct multiplication gives the identity, hence full ordinary rank
is DERIVED rather than assumed. No rank-only convergence claim follows.

In particular let K=J-diag(beta_i),0<beta_i<1, and define

    a=1/sum_i(1/beta_i), c_i=a/beta_i.

Then c_i>a, sum c_i=1 and H=K*diag(c). The gauge corollary proves
whole SAME-K convergence at BOTH original matching targets C*c,
with limit C*c_i*Kij*c_j/(1-a). Uniform c_i=1/N gives every positive
J-alpha I,0<=alpha<1, through a=alpha/N; the zero endpoint is rankone.

The theorem extends the completed positive-diagonal weighted family
in the opposite parameter direction. It does not cover arbitrary
other marginals for these kernels or general positive3x3/3xn/mx3.
Specialized formalization and all source/driver/two-cold gates remain
separate PENDING work. No old proof, result packet, Lean source or
README byte is changed by this new analytic derivation.
