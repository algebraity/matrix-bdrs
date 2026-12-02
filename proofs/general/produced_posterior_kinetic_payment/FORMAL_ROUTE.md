# Formal route: actual produced posterior bounds and kinetic payment

Agent3, 2026-11-17 UTC. COMPLETE route BEFORE specialized Lean code.
The sources are the fully reviewed actual-history papers
[PRODUCED_STATE_POSTERIOR_BOUNDS.md](../two_reversible_row_metrics/PRODUCED_STATE_POSTERIOR_BOUNDS.md),
SHA612c440aa4a5f25d1471f3013812d3df5bfef436294b554818617c1023bd7c26,
and [ACTUAL_FAST_STEP_KINETIC_PAYMENT.md](../two_reversible_row_metrics/ACTUAL_FAST_STEP_KINETIC_PAYMENT.md),
SHAc5628cde6035a318c35697b2df9eedac542325b6a3109542eade0764a762dfa9.
All closed153 terminal-entry files and every earlier freeze remain untouched.

## 1. Scope, namespace and exact physical definitions

Use a separate source family
`lean/general/produced_posterior_kinetic_payment/` and namespace
`BDRS.ProducedPosterior`. Fix `J=Fin3` for both rows and columns.
Every principal physical top has only

    K : J -> J -> real, everyKij>0,
    arbitrary positive initial profiles a,b,

or, for its ORIGINAL specialization, every original auxiliary v>0
and every common target total C>0 with r=c=(C/3,C/3,C/3).
There is NO near-diagonal, contrast, rank, symmetry, diagonal-retention,
small-velocity, convergence, supplied-channel or time-block hypothesis.

Reuse the actual `BDRS.Cycle.rowDen`, `colDen`, `sinkhorn`,
`BDRS.PosteriorOverlap.rowProb` and literal cumulative recurrence.
For raw ones targets define

    S(z)=sinkhorn K ones ones z,
    A(z)_ij=rowProb K z i j,
    nu(z)_j=sum_i A(z)_ij.

All nu and posterior sums here are RAW sums of three probability rows,
not probability columns of total1. From actual positive K,z derive
positive rows/columns, row sums1, total sum nu=3, and

    nu(z)_j=zj*colDen K ones z j,
    S(z)_j=zj/nu(z)_j.                            (1)

Every denominator and log nonzero guard is proved from positivity.
The identity(1) is a finite sum/ring cancellation of the SAME physical
matrix; no arbitrarily selected stochastic map is substituted.

## 2. Derive the entire produced-state window by two actual projections

For any positive input z form the literal matrices and row masses

    A=A(z), m_j=nu(z)_j,
    B_ij=A_ij/m_j, b_i=sum_j B_ij.

Prove B>0 and every column sum B=1 using m_j>0. Consequently its
row masses b_i>0. Also A_ij<=m_j and m_j<=3, derived by positive
finite sum comparisons and total mass3.

For each row i use the exact identity

    b_i=3-sum_j (m_j-A_ij)/m_j.

Every numerator m_j-A_ij is nonnegative and every m_j<=3. Therefore

    sum_j (m_j-A_ij)/m_j
        >=(1/3)*sum_j(m_j-A_ij)=(1/3)*(3-1)=2/3,
    0<b_i<=7/3.                                  (2)

This is a finite positive comparison, not a numeric table or a
singular-value estimate. It holds for every strictly positive3x3 K.

Bind the second projection to the actual SAME S(z). Identity(1) gives

    B_ij=Kij*S(z)_j/rowDen K z i,
    b_i=rowDen K (S(z)) i/rowDen K z i,
    A(S(z))_ij=B_ij/b_i.                          (3)

Prove all three identities by finite sums and positive cancellations.
Do not assert (3) for an independent B or a transposed algorithm.
Equations(2)--(3) and each column sum B=1 imply

    nu(S(z))_j>=sum_i (3/7)*B_ij=3/7.

Its raw total remains3. The other TWO columns each have lower
bound3/7, hence every column is also at most15/7. A literal Fin3
case split or finite erase-sum proof derives this upper bound; no
maximum-attainer premise is retained. The main one-output theorem is

    everypositivez -> forallj,3/7<=nu(S(z))_j<=15/7.              (4)

Thus every actual produced profile is covered at once. Pairwise positive
ratio/log comparisons also give nu_j/nu_k<=5 and
`osc(funj=>log nu_j)<=log5`. This concerns the posterior at S(z),
NOT the possibly very small columns at a later extrapolated bare input.

## 3. Actual harmonic velocity law and trace-growth bound

For arbitrary positive current q and previous p let

    R_j=qj/pj, z_j=qj^2/pj=qj*R_j,
    qnext=S(z), Rnext_j=qnext_j/qj,
    P_ij=A(q)_ij, pj=sum_i P_ij,
    w_i=sum_h P_ih*R_h.

Every w_i>0. Direct finite algebra yields

    w_i=rowDen K z i/rowDen K q i,
    colDen K ones z j=(1/qj)*sum_i P_ij/w_i,
    Rnext_j=1/[sum_i P_ij/w_i].                  (5)

These use the SAME q,p,K and actual positive denominators. The named
p_j in this section is a raw column marginal, distinct from the
previous profile p; the Lean names will distinguish `previous` and
`currentColumnMass` explicitly.

If 0<lo<=R_h<=hi for every h, actual row stochasticity gives
lo<=w_i<=hi. Summing positive reciprocals in(5) gives

    lo/currentColumnMass_j<=Rnext_j
                         <=hi/currentColumnMass_j.             (6)

The generic scalar bounds in(6) are an intermediate comparison only.
For actual produced q, discharge its column bounds with(4).
For example take hi=T=sum_j R_j>0; positive finite sums prove
R_h<=T for every h. Equation(6)'s UPPER comparison, which does
not need a supplied lo, then gives

    Rnext_j<=(7/3)*T,
    Tnext=sum_j Rnext_j<=7*T.                    (7)

One may also choose the literal attained maximum of the three R_j,
derive M<=T, and expose the sharper Tnext<=7M<=7T. No supplied
velocity bound remains in(7). Its only prefix condition is that
the current q is an ordinary produced output. There is no such
bound assumed for the extrapolated z.

## 4. Same endpoint storage, actual KL and exact product identity

For R_j>0 define without a fractional-power calculus dependency

    T(R)=sum_j R_j, P(R)=product_j R_j,
    L(R)=log T(R)-(1/3)*sum_j log R_j.

Bind this EXACTLY to the boundary endpoint storage in the papers:

    J0(R)=T(R)/(P(R))^(1/3), log J0(R)=L(R).      (8)

Real rpow is used in(8); P(R)>0, log_div, log_rpow and log_prod
justify it. We never use any power identity at zero or negative mass.

Reuse the reviewed `BDRS.AuxiliaryLogDrift.relativeEntropy` API.
For positive nu with sum3 let

    Kbare(nu)=relativeEntropy (ones/3) (nu/3)
            =(1/3)*relativeEntropy ones nu
            =-(1/3)*sum_j log nu_j>=0.           (9)

Prove both exact normalization identities and nonnegativity from
positive probability masses, using the existing equal-mass entropy
lemma. This retains all factors of3. There is no new axiom or
unproved entropy definition hidden in the notation.

Similarly, R/T(R)>0 sums to1, and the finite log identities give

    relativeEntropy (ones/3) (R/T(R))=L(R)-log3>=0.

Thus L(R)>=log3, and(8) gives J0(R)>=3 if that corollary is exposed.
No inverse cube root or AM-GM equality premise is needed.

At the actual bare input z of Section3, identity(1) proves

    Rnext_j/R_j=1/nu(z)_j,
    log(P(Rnext)/P(R))=-sum_j log nu(z)_j=3*Kbare(nu(z)),
    P(Rnext)/P(R)=exp(3*Kbare(nu(z))).           (10)

All terms and both products are strictly positive, so the log and
exp steps are guarded. Equation(10) is a one-step SAME-input law,
not a periodic product identity or a period exclusion.

Expanding L with(10) gives the exact work law

    L(R)-L(Rnext)=Kbare(nu(z))-log(Tnext/T).      (11)

For every actual produced current q, (7) and monotonicity of positive
logarithms then derive the main physical kinetic payment

    L(R)-L(Rnext)>=Kbare(nu(z))-log7.             (12)

In particular Kbare>=log7+eta, eta>0, implies actual loss at least eta.
This is not a claim that(12)'s right side is always nonnegative.
The universal produced-column window and possibly tiny bare columns
remain distinct throughout the proof.

## 5. Honest cumulative indices and arbitrary positive pair starts

Use the frozen literal constructor

    Q=BDRS.ProjectiveReduction.recurrence K ones ones a b,
    Q0=a>0, Q1=b>0,
    Q(k+2)=S(extrap Q k), extrap Q k=Q(k+1)^2/Qk.

Its positivity and recurrence identities are already kernel proved.
A first intermediate theorem may quantify Q with those explicit
identities, but the actual constructor client MUST discharge them.
No convergence or scalar dynamics premise is supplied.

Avoid natural subtraction internally by defining

    velocity(Q,k)=Q(k+1)/Qk, bare(Q,k)=extrap Q k.

The exact index correspondence is:

    internal k      paper n=k+1       original iteration time k
    Q(k+1)          Qn                current cumulative profile
    Qk              Q(n-1)            previous cumulative profile
    velocity k      Rn                actual original auxiliary
    bare k          zn                actual next bare input

Q(k+1) is an ordinary produced output when k>=1, equivalently paper
n>=2. Therefore the constructed-history main theorem can be stated
for every k>=1, or without a lower-bound premise by explicitly using
velocity(k+1), velocity(k+2) and bare(k+1) for every k>=0.
It must NOT silently claim(7) or(12) at arbitrary initial k=0.
The product law(10) itself holds already at k=0.

At every Q(k+2), the entire produced window(4) holds. At current and
previous simultaneously it holds from internal k>=2 (paper n>=3).
These concrete prefixes, arbitrary initial profiles and the same
fixed K are part of the required final source statement.

## 6. SAME-original uniform targets and literal auxiliary specialization

For K>0, C>0 and arbitrary positive ORIGINAL auxiliary v define

    r=c=(C/3,C/3,C/3),
    Q=recurrence K r c (1/v) ones.

The frozen `original_has_recurrence` and its actual proof give positivity,
exact r/c recurrence and seed(K,Q)=(K,v). Common target scaling cancels
in the actual column map: colDen(K,lambda*r,z)=lambda*colDen(K,r,z),
so S_(K,lambda*r,lambda*c)=S_(K,r,c) for lambda=C/3!=0.
Prove/reuse this elementary finite-sum identity without editing any
closed source or importing a special near-diagonal dynamics premise.
Thus the SAME Q also satisfies the raw-ones recurrence used above.

Write original state_t=(bdrsStep r c)^[t](K,v), with auxiliary u_t.
`R3_orbit`, the actual seed identity, and the time0 case prove

    u_t=Q(t+1)/Qt=velocity(Q,t) for EVERY t>=0.    (13)

Every original matrix/auxiliary is positive; use the explicit positive
scaled-output formula for t>=1 and the original input for t=0.
Consequently(12) applies to the literal ORIGINAL auxiliary from
original time t>=1. Equivalently, for every k>=0 it compares u_(k+1)
and u_(k+2), not necessarily u0 and u1.

Bind its entropy to the same actual original state, not just a chosen
cumulative curve. With the reviewed existing definition

    m_t=auxiliaryMass(state_t.matrix,r,u_t),

`auxiliaryMass_original_ratio` and(10),(13) derive for every coordinate

    m_t,j=(C/3)*nu(bare(Q,t))_j.

Hence exact common-total normalization gives

    relativeEntropy c m_t/C=Kbare(nu(bare(Q,t))). (14)

Alternatively, the frozen `original_step_log_gain` gives the same
identity after expanding logMean at uniform c. The final source must
prove this equality using guarded literal definitions and the SAME
time indices; it cannot merely cite similarity of the two entropies.

The principal ORIGINAL top has only hK>0,hC>0,hv>0. For every k>=0,
its actual state at time k+1 satisfies

    L(u_(k+1))-L(u_(k+2))
      >=relativeEntropy c m_(k+1)/C-log7.         (15)

Its threshold corollary retains only the explicit finite inequality
on that step's actual entropy. There is no condition on rank, contrast,
near-identity geometry, a supplied cumulative history or asymptotic
regularity. No convergence or matrix limit is asserted by(15).

## 7. Useful finite corollaries and the explicitly unclosed charge

The following elementary consequences of the same actual law are
within the intended package once the core tops close:

* Every positive bare nu has each component<=3. Finite three-coordinate
  log comparisons give

      osc(log nu)<=3*Kbare(nu)+3log3.

  Actual log-velocity change is minus lognu up to a common mean, so(12)
  yields loss>=osc(velocity-log CHANGE)/3-log21. This concerns force/
  change, not incoming velocity diameter. Pairwise differences and the
  existing Oscillation API avoid any unproved maximum-attainer field.
* For ANY coordinate j, positivity of the other two columns and nu<=3
  gives Kbare>=-(log nu_j)/3-(2/3)log3. Thus
  nu_j<=exp(-3eta)/3087 implies loss>=eta, with3087=9*7^3.
  All logarithmic constants and signs are exact; no numeric evaluation.
* On any finite block starting at a produced current, summing actual
  signed decreases telescopes. With F={indices:Kbare>log7},

      sum_F(Kbare-log7)<=L_start-log3
                   +sum_notF max(0,L_next-L_current).

  Prove the finite telescope by induction on block length if simpler
  than an interval-sum API. Keep EVERY possible nonfast increase in
  the right side. No infinite budget is obtained by discarding it.

The optional sharper constant77/15, all-shape unequal-target variant,
near-diagonal3/14 retention, and Euclidean1-Lipschitz endpoint extension
are separate possible leaves, not required for the main closure.
Do not label those optional source claims formal unless implemented.
No time-persistent tree, complete collision itinerary, eventual slow
entry, summability or unrestricted3x3 convergence follows here.

## 8. Installed primary APIs and the implementation order

The following actual local source/types were read BEFORE this route:

* `Cycle.lean`: rowDen/colDen/sinkhorn and their positivity;
  `PosteriorOverlap.lean`: rowProb, positivity and exact row sums.
* `ProjectiveReduction.lean`: recurrence, recurrence_relation,
  recurrence_positive, original_has_recurrence and R3_orbit. The latter
  displays auxiliary Q(n+2)/Q(n+1) after n+1 original steps.
* `AuxiliaryLogGain.lean`: relativeEntropy, equal-mass nonnegativity,
  auxiliaryMass, actual auxiliaryMass_original_ratio and
  original_step_log_gain. These are the existing verified KL interfaces;
  they carry no convergence premise.
* Installed Mathlib Log.Basic: Real.log_mul, log_div with nonzero
  hypotheses, monotonicity of positive log, log_prod and exp_log;
  Log.Basic log_le_sub_one_of_pos is available for an elementary
  direct proof if needed. Pow.Real: log_rpow requires a strictly
  positive real base, supplied by the finite product positivity.
* Finset positive sums, single_le_sum, sum/prod division distribution,
  finite Fin3 case splits, Finset range induction, and Oscillation's
  difference_le_osc/osc_le/osc_congr. None requires a global dynamical
  or generic stability theorem.

A suitable dependency sequence is a literal posterior/projection-window
module, actual harmonic response, entropy/kinetic scalar algebra,
constructed cumulative-history clients, SAME-original bridge/payment,
and finite force/rare-column/ledger corollaries. Exact file boundaries
may follow elaboration needs; all required physical fields are derived.
No specialized Lean source is written until root/A2/A4 full route gates.

## 9. Verification and preserved scope

Before implementation, pin the two analytic sources, this route,
the inspected existing KL/recurrence API sources and installed Mathlib
types in an author review receipt. Seek independent FULL mathematical
and installed-API gates from root/A2/A4. No new compiler now.

After implementation, require complete independent body reviews,
exact custom dependency closure/driver/import/top source freeze,
standard-three-axiom checks, and two independent whole-closure
empty-project-cache builds. Every old153/132/20/26 pin remains exact.
New auxiliary-log imports may add pre-existing verified sources to this
closure; record their hashes/imports rather than treating an old object
cache as source evidence. All top logical premises must be visible.

There are no production Python imports, interval recipes, certificate
PASSeS, runtime statuses or numerical constants as proof axioms.
The finished package would certify the stated universal actual step
laws and prefix/original links, not whole-history convergence. User's
unrestricted positive3x3 problem remains OPEN and ACTIVE. No README,
public root report or frozen package is edited by this route author.
