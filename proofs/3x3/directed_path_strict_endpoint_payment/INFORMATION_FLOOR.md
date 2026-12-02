# A uniform actual PATH information floor and strict separated endpoint loss

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use or computation.
This supplies the information floor left open in the vanishing quiet
work note. The model is the SAME literal nonnegative directed PATH.
The final strict endpoint result is for separated contacts, with an
explicit small endpoint-position cutoff; coupled overlap and positive
cyclic assembly are not assumed paid.

## 1. Actual incoming hypotheses and one uniform lower velocity bound

Use K=[[1,1,0],[0,1,1],[0,0,1]], raw uniform targets one, its
actual positive cumulative history Q_n=(X_n,Y_n,Z_n), and

    r_n=X_n/X_(n-1), h_n=Y_n/Y_(n-1), k_n=Z_n/Z_(n-1),
    d_n=log(r_n/h_n), e_n=log(h_n/k_n),
    D_n=d_n+e_n=log(r_n/k_n),
    U_n=Y_n/X_n, V_n=Z_n/Y_n.

Take ANY produced start l>=2 with

    r_l<=h_l<=k_l, log(k_l/r_l)<=H,
    0<h<=1,
    either d_l<=-h or e_l<=-h.                     (1)

The finite number H can be an arbitrary upper bound on the actual
incoming outer log diameter. There is NO hypothesis on positions.

The complete velocity bottleneck and post-cross papers prove
r_n/h_n<6 globally, h_n/k_n<6 up to the first outer crossing,
and h_n/r_n<38 after that crossing. Also D_n increases and
D_n>=D_l>=-H. Therefore BOTH adjacent log ratios satisfy

    d_n>=-H0, e_n>=-H0 for every n>=l,
    H0=H+log228.                                  (2)

For d before crossing use d=D-e>-H-log6, and after crossing
use d>-log38. For e at all times use e=D-d>-H-log6.
The deliberately larger common H0 covers every case.

The closed PATH finite-impulse corollary gives finite positive
outgoing raw velocities with r_out>=h_out>=k_out. Consequently
both d_n and e_n have limits at least zero. This is used only
to guarantee the first finite crossing of the negative half-gap
below, not to supply its quantitative information cost.

## 2. Crossing an incoming half-gap requires a definite posterior edge

Define the exact positive number

    delta = h*(1-exp(-h/2))*exp(-H0)/32.

It is less than1/32. First suppose d_l<=-h. Let J>l be the FIRST
index with d_J>=-h/2, which exists by the outgoing limit above.
For every l<=n<J, d_n<-h/2 and

    U_n/U_(n-1)=exp(-d_n)>exp(h/2).

At that SAME current bare input,

    a_n=bare_Y/bare_X=U_n*exp(-d_n),
    alpha_n=a_n/(1+a_n),
    beta_n=bare_Z/(bare_Y+bare_Z),
    nu=(1-alpha,1+alpha-beta,1+beta).

Assume for contradiction that alpha_n<delta throughout l<=n<J.
Then a_n<2delta and U_n<a_n<2delta, while(2) gives
alpha_n<=a_n<=exp(H0)*U_n. Backwards geometric summation from
the LAST finite n=J-1 yields

    sum_(n=l)^(J-1) alpha_n
         <=2*exp(H0)*delta/(1-exp(-h/2)).

The actual adjacent log-velocity increment is

    d_(n+1)-d_n=log[(1+alpha_n-beta_n)/(1-alpha_n)]
       <=log[(1+alpha_n)/(1-alpha_n)]<=4alpha_n.

The last estimate uses alpha<1/2 and log(1+x)<=x,
-log(1-x)<=2x. Summing gives

    d_J-d_l <=8*exp(H0)*delta/(1-exp(-h/2))=h/4,

contradicting d_J-d_l>=h/2. Thus SOME actual alpha_n>=delta.

If instead e_l<=-h, use the first J with e_J>=-h/2 and V_n
in place of U_n. Indeed V_n/V_(n-1)=exp(-e_n)>exp(h/2),
and the SAME bare ratio is b_n=V_n*exp(-e_n), with
beta_n=b_n/(1+b_n). The exact increment is

    e_(n+1)-e_n=log[(1+beta_n)/(1+alpha_n-beta_n)]
       <=log[(1+beta_n)/(1-beta_n)]<=4beta_n.

The identical argument, using the lower bound on e in(2), proves
that SOME actual beta_n>=delta. No monotonicity of the adjacent
ratio itself is assumed: only all values BEFORE its FIRST half-gap
crossing have the required sign. The outer D monotonicity enters
only through the already proved lower bound(2).

## 3. An explicit positive lower bound on the actual total entropy

Let p=(1/3,1/3,1/3), q=nu/3 and
K_n=KL(p||q)=-(sum lognu)/3. If alpha_n>=delta then
q0=(1-alpha_n)/3 differs from p0 by at least delta/3.
If beta_n>=delta, the third coordinate has that difference.

Merging the other two coordinates by log-sum gives
KL(p||q)>=kl(pj||qj). For fixed p in(0,1), the derivative of
kl(p||t) is(t-p)/[t*(1-t)]. Since t*(1-t)<=1/4, integration
on either side of p proves kl(p||q)>=2*(p-q)^2. Thus the step
found above has

    K_n>=kappa(h,H):=2*delta^2/9>0.              (3)

In particular the ENTIRE subsequent actual PATH entropy satisfies
sum_(n>=l)K_n>=kappa(h,H). This information floor is independent
of incoming positions, impact phase, collision duration and the
number of selected-wall switches. Its dependence on the prescribed
incoming velocity cap H and gap h is explicit and retained.

## 4. Strict full endpoint loss for sufficiently separated contacts

Now take an actual two-sided complete PATH collision with positive finite
incoming and outgoing limits, a strictly ordered incoming triple, both
wall position ratios vanishing at the ends, incoming outer log
diameter at most H_in, and incoming diameter at least g>0.
One adjacent incoming gap is at least g/2. Choose

    h=min(g/4,1), H=H_in+1.

For all sufficiently early finite produced starts, (1) holds with
these SAME h,H: the extra factor2 and the margin1 accommodate
the convergence to the incoming limits. Hence its whole actual
entropy sum is at least kappa(h,H).

The complete vanishing quiet-work paper proves, if sup_n q_n<=epsilon<=q0,

    L_in-L_out >= (1/2)*sum_(n in Z) K_n
                                      -Cweak*epsilon^(1/4),
    Cweak=(100/a0+32)*(10*sqrt(3/a0)+8),
    a0=1/(9*28^6), q0=a0^3/48.

Consequently the exact finite separation condition

    0<epsilon<=min(q0,[kappa(h,H)/(4*Cweak)]^4),
    sup_(n in Z) q_n<=epsilon

gives the UNIFORM STRICT endpoint payment

    L_in-L_out>=kappa(h,H)/4>0.                  (4)

This is the SAME actual normalized sum-exp velocity storage at both
true endpoints. It is not a pointwise energy sign, an independently
chosen input pair or an assumption that the new truncated tree
generated the previous state. No number or trajectory is evaluated.

The information floor(3) holds even without separation, but alone
does not pay the possible injection of a coupled corner. Equation(4)
settles only the separated-contact endpoint regime under its explicit
cutoff. General bounded-amplitude coupled PATH endpoint damping and
positive cyclic event coverage/transfer/switch payment remain open.
The coarse large-amplitude endpoint theorem remains unchanged. No
new solver, symbolic program, interval, compiler or formal client is
used; every earlier frozen packet and README remains held.
