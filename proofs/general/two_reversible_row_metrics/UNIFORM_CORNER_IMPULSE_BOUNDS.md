# Uniform physical impulse bounds through arbitrarily fast corner collisions

Agent4, 2026-11-17 UTC. Complete analytic derivation before use or
computation. This strengthens the literal star/fork boundary payments
by bounds independent of incoming speed, phase and contact duration.
It does not discard finite-positive-kernel errors or prove transitions
between layers. No numerical quantity is evaluated.

## 1. A uniform reciprocal sum from exact discrete convexity

Let a positive sequence A_n on a consecutive integer interval obey

    A_n>2,
    A_n+1>=A_n^2/A_n-1+2                         (1)

wherever the triple is present. Then

    A_n+1-2A_n+A_n-1
        >=2+(A_n-A_n-1)^2/A_n-1>=2.              (2)

On any finite subinterval choose an index m where A is minimal.
The first differences pointing away from m are nonnegative; each
subsequent difference increases by at least2, by(2). Thus for every
available integer k>=0 on either side,

    A_m+k>=2+k(k-1), A_m-k>=2+k(k-1).             (3)

If m is an endpoint, use only the available side. A repeated minimum
at adjacent indices causes no exception. The deliberately weaker
strict lower bound2 is sufficient. Consequently, summing positive
terms and using 1/[k(k-1)]=1/(k-1)-1/k for k>=2,

    sum_n 1/A_n
      <=1/2+2*[1/2+sum_(k>=2)1/[k(k-1)]]
      =7/2.                                     (4)

This holds on EVERY finite interval where(1) holds, not only on a
complete two-sided collision. Increasing finite intervals proves
the same bound for any one-sided or two-sided infinite sequence.
No assumption about an incoming asymptotic slope is required.

## 2. Both literal physical corners satisfy the same convexity bound

For the star Kstar=[[1,0,1],[0,1,1],[0,0,1]], write
Q_n=(L0_n,L1_n,H_n), z_j=Q_j,n^2/Q_j,n-1 and

    Li_plus=zi+zH,
    Hplus=zH/(1+p0+p1), p_i=zH/(zi+zH) in(0,1).

Define A_i,n=Li_n/H_n and B_i=zi/zH=A_i,n^2/A_i,n-1.
Direct multiplication, retaining the OTHER wall, gives

    A_i,n+1=(B_i+1)*(1+p0+p1)
           =B_i+2+(B_i+1)*p_other>B_i+2.          (5)

In particular A_i,n>2 at every produced state n>=2. Every finite
produced block satisfies Section1; no separated-contact premise
or small incoming velocity is used.

For the complementary fork Kfork=[[1,1,1],[0,1,0],[0,0,1]], use
Q_n=(L_n,H0_n,H1_n), the separately derived literal map

    Lplus=zL+z0+z1, Hi_plus=zi/(1+zi/Lplus).

Now A_i,n=Ln/Hi_n and B_i=zL/zi=A_i,n^2/A_i,n-1, so

    A_i,n+1=Lplus/zi+1
           =B_i+2+z_other/zi>B_i+2.              (6)

Again A_i>2 on all produced states. Thus for EITHER corner and
each of its two physical channels,

    sum_(n>=2)1/A_i,n<=7/2.                       (7)

For an entire generated history the same bound holds over all
integer indices. These are direct physical calculations; no
transposition conjugacy of inertial histories is invoked.

## 3. A uniform common-high impulse bound for the star

Put h_n=H_n/H_n-1. The literal star recurrence gives

    h_n+1/h_n=1/(1+p0,n+p1,n).

Equation(5) also gives the exact weight identity

    p_i,n=(1+p0,n+p1,n)/A_i,n+1<3/A_i,n+1.

Since log(1+t)<=t for t>=0, (7) proves, on EVERY forward history,

    sum_(n>=1)log(h_n/h_n+1)
       <=sum_(n>=1)(p0,n+p1,n)
       <=3*sum_i sum_(n>=2)1/A_i,n<=21.           (8)

The h_n are positive and decreasing. In particular

    h_infty>=exp(-21)*h_1>0.                     (9)

This lower bound is independent of the other two initial velocity
ratios and all initial positions. On an entire collision, the same
positive-series bound gives

    0<=log(h_in/h_out)<=21.                      (10)

The complete star storage proof supplies existence of all forward
velocity limits. Alternatively (8),(9), the increasing low velocities
and their bounded trace supply that conclusion directly.

## 4. Arbitrarily large star input speeds give a bounded output diameter

Take a complete star scattering history with positive finite incoming
velocity ratios r0_in,r1_in,h_in and A_i,n->infinity at both ends.
The incoming high ratio is necessarily largest:

    r_i,in<=h_in.                                (11)

Indeed if r_i,in/h_in>1, then A_i,n/A_i,n-1 would exceed one by a
fixed factor for all sufficiently negative n. Iterating BACKWARD
would force A_i,n->0, contrary to its incoming escape assumption.

The already proved star trace is

    L_n=r0_n+r1_n+h_n-1,
    L_n+1-L_n=-h_n-1*(1/A0_n+1/A1_n)^2<0.

Its boundary interaction tends to zero at both ends. Hence each
outgoing ratio is at most the outgoing trace, and

    R_j,out<=L_out<=L_in
          =r0_in+r1_in+h_in<=3*h_in.              (12)

Forward escape also gives r_i,out>=h_out: a strict opposite limiting
ordering would force A_i,n to decrease geometrically instead of
escaping. Combining(10),(12) proves for ALL THREE coordinates

    exp(-21)*h_in<=R_j,out<=3*h_in,
    osc_j(log R_j,out)<=21+log3.                  (13)

This is an absolute output-diameter bound, even when an incoming
logarithmic relative velocity is arbitrarily large. It does not
assert that the outgoing diameter is below the small-step threshold
1/72, or that every positive-kernel history contains such a complete
star block. The constant is intentionally coarse and unevaluated.

## 5. The fork pays bounded high impulses but retains a spectator spread

For the fork let h_i,n=Hi_n/Hi_n-1 and w_i,n=zi/Lplus in(0,1).
The literal high update and produced ratio give

    h_i,n+1/h_i,n=1/(1+w_i,n),
    u_i,n+1=1/A_i,n+1=w_i,n/(1+w_i,n)<1/2.

Thus w_i,n=u_i,n+1/(1-u_i,n+1)<2/A_i,n+1. Equations(4),(6)
pay each high channel on EVERY forward history:

    sum_(n>=1)log(h_i,n/h_i,n+1)<=7,
    h_i,infty>=exp(-7)*h_i,1.                    (14)

For a complete two-sided collision replace h_i,1 by h_i,in.
Backward escape proves r_in<=h_i,in for the low ratio r. The fork
trace r_n+h0_n-1+h1_n-1 decreases, and forward escape gives
r_out>=h_i,out. If hmax=max_i h_i,in and hmin=min_i h_i,in, then

    exp(-7)*hmin<=R_j,out<=3*hmax,
    osc_j(log R_j,out)<=log(hmax/hmin)+7+log3.      (15)

The difference between the TWO incoming high velocities remains in
this bound. A slow high component can be a spectator while the low
component catches the fast high component. Dropping that term would
be unjustified. The fork bound removes dependence on the possibly
much slower incoming low velocity, not every incoming amplitude.

## 6. The remaining finite-positive and whole-history obligations

The exact square storage laws and (7)--(15) concern the displayed
nonnegative boundary kernels. They pay coupled corner interactions,
and provide bounds uniform over their positive generated histories;
they are stronger than a finite-speed compact-window approximation.

For a strictly positive near-diagonal matrix, additional entries
remain present. A complete proof must control changes between
single-wall/fork/star/fast layers, infinite contact tails, and all
accumulated errors while the physical log absorber grows. Finite
prefix continuity alone does not supply these controls. Vanishing
limiting column masses, hence unbounded log forces, also need their
own transfer argument. No such assertion is hidden in(13).

The global Hessian and outgoing-slow payment paper gives actual
whole-tail convergence once the true velocities eventually satisfy
the threshold. This paper does not derive that entry, an effective
epsilon, a restricted positive-kernel global theorem, or unrestricted
rank-three convergence. No trajectory, arithmetic control, numerical
integral, interval evaluation, compiler or solver was run.
