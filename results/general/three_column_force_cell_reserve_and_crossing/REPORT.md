# Extra three-column damping and a guarded crossing step

Three complete actual-history proofs strengthen the
[six-force-cell work theorem](../three_column_force_cell_work/REPORT.md)
for EVERY positive finite m-by-3 kernel and arbitrary positive
equal-total targets. They preserve its six fixed kinetic functions,
actual marginals and original history. All three independent
mathematical review chains pass for each proof.

They do not control every switch or prove unrestricted convergence.
The full cumulative excursion problem remains open.

## The third target mass pays additional entropy

Commonly normalize both original targets to probabilities r,c and
put alpha=min c>0. On an actual positive-to-negative force edge a->b,
the sharper binary target-mass bound is

    w_ab<=(c_a+c_b)/4=(1-c_third)/4.

For beta=1/4 and q_w(t)=max(t,0)^2/8-w*t^2/2, the exact minimum is

    q_w(t)-q_w(t-d)>=w*(beta-w)*d^2/(2*beta), d>=0.

Thus the published next-admissible branch damping satisfies
`D_sigma>=alpha*Jeff(c,p_next)/2`. Splitting that SAME damping,
`Dhat=D_sigma-alpha*Jeff/2>=0`, gives the exact identity

    Delta E_sigma=-(1+alpha)*Jeff_next/2-DP-Dhat.

For uniform column targets the Jeffreys coefficient is2/3, with
the same energy functions and without a small-velocity assumption.
The [complete154-line reserve proof](../../../proofs/general/three_column_force_cell_reserve_and_crossing/THIRD_TARGET_RESERVE.md)
retains all zero-force and velocity-sign cases. The reserve is
counted once inside the existing damping.

The selected-energy switching charge S is unchanged. The exact
canonical transport over any honest finite block becomes

    sum T=sum S-(alpha/2)*sum Jeff_next-sum Dhat+R_end-R_start,
    abs(R_end-R_start)<=5V^2/8.

No bound on sum S follows from this identity.

## A weak crossing can retain its old energy under observed guards

Let i be the old branch center with sign tau, j the crossing vertex
and k the staying opposite vertex. At the NEXT actual marginal put
f=p-c and h=log(p/c). Suppose

    tau*f_i>0, tau*f_j>=0, tau*f_k<0,
    |f_j|/|f_i|<=c_j/(c_i+c_k),
    tau*(v_i-v_j)>=tau*(h_i-h_j)/2.

The force-fraction guard derives both a positive wrong-edge gap
`d_w=tau*(h_i-h_j)` and the actual inflated shared-edge coefficient
bound `w_shared<=1/4`. The wrong-edge coefficient is retained with
its negative sign. The velocity guard then proves its damping is
at least `d_w^2/32`. The SAME old energy branch therefore satisfies

    Delta E_old<=-Jeff_next/2-DP-d_w^2/32.

The [complete155-line crossing proof](../../../proofs/general/three_column_force_cell_reserve_and_crossing/GUARDED_CROSSING.md)
covers both center signs, all label permutations and a zero crossing
force. For uniform c the force-fraction guard is `|f_j|<=|f_i|/2`.
No independent binary trajectory or component target is introduced.

These are OBSERVED one-step guards. They are not asserted for every
crossing. The admissible-tree alpha reserve is not imported into this
signed retained tree. A global policy must verify a valid step estimate
or pay the actual branch change; no such unconditional policy is proved.

## The force-fraction condition extends to a whole ordered crossing region

The [complete162-line ordered-crossing proof](../../../proofs/general/three_column_force_cell_reserve_and_crossing/ORDERED_CROSSING.md)
replaces the force-fraction guard above by the observed raw-force order

    d_w=tau*(h_i-h_j)>=0.

Merge the SAME-sign labels' target masses into `M=c_i+c_j`. Both
center signs then give the full retained-flow bound
`d_s>=4*|f_k|`, hence the retained shared weight is at most1/4.
No false individual-endpoint flow bound is assumed. The current
velocity guard `t_w>=d_w/2` is still required. Under these observed
conditions the SAME old branch again pays

    Delta E_old<=-Jeff_next/2-DP-d_w^2/32.

When `d_w=0`, the wrong-edge force power is handled directly,
without division by the zero gap. For uniform targets, the raw order
allows `|f_j|<=|f_i|`, including equality. The earlier force-fraction
test is an explicit sufficient condition for the strict raw order.
This covers an entire ordered part of the next force cell. It does
not prove that the order or velocity guard is automatic.

## Review, provenance and status

The three primary proofs have four sections each and471 lines in total.
Agent2, Agent3 and Agent4 reviewed each of the two Root proofs; Root,
Agent2 and Agent3 reviewed Agent4's ordered extension. These are nine
full independent mathematical/history review chains. The
[reserve final gates](THIRD_TARGET_FINAL_GATES.json) and
[crossing final chains](GUARDED_FINAL_GATES.json), together with the
[ordered final gates](ORDERED_FINAL_GATES.json), preserve the exact
records. The155-line crossing source has one wording-only clarification; its
[revision record](WORDING_REVISION.json), initial source and initial
full reviews are retained unchanged.

The [verification note](VERIFICATION.md),
[source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[source check](AUTHOR_SOURCE_CHECK.json) and
[manifest](ANALYTIC_SOURCE_MANIFEST.json) bind the final publication.
Author records retain the UTC derivation times and the manifest records
publication time. Period, solver variables/assertions and numerical
precision are inapplicable to these analytic results.

Specialized Lean verification is pending. No program, solver, CAS,
coefficient evaluation, numerical radius, trajectory or compiler run
belongs to this packet. Earlier frozen sources and README are unchanged.
The original unrestricted3x3/3xn/mx3 goal remains active.
