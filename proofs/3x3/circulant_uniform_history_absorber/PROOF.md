# An actual circulant history absorber uniform in the reverse coefficient

Agent4, 2026-11-17 UTC. Complete whole-history proof BEFORE use.
This supplies a compact tail bound independent of s as s tends to
zero, rather than substituting log(1/t) for an all-input log(1/s)
bound. No global order-preservation of the circulant response is
assumed. The proof includes the literal nonnegative boundary s=0;
only s>0 is a strictly positive original kernel. No convergence,
paid active itinerary, code or parameter evaluation is claimed.

## 1. The same response and the produced smaller-pair bound

Let (Pz)_i=z_(i+1) on three cyclic labels and fix

    K=I+tP+sP^2, 0<t<=1, 0<=s<=t^2/2.

Use raw uniform targets one; the same original C/3 cancels in the
response for any C>0. For every positive input z define

    m_i=z_i+t*z_(i+1)+s*z_(i+2), w_i=1/m_i,
    D_i=w_i+t*w_(i-1)+s*w_(i+1), S(z)_i=1/D_i.

Every denominator is positive, also at s=0. Every positive initial
pair therefore defines the actual recurrence Qnext=S(Qcur^2/Qprev).

The complete inverse-cone calculation in CYCLE_GEOMETRY cc9cf354
gives, with

    A=1-ts, b=t-s^2, c=t^2-s,
    Delta=1+t^3+s^3-3ts>0,
    (K^T)^(-1)=(A I+cP-bP^2)/Delta,

that EVERY produced output Q satisfies, for D_i=1/Q_i,

    A D_i+c D_(i+1)-b D_(i-1)>0.                (1)

This follows from the positive actual w=(K^T)^(-1)D, not from
an independently chosen point in a putative output image. Here
A>=1/2, b>=3t/4,0<c<=t^2 and A+c<=2. If D_k is largest, (1)
at i=k+1 implies

    max(D_(k+1),D_(k+2))>b D_k/(A+c).

The second largest reciprocal is the reciprocal of the median Q.
Thus every produced output has

    Q_median/Q_min <(A+c)/b<=8/(3t)<3/t.         (2)

Put

    c_t=log(3/t)>0,
    e(Q)=log(Q_median/Q_min),
    h(Q)=log(Q_max/Q_median),
    arm(Q)=log Q_max-(log Q_median+log Q_min)/2
          =h(Q)+e(Q)/2.

In particular0<=e(Q)<c_t after ONE ordinary output. This is not
an all-input compactness statement; the largest Q can still grow.

## 2. A large output arm derives its bare label and a strict shortening

Use a cyclic relabeling so a possibly large output coordinate is0,
and write the bare input as z=(a,b0,c0). Here b0,c0 are input
components, not the inverse coefficients in Section1. Set

    eta=D0/w1=m1/m0+t*m1/m2+s>0,
    H_t=log(18/t^(3/2)), g_t=log(5/t).

Because w0<=D0 and w2<=D0/t, the SAME literal column denominators
satisfy

    D1<=w1+2D0, D2<=t*w1+2D0/t.                 (3)

Indeed t+s/t<=2 and s+1/t<=2/t in the declared range. If
eta>=t^2/16, then

    D1/D0<=18/t^2, D2/D0<=18/t,
    log Q0-(log Q1+log Q2)/2<=H_t.               (4)

Consequently an output arm at label0 above H_t forces eta<t^2/16.
Use m1=b0+t*c0+s*a. Since b0<=m1,c0<=m1/t,

    m0<=a+2m1, m2<=t*a+2m1/t.

Also eta>=m1/m0. Hence

    a>=m1*(1/eta-2)>m1/(2eta),
    a>8b0, a>8c0,
    m1/(t^2*a)<1/8.                             (5)

Thus the SAME output label is the UNIQUE largest bare-input label.
This was derived from a high output; no general coordinate order
preservation of S is asserted or required.

For the strict shortening, (3) gives

    sqrt(D1 D2)<=sqrt(t)/m1
                        *sqrt[(1+2eta)(1+2eta/t^2)]
                  <=(9/8)*sqrt(t)/m1.

The two lower terms of D0, with the preceding m0,m2 bounds, give

    D0>=1/(a+2m1)+1/(a+2m1/t^2)
       >=2/[a*(1+2m1/(t^2*a))]>=8/(5a).

Since m1>=b0+t*c0>=2sqrt(t*b0*c0), it follows that

    sqrt(D1 D2)/D0<=45*a/[128sqrt(b0*c0)]
                            <a/[2sqrt(b0*c0)].

Thus at EVERY output whose arm exceeds H_t, with its derived top
label j, the SIGNED bare arm obeys

    arm(S(z))<log z_j-(log z_k+log z_l)/2-log2.  (6)

There is a second useful bound in terms of the bare TOP GAP. Put
M=max(b0,c0), R0=a/M>=1, which is valid by(5). We have
m0<=a+2M,m1>=tM, hence eta>=t/(R0+2). From(3),

    D1/D0<=(R0+4)/t, D2/D0<=(R0+4)/t.

Therefore

    arm(S(z))<=log R0+g_t=h(z)+g_t              (7)

whenever the output arm exceeds H_t. Equations(5)--(7) are exact
all-input implications, uniform over the entire s interval.

## 3. A true largest-label switch resets two actual states

Let Q0,Q1 be ANY positive starting pair and choose one largest label
j_n at each Q_n using a fixed tie convention. Write A_n=arm(Q_n).
All n>=2 are produced, so(2) applies. A produced high state A_n>H_t
has a unique largest label, since a tied maximum would give
A_n=e(Q_n)/2<c_t/2<H_t.

Define fixed finite constants, depending ONLY on t,

    H1=max(H_t,3c_t+g_t),
    H2=2H1+2c_t+g_t.

If n>=3 and j_(n+1)!=j_n, then

    A_(n+1)<=H1.                               (8)

To prove it, only consider A_(n+1)>H_t. Its new label must be the
UNIQUE top label of the ACTUAL bare z=Q_n^2/Q_(n-1), by(5).
If j_(n-1)=j_n, the two other labels are the smaller pair at both
produced states. Their bare log difference has magnitude at most
3c_t. The new bare top's gap above its median is therefore <=3c_t.
Equation(7) proves(8).

If j_(n-1)!=j_n, the new bare top cannot be j_(n-1). In fact its
bare ratio to j_n is at most one: both current and previous largest-
label comparisons have the opposing signs in2logQ_n-logQ_(n-1).
If the new label is the third label, it and j_n were the smaller
pair at Q_(n-1). Their previous log gap has magnitude <=c_t, while
the current ordering favors j_n. The new bare top gap is then <=c_t.
Again(7) proves(8). All comparisons are weak at ties; a high new
output supplies the strict bare top used in the contradiction.

The state AFTER this switch also satisfies

    A_(n+2)<=H2.                               (9)

If its largest label changes again, (8) gives this. Otherwise call
the new common label k and let l be the third label. At Q_n, k,l
were both smaller labels, so their log difference has magnitude
<=c_t. At Q_(n+1) its entire log range is at mostH1+c_t/2 by(8).
Thus the ACTUAL next bare k,l gap is at most2H1+2c_t. If the next
output is high, (5) makes k its bare top, whose top gap cannot
exceed this k,l gap. Equation(7) gives(9); a nonhigh output already
satisfies(9). No strict global input-output order was used.

## 4. Uniform high-arm concavity gives a full tail absorber

For n>=4, the two reset statements imply the unconditional rule

    A_(n+1)>H2
       ==> A_(n+1)-2A_n+A_(n-1)<-log2<-1/2.    (10)

Indeed a switch at n+1 contradicts(8), and a switch at n contradicts
(9), whose use is valid since n-1>=3. Thus all three largest labels
coincide. The signed bare arm at this same label is exactly
2A_n-A_(n-1), and(6) proves(10). The elementary log2>1/2 follows
by integrating1/x on[1,2].

Since A_n>=0, there must be some k>=4 with A_k<=H2; otherwise
the increments fall by at least1/2 forever and the resulting quadratic
upper bound becomes negative. Every later high excursion is finite
for the same reason. At its first index l, the preceding state is
low and (10), with A_(l-2)>=0, bounds the first increment byH2.
While the excursion stays high every subsequent increment decreases
by at least1/2. Therefore its height is bounded by

    H2+sum_(j>=0) max(H2-j/2,0)
       <=H2+(2H2+1)H2=2H2^2+2H2.

The elementary count uses at most2H2+1 positive summands, each at
mostH2. It does not assume that the whole history has finitely many
excursions. Low states satisfy the same bound. Consequently EVERY
state after this finite k satisfies

    osc(log Q_n)<Babs(t)=2H2^2+2H2+c_t/2.        (11)

After anchoring any ONE fixed coordinate, both free log coordinates
belong to[-Babs,Babs]. From k+1 onward the actual PAIR lies in that
fixed compact product box. The entry time can depend on s and the
initial pair; the BOX depends only on t. In particular
Babs(t)=O(1+log(1/t)^2) as t tends to zero.

## 5. Scope and direct consequence for actual quiet flights

For every fixed t>0, this is a genuine compact absorber uniform over
ALL0<=s<=t^2/2, including the literal boundary s=0. It is not the
ordinary output image, which can be unbounded at that boundary.
All positive inputs and extrapolated inputs remain positive, so the
response and derivatives are jointly continuous on each resulting
compact box down to s=0. No positive-epsilon transfer is obtained
by pretending that an unbounded image was compact.

For s>0, after this actual entry, the quiet-flight theorem94b68be0
can use R=1+sqrt3*Babs(t) on any subsequent block. Its proof needs
only the genuine produced endpoint-position bound on that block.
The resulting flight horizon is O(1+log(1/t)^2), and its quiet cutoff
is the stated positive expression in that horizon. Thus arbitrarily
tiny s need NOT be assigned an unproved log(1/t) all-input absorber.
This derives a valid actual-tail replacement for log(1/s), preserving
every original current row test and velocity. It pays no active work.

For s>0 the SAME original targets C/3 and any original positive
auxiliary are covered by their actual positive canonical starting
pair. At s=0 only the nonnegative cyclic boundary history constraint
is asserted, not a strictly positive example or a convergence theorem.
Global entry to the paid contact regime, weak contacts, arbitrary
amplitude work and the complete positive cyclic itinerary remain
open. No solver, numerical/CAS/interval evaluation, compiler, new
family publication or frozen-source/README mutation is used.
