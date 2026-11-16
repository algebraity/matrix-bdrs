# Global contraction of the effective reflected input in the two-row arc

Coordinator, 2026-11-16 UTC. Complete finite-step proof before specialized
implementation. The result is a global geometric damping inequality for
the SAME physical two-row map. It is stronger than the earlier local
cubic expansion and addresses its reflection-domain problem. It does NOT
prove convergence: the conjugated diagonal can expand, and a global
energy or complete-return comparison still needs proof.

## 1. A global same-kernel chart with positive column factors

Normalize the finite positive c_j to sum one and take positive original
ratios k_j with at least two distinct values. Let l=min k_j>0,
b=max k_j>l and Delta=b-l. Define

    beta_j=(k_j-l)/Delta in[0,1],
    L_j(t)=1+beta_j*t, t in V=(-1,infinity).

There are positive total masses at beta=0 and beta=1. Every L_j is
strictly positive on V. For an ordinary positive row ratio x, the chart

    t=Delta*x/(1+l*x),
    x=t/(Delta-l*t), 0<t<Delta/l

satisfies L_j(t)=(1+k_j*x)/(1+l*x). Consequently q_j(t)=c_j/L_j(t)
is projectively the SAME column-factor curve as c_j/(1+k_j*x).
For every t in the larger domain V, q(t) remains strictly positive;
the corresponding row vector (t/Delta,1-l*t/Delta) may have a negative
component, but all its column forms remain positive. This is an
extension of the actual column curve, not a replacement kernel.

For any two chart parameters x,y in V, form the positive extrapolated
column vector q(x)^2/q(y). Its original positive row update has ratio
rho divided by the weighted mean of k under weights c_j L_j(y)/L_j(x)^2.
Putting rho=r0/r1, define

    Phi(m)=Delta*rho/[l*(1+rho)+Delta*m],
    H(t)=sum_j c_j/L_j(t),
    Q(t)=sum_j c_j beta_j/L_j(t), M(t)=Q(t)/H(t),
    M_x(y)=[sum c_j beta_j L_j(y)/L_j(x)^2]
                       /[sum c_j L_j(y)/L_j(x)^2].

The actual row-update output in this chart is EXACTLY

    Ftilde(x,y)=Phi(M_x(y)),
    Ttilde(t)=Ftilde(t,t)=Phi(M(t)).                (1)

All denominators are positive. Both formulas use the original k,c,rho.
The range of Phi on(0,1) is a compactly bounded positive subinterval
of the physical row chart(0,Delta/l). Thus the extension still produces
positive actual row factors after every update.

## 2. The ordinary mean and arc are globally invertible

Put u_j(t)=beta_j/L_j(t) and

    G(t)=sum c_j u_j(t)^2-[sum c_j u_j(t)]^2>0.

The exact positive-pair variance formula proves G>0. Define also
A(t)=sum c_j/L_j(t)^2, B(t)=sum c_j beta_j/L_j(t)^2 and
C(t)=sum c_j beta_j^2/L_j(t)^2. Since H+tQ=1 and Q=B+tC,

    G=C-Q^2=A*C-B^2,
    M'(t)=-G(t)/H(t)^2<0.                        (2)

At t->-1+ the beta=1 mass dominates the positive sums, so M(t)->1.
At t->infinity the beta=0 contribution keeps H bounded below while
Q tends to zero, so M(t)->0. Therefore M is a smooth strictly decreasing
bijection from V onto(0,1), with a smooth inverse.

Let h'(t)=sqrt G(t), with any additive constant. If c0,c1 are the
positive total masses at beta=0,1, their variance pair alone gives

    G(t)>=c0*c1/(1+t)^2.                          (3)

Integrating the square-root bound from (3) at each end of V shows h(t)->-infinity as t->-1+
and h(t)->infinity as t->infinity. Thus h is a smooth increasing
bijection V->R. It is the same centered column-log arc as before:
the derivative vector of log q_j(t) is -u_j(t), whose centered squared
c-norm is G(t). Changing the column gauge or chart does not change
this arc length. The former positive-row interval is only a subinterval
of this global arc domain; every reflected arc input is now defined.

## 3. Define the effective input by matching two actual moments

For fixed current x in V and lag y in V there is a unique R=R_x(y)
in V satisfying

    M(R)=M_x(y).                                  (4)

The right side is strictly between zero and one because both endpoint
beta values have positive masses and all weights are positive.
By (1),

    Ftilde(x,y)=Ttilde(R_x(y)).                    (5)

M_x(y) is strictly increasing in y: its derivative is
G(x)/[A(x)+y B(x)]^2>0. Thus R_x is smooth, strictly decreasing,
and R_x(x)=x. In particular R_x(y)!=x whenever y!=x.

For this one fixed triple x,y,R define

    s_j=L_j(R)L_j(y)/L_j(x)^2>0,
    D=sum c_j s_j>0, p_j=c_j*s_j/D>0,
    u_j=beta_j/L_j(R), m=sum c_j u_j.

The p_j sum to one. Let N=sum c_j L_j(y)/L_j(x)^2 and
P=sum c_j beta_j L_j(y)/L_j(x)^2. Matching(4) gives P/N=Q(R)/H(R),
while D=N+R P=N/H(R). Consequently

    sum_j p_j u_j=P/D=Q(R)=sum_j c_j u_j.         (6)

This is a SAME-kernel, exact probability mean match. No independent
measure or arbitrary stochastic kernel may be substituted.

## 4. An exact sum-of-squares covariance contraction

Write e=x-R and d=y-R. Then

    L_j(x)/L_j(R)=1+e*u_j>0,
    L_j(y)/L_j(R)=1+d*u_j>0,
    s_j=(1+d*u_j)/(1+e*u_j)^2.

For y!=x, d-e=y-x is nonzero. Set

    q(u)=1+d*u-D*(1+e*u)^2,
    g(u)=u*(u-m)/(1+d*u),
    lambda=-(1+d*m)/[D*(d-e)^2]<0,
    ell(u)=[-m+lambda*D*(2e-d)]*u-lambda*(1-D).

The sign of lambda uses 1+d*m=sum c_j(1+d*u_j)>0. Direct polynomial
expansion proves, for every u with 1+d*u nonzero,

    g(u)-ell(u)=lambda*q(u)/(1+d*u).              (7)

Since p_j-c_j=c_j*q(u_j)/[D*(1+e*u_j)^2], mass and mean equality
in(6) give sum(p-c)ell(u)=0. Multiplying(7) and summing yields the
EXACT positive-square gap

    Cov_c(u_R,u_y)-Cov_p(u_R,u_y)
      =[1+d*m]/[D^2*(d-e)^2]
          *sum_j c_j q(u_j)^2/
                         [(1+e*u_j)^2*(1+d*u_j)] >=0.  (8)

Here u_y=u_R/[1+(y-R)u_R]. The identity between the left side and
the expectation of g uses the common mean m in(6); it does not
require a common mean for u_y. Every denominator in(8) is positive.

If there are at least three distinct beta values and y!=x, this gap
is STRICT. Indeed e=x-R!=0 and q is a quadratic polynomial with
strictly negative leading coefficient -D e^2. It cannot vanish at
three distinct values u_j, so a positive-mass square in(8) is nonzero.
For exactly two distinct values, common mass and mean already force
p=c, and the gap is zero. At y=x, p=c directly; formula(8), with its
zero denominator, is not used.

An equivalent interpretation is that p is a mean-preserving contraction
of c: the density p/c-1 has a concave quadratic numerator and a
negative/positive/negative sign pattern. The proof above does not
need a convex-order theorem, root locations or eigenvalue derivatives.

## 5. Bind the covariance to the actual inverse derivative

For any normalized finite weights w, finite expansion gives

    Cov_w(f,g)=sum_(i<j) w_i w_j(f_i-f_j)(g_i-g_j).

Since
u_i(t)-u_j(t)=(beta_i-beta_j)/[L_i(t)L_j(t)], this identity and
the definition p=c*s/D give

    Cov_p(u_R,u_y)=G(x)/D^2>0.                   (9)

Ordinary finite Cauchy--Schwarz and(8) therefore imply

    G(x)/D^2 <= Cov_c(u_R,u_y)
                    <=sqrt[G(R)*G(y)].          (10)

The first inequality is strict with at least three classes and y!=x.
Differentiate the exact moment match(4), using(2) and the derivative
of M_x from Section3. Because N=D H(R), the result is

    R_x'(y)=-G(x)/[D^2*G(R)].                    (11)

Thus the exact arc derivative has the global bound

    0<|d h(R_x(y))/d h(y)|
      =G(x)/[D^2*sqrt(G(R)*G(y))] <=1.            (12)

For at least three classes it is strictly below one whenever y!=x.
At y=x its value is exactly one. For two classes it is exactly one
at all y: the covariance square gap vanishes and Cauchy is equality
for functions on two support points. These facts include repeated
original columns after grouping, with no change to the physical map.

## 6. Global damped reflection and exact diagonal decomposition

Let q=h(x), r=h(y), define

    E(q,r)=h(R_(h_inverse(q))(h_inverse(r))),
    Darc(q)=h(Ttilde(h_inverse(q))).

All functions are defined on the ENTIRE real line in each arc input.
For fixed q, E(q,q)=q and its lag derivative lies in[-1,0), with
equality -1 only at r=q when there are at least three classes.
Integrating that derivative between r and q gives

    E(q,r)=q+theta(q,r)*(q-r),
    0<theta(q,r)<1   if r!=q and at least three classes. (13)

For exactly two classes theta=1, yielding exact reflection. By(5),
the SAME actual conjugated pair update satisfies globally

    h(Ftilde(h_inverse(q),h_inverse(r)))
            =Darc(q+theta(q,r)*(q-r)).            (14)

Darc is strictly increasing. Therefore for v>0 and at least three
classes,

    Darc(q)<P(q,q-v)<Darc(q+v),

and for v<0 the inequalities reverse in their natural order.
Unlike the earlier local cubic statement these comparisons hold for
EVERY finite arc velocity. The case v=0 is equality at the actual
diagonal. No reflected-input domain exception remains, because the
same-kernel positive-column curve has been extended globally in
Section1 and its arc is onto R.

## 7. What this does and does not settle

This proves global attenuation of reflected INPUT for every positive
two-row finite-column model, with strict attenuation for three or
more ratio classes and exact reflection for two classes. It uses the
actual physical column sums and original row update at every step.
The row signs in the extended reference chart do not change the
positivity of its column factors or the actual output row factors.
Every actual original positive history is included on its physical
subinterval; the finite original prefix is unchanged.

There is still NO global convergence theorem here. Darc can have
derivative greater than one, as the previous arc-diagonal obstruction
shows. The bare conditions "Darc increasing, unique attracting fixed
point, theta<=1" are not assumed sufficient without proof. The
attenuation approaches one at zero incoming velocity, so(12) is not
a uniform strict pair contraction. A valid global energy, coupled
curvature estimate or complete-return theorem remains necessary.

The complete two-column convergence theorem remains consistent with
the exact-reflection special case; no unsupported transposition step
is invoked. The older static-arc, endpoint-reference and output-energy
obstructions remain valid. No period bound, period exclusion, solver
assertion, live-query change or README convergence entry is added.
Independent exact implementation controls and specialized Lean are
separate gates.
