# Global convergence for every sufficiently small fixed-coefficient near-diagonal perturbation

Agent2, 2026-11-17 UTC. Complete analytic proof BEFORE specialized
implementation or promotion. This combines independently reviewed
physical inequalities for ONE fixed positive kernel and every one
of its histories. No periodic-orbit assumption, solver answer,
numerical trajectory, supplied work budget or eventual-velocity
premise occurs in the theorem. Full Lean binding remains separate.

## 1. The quantified original theorem

Fix SIX positive real numbers a_ij for distinct i,j in{0,1,2}.
There exists epsilon0>0 depending only on those six numbers such
that for EVERY0<epsilon<epsilon0, define

    K_epsilon,ii=1, K_epsilon,ij=epsilon*a_ij for i!=j.

For EVERY C>0 and EVERY original positive auxiliary vector v0,
the literal original BDRS matrix iteration from(K_epsilon,v0),
with BOTH original target vectors(C/3,C/3,C/3), converges to

    Mstar_ij=alpha_i*K_epsilon,ij*beta_j,

where alpha_i,beta_j>0 and both the row and column marginals
of Mstar equal the original targets C/3.

We also prove the stronger all-pairs direction statement: for any
positive initial cumulative profiles Q0,Q1, the SAME recurrence

    z_n=Q_n^2/Q_n-1, Q_n+1=S_K(z_n), n>=1,

converges in every fixed projective anchor to the same balanced
direction. All operations here are coordinatewise except matrix
multiplication. The coefficients, epsilon and targets stay FIXED
throughout a history. The smallness threshold is qualitative;
no numerical epsilon0 is asserted.

## 2. Previously proved actual ingredients, with exact source scope

The following are full proofs for the same physical map; none is
an independent-channel model or a numerical inference.

* [GLOBAL_NEAR_DIAGONAL_CURVATURE](../../general/two_reversible_row_metrics/GLOBAL_NEAR_DIAGONAL_CURVATURE.md),
  hash0dfcff24, proves for each FIXED positive coefficient array a
  global curvature range0<HessV<=7/8 on the whole mean-zero plane,
  where V(x)=sum_i log(1+sum_(j!=i)epsilon*a_ij exp(xj-xi)). It
  constructs the SAME global convex proper W and derives the
  all-position actual outgoing-slow force-square payment.
* [GLOBAL_ENERGY_TERMINAL_SUBLEVEL](../../general/two_reversible_row_metrics/GLOBAL_ENERGY_TERMINAL_SUBLEVEL.md),
  hash3e4297a6, proves V<=W<=8V and an invariant terminal energy
  set E=W(x)+||v||^2/2<=tauE=1/65536. ONE entry gives entire
  actual-tail convergence; outgoing slowness is derived inductively.
* [NEAR_DIAGONAL_POSTERIOR_CONTROL](../../general/two_reversible_row_metrics/NEAR_DIAGONAL_POSTERIOR_CONTROL.md),
  hashf83ffddc, proves the all-input SAME-kernel three-node
  cycle-cancellation bound on posterior off-diagonal mass. It
  has no growing-position-radius loss.
* [PRODUCED_STATE_POSTERIOR_BOUNDS](../../general/two_reversible_row_metrics/PRODUCED_STATE_POSTERIOR_BOUNDS.md),
  hash612c440a, proves every actual produced current has raw
  column masses in[3/7,15/7] and the literal harmonic velocity law.
* [ACTUAL_FAST_STEP_KINETIC_PAYMENT](../../general/two_reversible_row_metrics/ACTUAL_FAST_STEP_KINETIC_PAYMENT.md),
  hashc5628cde, derives actual loss KL-log7 in the symmetric
  log velocity storage from EVERY produced current, including
  arbitrarily small bare column marginals.
* [ACTUAL_TREE_SWITCH_KINETIC_PAYMENT](../../general/two_reversible_row_metrics/ACTUAL_TREE_SWITCH_KINETIC_PAYMENT.md),
  hashe122ca35, derives ALL actual produced candidate domains,
  arbitrary-old-pair guarded tree work, same-past output bounds,
  physical NEXT-edge memory and the COMPLETE support-switch charge.
  Its actual every-step inequality has no remaining budget field.
* [FINITE_BLOCK_FORCE_DETECTION](../../general/two_reversible_row_metrics/FINITE_BLOCK_FORCE_DETECTION.md),
  hash98405727, derives an actual finite-block KL floor outside
  the invariant terminal set and proves the finite-entry implication
  from a bounded-below storage with the specified per-step error.

The last proof deliberately kept the switched inequality conditional
until its complete physical derivation closed. We now DISCHARGE that
condition with e122ca35 and choose epsilon so its full error fits the
proved detection threshold. No conditional target is retained in
Section1's theorem.

## 3. The SAME current-bare storage pays every actual step

Write R_j,n=Q_j,n/Q_j,n-1 and

    L_n=log[(sum_j R_j,n)/(product_j R_j,n)^(1/3)]>=log3.

At the ACTUAL bare input z_n, let nu_j,n be the RAW column sums
of its three probability rows, and K_n=-(1/3)sum_j log nu_j,n>=0.
Set the FIXED constants

    Kcut=2log28, a=1/(9*28^6),
    amin=min_(i!=j)a_ij, amax=max_(i!=j)a_ij,
    Cedge=max_(distinct l,s,h)(a_lh*a_hl+a_lh*a_sl/a_sh).

For a fixed eta>0 with eta<=a/4 and
epsilon*amax^2/amin<eta^2, select G_n from the CURRENT bare input:
identity when K_n>Kcut; otherwise keep every diagonal and each
nonself posterior edge of weight>=eta. The finite ratio argument
proves G_n is always identity, wall, fork or star. Its current
position interaction I_Gn is the exact nonnegative expression
derived in e122ca35. Under its stated finite coefficient conditions,
EVERY actual produced profile is in ALL candidate strong domains,
so0<=I_Gn<=log4. Define the actual projective pair storage

    Gamma_n=L_n+I_Gn, n>=2.

All support selection, column masses and interactions use this
one fixed K. They are derived functions, not free dynamical data.
The already proved EVERY-step inequality is

    Gamma_n-Gamma_n+1>=K_n/2-error,
    error=100eta/a+32epsilon*Cedge, Gamma_n>=log3. (1)

A moderate step pays its actual output error AND the following
support addition by NEXT-edge memory. A fast current step starts
with identity interaction and its KL-log7 loss pays the entire
next interaction<=log4, leaving KL/2. Thus(1) has no omitted
support-switch sum, reference-scattering premise or cumulative
finite-prefix error. Discontinuity of the graph selection causes
no difficulty for the finite telescope used below.

## 4. Actual force detection supplies a fixed finite payment outside the terminal set

Put L=log(1/epsilon)>0, A=max|log a_ij| and

    B=L+2A, Rpos=sqrt3*B,
    N=ceil(2048Rpos)+1,
    d=min(1/[4096(N+1)],tauE/1536,1/16)>0.

The physical row-ratio absorber gives ||x_n||<=Rpos for every
produced mean-zero profile. Require epsilon*amax<=tauE/1152.
The finite detector proves: if N consecutive actual forces
g_n=projection(log nu_n) have norm<=d, the FIRST output of that
block already lies in the invariant terminal energy sublevel.
This uses bounded positions to infer velocity, the exact posterior
cycle bound to infer small output V, and W<=8V. It assumes no
wall itinerary or future small-velocity tail.

Consequently, if an actual history avoids that terminal set, every
N-step block beginning at n>=3 has the actual entropy payment

    sum_(t=n)^(n+N-1) K_t>=d^2/72.                (2)

In particular(2) covers every periodic or aperiodic avoiding
history without distinguishing its possible omega-limit set.

## 5. Choose one positive epsilon interval satisfying EVERY condition

All quantities below depend only on the six FIXED positive a_ij.
Take epsilon=exp(-L) and eta=exp(-L^(9/10)). We choose L0 so that
ALL following statements hold for every L>L0:

1. epsilon is below the already PROVED global7/8-curvature range.
2. epsilon<=1 and epsilon*amax<=tauE/1152.
3. ALL star/fork/wall produced-domain coefficient inequalities in
   Section2 of e122ca35 hold for every finite relabeling. Their
   left sides are fixed positive linear/quadratic expressions in
   epsilon tending to zero; every nonzero right side is fixed.
   There are finitely many such inequalities, so one common
   positive range exists. This is not a per-history choice.
4. eta<=a/4 and epsilon*amax^2/amin<eta^2.
5. The FULL actual error in(1) obeys

       100eta/a+32epsilon*Cedge<=d^2/(288N).       (3)

Here is a complete polynomial-versus-exponential justification of
the last requirements. For L>=max(1,2A), set

    CN=4096sqrt3+2,
    cd=min(1/[4096(CN+1)],tauE/1536,1/16)>0.

The exact ceiling bound gives N<=CN*L, and N+1<=(CN+1)*L.
Each term defining d is at least cd/L, so d>=cd/L. Therefore

    d^2/(288N)>=cw*L^-3, cw=cd^2/(288CN)>0.       (4)

For t>=0, exp(t)>=t^4/24, by the nonnegative fourth-order Taylor
lower polynomial. This can also be proved by four elementary
derivative integrations. At t=L^(9/10) and at t=L, respectively,

    L^3*exp(-L^(9/10))<=24L^(-3/5),
    L^3*exp(-L)<=24/L.

Both right sides tend to zero. Thus(3) follows for ALL sufficiently
large L, not merely along a selected subsequence. The active-tree
condition in4 is equally uniform: its log is
log(amax^2/amin)-L+2L^(9/10), which tends to minus infinity since
L^(-1/10) tends to zero. The eta bound in4 is immediate as well.
Combining these eventual conditions with1--3 gives one finite L0.

Define epsilon0=exp(-L0)>0, reducing it if necessary to be<1.
EVERY0<epsilon<epsilon0 has L>L0 and simultaneously meets all
requirements, with eta,N,d chosen once for this kernel. No small
parameter depends on the trajectory, a stopping time or the targets'
common scale. In particular the fixed positive per-step error has
not been discarded in an infinite sum.

## 6. Finite entry follows by a bounded-below block descent

Fix ANY kernel in that common epsilon interval and ANY positive
cumulative initial pair. Suppose for contradiction its actual tail
never enters the terminal set after n=3. Split that tail into
consecutive N-step blocks. Summing(1) on a block and using(2),(3)
gives

    Gamma_start-Gamma_end
       >=d^2/144-N*error>=d^2/288>0.              (5)

After k such blocks Gamma has decreased by at least k*d^2/288,
contradicting its fixed lower bound log3. Therefore the actual pair
enters the invariant terminal sublevel at a finite time. Neither
the time nor the initial storage must be uniformly bounded over
all starts. This is the actual all-pairs finite-entry conclusion,
not a supplied hypothesis.

The terminal proof now gives force-square summability and entire
tail convergence. The strictly convex coercive V has one stationary
point xstar; compactness of the actual terminal tail and g_n->0
show every mean-zero cumulative profile tends to that SAME xstar.
Thus all initial pairs converge in every fixed projective anchor.
At xstar the raw column marginal is exactly1, so the ordinary
uniform-target map fixes qstar=exp(xstar) literally, not only
projectively.

## 7. Literal original start, positive factors and BOTH original margins

For the original input K_epsilon and auxiliary v0>0, use the exact
deterministic cumulative seed

    Q0_j=1/v0_j, Q1_j=1.

The actual original-to-cumulative identities prove that its auxiliary
at original time n is Q_n+1/Q_n and its matrix from the first update
on is the physical scaled output at the corresponding bare input.
All divisions remain positive. The first finite outputs do not alter
the limit. Common target scale C/3 cancels from the column recurrence,
so Section6 applies without renormalizing the original input or start.

Normalized bare profiles tend to qstar, because their mean-zero logs
are x_n+v_n and both x_n->xstar and v_n->0. The physical matrix
output is homogeneous of degree zero in that bare profile. Its
continuous limit is exactly

    Mstar_ij=(C/3)*K_epsilon,ij*qstar_j/(K_epsilon*qstar)_i.

Set alpha_i=(C/3)/(K_epsilon*qstar)_i>0 and beta_j=qstar_j>0.
The row marginals equal C/3 by direct summation. The stationary
equation for V says each raw column posterior sum at qstar is1,
so the column marginals also equal C/3. The SAME original kernel,
auxiliary, common target total and positive factors are retained.
No hypothetical orbit initialization, literal periodic scaling or
limit factor is assumed.

## 8. Status and boundaries of the theorem

This proves the qualitative all-positive-start theorem stated in
Section1 once the source-pinned combined proof receives its full
independent gates. The chain contains actual all-step switch payment,
actual finite force detection and actual terminal entry; it no longer
has an unproved work/entry/eventual-velocity premise.

For sufficiently small epsilon these matrices have rank3 by
det K_epsilon->det I=1. Their contrast is unbounded: the diagonal
cross-ratio at any two labels is1/(epsilon^2*a_ij*a_ji). No uniform
small-contrast assumption underlies this result. The proof covers
arbitrary FIXED positive six-tuples, including nonsymmetric ones;
it does not cover coefficient arrays degenerating with epsilon or
arbitrary unequal row/column targets.

The theorem is analytic at this handoff. Full physical Lean binding
of the new curvature/switch/detector chain remains PENDING; the
already closed unrelated calibration and rank-two formal packages
are unchanged. No numerical epsilon0, interval certificate, production
program theorem, unrestricted positive3x3 convergence or result for
all3xn/mx3 is claimed. No code, arithmetic control, numerical
trajectory, interval evaluation, compiler or solver was run by Agent2.
