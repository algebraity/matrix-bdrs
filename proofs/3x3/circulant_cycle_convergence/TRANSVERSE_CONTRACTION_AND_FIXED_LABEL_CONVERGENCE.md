# Transverse contraction and convergence with an eventually fixed largest label

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This concerns the actual uniform-target recurrence for K=J-aI,
0<=a<=1, including its nonnegative endpoint. It proves a common
transverse contraction on every fixed-largest-label block and actual
convergence if the largest label is eventually fixed. Infinitely
recurring label switches are not paid by this argument. No numerical
evaluation, code, interval certificate or new formal client is used.

## 1. Literal response and already proved whole-history domain

Put s=1-a. For every z>0 write

    m_i=s*z_i+sum_(h!=i) z_h, w_i=1/m_i, W=sum_i w_i,
    S_a(z)_j=1/(W-a*w_j).

Every row and final denominator is positive through a=1. This is the
same ordinary column map for any uniform target total. It is order
preserving and homogeneous. For a>0 it preserves strict coordinate
order as well. At a=0 its output coordinates are all equal.

Use ANY positive initial pair and the literal recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_a(z_n), n>=1.

The separately proved, fully reviewed
[uniform history absorber](UNIFORM_SYMMETRIC_HISTORY_ABSORBER.md)
gives a finite k such that, for every n>=k,

    A(Q_n)=log Q_max-(log Q_median+log Q_min)/2<12.

It also gives the produced lower gap <=log(4/3). We use that
whole-history amplitude bound only in Section 5. Sections 2--4
are direct all-input identities and actual block estimates.

## 2. A quarter contraction of the smaller-coordinate gap

Order an input z0>=z1>=z2. Set Rlow=z1/z2 and e=log Rlow.
The exact smaller output ratio is

    S_1/S_2=1+a^2*(z1-z2)*m0/
                      (m1*m2+s*m0*m2+m0*m1).

For fixed z1,z2, its increment is nonincreasing in z0. Indeed the
denominator divided by m0 is m1*m2/m0+s*m2+m1, whose derivative
in z0 is positive: the logarithmic derivative of its first term is
1/m1+1/m2-s/m0>0, using

    m0-s*m1=(1-s^2)*z1+(1-s)*z2>=0.

Thus maximize at z0=z1, scale z1=1 and put r=z2/z1 in (0,1].
The resulting ratio has numerator and denominator

    N=4+s+s^2+3s*r,
    D=3+3s+(1+s+s^2)*r.

All are positive. The exact cleared comparison is

    4D-(3+r)N=3s*(1-r)*(r+3-s)>=0.

Consequently the smaller output log gap obeys the sharper bound

    e(S_a(z))<=log[4/(3+exp(-e(z)))]<=e(z)/4.        (1)

The last scalar function vanishes at zero and has derivative
exp(-t)/(3+exp(-t))<=1/4 for t>=0. This bound is uniform in
the third input, parameter and positive target total.

## 3. A universal envelope for any chosen coordinate pair

This additional comparison does not require the chosen pair to be
the smaller pair. Suppose zi>=zj, and scale zj=1, zi=R>=1,
zk=t>0. Write

    mi=sR+1+t, mj=R+s+t, mk=R+1+s*t.

Direct subtraction gives

    S_i/S_j=1+(1-s)^2*(R-1)*mk/
                        (s*mj*mk+mi*mk+mi*mj).          (2)

At fixed R,s the increment is nonincreasing in t. To prove it,
differentiate its denominator divided by mk. The derivative has
positive denominator mk^2 and numerator

    (1+s)*mk^2+(mi+mj)*mk-s*mi*mj.

Put C=R+1, A=sR+1, B=R+s. Its coefficients in t are

    t^2: s+s^2+s^3,
    t:   2C*(1+s+s^2),
    1:   2*(1+s)*C^2-s*A*B>0.

For the last strict inequality use A,B<=C, so that the constant
is at least (2+s)*C^2. Hence the maximum is at the boundary t=0,
used only as an upper bound on positive inputs. There the denominator
in (2), before dividing by mk, satisfies the exact identity

    s*mj*mk+mi*mk+mi*mj-(1-s)^2*(2R+1)
                                               =3s*(R+1)^2.

This proves, with F(R)=R*(R+2)/(2R+1),

    1<=S_i/S_j<=F(zi/zj).                                (3)

For Phi(t)=log F(exp(t)), extended to all real t, F(1/R)=1/F(R)
shows that Phi is odd. It is increasing and sign preserving, with
0<=Phi(t)<=t for t>=0. Thus every actual signed pair log output
has the input pair's sign and magnitude at most Phi of its magnitude.
This is not a statement that independently varying output damping
is itself a global energy payment.

## 4. One common norm contracts the transverse gap on every fixed-label block

Fix distinct labels j,k,l. Put

    d_n=log(Q_n,k/Q_n,l),
    Z_n=max(abs(d_n),(5/6)*abs(d_(n-1))).

At ANY step for which j is a largest output coordinate Q_(n+1),
the bare coordinate z_n,j is also largest when a>0. The other
two coordinates form its smaller pair. Their bare signed log gap
is exactly 2d_n-d_(n-1). Equation (1) gives

    abs(d_(n+1))<=abs(2d_n-d_(n-1))/4
                   <=abs(d_n)/2+abs(d_(n-1))/4.

The same inequality is immediate at a=0. Therefore

    abs(d_(n+1))<=(1/2+3/10)*Z_n=(4/5)*Z_n,
    (5/6)*abs(d_n)<=(5/6)*Z_n,
    Z_(n+1)<=(5/6)*Z_n.                                  (4)

In particular, on a block of T successive outputs whose largest
label can be chosen as the same j, Z contracts by (5/6)^T.
No assumption about which label was largest before that block is
made. Ties are harmless: the selected j is still a bare maximum;
the remaining smaller gap is exactly the absolute signed gap above.

## 5. An eventually fixed largest label gives a vanishingly forced scalar arm

Suppose now that j is a largest coordinate of every Q_n after
some finite time. Set

    A_n=log Q_n,j-(log Q_n,k+log Q_n,l)/2>=0.

It equals the whole-profile amplitude A(Q_n), including at ties.
By (4), d_n tends to zero geometrically, so
epsilon_n=abs(2d_n-d_(n-1)) tends to zero as well.

The bare signed arm is B_n=2A_n-A_(n-1). Its j coordinate is
largest, hence B_n>=0. After the absorber has been entered,

    0<=B_n<24.                                           (5)

Consider the axis bare input with log coordinates (B_n,0,0),
where j is first. After removing a common log scale, the actual
bare log coordinates are (B_n,d_bare/2,-d_bare/2). An order-
preserving homogeneous map is nonexpansive in the RAW log infinity
norm: coordinatewise e^-t*z<=z'<=e^t*z implies the same inequalities
for their outputs. Thus each raw output log differs by at most
abs(d_bare)/2. The arm functional has absolute coefficient sum two,
so its output differs from the axis output by at most abs(d_bare).

On that axis the exact scalar output is

    phi_a(t)=log f_s(exp(t)),
    f_s(h)=[3+3s+(1+s+s^2)*h]/[4+s+s^2+3s*h].

We have therefore proved the actual estimate

    abs(A_(n+1)-phi_a(B_n))<=epsilon_n.                   (6)

For h>=1 a direct positive-denominator comparison gives

    (h+3)*(4+s+s^2+3s*h)
          -4*(3+3s+(1+s+s^2)*h)
                              =3s*(h-1)*(h+3-s)>=0.

Hence 0<=phi_a(t)<=log[(exp(t)+3)/4]<=t for t>=0. For 0<=t<=24,

    t-phi_a(t)>=log[4/(1+3exp(-t))]>=c0*t,
    c0=2^-48.                                           (7)

For the last bound the middle function has derivative
3/(exp(t)+3)>=3/(exp(24)+3)>2^-48. Here exp(24)<2^48 follows
from log 2>1/2, and 3/(2^48+3)>2^-48. This constant is only an
analytic bound; no decimal evaluation is used.

## 6. Vanishing transverse forcing implies the arm tends to zero

Fix ANY level h>0. Eventually epsilon_n<=c0*h/4. If
A_(n+1)>=h, then (6), phi_a(B_n)<=B_n and c0<=1 imply
B_n>=h-epsilon_n>=h/2. Equations (6)--(7) give

    A_(n+1)-2A_n+A_(n-1)
          <=-c0*B_n+epsilon_n<=-c0*h/4=-gamma_h.          (8)

There must eventually be a state A_k<h: otherwise (8) would
decrease the successive increments by the fixed positive gamma_h
forever, contradicting A_n>=0.

After such a low state, at the first index l of each excursion
A_l>=h one has, using (8) and A_(l-2)>=0,

    A_l-A_(l-1)<=A_(l-1)-A_(l-2)-gamma_h<h.

Every further high increment decreases by at least gamma_h.
The excursion is finite, and its height is bounded above by

    h+sum_(j>=0) max(h-j*gamma_h,0)
       <=h+(h/gamma_h+1)*h=(2+4/c0)*h.                  (9)

Low states also satisfy this bound. Since h was arbitrary,
limsup A_n<=0. Thus A_n tends to zero. Together with d_n tending
to zero, this proves that the centered log-column profiles, and
their actual bare extrapolations, tend to zero.

Consequently every such original history converges to
(C/[3(3-a)])*(J-aI), with BOTH original margins C/3. For 0<a<1
this is a positive scaling of the SAME strictly positive input.
For a=0 the claim is immediate; a=1 is a valid boundary dynamics
statement with zero diagonal in the limiting matrix. Canonical
original seeds are included because the proof allowed every
positive initial pair.

## 7. What this pays and what it does not pay

The complete conclusions are the uniform low-gap bound (1), the
all-pair envelope (3), the actual fixed-label block contraction
(4), and convergence under eventual constancy of a largest label.
Therefore any nonconvergent history in this symmetric family must
change its largest label infinitely often, for every fixed tie
convention. This is a necessary condition for nonconvergence,
not a claim that label-changing trajectories fail to converge.

In particular, exactly two equal coordinates can persist while
the outlier crosses them; this may change the largest label without
destroying that invariant two-class direction. The present argument
does not pay repeated switches, nor identify a whole-history global
energy, nor establish a finite contraction certificate. No general
full-rank three-column convergence theorem is asserted.
