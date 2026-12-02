# A uniform velocity bottleneck inside an actual directed-path collision

Agent4, 2026-11-17 UTC. Complete before-use derivation, research scratch.
This is a new finite whole-history bound for the SAME nonnegative PATH
recurrence. It does not prove complete-collision endpoint damping,
positive cyclic transfer, or a new convergence theorem. No execution
or selected numerical example is used.

## 1. Actual positions and velocities

Use exactly K=[[1,1,0],[0,1,1],[0,0,1]], raw uniform targets one,
and an arbitrary positive cumulative history Q_n=(X_n,Y_n,Z_n).
The ordinary map and honest prefix are those of the already reviewed
directed_path_boundary_convergence/PROOF.md. Write

    r_n=X_n/X_(n-1), h_n=Y_n/Y_(n-1), k_n=Z_n/Z_(n-1),
    A_n=X_n/Y_n, B_n=Y_n/Z_n,
    a_n=r_n/h_n=A_n/A_(n-1),
    b_n=h_n/k_n=B_n/B_(n-1).

At every produced current n>=2 the exact inverse-output relations give

    A_n>1,  B_n>2*(1-1/A_n)>0.                    (1)

The second relation is simply the old v_n<1/2 with
v_n=(1-1/A_n)/B_n. No previous-state positivity is substituted for
being an actual produced current.

For the next literal bare input put

    alpha=bare_X/bare_Y=A_n*a_n,
    beta=bare_Y/bare_Z=B_n*b_n,
    c=1/beta>0.

Directly dividing the three positive ordinary output formulas yields

    A_(n+1)=1+(alpha+1)/(1+c),
    B_(n+1)=(alpha+1)*(beta+2)/(alpha+2+c).

In particular

    a_(n+1)<=a_n+2/A_n,
    b_(n+1)<=b_n+2/B_n,
    a_(n+1)>1/A_n.                               (2)

For the second inequality use
1-1/A_(n+1)=(alpha+1)/(alpha+2+c), so that
B_(n+1)=(1-1/A_(n+1))*(B_n*b_n+2).
All these relations retain the actual extrapolated ratios.

## 2. An elementary excursion estimate

Suppose positive H_n obey H_n>1,
t_(n+1)=H_(n+1)/H_n and
t_(n+1)<=t_n+2/H_n. If t_l<=2, then t_n<6 for all n>=l.

To prove this at a time with t_n>2, take the last m<n with t_m<=2.
At the first step of this excursion,

    t_(m+1)<4, H_(m+1)>2*H_m>2.

Throughout the remaining excursion every successive H is multiplied
by a number greater than two. Therefore its total subsequent increase
in t is strictly less than

    sum_(j>=0) 2/[2*2^j]=2.

This gives t_n<6. Times with t_n<=2 need no estimate. This argument
does not require t to be globally monotone or to have a finite limit.

Apply it to H=A,t=a using (1)--(2). Consequently ANY produced start
with r_l/h_l<=2 has

    r_n/h_n<6 for EVERY n>=l.                    (3)

This is independent of the other edge, the initial positions and
the incoming velocity amplitude.

## 3. The other middle ratio before outer-velocity crossing

Assume in addition b_l<=2, and examine an interval on which
r_n<=k_n. Then b_n<6 on that whole interval.

Use the same maximal-excursion argument for b>2. If b_(j+1)>2
and r_(j+1)<=k_(j+1), then

    a_(j+1)*b_(j+1)<=1,
    b_(j+1)<A_j                                  (by (2)),

so A_j>2. Equation (1) then forces B_j>1. Thus every update
that stays in the excursion has a preceding B_j>1. At its first
step b<4 and B>2; later B values double, and the sum of
2/B_j is again less than two. This proves

    h_n/k_n<6 whenever r_j<=k_j for l<=j<=n.       (4)

The outer-order restriction is essential. It has not been imposed
on the later outgoing tail.

## 4. A universal three-velocity comparison at first crossing

Suppose a produced start l>=2 has

    r_l<=h_l<=k_l.

The closed PATH proof derives r_n increasing, k_n decreasing and
a finite first N>l with r_N>k_N. Therefore (3)--(4) apply before N.
At N-1, r<=k and h<6k, so max(r,h,k)<6k.

We record a direct produced-state one-step bound, without relying on
a positive-kernel limit. Put u=Y/X=1/A and v=Z/Y=1/B. Then
0<u<1 and v*(1-u)<1/2. The literal next velocities are

    rplus=r+u*h,
    hplus=(r+u*h)*(h+v*k)/(r+2*u*h+u*v*k),
    kplus=k*(h+v*k)/(h+2*v*k).

For M=max(r,h,k), rplus<2M and k/2<kplus<=M. Also

    hplus<=h+v*k,  hplus<=h+r/u.

If u<=1/2, the produced condition gives v<1 and the first bound
gives hplus<2M. If u>=1/2, the second gives hplus<=3M.
Hence all next velocities are at most 3M.

At the first outer crossing this implies

    k_N<r_N<36*k_N,
    k_N/6<h_N<36*k_N,
    max(r_N,h_N,k_N)/min(r_N,h_N,k_N)<216.          (5)

The lower h bound uses (3) at N. In particular the projective
log-velocity diameter at this ONE actual collision time is below
log216, independent of incoming amplitude and initial positions.
For L=log(r+h+k)-(logr+logh+logk)/3 this gives L_N<log108:
if D is the log diameter, maxlog-meanlog<=2D/3 and
L<=log3+2D/3.

## 5. What remains to be paid

This bottleneck is a whole-history conclusion from actual produced
states, not an independent choice of forces or a finite-period test.
A complete collision with strictly ordered incoming limits supplies
an early finite l with the required ordering; the statement itself
needs only the displayed finite produced-start conditions.

The endpoint problem is NOT closed. At the first outer crossing the
PATH positions can still store large interaction, and (5) is a bound
on velocities only. It neither bounds all future velocities by the
same constant nor shows L_out<=L_in. Controlling the release of that
remaining position interaction is the next actual endpoint/cyclic
assembly obligation. The nonnegative decomposable support remains
explicit; no positive-wrap continuation or convergence failure is
inferred. All published/frozen PATH and positive-kernel packets are
unchanged.
