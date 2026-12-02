# An actual turning-vertex branch change pays its switching work

For every positive finite m-by-3 kernel and positive equal-total
original targets, an observed class of actual kinetic-branch changes
pays a fixed positive share of Jeffreys loss and all the same
conditional-information loss. Positive switching work is allowed.
The result controls that work together with its actual damping.

This is an analytic one-step theorem, with three independent full
mathematical/history reviews. It does not prove that every crossing
satisfies its tests or establish unrestricted convergence.

## The actual tests and paid change

Normalize both original targets by their common total to r,c. Use
the actual rank-free variables at any honest step n>=3, with current
centered velocity v and outgoing velocity vplus. At the NEXT actual
intermediate marginal p put f=p-c and h=log(p/c).

Choose distinct labels i,j,k and tau in{+1,-1}. The old fixed kinetic
branch has center i of sign tau, and the new branch center k of sign
-tau. The observed tests are

    tau*f_i>0, tau*f_j>=0, tau*f_k<0,
    tau*(h_i-h_j)>=0,
    tau*vplus_j<=0.

The last condition tests the outgoing velocity of the crossing vertex.
It does not impose the old branch's retained-velocity guard. Both
center signs, every label ordering, equal ordered log forces and a
zero crossing force are covered.

For M=c_i+c_j define fixed data constants

    theta0=1-c_j/(2*M), eta_ij=theta0*(1-theta0/2)>3/8.

With exactly the six fixed kinetic functions from the earlier
[force-cell theorem](../three_column_force_cell_work/REPORT.md), the
literal old-to-new energy change satisfies

    P(uplus)+K_NEW(vplus)-P(u)-K_OLD(v)
        <=-eta_ij*Jeff(c,p)-D_Psi(p,p_current).

The positional potential P is the same finite nonnegative rank-free
Fenchel potential. The conditional divergence has the same NEXT
column weights as the actual physical joint distribution. No inverse
of gradPsi, replacement target, component-generated predecessor or
independent binary trajectory is used.

## The signed switching charge is paid with its damping

Let S=K_NEW(v)-K_OLD(v), using the SAME current velocity in both
terms, and let D_NEW be the true new-admissible branch damping from
the force-cell identity. The theorem gives

    S-D_NEW<=(1/2-eta_ij)*Jeff(c,p).

For uniform three-column targets, eta_ij=15/32, so

    S-D_NEW<=Jeff(c,p)/32.

The original Jeffreys half-loss therefore leaves at least15/32 of
the same Jeffreys loss, together with all the conditional divergence,
after the branch change. S itself is not assumed nonpositive.

The [complete224-line proof](../../../proofs/general/three_column_turning_vertex_handover/PROOF.md)
merges the same-sign target masses to bound the full shared flow.
The outgoing velocity test transfers the old unshared hinge kinetic
to the new one. An all-real scalar minimum pays the remaining shared
work. Four explicit nonnegative remainders give the exact allocation;
the existing damping is counted once.

## Scope and remaining work

The proof retains the SAME original kernel, both original targets,
their common total, arbitrary positive cumulative seeds and the
honest produced prefix. The outgoing and raw-order tests remain
observed hypotheses on that history. Crossings where the outgoing
oriented coordinate remains positive, and crossings reversing the
required raw-force order, are not proved covered. Their actual signed
switching work remains unpaid.

No whole-history selection rule, finite number of uncovered crossings,
future entry, arbitrary all-start convergence or new kernel family is
asserted. This theorem is complementary to the separately frozen
[reserve and retained-crossing estimates](../three_column_force_cell_reserve_and_crossing/REPORT.md).
None of those estimates supplies an automatic global policy.

Root, Agent2 and Agent4 each independently reviewed every complete
proof section and its actual-history binding. The
[final mathematical gates](FINAL_MATH_GATES.json),
[author source record](AUTHOR_SOURCE_RECORD.json),
[source equivalence](PUBLIC_SOURCE_EQUIVALENCE.json),
[publication source check](AUTHOR_SOURCE_CHECK.json),
[verification note](VERIFICATION.md) and
[frozen manifest](ANALYTIC_SOURCE_MANIFEST.json) preserve the exact
proof, receipts and dependencies. Author records retain derivation
time; the manifest records publication time.

Specialized Lean verification is pending. No compiler, solver, CAS,
coefficient evaluation, orbit, numerical radius or interval run belongs
to this result. Period, solver variables/assertions and arithmetic
precision are inapplicable. Earlier frozen packets and README are
unchanged. The unrestricted positive3x3/3xn/mx3 goal remains active.
