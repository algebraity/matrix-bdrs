# An explicit outgoing charge in the actual three-column handover

The actual old-to-new force-cell handover has a finite bound for every
outgoing velocity sign. For every positive finite m-by-3 kernel and
positive equal-total targets, it retains the same intermediate marginal,
conditional-information loss, centered velocity and six fixed kinetic
branches. The remaining charge includes a mixed velocity product.

This is an analytic accounting result. It does not establish an
all-history branch policy or unrestricted convergence. All three
independent mathematical/history reviews pass; specialized Lean is pending.

## The all-sign actual bound

Use the same observed raw-force order as the
[turning-vertex handover theorem](../three_column_turning_vertex_handover/REPORT.md).
At an honest step n>=3, let the old branch have center i of sign tau
and the new branch center k of sign -tau. At the NEXT actual marginal
require

    tau*f_i>0, tau*f_j>=0, tau*f_k<0,
    tau*(h_i-h_j)>=0,
    f=p_next-c, h=log(p_next/c), tau in{+1,-1}.

The outgoing velocity is vplus. Put

    x=tau*vplus_j, X=max(x,0), r=tau*(vplus_i-vplus_k),
    F_j=|f_j|,
    eta=[1-c_j/(2*(c_i+c_j))]*[1/2+c_j/(4*(c_i+c_j))]>3/8,
    C(r,x)=(3/8)*max(r,0)*X+(9/32)*X^2.

The [complete168-line proof](../../../proofs/general/three_column_outgoing_handover_mixed_reserve/PROOF.md)
establishes the literal old-to-new energy inequality

    Delta E_handover
       <=-eta*Jeff(c,p_next)-DP+C(r,x)+(3/2)*F_j*X,
    DP=D_Psi(p_next,p_current)>=0.

Equivalently the SAME actual switch charge and new-admissible damping obey

    S-D_NEW<=(1/2-eta)*Jeff+C(r,x)+(3/2)*F_j*X.

At x<=0 all outgoing charges vanish, recovering the fully paid turning
case. For uniform targets eta=15/32. At x>0 the mixed r-positive times
X term is retained; no unsupported bound by X squared alone is used.
The finite scalar estimate follows from four explicit hinge regimes.

## A positive-force phase pays one charge with actual kinetic decrease

For uniform column targets and tau=+1, the ordered NEXT forces give
p_i>=p_j>=1/3 and p_k<1/3. Exact three-coordinate algebra proves

    g_j>=3*F_j,
    (3/2)*F_j*X
       <=[(max(v_j,0))^2-(max(vplus_j,0))^2]/4.

Thus the force-times-velocity term is paid by a genuine decrease of
the same coordinate's positive-part kinetic energy. Over a contiguous
block with the same ordered positive-force conditions this telescopes
with bounded endpoints, without a duration allowance.

On that block r decreases by the positive log gap D and x decreases
by g_j>=0. The function C is consequently nonincreasing along its
actual velocity states. This is an endpoint fact. It does not bound
the sum of C at repeated handovers, and it does not remove a new
phase-entry cost. Those entries remain the cumulative research problem.

For uniform tau=-1, the exact target entropy clock instead gives only

    x_next-x_old=g_j=h_j+KL(c||p_next)<=KL(c||p_next).

The proof retains this possible increase. It supplies no reflected
positive-phase monotonicity argument and no free entropy compensation.

## Original scope, review and remaining work

The common normalization of both original targets preserves the
literal recurrence. Arbitrary positive cumulative seeds, the same
original kernel and honest n>=3 prefix are retained. The potential
and NEXT-weighted conditional divergence are rank-free; no inverse
of gradPsi or fabricated component predecessor is introduced.

The raw-order test remains observed. Force-order reversals, repeated
phase entries and the total signed S-D budget remain unpaid. Neither
the monotone mixed function nor a bounded state space supplies that
missing sum. No new convergence family or future-entry claim follows.

Root, Agent2 and Agent3 independently reviewed the complete proof.
The [final gates](ANALYTIC_FINAL_GATES.json),
[source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[author record](AUTHOR_SOURCE_RECORD.json),
[direct dependencies](DIRECT_DEPENDENCIES.json),
[verification note](VERIFICATION.md),
[source check](AUTHOR_SOURCE_CHECK.json) and
[frozen manifest](ANALYTIC_SOURCE_MANIFEST.json) preserve the exact files.

No solver, CAS, coefficient evaluation, trajectory, numerical radius,
interval arithmetic or compiler belongs to this result. Precision,
period and solver-variable/assertion counts are inapplicable. Author
records retain derivation time and the manifest records publication
time. Earlier frozen packets and README remain unchanged. The original
unrestricted positive3x3/3xn/mx3 goal remains active.
