# The actual outgoing handover charge has an explicit mixed reserve

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This extends the reviewed turning-vertex handover calculation to every
outgoing coordinate sign while retaining its full mixed charge. For
uniform targets one force-work part is paid by an actual coordinate
kinetic decrease. The remaining mixed reserve is monotone on a specified
actual positive-force phase, but its entry costs are NOT asserted paid.
Independent full mathematical/history gates are required before use.
No program, solver, CAS, coefficient or numerical evaluation is used.

## 1. The SAME actual data and ordered branch change

Keep all hypotheses, notation and fixed branch functions of the complete
turning-vertex proof d1a32823. In particular the original kernel is any
positive finite m-by-3 matrix, BOTH original targets are normalized by
their common total, and the actual n>=3 variables obey

    f=p_next-c, h=log(p_next/c), g=Pi h,
    vplus=v-g, J=f dot h=Jeff(c,p_next),
    Delta P=f dot vplus-DP,
    DP=D_Psi(p_next,p_current)>=0.

For distinct i,j,k and tau in{+1,-1}, require the observed NEXT forces

    tau*f_i>0, tau*f_j>=0, tau*f_k<0,
    tau*(h_i-h_j)>=0.                              (1)

The OLD branch has center i of sign tau and the NEW branch center k of
sign -tau. These are the same six fixed kinetic functions; the incoming
branch is not required to be admissible for these NEXT signs. Define

    F_i=|f_i|, F_j=|f_j|, F=F_i+F_j,
    D=tau*(h_i-h_k), E=tau*(h_j-h_k), Delta=D-E,
    q=F_i+F_j/2, x=tau*vplus_j,
    r=tau*(vplus_i-vplus_k), X=max(x,0),
    eta=[1-c_j/(2*(c_i+c_j))]*[1/2+c_j/(4*(c_i+c_j))].

The completed merged-target proof gives D>=E>0, Delta>=0, D>=4F,
q/D<=1/4 and eta>3/8. Uniform c gives eta=15/32. There is NO
turning condition x<=0 in the present result.

We prove the literal OLD-to-NEW handover bound

    Delta E_handover
       <=-eta*J-DP+C(r,x)+(3/2)*F_j*X,
    C(r,x)=(3/8)*max(r,0)*X+(9/32)*X^2.           (2)

The mixed product in C is retained. A bound on X alone is not claimed.

## 2. Exact hinge control and the all-sign outgoing bound

Let beta=1/4 and k(t)=beta*max(t,0)^2/2. Fixed Euclidean centering
gives, in terms of the NEXT r,x, the exact unshared gaps

    a=tau*(v_i-v_j)=r/2+Delta-3*x/2,
    b=tau*(vplus_j-vplus_k)=r/2+3*x/2.

The OLD shared incoming gap is r+D, and the NEW shared gap is r.
The SAME actual force power is

    f dot vplus=q*r+(3/2)*F_j*x.

Thus exact finite cancellation yields

    K_OLD(v)-K_NEW(vplus)-f dot vplus
       =k(r+D)-k(r)-q*r+k(a)-k(b)-(3/2)*F_j*x.    (3)

The reviewed shared scalar minimum, using D>=4F and the SAME eta,
already proves

    k(r+D)-k(r)-q*r>=eta*J                       (4)

for every real r. If x<=0, then a-b=Delta-3*x>=0 and k(a)>=k(b),
while -(3/2)*F_j*x>=0. Equations(3),(4) give the fully paid turning
case, and (2) holds with C=X=0.

Suppose x>0. Since Delta>=0 and k is nondecreasing,

    k(a)-k(b)>=k(r/2-3*x/2)-k(r/2+3*x/2).

For every real z and every s>=0 the elementary positive-part bound is

    max(z+s,0)^2-max(z-s,0)^2<=4*s*max(z,0)+s^2.

If z>=s, the difference is 4*s*z. If 0<=z<=s, it is (z+s)^2
and the required difference from 4*s*z+s^2 is z*(z-2*s)<=0.
If -s<=z<=0, it is (z+s)^2<=s^2; if z<=-s it is zero.
All zero and boundary cases are included. Apply this with z=r/2,
s=3*x/2, then multiply by beta/2. It gives

    k(a)-k(b)>=-(3/8)*max(r,0)*x-(9/32)*x^2.

Combining with(3),(4) proves(2) for all signs of x and r. Equivalently,
with the actual same-current switch S and true NEW-admissible damping,

    S-D_NEW<=(1/2-eta)*J+C(r,x)+(3/2)*F_j*X.      (5)

The conditional information DP is retained in the energy inequality.
The coefficient q/D in(4) is an algebraic scalar choice, not a physical
component weight or an independently generated binary trajectory.

## 3. Uniform positive-force phases pay the force-times-velocity part

Now specialize only this section to c=(1/3,1/3,1/3) and tau=+1.
The NEXT p satisfies p_i>=p_j>=1/3, p_k<1/3, because(1) orders the
same raw logarithms. Put t=p_j=1/3+F_j. Then 1/3<=t<1/2 and

    p_i*p_k=p_i*(1-t-p_i)<=t*(1-2*t).

Indeed p_i>=t and u*(1-t-u) is nonincreasing for u>=t when t>=1/3.
The centered force coordinate consequently obeys

    g_j=(1/3)*log[p_j^2/(p_i*p_k)]
       >=(1/3)*log[t/(1-2*t)]>=3*F_j.             (6)

For the last inequality set F=F_j in[0,1/6). The scalar function
L(F)=(1/3)*log[(1/3+F)/(1/3-2*F)] has L(0)=0, L'(0)=3,
and L''(F)=[-1/(1/3+F)^2+4/(1/3-2*F)^2]/3>0.
Integration proves L(F)>=3F on the entire displayed interval.

Write x_old=v_j and x=vplus_j. The ACTUAL update gives
x_old=x+g_j>=x. If x>0, both coordinates are positive and

    (3/2)*F_j*X<=(1/2)*g_j*x
       <=[(max(x_old,0))^2-(max(x,0))^2]/4.        (7)

The second inequality is the exact square difference
`x_old^2-x^2=2*g_j*x+g_j^2`. If x<=0 the left side is zero and
positive-part monotonicity gives the same conclusion. Thus the final
term of(2) is paid by an ACTUAL coordinate kinetic decrease on every
such phase step; it is not charged again as independent entropy.

On an actual contiguous block whose NEXT marginals all satisfy these
same fixed-label positive-force/order conditions, r_old=v_i-v_k
and x_old=v_j obey

    r=r_old-D<r_old, x=x_old-g_j<=x_old.

Both positive parts are nonincreasing. Therefore the SAME function
C(r,x) in(2) is nonincreasing along the velocity states of that block.
This is a genuine duration-free endpoint resource. It does not imply
that the SUM of C over separate handovers is bounded by its decrease:
a phase entry can introduce a new positive value, and its actual cost
has not been removed. Equation(7) telescopes only over honest blocks
with the stated common phase conditions.

## 4. Negative-force clock, phase entries and the remaining obligation

For uniform c and tau=-1, write K=KL(c||p_next)=-mean(h)>=0.
Then g=h+K*ones. Since f_j<=0 implies h_j<=0, the oriented coordinate
x=-vplus_j satisfies only

    x-x_old=g_j=h_j+K<=K, x_old=-v_j.             (8)

It need not decrease. The same r still decreases by D, but no monotone
mixed reserve is inferred by replacing this missing coordinate sign.
The positive common clock K in(8) is an actual entropy term and is
not silently discarded or counted as free compensation.

For all targets and both tau signs, (2),(5) give a finite actual
fallback with exactly specified outgoing charges. For uniform tau=+,
(7) pays one of those charges and the remaining mixed reserve is
monotone only INSIDE a fixed ordered phase. Neither assertion proves
an all-history selection rule, bounds phase-entry charges, or pays
arbitrary raw-order changes. No duration factor, physical component
kernel, reset auxiliary, new target, independent scalar history,
unconditional convergence or numerical/Lean certificate is claimed.
