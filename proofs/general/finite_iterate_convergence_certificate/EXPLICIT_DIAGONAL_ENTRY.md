# An explicit analytic entry bound for the same diagonal calibration box

Agent2, 2026-11-17 UTC. Complete derivation BEFORE specialized code or
promotion. This uses the literal same matrix family and uniform targets
of CALIBRATION_ROUTE.md, the corrected signed chart400d26de and the
reviewed vertex monotonicity213c79de. The local theorem is the unchanged
LOCAL_TERMINAL_BOX.md, bd63fc71. No interval outcome or sampled orbit
is used. All earlier sources and candidate records remain unchanged.

## 1. Precise uniform claim and the scalar reference response

Take the independent diagonal family

    Kd=[[1+d0,11/2,10],
        [11/2,11/2+d1,11/2],
        [10,11/2,1+d2]], 0<=d_i<=delta<=2^(-24).

Both ORIGINAL target vectors are constant C/3 for arbitrary C>0.
The exact signed map has current/previous coordinates (x,e,y,f),

    s=(x+1)/2+e, t=(y+1)/2+f,
    z=(y/x^2,t/s^2,1),
    Gd(x,e,y,f)=(Xd,Ed,x,e).

Its proved global absorber is

    Bdelta=([1/10,10] x [-delta,delta])^2.

We prove that EVERY state of Bdelta reaches the literal local
terminal box by 320 updates. Arbitrary positive pairs reach Bdelta
after two updates, giving a safe terminal entry bound322. This is
an analytic all-input assertion, not a claim that an interval
checker has already accepted a finite cover.

Let F(x,y)=X0(x,0,y,0) be the base signed first output with both
residuals zero. Direct common-denominator multiplication of the
three positive row masses gives

    F(x,y)=N(a,b)/D(a,b), a=y/x^2, b=2*(y+1)/(x+1)^2,

    N(a,b)=120a^2+564ab+888a+363b^2+888b+444,
    D(a,b)=444a^2+888ab+888a+363b^2+564b+120.          (1)

For example the raw row masses are a+(11/2)b+10,
(11/2)(a+b+1), 10a+(11/2)b+1. Expanding their positive common
denominator in D0/D2 yields exactly (1). All coefficients of D
are positive. Also

    N-D=324*(1-a)*(1+a+b).                           (2)

The identities N(1/a,b/a)=D(a,b)/a^2 and
D(1/a,b/a)=N(a,b)/a^2 imply

    F(1/x,1/y)=1/F(x,y).                             (3)

The input substitution is a ->1/a, b ->b/a, as follows directly
from the two formulas for a,b.

## 2. A global scalar interval contraction at the rank-two base

For U>=1 put Phi(U)=F(U,1/U). Here

    a=U^(-3), b=2/(U*(U+1)).

Equation (2) proves Phi(U)>=1, with equality only at U=1. Define
the following integer polynomials, written in descending degree:

    H(U)=120U^8+240U^7+1248U^6+2016U^5+3228U^4
                       +2664U^3+2220U^2+888U+444,
    G(U)=120U^8-84U^7+276U^6+72U^5+636U^4
                       +72U^3+276U^2-84U+120.

Substitution in (1), followed by multiplication by the positive
U^6*(U+1)^2, proves the exact identity

    U-Phi(U)=(U-1)*G(U)/H(U).                       (4)

One can verify (4) without a division algorithm: D(a,b) times
that multiplier is H, and U*H minus N(a,b) times that multiplier
is (U-1)*G. The following positive decomposition then gives a
global rational comparison:

    10G-H=(U-1)*[1080U^7+1512U^5+3132U^3
                                 +540U+1188U*(U+1)]
                                                    +216U^5+756>0

for every U>=1. Since H>0, (4) proves

    1<=Phi(U)<=1+(9/10)*(U-1).                      (5)

The actual base map is increasing in current x and decreasing in
previous y by the exact signed partials in VERTEX_STATE_ENCLOSURE.
Thus for x,y in [1/U,U], (3),(5) give the ENTIRE reference range

    1/Phi(U)<=F(x,y)<=Phi(U).                        (6)

No general rational-function vertex theorem or derivative sample
is assumed. Equations (1)--(6) are exact finite algebra and the
already derived ordinary monotonicity on this physical slice.

## 3. Keep both signed residuals and every independent parameter

Suppose 1<=U<=10, x,y in [1/U,U], and |e|,|f|<=delta. Put
s0=(x+1)/2, t0=(y+1)/2. Since x,y>=1/10,
s0,t0>=11/20>1/2. Consequently

    1-2delta<=s/s0,t/t0<=1+2delta.

At the SAME x,y, the actual extrapolated z0 is unchanged by the
residuals, whereas z1 differs from the zero-residual value by the
factor (t/t0)/(s/s0)^2. Define the positive number

    beta=(1+2delta)/(1-2delta)^2>=1.

Then that factor belongs to [1/beta,beta]. The lower comparison
uses

    (1-2delta)/(1+2delta)^2
                              >=(1-2delta)^2/(1+2delta),

equivalently 1>=1-4delta^2. All three bare-input components therefore
lie within the same relative beta bounds of their reference values.
Positivity of K0 gives the same bounds for its row masses and
reciprocal column sums. Its quotient X changes by at most beta^2.

The independent diagonal perturbation at any SAME positive input
has the proved relative allowance (1+delta)^2 from213c79de. Combining
it with (6) yields, for EVERY such state and parameter,

    1/[chi*Phi(U)]<=Xd<=chi*Phi(U),
    chi=(1+delta)^2*(1+2delta)^2/(1-2delta)^4.        (7)

Ed retains the actual global range [-delta,delta]. Neither residual
is deleted, and no uncertain diagonal parameter is replaced by zero.

## 4. An explicit rational bound for the perturbation allowance

For 0<=delta<=delta0=1/32768 one has

    chi<=1+16delta.                                 (8)

Indeed multiply by the positive (1-2delta)^4. The exact difference is

    (1+16delta)*(1-2delta)^4-(1+delta)^2*(1+2delta)^2
       =delta*[2-117delta+340delta^2-500delta^3+256delta^4].

Since delta0<1/1000, the bracket is at least
2-117/1000-500/10^9>1. This proves (8), including delta=0.
For delta<=2^(-24),

    16delta<=2^(-20)<1/1000000,
    (9/10)*(1+16delta)<91/100.

Thus (5),(7) imply the simple all-input radius bound

    chi*Phi(U)<=1+(91/100)*(U-1)+1/1000000.          (9)

All constants are exact rationals; no numerical logarithm or
asymptotic parameter omission is involved.

## 5. Two actual steps shrink both current and previous bounds

Let b=91/100, c=1/1000000 and wbar=c/(1-b)=1/90000.
Define exact control radii

    W0=9, Wk+1=b*Wk+c, Uk=1+Wk.

Their closed form is Wk=wbar+(9-wbar)*b^k. Hence Wk is decreasing,
wbar<=Wk<=9 and 1<=Uk+1<=Uk<=10.

Let B(U) be the full signed state box x,y in [1/U,U],
e,f in [-delta,delta]. From (7),(9), one update of a point in
B(Uk) puts its new x in [1/Uk+1,Uk+1], while the previous x is
copied from B(Uk). Because Uk+1<=Uk, both remain inside the old
x/y bounds; the actual E output remains in [-delta,delta]. A
SECOND update therefore has the same new bound. At that time
both current and previous x values belong to the smaller interval.
This proves by induction

    Gd^[2k](Bdelta) subset B(Uk).                    (10)

Every step is the SAME fixed-parameter physical map. No separate
sequence of artificial kernels or reference trajectory is iterated.
The control radii are only proved envelopes for the actual states.

## 6. A finite exact time reaches the literal local box

The rational calculation

    b^4=68574961/100000000<7/10

gives b^8<49/100<1/2. Therefore b^160<2^(-20), and

    W160<9/2^20+1/90000<1/50000.                    (11)

For the last comparison, 9*112500=1012500<1048576=2^20,
and 1/112500+1/90000=1/50000. Hence by (10), after320
updates both x and y belong to [1/U160,U160], with
U160<1+1/50000<T=10001/10000. They lie strictly inside the
reciprocal-symmetric terminal interval I=[1/T,T].

For s=(x+1)/2+e use 1/(1+w)>=1-w, w>=0. Equations
(11), |e|<=delta and delta<=2^(-24)<1/1000000 give

    |s-1|<(1/100000)+1/1000000=11/1000000.

The same bound holds for t. Since 11*10001<1000000,
this is less than1/10001=1-1/T, and also less than T-1.
Thus ALL FOUR x,s,y,t lie strictly inside I. Reciprocating
proves that the current and previous positive profiles lie in the
actual local box I^4 after at most320 steps from Bdelta.

## 7. Whole-history and SAME-original consequence

The unchanged local theorem applies because delta<=2^(-24)<delta0.
It makes I^4 invariant and proves local F^2 contraction15/16 in
anchored LOG coordinates. It gives one common local fixed pair
for each actual parameter. By (10),(11), every point of Bdelta
enters that same basin. Two-step global absorption includes every
positive initial pair; a safe entry bound is322 updates.

In particular EVERY independent d_i in [0,2^(-24)] and EVERY
original positive auxiliary start v0 have original matrix convergence
for the SAME Kd and both original uniform marginals C/3. The exact
cumulative seed Q0=1/v0,Q1=1 and homogeneous continuous output
formula give the SAME-original completion as in the reviewed entry
proof. The balanced direction and positive limiting factors are
derived by the local fixed point and equal-original-total argument,
not supplied as assumptions.

For the correlated positive subfamily d0=d1=d2=epsilon, the old
calibration identities still give rank exactly3, contrast at least
400/9 and limit K_epsilon/[3*(33/2+epsilon)] when C=1.
These are included instances, not a replacement of the independent
three-parameter box. No unrestricted positive3x3 theorem follows.

## 8. Verification obligations and status

This is an analytic finite-entry proof using whole-state inequalities,
not an accepted production interval certificate. Its polynomial
identities, monotonicity, perturbation allowance and envelope indices
require full independent math gates before promotion or code. A
minimal exact algebra checker or Lean client may later verify them
without running trajectories or trusting a Python PASS.

The local terminal theorem, signed map, monotonicity and original
normalization must be derived or imported exactly in a formal client.
The constants320/322 are conservative proof bounds, not observed
first hitting times or a computational runtime claim. All previously
inconclusive numeric candidate records remain accurate for their
original graph versions. No implementation, interval evaluation,
solver, arithmetic control or trajectory was executed by Agent2.
