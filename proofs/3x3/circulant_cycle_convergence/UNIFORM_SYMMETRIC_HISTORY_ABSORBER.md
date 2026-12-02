# A uniform compact absorber for every symmetric complementary history

Agent2, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
For K=J-aI, this proves an actual whole-history constraint, including
the nonnegative boundary a=1. Every positive starting pair eventually
enters one fixed compact projective pair box, independent of a. It
does NOT prove convergence, a decreasing global energy, or a finite
contraction certificate. No specialized computation, orbit, control,
solver, interval evaluation or compiler is used.

## 1. The same response, its coordinate order, and the two gaps

Let 0<=a<=1, s=1-a, and K=J-aI. For every z>0 define

    m_i=(Kz)_i=s*z_i+sum_(h!=i) z_h,
    w_i=1/m_i, W=sum_i w_i,
    S_a(z)_j=1/[W-a*w_j].                         (1)

All denominators are positive, also at a=1: each m_i contains two
positive off-diagonal terms and each final denominator contains two
positive w terms. The common uniform target scale C/3 cancels in(1).
The map is homogeneous. If z_i>=z_j then m_i<=m_j, w_i>=w_j, and
S_a(z)_i>=S_a(z)_j. For a>0, all these order comparisons are strict
when z_i>z_j. At a=0 every output coordinate is equal, so the final
claim is immediate; below the order arguments may assume a>0.

For any positive profile Q let

    h(Q)=log(Q_max/Q_median),
    e(Q)=log(Q_median/Q_min),
    A(Q)=log Q_max-(log Q_median+log Q_min)/2
        =h(Q)+e(Q)/2.                            (2)

These quantities are invariant under a positive common scale. Fix

    c=log(4/3),
    F(R)=R*(R+2)/(2R+1), R>=1,
    Phi(t)=log F(exp t), t>=0.                    (3)

F is increasing, F(1)=1 and F(R)<=R. For example its derivative has
positive numerator 2R^2+2R+2. Thus 0<=Phi(t)<=t. We prove the two
uniform response bounds

    e(S_a(z))<=c,
    h(S_a(z))<=Phi(h(z)).                        (4)

No input-output pair is replaced by an independent stochastic map.

## 2. Exact response inequalities, uniformly through a=1

Relabel an input so z0>=z1>=z2. The output has the same order.
First consider its smaller-coordinate ratio. Directly from(1),

    Q1/Q2=1+a^2*(z1-z2)*m0/
                    [m1*m2+s*m0*m2+m0*m1].      (5)

At fixed z1,z2 and s, its increment decreases as z0 increases.
Indeed the denominator divided by m0 is

    m1*m2/m0+s*m2+m1.

The last two terms are nondecreasing in z0. For the first, its
positive logarithmic derivative is

    1/m1+1/m2-s/m0>0,

because m0-s*m1=(1-s^2)*z1+(1-s)*z2>=0. Hence(5) is at most its
value at z0=z1. Set z0=z1=1 by homogeneity and r=z2/z1 in[0,1].
The ratio is then

    [4+s+s^2+3s*r]/[3+3s+(1+s+s^2)*r].

It is <=4/3: after multiplication by its positive denominator, the
difference of the right numerator and the left numerator is

    3s*(3-s)+(4-5s+4s^2)*r>=0.

Here 4-5s+4s^2>0, for instance
4-5s+4s^2=4(s-5/8)^2+39/16. This proves the first part of(4).

For the larger-coordinate ratio, again direct subtraction gives

    Q0/Q1=1+a^2*(z0-z1)*m2/
                    [s*m1*m2+m0*m2+m0*m1].      (6)

For fixed z, this ratio is largest at s=0. To see it, divide the
denominator in its increment by m2. The result is

    s*m1+m0+m0*m1/m2,

which is nondecreasing in s. In the last term the logarithmic
derivative is z0/m0+z1/m1-z2/m2>=0, since z0>=z2 and m0<=m2.
The numerator factor a^2=(1-s)^2 is nonincreasing in s. All factors
are positive, so the claimed comparison follows without cancellation
of a denominator of unknown sign.

At s=0, set R=z0/z1>=1 and r=z2/z1 in(0,1]. The ratio in(6) is

    (R+r)*(R+2+r)/[(1+r)*(2R+1+r)].

It is nonincreasing in r. Its logarithmic derivative is

    -(R-1)/[(R+r)*(1+r)]
       +(R-1)/[(R+2+r)*(2R+1+r)]<=0.

The boundary value at r=0, used only as an upper bound, is F(R).
This proves the second part of(4). Finally, for t>=log4,

    Phi(t)<=t-log(3/2),                           (7)

because (R+2)/(2R+1)<=2/3 when R>=4.

## 3. A change of the largest label resets two actual states

Take ANY positive pair Q0,Q1 and the SAME recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_a(z_n), n>=1.

Each Q_n for n>=2 is produced, so e(Q_n)<=c. Choose a largest
coordinate label j_n at each state, with any fixed tie convention.
All assertions below are weak at ties; a state with h>0 has a unique
largest label.

Suppose n>=3 and j_(n+1)!=j_n. We claim

    h(Q_(n+1))<=Phi(3c)<log2.                    (8)

If j_(n-1)=j_n, call the other two labels k,l. Their log differences
at both Q_n and Q_(n-1) have magnitude <=c. At the bare input their
log difference therefore has magnitude <=3c. Since the new largest
label is one of k,l, its gap above the bare median is at most3c.
Order preservation and(4) prove(8).

If j_(n-1)!=j_n, the new strict largest label cannot equal
j_(n-1): for j=j_n and k=j_(n-1),

    log(z_n,j/z_n,k)
      =2log(Q_n,j/Q_n,k)+log(Q_(n-1),k/Q_(n-1),j)>=0.

If the new label differs from both, then it and j_n were both
smaller labels at Q_(n-1). Their previous log difference has
magnitude <=c, while their current ordering favors j_n. Thus the
new bare largest exceeds the coordinate j_n by at most c; the bare
top gap is at most c. This proves the stronger bound Phi(c) in this
case. If the largest labels are tied, the output top gap is zero
and(8) remains valid. The strict inequality in(8) is purely rational:

    exp(Phi(3c))=F(64/27)=7552/4185<2.

There is also a bound on the state AFTER this label change:

    A(Q_(n+2))<log8.                            (9)

If its label changes again, (8) gives this directly, since
log2+c/2=log(4/sqrt3)<log8. Otherwise let k=j_(n+1) remain the
largest label. The previous largest label j_n is different. Let l
be the third label. At Q_n, the k,l log difference has magnitude
<=c. At Q_(n+1), every coordinate gap is at most log2+c by(8).
The bare k,l gap is consequently at most

    2log2+3c=log(256/27).

The bare top gap is at most this k,l gap, because k is bare largest
and its median is no smaller than the coordinate l. By(4),

    h(Q_(n+2))<=log F(256/27)<log6,

where F(256/27)=79360/14553<6. Adding e/2<=c/2 gives
A(Q_(n+2))<log6+c/2=log(4sqrt3)<log8. Thus a label change resets
BOTH its own state and the following state below log8. No persistent
label ordering or full-period itinerary is assumed.

## 4. A strict amplitude acceleration bound on every high state

Put A_n=A(Q_n), H=log8. We now prove the unconditional scalar rule

    n>=4 and A_(n+1)>H
       => A_(n+1)-2A_n+A_(n-1)<=-1/4.           (10)

First(8)--(9) imply that the three largest labels at n-1,n,n+1
coincide whenever A_(n+1)>H. Indeed a change at n+1 would violate
(8), and a change at n would violate(9); for the latter use n-1>=3.
Call the common label j and the other two k,l. Define the signed
arm coordinate b_j(Q)=log Q_j-(log Q_k+log Q_l)/2. It equals A at
each of these three states. At the bare input,

    b_j(z_n)=2A_n-A_(n-1)=B.

Since j is also bare largest, its bare top gap t is nonnegative
and is <=B. The next amplitude satisfies

    A_(n+1)<=Phi(t)+c/2.

A_(n+1)>H implies Phi(t)>H-c/2>log4, and Phi(t)<=t, hence t>log4.
Using(7) proves

    A_(n+1)<=2A_n-A_(n-1)-[log(3/2)-c/2].

The bracket is (1/2)log(27/16)>1/4. One elementary verification is
log u>=2(u-1)/(u+1) for u>=1, proved by differentiating the
difference; at u=27/16 the half bound is11/43>1/4. Also
H-c/2>log4 is equivalent to8>8/sqrt3. This establishes(10) with
all large-state and label cases covered.

## 5. Finite entry and a fixed rational projective pair box

The sequence A_n is nonnegative. It must have some k>=4 with
A_k<=H. Otherwise(10) would hold at every later step, decreasing
successive increments by at least1/4. Its resulting quadratic upper
bound would eventually be negative, a contradiction.

After this first low state, every later excursion above H has
uniformly bounded height. At its first index l, A_(l-1)<=H and
(10) gives

    A_l-A_(l-1)<=A_(l-1)-A_(l-2)-1/4<H<21/10.

While the excursion remains above H, each further increment drops
by at least1/4. Thus its height is strictly below

    H+sum_(j>=0) max(21/10-j/4,0)
      =H+9*(21/10)-(1/4)*(0+...+8)<12.          (11)

Here H<21/10 follows from log2<7/10: the finite exponential lower
bound 1+7/10+(7/10)^2/2+(7/10)^3/6=12013/6000>2 proves it.
Every high excursion is finite by the same concavity argument, so
(11) applies repeatedly without a finite-excursion assumption. Low
states are already <12. Therefore

    A_n<12 for EVERY n>=k.                      (12)

Since e(Q_n)<=c<1/3, (2),(12) give

    log(Q_max,n/Q_min,n)=A_n+e(Q_n)/2<13.

Finally log2>1/2, directly from integrating 1/t on[1,2], implies
exp13<2^26. With the SAME fixed anchor Q_n,2=1, both free profile
coordinates therefore belong to the rational interval

    D=[2^-26,2^26]^2.                            (13)

In particular the actual pair belongs to D times D at every
n>=k+1. The entry time may depend on the initial pair and on a;
the BOX does not. This proves a genuine whole-history compact
absorber even for the literal boundary K=J-I, whose all-input
ordinary output image itself has unbounded projective directions.

## 6. Original scope and what remains to prove

For 0<a<1 the kernel is strictly positive. Every positive original
auxiliary has the deterministic cumulative seeds Q0=1/v,Q1=ones,
and therefore lies in the all-pair statement just proved. Both
original targets C/3, for ANY C>0, give the same recurrence. No
column gauge or changed original input is introduced. At a=1 all
positive pair iterates are also well-defined by(1); the boundary
claim is an intermediate statement, not a strictly positive example.

After entry, the two current anchored states lie in the same fixed
compact box(13). Their anchored extrapolated inputs lie in the
corresponding positive compact box with endpoints2^-78,2^78. The
response and all its derivatives are jointly continuous in these
inputs and a in[0,1], since every row denominator has two positive
off-diagonal terms. This makes a parameter-independent compact
whole-history domain available for further work or a separately
proved finite contraction certificate.

No such contraction, cumulative work payment or convergence is
inferred from compactness alone. The arithmetic barrier normalization
work, or another genuine global mechanism on this compact domain,
remains to be paid. All earlier one-step trace and OLD-E1 obstructions
remain compatible with a long initial excursion before finite entry.
No frozen proof, formal module, production source, process or public
status file has been changed.
