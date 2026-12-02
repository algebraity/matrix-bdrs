# Global convergence for every symmetric complementary 3x3 kernel

Coordinator, 2026-11-17 UTC. Complete mathematical proof BEFORE new
implementation or use. Independent full mathematical and semantic
reviews are required before promotion. The theorem concerns the ENTIRE
family K_a=J-aI, 0<=a<=1, with uniform margins and every positive
initial cumulative pair. Its strictly positive part has a<1; a=1 is
an explicitly treated nonnegative boundary. It does not settle general
positive3x3,3xn ormx3 convergence. No numerical experiment, finite-period
assumption, energy evaluation or solver is used.

## 1. Literal model and completed component facts

Let K_a have off-diagonal entries one and diagonal 1-a, with
0<=a<=1. Write s=1-a and S=3-a=2+s. For every positive z put

    m_i=s*z_i+sum_(h!=i) z_h,
    w_i=1/m_i, W=sum_i w_i,
    ordinary_a(z)_j=1/(W-a*w_j).

Both sets of denominators are positive, including at a=1. This is
the literal ordinary column map for BOTH uniform targets C/3 at any
C>0. It is homogeneous. Use the exact actual recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=ordinary_a(z_n), n>=1,

from ANY positive pair Q0,Q1. In particular every original positive
auxiliary v has the canonical pair Q0=1/v,Q1=ones. For a>0 the
ordinary response preserves the sign of EVERY coordinate log ratio;
at a=0 every output is a constant vector. Hence for a>0,

    sign log(Q_(n+1),i/Q_(n+1),j)
       =sign[2log(Q_n,i/Q_n,j)-log(Q_(n-1),i/Q_(n-1),j)]. (1)

Use the fully derived component facts from the adjacent circulant
proof directory:

* UNIFORM_SYMMETRIC_HISTORY_ABSORBER: every produced profile Q_n,
  n>=2, has smaller gap log(Q_median/Q_min)<=c=log(4/3). Every actual
  history eventually has log(Q_max/Q_min)<13. Thus its centered-log
  pairs are eventually in one fixed compact subset of E times E,
  E={x in R^3:sum x=0}. This includes a=1 and arbitrary positive pairs.
* TRANSVERSE_CONTRACTION_AND_FIXED_LABEL_CONVERGENCE, Section3: for
  ANY chosen input pair, the SAME response obeys

      |log(ordinary_a(z)_i/ordinary_a(z)_j)|
          <=Phi(|log(z_i/z_j)|),
      F(R)=R*(R+2)/(2R+1), Phi(t)=log F(exp t).           (2)

  The sign is retained. This bound is uniform in the third coordinate
  and a, and does not require the pair to be the two smaller inputs.
* UNIFORM_SYMMETRIC_LOCAL_BASIN: for the actual centered-log pair map
  F_a(x,y)=(T_a(2x-y),x), T_a=P log ordinary_a(exp), the Q-ball of
  radius1/4096 is invariant and contracts by7/8, uniformly in a,
  where ||(x,y)||_Q^2=5||x||^2-2<x,y>+2||y||^2. In particular a
  neighborhood of the fixed pair0 lies in its actual basin, including
  the boundary a=1. The equilibrium and all derivative premises are
  derived in that proof, not hypotheses on the history.

All three are complete analytic facts with their own independent
reviews. Compactness alone and the old entropic energies are not
used to infer convergence. The new ingredient below is synchronization
of one coordinate pair regardless of subsequent label changes.

## 2. A small universal pair sector, with exact rational constants

Fix

    r=11/16, rho=99/100, L=log(5/2), C0=11/5.

On [0,L],

    Phi(t)<=r*t.                                        (3)

Indeed Phi(0)=0. With R=exp t, differentiation gives

    Phi'(t)=1+R/(R+2)-2R/(2R+1),
    Phi''(t)=2R/(R+2)^2-2R/(2R+1)^2>=0 for R>=1.

Thus convexity bounds Phi(t) by the secant from0 toL. Now
F(5/2)=15/8 and

    (15/8)^16<(5/2)^11
      iff 3^16*5^5<2^37,
    134521003125<137438953472.

Taking logarithms proves Phi(L)<(11/16)*L and hence (3).

We will also use the STRICT entry margin

    (rho/r)*C0*c=(396/125)*log(4/3)
                       <319/350<73/80<L.               (4)

For completeness these logarithm comparisons are exact elementary
series bounds. The identity log((1+t)/(1-t))=2sum_(k>=0)
t^(2k+1)/(2k+1), |t|<1, follows by integrating the geometric series
for 2/(1-t^2); alternatively its finite remainders follow from a
positive geometric remainder under that integral. At t=1/7,

    c<2[1/7+(1/3)*(1/7^3)/(1-1/49)]=145/504.

Multiplying by396/125 gives319/350. At t=3/7 the first three
positive terms give

    L>2[3/7+9/343+243/(5*16807)]=76926/84035>73/80.

The last comparison is 6154080>6134555; also319*80<73*350.
All these constants are rational or exact logarithms, unevaluated
numerically.

## 3. A fixed norm for every pair gain between zero and11/16

On R^2 define

    A_lambda=[[2lambda,-lambda],[1,0]],
    A=A_r, P_r=[[1,-r],[-r,r]].

The matrix P_r is positive definite, with determinant r*(1-r)>0,
and direct multiplication gives

    A^T P_r A=r*P_r.                                   (5)

The first-coordinate dual bound is

    |v_1|^2<=(v^T P_r v)/(1-r).                         (6)

For example complete the square
v^T P_r v=(1-r)*v_1^2+r*(v_2-v_1)^2.
Since r<rho^2, (5)--(6) make the following supremum finite:

    N(v)=sup_(m>=0) rho^-m*|(A^m v)_1|.                 (7)

It is a genuine norm: homogeneity and the triangle inequality hold
termwise; if it is zero, m=0 gives v_1=0 and m=1 then gives
-r*v_2=0. Its finite upper bound follows from (5)--(6) and r<rho^2.

We claim EVERY A_lambda with0<=lambda<=r contracts this SAME norm:

    N(A_lambda v)<=rho*N(v).                            (8)

For A this follows by shifting the supremum index. For A_0 note
A_0 v=(0,v_1). Let b_m=(A^m*(0,1))_1. We prove

    |b_m|<=rho^(m+1), m>=0.                            (9)

Here b0=0, |b1|=r, |b2|=2r^2=121/128. The latter two are below
rho^2 and rho^3, respectively: r<7/10<rho^2 and121/128<19/20<97/100
<=rho^3. Bernoulli's inequality gives rho^k>=(1-k/100) for these
nonnegative integer powers.

For m>=3, (5)--(6) with initial P_r-norm squared r give

    |b_m|^2<=r^(m+1)/(1-r).

At m=3 this is less than (7/10)^4/(3/10)=2401/3000<92/100<=rho^8.
Increasing m multiplies the left comparison by r and the right by
rho^2, with r<rho^2. This proves (9) for every m>=3 as well.
Consequently

    N(A_0 v)=|v_1|*sup_m rho^-m*|b_m|
                <=rho*|v_1|<=rho*N(v).

Finally A_lambda=(lambda/r)*A+(1-lambda/r)*A_0. Convexity of a
norm proves (8) for the entire closed gain interval. No assumption
of a common quadratic form, or a freely fixed actual gain, is used.

We need a sharp initial-box estimate for the SAME norm:

    |v_1|,|v_2|<=c => N(v)<=C0*c.                       (10)

For m=0 this is immediate. The first rows of A and A^2 have
absolute row sums33/16 and275/128, respectively. Thus their
rho-weighted bounds are less than C0:33/16<rho*(11/5) and
275/128<rho^2*(11/5), both direct rational comparisons.

For m>=3, v^T P_r v<=(1+3r)c^2=(49/16)c^2. Equations (5)--(6)
give

    rho^(-2m)*|(A^m v)_1|^2
       <=(49/5)*(r/rho^2)^m*c^2.

This decreases with m. At m=3 it is less than

    (49/5)*(7/10)^3/(94/100)*c^2<4c^2<C0^2*c^2,

where rho^6>=94/100. This proves (10), including all powers in
the supremum. A useful exact bound from m=1 in (7) is

    |2v_1-v_2|<=(rho/r)*N(v).                           (11)

## 4. One common small pair becomes synchronized forever

Fix distinct coordinate labels i,j and put

    d_n=log(Q_n,i/Q_n,j), v_n=(d_n,d_(n-1)).

Suppose at any one time both |d_n| and |d_(n-1)| are <=c.
By (10), N(v_n)<=C0*c. Equations (4),(11) give

    |2d_n-d_(n-1)|<=319/350<L.

The actual pair response (1)--(3) then has the exact form

    d_(n+1)=lambda_n*(2d_n-d_(n-1)), 0<=lambda_n<=r.

If the bare difference is zero, the output is zero and lambda_n=0
is allowed. The same statement is immediate for a=0. Thus (8)
gives N(v_(n+1))<=rho*N(v_n). In particular it is still <=C0*c,
so (4),(11) permit the SAME estimate at the next step. Induction
proves the unconditional actual bound

    N(v_(n+k))<=rho^k*C0*c, k>=0,
    d_(n+k)->0.                                        (12)

The chosen pair need not remain the two smaller coordinates. The
largest coordinate may change repeatedly. It is the universal chosen-
pair envelope (2), not a permanently chosen largest-label hypothesis,
that makes this induction valid.

## 5. Such a common pair always occurs within five produced states

Take any five consecutive produced profiles Q_N,...,Q_(N+4), N>=2.
Choose any largest-coordinate label j_k at their five times. We prove
that some adjacent two of these states have a coordinate pair whose
two absolute log gaps are BOTH <=c.

Suppose otherwise. Adjacent largest labels cannot agree: if they
did, their other two coordinates would be the smaller pair at BOTH
states, with the required gaps <=c by Section1.

Nor can three consecutive labels be A,B,A. For the pair A,B their
signed gaps at those states satisfy d0>=0,d1<=0,d2>=0. By (1), the
sign of d2 is the sign of2d1-d0<=0. Thus d2=0 and2d1-d0=0, which
forces d0=d1=0. This is already the forbidden common pair. The
argument uses strict sign preservation for a>0; a=0 is immediately
settled because every produced profile has all gaps zero.

With exactly three labels, absence of adjacent repeats and ABA
patterns forces the five-label word A,B,C,A,B for distinct A,B,C.
For the pair A,B one has d0>=0,d1<=0. They are not both zero,
else there is a common pair already, so (1) gives d2<0. The fourth
state has label A, hence d3>=0. Equation (1) now gives d4>0,
contradicting label B at the fifth state, which requires d4<=0.
This contradiction proves the claim, including all possible ties.

Applied to Q2,...,Q6, it yields ONE fixed coordinate pair satisfying
the hypothesis of Section4. That pair is therefore synchronized
asymptotically by (12). This is an actual finite-prefix structural
argument. It is not a bound on orbit periods or an assumption that
non-convergence must be periodic.

## 6. Every exact two-class axis history converges, including a=1

When a fixed pair of coordinates is equal in both current and previous
profiles, it remains equal. Relabel so the outlier is coordinate3 and
write its log ratio to either equal coordinate as t. The exact ordinary
outlier response is

    phi_a(t)=log f_s(exp t),
    f_s(h)=(A+B*h)/(D+E*h),
    A=3+3s, B=1+s+s^2, D=4+s+s^2, E=3s.                (13)

It follows by the literal row/column denominator calculation for
input (1,1,h). One has f_s(1)=1 and

    B*D-A*E=(1-s)^2*(s+2)^2.

For a>0 this is positive, so phi_a is strictly increasing. Its
derivative is

    phi_a'(t)=(BD-AE)*exp t/
                       [(A+B exp t)*(D+E exp t)]
                    in(0,1).                           (14)

Indeed the denominator minus the numerator is AD+2AE exp t+BE exp(2t)>0.
At a=0 phi_a is identically zero, so convergence is immediate.
At a=1, s=0 and phi_a(t)=log[(exp t+3)/4]; this also satisfies (14).

For fixed a>0 let J_a=phi_a(R), an open interval containing0. Its
inverse is used ONLY on J_a. Define

    g_a(q)=phi_a^-1(q)-q,
    V_a(q)=integral_0^q g_a(v) dv.

By (14), g_a is strictly increasing, g_a(0)=0, and V_a is convex
and nonnegative on J_a, with its only zero at0.

The actual axis recurrence is

    t_(n+1)=phi_a(2t_n-t_(n-1)).

After two outputs both t_n,t_(n-1) belong to J_a. With
v_n=t_n-t_(n-1), its exact implicit equation is

    v_(n+1)=v_n-g_a(t_(n+1)).

Convex support of V_a at its NEW argument gives the actual loss

    [V_a(t_(n+1))+v_(n+1)^2/2]-[V_a(t_n)+v_n^2/2]
        <=-g_a(t_(n+1))^2/2.                           (15)

To check this, V_a(new)-V_a(old)<=g_a(new)*v_new, and substitute
g_a(new)=v_old-v_new into the quadratic difference. The potential
segment is valid because J_a is an interval.

The history absorber from Section1 applies to these positive axis
histories. Thus their t_n and their bare arguments2t_n-t_(n-1) are
eventually bounded. Applying phi_a to that compact bare interval
places both later outputs in a compact subinterval of J_a, including
when a=1 and J_a has an infinite endpoint. Summing (15), whose energy
is nonnegative, gives g_a(t_n)->0. Continuity on that compact set and
the unique zero of g_a force t_n->0. Hence EVERY exact two-class
axis pair converges to the fixed pair0 for every a in[0,1]. No
strictly positive diagonal or external boundary theorem was used.

## 7. Compact limit-set argument gives actual finite local entry

Fix a in[0,1] and ANY positive initial pair. Let X_n be its actual
centered-log pair in E times E. The history absorber gives a compact
tail. Its nonempty omega-limit set Omega is compact and closed.
For a continuous deterministic map, it is forward invariant:
if X_(n_k)->X then F_a(X_(n_k))=X_(n_k+1)->F_a(X), so F_a(X)
is another subsequential tail limit.

By Sections4--5 there is ONE fixed coordinate pair i,j with
log(Q_n,i/Q_n,j)->0. Thus Omega lies on the exact two-class axis
subspace where BOTH current and previous coordinates i,j are equal.
Choose any X in Omega. Forward invariance puts every F_a^[m](X)
in Omega. Section6 proves that this exact axis orbit converges to0.
Closedness of Omega therefore gives0 in Omega.

Consequently the ACTUAL original history has a subsequence X_(n_k)
tending to0. The full local Q-ball from Section1 is a neighborhood
of0, so some actual pair enters it. Its invariance and7/8 contraction
then give convergence of the WHOLE actual pair history to0.

All premises have been derived: no eventual fixed label, supplied
scalar limit, assumed energy descent, infinite work budget, stationary
point, local-entry hypothesis or periodicity condition remains.
The compact omega argument is needed only to transfer an actual
synchronized history to its exactly symmetric scalar limit dynamics.

## 8. Complete the same original matrices and state the full scope

For the SAME original K_a and positive auxiliary v, use Q0=1/v,Q1=1.
The centered directions just proved converge to ones, and so do their
actual extrapolated input directions Q_n^2/Q_(n-1). The literal next
matrix is a continuous scale-invariant function of that input direction:

    M(z)=diag[(C/3)/(K_a z)]*K_a*diag[ordinary_a(z)].

The row and column denominators remain positive through a=1.
At z=ones, ordinary_a(ones)=ones and K_a*ones=S*ones. Thus

    M_n -> [C/(3S)] K_a.

Its row and column sums are BOTH C/3, and positive scaling factors
of the SAME original input are C/(3S) and ones. At a=1 its diagonal
is zero; the boundary result does not assert strict matrix positivity.

Therefore for EVERY a in[0,1], EVERY positive initial cumulative pair,
and EVERY original positive auxiliary, the actual uniform-target
history converges. In particular EVERY strictly positive member
0<=a<1 has global convergence at arbitrary positive common total.
The result also permits positive row/column gauges and permutations
at the level of projective histories via the standard exact conjugacy;
that optional corollary is not needed for the literal conclusion here.

General positive3x3,3xn andmx3 convergence remains open. The theorem
does not use or assert a maximum possible period. Specialized Lean
verification and source/driver/cold-build gates are separate work;
none is claimed merely from these analytic arguments. No solver,
interval computation, finite orbit test, numerical energy evaluation,
frozen-source edit or README change is introduced.
