# Formal addendum: the explicit analytic diagonal entry theorem

Agent3, 2026-11-17 UTC. Complete route BEFORE any Lean implementation
of the new analytic-entry layer. Its source is
[EXPLICIT_DIAGONAL_ENTRY.md](EXPLICIT_DIAGONAL_ENTRY.md),
SHA `d15103ed513b1eb24a98ffabaa8aba122da25a397770ea427fdb0af155ea30f3`.
The actual local/signed foundation follows the fully reviewed
[354f8ee5 route](FORMAL_TERMINAL_ENTRY_ROUTE.md), unchanged.
The quantitative source uses the corrected
[cofactor proof](COFACTOR_DERIVATIVE_ROUTE.md), SHA `16f498ee`, and
[base monotonicity proof](VERTEX_STATE_ENCLOSURE.md), SHA `213c79de`.
No old source, production graph, candidate record or frozen theorem is changed.

This addendum can close a literal positive GLOBAL parameter box analytically.
It does not turn any earlier INCONCLUSIVE run into PASS. Production Python
438dc and any successor graph remain distinct from the new Lean proof.

## 1. Actual theorem and fixed coordinate conventions

Retain exactly TerminalCalibration.kernel, raw ones weights, actual uniform
original targets C/3, anchor2, CURRENT/PREVIOUS signed state(x,e,y,f),
TerminalSignedGeometry.signedStep, and the same terminal interval

    I=[10000/10001,10001/10000].

Define the exact real rational cap

    globalDelta=1/16777216=2^(-24).

The primary final theorem quantifies every real d with
0<=d_i<=globalDelta, every C>0, and every positive ORIGINAL auxiliary v.
It concludes positive factors a,b, convergence of the SAME ORIGINAL matrix
iteration from(kernel(d),v), and BOTH original uniform target margins C/3.
It has no factorization, local norm, entry, cover, scalar convergence,
energy-budget or interval-checker premise.

The exact quantitative entry statements are:

* Every actual signed state in B_delta reaches terminalValues after320
  signed updates, for all independent0<=d_i<=delta<=globalDelta.
* Every encoded log pair reaches terminalValues after322 signed updates,
  by the already derived TWO-step global absorber.

These are projective pair-update bounds. Original matrix reconstruction
has its established n+1 indexing; do not call322 an observed first hitting
time or an assertion that a matrix is already exactly balanced at finite time.
The final whole-history matrix limit uses R1_original and drops finite prefixes.

## 2. Reuse and discharge the literal local/signed foundation

The first required closure is the actual354f local/signed chain, including:

    actual_local_basin,
    physical_profile_box_invariant,
    actual_profile_local_attraction,
    signedStep_encode and its iterate identity,
    actual_two_step_absorption,
    original_uniform_converges_of_entry.

Some foundation modules were incrementally compiled when this route was written;
the remaining signed/original wrappers are part of the SAME required final
closure. Their existence is not assumed from the analytic paper. Each must
actually elaborate, have its physical premises discharged and pass source/cold
gates in the final package.

The local theorem derives the literal delta0=1/32768 cap, log-basin invariance
and two-step15/16 contraction. Since globalDelta<delta0, it applies to every d
in this new box. The exact chart and eta update retain both signed residuals,
all three independent diagonal entries and all source boundaries.

The completion helper retains an explicit all-pairs signed-entry property.
This NEW layer must prove it, with fixed witness N=322; it may not leave that
property as a final hypothesis. No semantic interval cover is necessary for this
analytic route. The separate finite-cover interface and production-verifier
binding remain pending until independently implemented and instantiated.

## 3. Literal positive base quotient and its two monotonicities

Define the reference response from the ACTUAL zero-parameter signed map:

    F(x,y)=signedStep(0)(x,0,y,0)_0, x>0,y>0,
    a=y/x^2, b=2(y+1)/(x+1)^2.

Derive the bare-input identity from the signed definitions. Define

    N(a,b)=120a^2+564ab+888a+363b^2+888b+444,
    D(a,b)=444a^2+888ab+888a+363b^2+564b+120.

First prove an actual positive-input quotient identity: at bare(a,b,1),
the three row masses are a+(11/2)b+10, (11/2)(a+b+1),
10a+(11/2)b+1. Positive denominators and finite common-denominator
multiplication show D0/D2=N/D. The scalar F identity follows. Every denominator
guard is derived from x,y,a,b>0 and base positivity.

Use exact finite algebra, not a numeric table or an asserted surrogate function.
Prove N-D=324(1-a)(1+a+b), and the two reciprocal substitution identities.
They derive F(1/x,1/y)=1/F(x,y) on the positive quadrant.

Derive the two actual monotonicities. It is sufficient to formalize the L
formula for the literal base three rows, rather than a new arbitrary-row
cofactor theorem. At positive bare(a,b,1), let

    L=sum_(three unordered row pairs)
          A_il^2/[2 D2^2 m_i^2 m_l^2] >0.

The finite base minors have M01=A/2, eta=0 and A!=0. Ordinary finite
quotient differentiation and exact rational algebra prove

    partial_a X0=-L*(b+2), partial_b X0=L*(a-1).

Chain to F in x,y. With s0=(x+1)/2,t0=(y+1)/2, the already reviewed
ordinary identities specialize to

    F_x/L=a*b*(2/x-1/s0)+4*a/x+b/s0 >0,
    F_y/L=-(1/2)/(s0^2*x^2)-2/x^2-1/(2*s0^2)<0.

Here2/x-1/s0=1/(x*s0)>0. Derive differentiability from the actual rational
definitions before using these derivatives. The installed scalar MVT on
positive intervals gives increasing-in-current and decreasing-in-previous
comparisons. The route imports neither perturbed monotonicity nor a general
rational vertex rule. Consequently for U>=1 and x,y in[1/U,U],

    1/Phi(U)<=F(x,y)<=Phi(U), Phi(U)=F(U,1/U).

The lower bound uses the proved reciprocal identity. Only the base physical
map is compared; the actual residual/parameter errors are paid in Section5.

## 4. Finite polynomial proof of the global Phi contraction

For U>=1, the bare variables are a=U^-3 and b=2/[U(U+1)]. Define H,G by
the exact coefficient lists in d15103ed. Avoid a general polynomial library
if direct real polynomial expressions and ring identities are smaller.

Prove separately

    D(a,b)*U^6*(U+1)^2=H(U),
    U*H(U)-N(a,b)*U^6*(U+1)^2=(U-1)*G(U).

These finite identities use positive U,U+1, not a formal division algorithm.
All H coefficients are positive and U>=1, hence H>0. Derive

    U-Phi(U)=(U-1)*G(U)/H(U).

Prove the exact nonnegative decomposition

    10G-H=(U-1)*(1080U^7+1512U^5+3132U^3
                         +540U+1188U(U+1))+216U^5+756.

It is strictly positive for U>=1. Thus G/H>=1/10, and

    1<=Phi(U)<=1+(9/10)(U-1).

The lower sign uses N-D and a<=1, not a presumed fixed-point comparison.
At U=1 both sides retain equality without division by U-1. All coefficient
identities must be kernel-proved by finite algebra; an external checker can be
an independent control, never a premise of this lemma.

## 5. Derive and pay the full residual and independent-parameter allowance

For1<=U<=10 and a FULL signed state with x,y in[1/U,U], |e|,|f|<=delta,
prove s0,t0>=11/20 and, since delta<=globalDelta<1/2,

    1-2delta<=s/s0,t/t0<=1+2delta.

The actual z0 is unchanged. The z1 ratio to its zero-residual value lies in
[1/beta,beta], beta=(1+2delta)/(1-2delta)^2. The needed lower comparison
reduces exactly to1>=1-4delta^2. z2=1 also lies within those relative bounds.

Prove two elementary positive finite-sum comparison lemmas:

1. If bare positive inputs differ componentwise by a factor at most beta,
   their positive row masses and reciprocal column sums do too; the D0/D2
   quotient differs by at most beta^2.
2. If Kbase<=kernel(d)<=(1+delta)Kbase entrywise, the actual SAME-input
   quotient lies in[(1+delta)^-2 Xbase,(1+delta)^2 Xbase]. This is the
   previously reviewed positive row-mass/column-sum argument, now proved in Lean.

Their combination, and Section3's entire base range, derive

    1/[chi*Phi(U)]<=Xd<=chi*Phi(U),
    chi=(1+delta)^2*(1+2delta)^2/(1-2delta)^4.

Retain the actual global Ed bound[-delta,delta]. No residual or uncertain
parameter is evaluated at zero in the ACTUAL map. No conditional all-input
relative bound is left as a field in the final physical theorem.

For0<=delta<=delta0, prove the exact cleared difference

    (1+16delta)(1-2delta)^4-(1+delta)^2(1+2delta)^2
      =delta*(2-117delta+340delta^2-500delta^3+256delta^4).

Using delta<=delta0<1/1000, nonnegative squares/fourth powers and the bound
on delta^3, the bracket is positive. Thus chi<=1+16delta. At globalDelta,
exact rational arithmetic gives16delta<1/1000000 and
(9/10)(1+16delta)<91/100. Therefore the SAME actual X satisfies

    1/[1+b(U-1)+c]<=Xd<=1+b(U-1)+c,
    b=91/100, c=1/1000000.

All inverse comparisons have positive denominators. This whole-state inequality
is independent of a production interval program and includes every d_i separately.

## 6. Nested TWO-step envelopes and exact finite time

Define W0=9, W_(k+1)=b W_k+c, U_k=1+W_k. Prove the closed form

    W_k=1/90000+(9-1/90000)*b^k.

It gives1/90000<=W_k<=9 and U_(k+1)<=U_k. Define B(U,delta) as the
FULL signed box with x,y in[1/U,U] and e,f in[-delta,delta].

One actual update from B(U_k,delta) puts its new current in the U_(k+1)
interval and copies the old current. Because the new interval is nested in
the old one, that first pair still lies in B(U_k,delta). Apply the SAME
bound a second time. Its new current and previous now BOTH lie in the new
interval. Prove

    MapsTo ((signedStep d)^[2]) B(U_k,delta) B(U_(k+1),delta).

Then induct on k, using actual iterate-add identities, to obtain the320-step
statement. This does not iterate a surrogate kernel, assume scalar decay
or merge current and previous before TWO updates.

For k=160 prove the finite rational estimates

    b^4=68574961/100000000<7/10,
    b^8<1/2, b^160<1/2^20,
    W160<9/2^20+1/90000<1/50000.

Power monotonicity and `(b^8)^20=b^160` avoid evaluating a long decimal.
The last comparison is exactly9*112500<2^20 together with
1/112500+1/90000=1/50000. All powers and inequalities are kernel-checked.
Since U160<T, both x,y lie strictly inside I. From
1/(1+w)>=1-w for w>=0 derive |x-1|,|y-1|<=W160. Then

    |s-1|,|t-1|<1/100000+1/1000000=11/1000000
                                      <1/10001=1-1/T.

This is also less than T-1. Thus all FOUR terminal values are strictly in I,
including the e/f residual effects. No exact balance is asserted at step320.

## 7. Discharge the entry premise and restore SAME-original convergence

The source B_delta equals B(U0,delta). Section6 proves terminalValues of
signedStep^[320] for every point in it. The existing actual two-step absorber
places signedStep^[2](encode p) there for EVERY log pair p. Iteration addition
proves terminalValues of signedStep^[322](encode p), with the SAME fixed d.

Supply this explicit N=322 witness to the actual original completion helper.
The helper's entry hypothesis is now discharged, not retained in the final top.
Uniform target cancellation is already proved at the actual Sinkhorn level;
use C>0 and the literal original_has_recurrence/R1 history to retain the SAME
kernel(d), original v and both ORIGINAL C/3 margins.

The main final theorem is unconditional within its declared literal matrix and
target class. Its first gate is actual all-start convergence for every independent
d_i in[0,globalDelta], not just a correlated diagonal perturbation.

Optional direct corollary: for d_i=epsilon,0<epsilon<=globalDelta, exact finite
algebra gives det kernel=epsilon*(33/2+epsilon)*(epsilon-9)!=0, hence ordinary
rank3. Equal row/column sums give the C=1 balanced matrix
kernel/[3*(33/2+epsilon)]. The 2x2 cross-ratio gives Gamma>=400/9. These
literal structure identities may be a separate small leaf and must not delay
the complete independent-box original theorem.

## 8. Verification, preserved versions and pending interfaces

Use separate new analytic-entry modules appended to the actual local/signed
chain. Before writing these new modules, require full source-pinned mathematical
and installed-API gates on this addendum and d15103ed. One compiler at a time;
then full-body independent reviews, exact complete-closure freeze, standard
axiom reports and two independent canonical empty-project-cache rebuilds.
Every old132/20/26 pinned source remains unchanged.

No new source import, interval evaluation, trajectory, solver or arithmetic
control is executed by this route. The existing production graphs, runtime
recipes and INCONCLUSIVE outcomes retain their historical meanings. A complete
formal analytic entry proof is neither a production interval PASS nor a theorem
that the Python checker has a kernel-verified implementation.

If the full chain closes, the explicit independent GLOBAL box globalDelta is a
new analytic/formal radius, while delta0 remains the larger LOCAL cap only.
Without the full new source/cold gates, keep this as the implementation target.
The unrestricted positive full-rank-three problem remains open; no README or
public status update is made by this route's author.
