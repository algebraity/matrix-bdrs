# A finite explicit threshold for the actual near-diagonal convergence theorem

Agent4, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
implementation. This is a quantitative companion to the reviewed
[global theorem](PROOF.md), final hash fd6f8f9b. It preserves that proof
and every earlier source. It replaces the qualitative curvature range
and the exponent 9/10 parameter choice by finite positive expressions.
There is no code, numerical evaluation, trajectory or solver result.

## 1. Fixed coefficients and the literal physical conclusion

Fix six positive real coefficients a_ij, i!=j in {0,1,2}. Put

    amin=min a_ij>0, amax=max a_ij>0,
    A=max |log a_ij|>=0, tauE=1/65536,
    aCut=1/(9*28^6)>0,
    Cedge=max_(distinct l,s,h)(a_lh*a_hl+a_lh*a_sl/a_sh)>0.

All extrema are over finite nonempty sets. The kernel is literally
Kii=1, Kij=epsilon*a_ij. The coefficient array stays FIXED throughout
the epsilon interval and throughout each history. The target vectors
are BOTH the original (C/3,C/3,C/3), at arbitrary original C>0.

The explicit epsilon0 constructed below ensures convergence for EVERY
0<epsilon<epsilon0, EVERY positive initial cumulative pair, and EVERY
literal original positive auxiliary. The limit has positive scaling
factors of the SAME K and BOTH original margins. It is the conclusion
already derived in the global theorem; this companion supplies all its
smallness hypotheses by one finite formula, not an additional family.

## 2. Encode every produced-domain condition by positive monomials

The complete actual switched proof
[ACTUAL_TREE_SWITCH_KINETIC_PAYMENT](../../general/two_reversible_row_metrics/ACTUAL_TREE_SWITCH_KINETIC_PAYMENT.md),
hash e122ca35, requires finitely many conditions in its Section 2.
We now give an explicit finite list of triples (c,p,b), always with
c,b>0 and p in {1,2}. A triple means c*epsilon^p<=b. Include the
following lists for EVERY relabeling of the three distinct labels.

For a STAR with lows 0,1 and high 2, define exactly as in that proof

    b01=a01*a12/a02, b10=a10*a02/a12,
    c0=a20*a02, c1=a21*a12.

Include these eight triples:

    (c0,2,1),       (c1,2,1),
    (c1,1,b01),     (c0,1,b10),
    (b01,1,1/12),   (b10,1,1/12),
    (c0,2,1/24),    (c1,2,1/24).                (1)

The last two imply epsilon^2*(c0+c1)<=1/12. Together with the
preceding entries, they give EVERY star condition, including the
maximum bound. Some entries are redundant; retaining them is harmless.

For a FORK with low 0 and highs 1,2, define

    c1=a01*a10, c2=a02*a20,
    b12=a01*a12/a02, b21=a02*a21/a01.

Include these eight triples:

    (c1,2,1),       (c2,2,1),
    (b12,1,1),      (b21,1,1),
    (c1,2,1/8),     (c2/b21,1,1/8),
    (c1/b12,1,1/8), (c2,2,1/8).                (2)

The fifth/sixth and seventh/eighth entries respectively imply the
two mixed-power sums in e122ca35 are <=1/4. No mixed-power sum has
been bounded by treating epsilon as a fixed unproved constant.

For a WALL l->h, with the third label s, put

    c=a_lh*a_hl, d=a_lh*a_hs,
    e=a_sl*a_lh/a_sh.

Include these four triples:

    (c,2,1), (d,1,a_ls), (c,2,1/8), (e,1,1/8). (3)

The last two imply epsilon^2*c+epsilon*e<=1/4. The first two give
the other wall comparisons. Thus (1)--(3), for all six relabelings,
imply EVERY actual candidate strong domain of the switched proof.
Counting repeated entries is allowed; this gives at most 120 triples.

Let Tdomain be this finite list and define the finite real number

    Ldomain=max({0} union
                {log(c/b)/p : (c,p,b) in Tdomain}).             (4)

For epsilon=exp(-L), if L>=Ldomain then each triple holds: the
inequality p*L>=log(c/b), positivity of c,b, and monotonicity of exp
give c*exp(-p*L)<=b. This also proves the mixed-sum conditions above.
There is no implicit search, infinite maximum or per-history choice
in (4).

## 3. Explicit curvature, selection and target thresholds

Use Root's separately derived and fully reviewed
[EXPLICIT_CURVATURE_BOUND](EXPLICIT_CURVATURE_BOUND.md), hash 17ce5680.
At an arbitrary input its active-tree classification requires NO
column-mass floor. Discarded-row L1 error and covariance comparison
give Hess V<=[3/4+36*etaCurv]I. Taking etaCurv=1/288 proves

    epsilon*amax^2/amin<1/82944
      =>0<Hess V<=(7/8)I on the WHOLE mean-zero plane.          (5)

Here etaCurv is an auxiliary constant ONLY for this curvature lemma;
it is not the support threshold chosen for the kinetic storage.
Set

    Lcurv=log(82944*amax^2/amin),
    Ltarget=log(1152*amax/tauE),
    Lcut=4*log(4/aCut), Lactive=2*log(amax^2/amin).              (6)

Choose the kinetic threshold

    eta=epsilon^(1/4)=exp(-L/4)>0.                             (7)

If L>Lcurv, condition (5) holds strictly. The proof of the global
physical W and outgoing-slow loss in GLOBAL_NEAR_DIAGONAL_CURVATURE
then applies with this derived explicit Hessian bound; its former
qualitative compactness argument is not needed to obtain a range.
If L>=Ltarget, epsilon*amax<=tauE/1152, as required by the actual
finite-block detector. If L>=Lcut, eta<=aCut/4. If L>Lactive, then

    epsilon*amax^2/amin<epsilon^(1/2)=eta^2,                    (8)

so the CURRENT-bare selected support is one of the thirteen literal
trees. These implications are valid even when one of the logarithms
in (6) is negative; the final maximum also includes 1.

## 4. A polynomial bound pays the complete actual per-step error

Use exactly the finite-block constants in the global theorem:

    CN=4096*sqrt3+2,
    cd=min(1/[4096*(CN+1)],tauE/1536,1/16)>0,
    cw=cd^2/(288*CN)>0.

For L>=max(1,2A), set B=L+2A, Rpos=sqrt3*B and

    N=ceil(2048*Rpos)+1,
    d=min(1/[4096*(N+1)],tauE/1536,1/16)>0.

The ceiling bound and B<=2L give N<=CN*L and
N+1<=(CN+1)*L. Each term in the minimum defining d is at least
cd/L. Therefore the ACTUAL detector's required allowance obeys

    d^2/(288*N)>=cw/L^3.                                      (9)

The complete switched proof gives, at EVERY actual produced-current
step, Gamma_n-Gamma_next>=K_n/2-error, with

    error=100*eta/aCut+32*epsilon*Cedge.                       (10)

For t>=0, the nonnegative fourth-order exponential lower polynomial
gives exp(t)>=t^4/24. At t=L/4 and t=L, respectively, and L>0,

    exp(-L/4)<=6144/L^4,
    exp(-L)<=24/L^4.

Consequently the FULL error, including every support switch, satisfies

    error<=Ce/L^4,
    Ce=614400/aCut+768*Cedge>0.                                (11)

If L>=Ce/cw, then (9)--(11) prove

    error<=cw/L^3<=d^2/(288*N).                               (12)

This retains the positive error at the fixed kernel and pays it by
the actual terminal-avoiding block's finite entropy floor. No infinite
sum of a fixed error is discarded, and no fractional-asymptotic limit
or subsequence is required.

## 5. One explicit epsilon interval and actual all-start completion

All quantities above are finite explicit positive expressions or
finite maxima/minima in the six coefficient values and real logs.
Define

    L0=max(1,2A,Lcurv,Ltarget,Lcut,Lactive,
           Ldomain,Ce/cw+1),
    epsilon0=exp(-L0)>0.                                      (13)

For EVERY 0<epsilon<epsilon0, L=log(1/epsilon)>L0. In particular
epsilon<1, all conditions in Sections 2--3 hold, and (12) holds.
The curvature threshold (5), the thirteen actual produced domains,
the support selection and raw-column floors, the target bound, and
the entire per-step kinetic error have ALL been supplied for this
one fixed kernel. Nothing depends on its initial profile pair or
the original auxiliary/common target scale.

For completeness the exact closing argument is short. On the actual
produced tail, Gamma>=log3. If it never entered the invariant terminal
energy sublevel E<=tauE, every N-step block would have sum K>=d^2/72
by the finite detector. Summing (10) and using (12), each such block
would decrease Gamma by at least

    d^2/144-N*error>=d^2/288>0.

Arbitrarily many blocks contradict Gamma>=log3. Thus EVERY positive
initial pair enters that sublevel in finite time. Its proved invariant
slow-output law yields force-square summability and convergence to the
unique stationary direction of the SAME physical V. The exact original
seed Q0=1/v_original,Q1=ones, common-target scaling cancellation and
continuous homogeneous output then give positive factors of the SAME
K and BOTH original margins C/3, exactly as in the global theorem.

Formula (13) is an explicit mathematical sufficient threshold; its
size has not been evaluated and it is not a numerical certificate or
a practical bound. Full specialized Lean verification remains separate.
The statement does not cover arbitrary positive full-rank three-column
kernels, unequal original row/column target vectors, or coefficient
arrays varying with epsilon without rechecking (13). All reviewed and
frozen sources, including fd6f8f9b and e122ca35, remain unchanged.
