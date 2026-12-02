# The same actual absorber for independent reverse edges

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use. The frozen
238-line circulant absorber18bda797 is unchanged. This companion
proves that its estimates require only bounds on the three reverse
coefficients, rather than their equality or cyclic symmetry of the
physical map. It also gives the exact gauge criterion on an original
unit-diagonal kernel and a target-robust history bound. No active-work
or convergence claim is made.
No program, numerical value, solver or compiler is used.

## 1. All inverse-cone constants hold for three independent coefficients

Let

    H=[[1,t,p],[q,1,t],[t,r,1]],
    0<t<=1, 0<=p,q,r<=t^2/2.

Both targets are raw ones, equivalent to both original targets C/3
for any C>0. The ordinary response has positive row/column denominators
at every positive input, including any zero reverse coefficient.
For the SAME actual w_i=1/(Hz)_i and D=H^T w=1/Q, direct multiplication
gives

    Delta=det H=1+t^3+p*q*r-t*(p+q+r)>=1-t^3/2>=1/2,
    (H^T)^(-1)=1/Delta *
      [[1-t*r, t^2-q, q*r-t],
       [p*r-t, 1-t*p, t^2-r],
       [t^2-p, p*q-t, 1-t*q]].                 (1)

Every diagonal coefficient A_i lies in[1/2,1]. Every negative
coefficient is -b_i with

    3t/4<=b_i<=t,

because a product of two reverse coefficients is at mostt^4/4<=t/4.
Every remaining positive coefficient c_i lies in[t^2/2,t^2].
The cyclic positions in(1) are exactly diagonal A_i, forward c_i
and previous -b_i. Positivity of the ACTUAL inverse w therefore gives

    A_i D_i+c_i D_(i+1)-b_i D_(i-1)>0.

At a largest reciprocal D_k, use i=k+1. Since A_i+c_i<=2 and
b_i>=3t/4, the second largest reciprocal exceeds3t D_k/8. Thus
EVERY produced output satisfies

    Q_median/Q_min<8/(3t)<3/t.                 (2)

This rederives the required physical cone and smaller-pair bound
without treating a merely necessary inverse cone as a full image.
The actual previous row factors are used at each produced state.

## 2. Every high-output and label-reset estimate is still literal

For a possibly high label0, write input z=(a,b,c), with row sums

    m0=a+t*b+p*c, m1=q*a+b+t*c, m2=t*a+r*b+c,
    w_i=1/mi,
    D0=w0+q*w1+t*w2,
    D1=t*w0+w1+r*w2,
    D2=p*w0+t*w1+w2.

Set eta=D0/w1. The inequalities w0<=D0,w2<=D0/t and the declared
coefficient bounds give, EXACTLY as estimates rather than identities
between unequal coefficients,

    D1<=w1+2D0, D2<=t*w1+2D0/t,
    m0<=a+2m1, m2<=t*a+2m1/t,
    eta>=m1/m0, m1>=b+t*c.                    (3)

These are every kernel-specific inequality used in Section2 of
18bda797. Its full scalar derivation therefore applies to(3):
if output arm exceeds H_t=log(18/t^(3/2)), then eta<t^2/16,
the SAME label is the unique bare top (a>8b,a>8c), and

    arm(S_H(z))<signed_arm_0(z)-log2,
    arm(S_H(z))<=bare_top_gap(z)+log(5/t).     (4)

For example the exact factor is still45/128 in
sqrt(D1D2)/D0<=45a/(128sqrt(bc)); every denominator is positive.
Nothing in this calculation sets p=q=r. The same inequalities apply
at labels1 and2 by CYCLICALLY REINDEXING the displayed fixed model;
the three reverse bounds are preserved. This does not assert that
S_H commutes with a cyclic permutation of its inputs.

The label-word proof in Sections3--4 of18bda797 uses ONLY(2),(4),
actual componentwise extrapolation, and weak largest-label comparisons.
It never invokes response order preservation or commutation. Hence
its full two-state reset and high-arm second-difference rule hold
for this SAME unequal-coefficient history, including ties and the
honest n>=4 prefix. With the unchanged definitions

    c_t=log(3/t), g_t=log(5/t),
    H1=max(log(18/t^(3/2)),3c_t+g_t),
    H2=2H1+2c_t+g_t,
    Babs(t)=2H2^2+2H2+c_t/2,

every positive initial pair has a finite k after which

    osc(log Q_n)<Babs(t), EVERY n>=k.           (5)

The BOX depends only on t, not on the three reverse coefficients or
the starting pair. Their entry times can vary. Zero coefficients are
literal nonnegative histories, not positive original counterexamples.

## 3. Exact original dominant-cycle criterion and unchanged dynamics

For a positive ORIGINAL3-by-3 K, first row-normalize to unit diagonal

    Ktilde_ij=Kij/Kii.

Positive row scaling cancels from the ordinary map. For its forward
coefficients set f0=Ktilde01,f1=Ktilde12,f2=Ktilde20 and

    F=f0*f1*f2, t=F^(1/3), 0<F<=1,
    E=diag(1,t/f0,t^2/(f0*f1)).

Assume its THREE reverse coefficients obey the exact conditions

    Ktilde02<=f0*f1/2,
    Ktilde10<=f1*f2/2,
    Ktilde21<=f2*f0/2.                         (6)

Then H=E^(-1) Ktilde E has each forward coefficient exactlyt, and
its reverse coefficients are respectively

    p=f2*Ktilde02/t,
    q=f0*Ktilde10/t,
    r=f1*Ktilde21/t.

Each is at most F/(2t)=t^2/2. Thus(5) applies to the ORIGINAL
trajectory after its exact fixed diagonal coordinate change. Explicitly

    S_H(z)=E^(-1)S_K(Ez), Qhat_n=E^(-1)Q_n.

All original targets C/3 are unchanged. The actual transformed
canonical pair is retained; it is not reset to a current vector of
ones. Every raw velocity and current row odds is invariant under the
coordinate change. The original profile bound is consequently

    osc(log Q_n)<Babs(t)+osc(log diag E), n>=k. (7)

For fixed positive forward coefficients this is independent of ALL
three reverse coefficients as they approach zero. Equation(6) is
equivalently the requirement that each reciprocal two-cycle product
is at most HALF the forward three-cycle product. It is a physical
kernel criterion, not a constraint on independently chosen channels.

For positive reverse coefficients, the actual quiet-flight client can
use(7) on sufficiently late blocks, with original unit-diagonal row
tests and honest past bare inputs. Finite tail compactness itself
also holds at the indicated zero-entry boundary. No convergence,
uniform entry time, arbitrary-box selfmap, active-work sign, global
positive cyclic assembly, code, experiment, specialized Lean result
or frozen-source mutation is inferred from these bounds.

## 4. A uniform actual absorber also tolerates nearby target vectors

For a FIXED H in Section1, compare its raw-one response S1 with
the actual response S_(Rtarget,Ctarget), where all targets are positive.
Put rmin=min Rtarget,rmax=max Rtarget and similarly cmin,cmax.
At EVERY positive input the same physical denominators give

    cmin/rmax <= S_(Rtarget,Ctarget)(z)_j/S1(z)_j
                                      <=cmax/rmin.           (8)

Indeed rmin*D1_j<=D_Rtarget,j<=rmax*D1_j, before dividing by
the actual Ctarget_j. No history or modified kernel is inserted.
The range of the three logarithmic coordinate errors is therefore
at most

    omega=log[(cmax*rmax)/(cmin*rmin)].

Suppose, after removing a COMMON positive target scale, every
Rtarget_i,Ctarget_j lies in[63/64,65/64]. Then

    0<=omega<=2log(65/63)<4/63<1/8.              (9)

The strict logarithm bound uses log(1+x)<x for x>0. The common
scale cancels from S and need not change the original prescribed
common total. For example at original equal total C it is enough
that all normalized entries3Rtarget_i/C,3Ctarget_j/C lie there.

Sorting real coordinates changes each order statistic by at most
the sup norm of their change. Centering the error interval in(8)
therefore shows that the actual produced smaller-pair gap is at
most c_t+omega. The signed arm at ANY one fixed label changes by
at mostomega as well. Hence an actual output arm above H_t+1/8
has SAME raw-one output signed arm above H_t. Section2 then derives
its SAME UNIQUE bare top and proves the ACTUAL target-response bounds

    arm_actual<signed_arm_bare-log2+1/8
                        <signed_arm_bare-1/4,
    arm_actual<=bare_top_gap+g_t+1/8.           (10)

This does not presume that the largest output label is unchanged by
the target perturbation: the large signed arm selects the raw-one
label before the high-output implication is used.

Run the already complete label-switch proof with

    cbar=c_t+1/8, Hbar=H_t+1/8, gbar=g_t+1/8,
    H1bar=max(Hbar,3cbar+gbar),
    H2bar=2H1bar+2cbar+gbar.

Its high-arm second difference is now below-1/4. Counting at most
4H2bar+1 positive increments gives, after finite actual entry,

    osc(log Q_n)<Brobust(t)=4H2bar^2+2H2bar+cbar/2. (11)

This bound is uniform in ALL three reverse coefficients and ALL
targets in the stated fixed range. Entry times may vary. All uses
of (2),(4) in that label proof have been replaced by the ACTUAL
produced bounds and high-output implications just derived, so a
raw-one surrogate trajectory is not being followed in time.

This is still only an actual history absorber, not convergence or
paid active work. The common target total, true positive initial
pair and literal nonnegative boundary support are retained. For a
strictly positive original K, the exact row/column gauge in Section3
also retains these same possibly nonuniform targets. No unsupported
uniform-target replacement is needed for this robust version.
