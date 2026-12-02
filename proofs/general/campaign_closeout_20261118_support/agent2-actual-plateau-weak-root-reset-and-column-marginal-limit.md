# An honest plateau has zero root Port and a positive normalized whole reset

Agent2, 2026-11-17 UTC. Complete private proof BEFORE use. Root
requested ONE actual-domain guard and weak-label limit after431/328.
The construction uses a convergent, positive, full-rank FOUR-row
history, with a literal honest n=4 prefix and the corrected gauged
label lift. It excludes payment of the whole reset by the new
Port Bregman ALONE. It does not exclude payment by the SAME physical
conditional information, a signed finite-block cancellation, or the
usefulness of the weak lift. No mathematical runtime is used.

## 1. One fixed positive model and an exact positive inverse

Let ones denote the four-vector and J=ones*ones^T. Fix the balanced reference

    K=(J+I)/20, r=c=ones/4,
    H1=(1,1,-1,-1)/2, ||H1||^2=1.

K has both margins r,c, four distinct positive row directions and
rank4. Its balancing row and column factors are ones. Its ordinary
map and its exact algebraic local inverse are

    S(z)=c/[K^T(r/(Kz))],
    V(y)=K^(-1)[r/((K^T)^(-1)(c/y))],
    K^(-1)=20I-4J.                                  (1)

All divisions are componentwise. At y=ones every intermediate vector
in V is positive and V(ones)=ones. Continuity therefore supplies an
open positive neighborhood on which V is positive and S(V(y))=y.
Conversely V(S(z))=z for z in a sufficiently small positive
neighborhood of ones. This follows by substituting (1); no global
positive inverse of S is claimed.

For a real parameter delta sufficiently close to0 put

    z0=ones+delta*H1, Y=S(z0), a=r/(Kz0).

These are positive. Every displayed expansion below is an ordinary
Taylor expansion of these finite rational maps at delta0. Constants
can be chosen on one closed sufficiently small delta interval.
No finite numerical delta is evaluated.

## 2. The plateau is an honest n=4 original history

Use the original cumulative recurrence

    Q_(k+1)=S(Q_k^2/Q_(k-1)), k>=1.

Set Q5=Q4=Y and define BACKWARDS only four times,

    Q3=Q4^2/V(Q5)=Y^2/z0,
    Q2=Q3^2/V(Q4)=Y^4/z0^3,
    Q1=Q2^2/V(Q3), Q0=Q1^2/V(Q2).                 (2)

All six vectors tend to ones as delta tends to0. By reducing the
single delta neighborhood, all inverse evaluations in (2) lie in
the positive inverse neighborhood of (1), and all Qk are positive.
Take THESE Q0,Q1 as the original seeds. Forward substitution proves
the actual recurrence produces exactly Q2,Q3,Q4,Q5 as prescribed.
There is no post-prefix restart, component seed, or independent lag.

These are the ALL-PAIR cumulative-start conventions of431. They do
not assert Q1=ones or canonical M0 equal to the balanced reference
K. For an explicit CANONICAL original start, use the fixed right gauge

    D=diag(Q1), Korig=K*D, Qcan_k=Q_k/Q1,
    S_Korig(z)=D^(-1)*S_K(D*z).

Then Qcan1=ones, Qcan0=Q0/Q1>0, with original positive auxiliary
v_init=Q1/Q0, and the same recurrence holds in canonical coordinates.
The actual row factors and probability joints
are IDENTICAL, since Korig*zcan=K*z and

    diag(a_k)Korig diag(zcan_k)=diag(a_k)K diag(z_k).

All A,p,v, raw inverse row ratios, column-profile differences and
root chord storages below are unchanged by this FIXED column gauge.
The canonical equilibrium column factor is ones/Q1; its balanced
matrix is K. Thus the literal canonical initialization is the positive
full-rank Korig, which tends to K as delta tends to0. No claim that
canonical M0=K is made unless Q1 actually equals ones. Either the
all-pair or this canonical representation realizes the SAME guard.

For bare indices put z_k=Q_k^2/Q_(k-1), a_k=r/(Kz_k),
y_k=Q_(k+1). Directly from (2),

    z3=z4=z0, a3=a4=a,
    y3=y4=Y, v4=log y4-log y3=0,
    z5=Q5^2/Q4=Y,
    a5=r/(K Y).                                      (3)

The SAME raw scales hold in every equality; projective normalization
has not been inserted into the recurrence. In particular n4 is an
honest current index, not a first-output counterexample relabeling.

All seeds and all finite prefix states tend to the balanced state.
For sufficiently small delta, the already closed original local
basin applies, so this positive history converges to the balanced
original K. That convergence assertion only uses an open local
neighborhood, not any unproved four-row all-start theorem.

## 3. The original coherent NEXT force is nonzero

On the mean-zero Hadamard direction H1, K H1=H1/20. Exact first
orders from (3) are

    a4=ones-delta*H1/5+O(delta^2),
    Y=ones+delta*H1/25+O(delta^2),
    a5=ones-delta*H1/125+O(delta^2),
    p5=z5*(K^T a5)=c+(6delta/625)*H1+O(delta^2).   (4)

For example Kz0=r+delta H1/20, which gives the first line; applying
the same positive reciprocal formulas gives the remaining lines.
Thus p5!=c for every sufficiently small nonzero delta.

Let A(a)^j_i=a_i Kij/(K^T a)_j and f(a)=A(a)c-r. At a=ones,

    Astar=(J+I)/5,
    Hess U=diag(r)-Astar diag(c) Astar^T.

Its Hadamard eigenvalue is (1-1/25)/4=6/25. Consequently

    m5:=H1^T f(a5)=-6delta/3125+O(delta^2)!=0.    (5)

The original current row potential U and its derivative have exactly
the conventions of271/431. Common raw scales in a do not change f.
In what follows fix ONCE a sufficiently small delta!=0 satisfying
(1)--(5) and the original local basin. Then let the label parameter
epsilon tend to0 through positive values. Original seeds, matrices
and history are independent of epsilon.

## 4. Exact Port zero and the column-marginal discrepancy

Apply the EXACT gauged431 lift with this original r and fixed
0<epsilon<=1/8. Since E_r H_l=0, b_l=H_l. Use any of its three
literal half-root models L_l at time4. Current and true OLD inputs
are IDENTICAL by (3). Therefore their fixed-model outputs satisfy

    Y_l,old=Y_l,current=Y,
    zhat_l=Y_l,current^2/Y_l,old=Y=z5.

Thus the SAME current model's unforced and true frozen-future
outputs coincide EXACTLY. For every epsilon and every root,

    Port_l,4=0,
    D_(H_Ll)(xi_unforced,xi_barfuture)=0.           (6)

The second term is precisely328's future-based COLUMN Port
Bregman, not279's current-p row/column kinetic divergence.

For a current original posterior A=A(a4), abbreviate

    B_j=sum_i b_li A_i^j, m=E_c B,
    Rplus_i=a4_i/a5_i.

Because v4=0, the TRUE Burg row law gives

    r*Rplus=A(a4)c, E_r Rplus=1,
    E_(r Rplus) b_l=m.                            (7)

The frozen future root factors in431 divide the current factors by
T_+=1+2epsilon*m and T_-=1-2epsilon*m. Its coherent current
posterior is Theta_j=1/2+epsilon B_j. Direct summation gives the
EXACT frozen-future COLUMN marginal

    pbar_l,5,j
       =c_j*[1-4epsilon^2*m*B_j]/[1-4epsilon^2*m^2].  (8)

Indeed the prefactor z5_j(K^T a4)_j is c_j because z5=Y;
Theta/T_++(1-Theta)/T_- is the displayed ratio. Its c mean is1
because E_c B=m. No original column marginal was replaced by c:
(8) concerns the frozen auxiliary ROOT model only.

It follows that pbar_l,5=c+O(epsilon^2), whereas the actual p5
in(4) is fixed independently of epsilon and differs from c. Thus

    lim_(epsilon->0) KL(p5||pbar_l,5)=KL(p5||c)>0,
    lim_(epsilon->0) KL(pbar_l,5||p5)=KL(c||p5)>0. (9)

Both limits follow from continuity on the fixed positive simplex.
For the original delta family, either right side has first order
in delta squared

    72delta^2/390625+O(delta^3).                   (10)

This is the usual finite entropy Taylor formula
KL(c+h||c)=sum h_j^2/(2c_j)+O(||h||^3), with (4) and ||H1||=1.
The soft coherent/frozen BINARY POSTERIOR discrepancy may still be
O(epsilon^2) in KL. Equation(9) is a COLUMN discrepancy and is not
controlled merely by renaming that coarse posterior divergence.

## 5. The normalized weak-root potential has a finite positive limit

We give the value limit without assuming a C2 model-potential at an
arbitrary proportional kernel. Fix an original factor a near ones,
let B_j=A(a)^j dot b_l, and take the current scalar root ratio xi0.
Its current posterior is EXACTLY 1/2+epsilon B_j. At the scalar
ratio xi=xi0+epsilon*t the same fixed model's posterior is

    Theta_e,j(t)=sig(logit(1/2+epsilon B_j)+epsilon*t),
    G_e,j(t)=[Theta_e,j(t)-1/2]/epsilon,
    G_0,j(t)=B_j+t/4.                             (11)

G_e extends smoothly and EVENLY in epsilon at0. This follows
directly from the smooth logistic formula and
Theta_(-epsilon)(t)=1-Theta_epsilon(t). Hence on fixed compact
parameter sets G_e=G_0+O(epsilon^2), with fixed-order derivatives.
Negative epsilon here is only an algebraic extension for this
Taylor assertion; the actual lift always has positive epsilon.

At a=ones, B=Astar^T b_l=b_l/5 has both signs with fixed positive
extreme magnitudes. The same holds in one original-factor
neighborhood. For t near0 and a near ones, the equation

    sum_j c_j G_e,j(t)/[1+u_e(t)G_e,j(t)]=0        (12)

has a unique positive-support branch. At (epsilon,t,a)=(0,0,ones)
its solution is u0=0 and its derivative in u is the strictly
negative number -E_c B^2. The scalar implicit function theorem
therefore gives one smooth branch on a common neighborhood. Its
denominators stay bounded above and below, and this local branch
is the unique physical reverse projection. This also follows from
the normalized positive-support argument of328; no root inverse
or min/max-column derivative is taken.

Let tstar_e solve E_c G_e(tstar_e)=0. It is smooth and even in
epsilon, because its t derivative at epsilon0 is1/4. Put m=E_c B.
Then

    tstar_e=-4m+O(epsilon^2), tstar_0=-4m.         (13)

Reduce the original-factor neighborhood so that the whole interval
between tstar_e and0 stays in the branch neighborhood of (12).
The existing matched COLUMN potential V has V(xi_star)=V'(xi_star)=0
and the SAME derivative from234/328,

    V'(xi0+epsilon*t)
       =epsilon*Cov_c(G_e(t),log[1+u_e(t)G_e(t)]).

Integration from its OWN balanced point gives the exact value formula

    V_e(xi0)/epsilon^2
      =integral_(tstar_e)^0
          Cov_c(G_e(t),log[1+u_e(t)G_e(t)]) dt.

Consequently, uniformly on a sufficiently small closed original-
factor neighborhood,

    V_e(xi0)=epsilon^2 W_l(a)+O(epsilon^4),        (14)
    W_l(a)=integral_(-4m)^0
       Cov_c(B+t/4,log[1+u_0(t)(B+t/4)]) dt.

This is a finite normalized VALUE, not an assertion that V is C2
in unrestricted model coordinates at proportionality. The ordinary
physical scalar interval shrinks with epsilon. Its own balanced
point and every endpoint in (14) remain inside that interval.

The strict zero-contrast scalar calculation in328 gives derivative
at least cmin/4 of the integrand in t. Its value at -4m is0.
Thus W_l(a)>0 whenever m!=0, and W_l(a)>=2cmin*m^2. At a=ones,
the normalized projection multiplier at balance is0 and that
derivative is exactly1/4. Smoothness therefore gives

    W_l(a)=2m^2+O(||a-ones||*m^2)                 (15)

as a tends to ones, with common-scalar gauges harmless; one may
equivalently use projected log a. In particular (5) implies

    W_1(a5)=72delta^2/9765625+O(delta^3)>0.       (16)

For completeness the derivative1/4 at balance follows without a
formula division: at mean-zero G=B, differentiating (12) in t gives
u'=1/[4 E_c B^2]. The derivative of Cov_c(B,log[1+uB]) is then
u' Var_c B=1/4. All errors in (14)--(16) are justified by smooth
finite maps and the fixed compact branch, not numerical evaluation.

## 6. Unforced weak-root storage is fourth order, but the whole reset is second order

Keep the current time4 model and its current ratio xi0, with
genuine lag equal to xi0. The unforced and true frozen future are
identical by(6). Their posterior is exactly

    Theta_bar,j=1/2+
        epsilon*(B_j-m)/[1-4epsilon^2*B_j*m].      (17)

Since E_c(B-m)=0, the c-mean of(17) differs from1/2 by
O(epsilon^3), uniformly on the fixed delta neighborhood. On its
physical scalar interval, E_c Theta(1-Theta) is bounded below by a
fixed positive number. The distance from xi_bar to the same model's
balanced xi_star is therefore O(epsilon^3). The normalized scalar
proof of328 also bounds V'' uniformly above there. Hence

    V_currentmodel(xi_bar)=O(epsilon^6).          (18)

The column kinetic is always fourth order on these physical weak
roots. Indeed their likelihood diameter d is O(epsilon); posterior
range is at most d/4. The centered log-D derivative has c norm at
most d/8. Any two physical scalar ratios differ by at most d, so
their centered log-profile difference has norm at most d^2/8.
Their existing COLUMN kinetic is therefore O(d^4)=O(epsilon^4).
This applies to both the current-model future/lag pair and the
NEXT coherent model's actual current/OLD pair, without a moving-
model Hessian assertion. Equations(14),(18) prove

    H_currentmodel(Y_bar,Y_current)=O(epsilon^4),
    E_l,5=epsilon^2 W_l(a5)+O(epsilon^4).

The LITERAL whole model reset of431 consequently has the limit

    Reset_l,4=epsilon^2 W_l(a5)+O(epsilon^4),
    lim_(epsilon->0) Reset_l,4/epsilon^2=W_l(a5). (19)

For l1 the limit is strictly positive by (16). Thus for this FIXED
nonzero sufficiently small original delta and every sufficiently
small positive epsilon,

    Reset_1,4>0, Port_1,4=0,
    D_(H_currentmodel)(xi_unforced,xi_bar)=0.     (20)

The order of choices is explicit: first the original delta and its
positive convergent history, then sufficiently small epsilon. This
does not claim positivity for every epsilon<=1/8 or a fixed radius
uniform in delta0. All asymptotic constants can be chosen uniformly
on the stated small closed delta neighborhood before delta is fixed.

## 7. What the actual guard excludes and what remains available

Equation(20) rules out a universal pointwise inequality paying the
WHOLE reset only by a nonnegative multiple of328's Port Bregman,
or by that Bregman plus a nonpositive literal Port. Both quantities
are exactly zero here, while the true reset is positive. Weak roots
do not remove the normalized whole-reset debt.

Equations(8),(9),(19) identify the specific surviving reference: the
frozen model's column marginal tends to c at this actual zero-column-
velocity step, whereas the original NEXT marginal does not. Its
normalized next coherent storage is a positive cut-force-square
functional. The soft posterior estimate does not identify these
column references, even though its own small-coefficient bounds
remain valid and useful.

No bound by the SAME canonical conditional information or by the
soft root-posterior reference cost has been disproved. Those costs
need not vanish on this step and have not been spent again. All
three roots still share ONE averaged physical budget. A signed
finite-block comparison may use negative reset on other steps,
original column/row kinetic endpoints, ordinary damping and every
real return charge. This construction does not obstruct such a
comparison, nor show a nonconvergent original matrix history.

The fixed original history is in the closed local basin. Neither a
new BDRS failure nor a refutation of five-direction necessity is
claimed. The next target remains actual finite-block cancellation
with the WHOLE reset, its column-marginal reference and real lag
retained. No standalone publication, Lean, solver/CAS/compiler,
numerical execution or frozen-source/README mutation occurs.
