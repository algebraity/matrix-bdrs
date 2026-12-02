# The fixed-target quadratic energy increases on valid positive3x3 histories

For every sufficiently large integer `U`, the exact positive matrix

    delta=U^-8, S=2+delta,
    K=[[delta,1,1],[1,delta,1],[1,1,delta]]

with BOTH original target vectors `(S,S,S)` and the rational positive
original auxiliary specified in Section1 of the
[complete proof](../../../proofs/3x3/fixed_target_quadratic_energy_increase/PROOF.md)
has a strict increase in the precise fixed-target QUADRATIC energy

    Q_n=P(u_n)+(1/2)*v_n^T Cc v_n,
    P(u)=Psi(c)+Psi*(u)-c.u, v_n=u_n-u_(n-1).

The increase occurs from the THIRD to FOURTH actual original matrix
outputs, namely `Q5-Q4` in the existing work-proof indexing. In units
of the original common mass, the exact asymptotic statement is

    (Q5-Q4)/log U -> 2/3-(4/9)*log(4099/1024)>0.

The strict sign follows from `exp(3/2)>67/16>4099/1024`, without
numerical logarithms. All original data are rational for integer U.
No particular finite U was evaluated; the theorem gives the entire
sufficiently-large-integer tail.

The proof reconstructs the SAME old potential as conditional information
with FIXED balanced target weights, derives its exact physical formula,
and uses the actual output-ratio velocities with kinetic coefficient
`1/9`. The honest four-step recurrence gives the exact output constant
`4099`. Factoring the difference of squares retains the cancellation
between two kinetic terms of order `(log U)^2`.

This energy differs from the old row Jensen energy and from
`H(p_n)+D_Psi(p_(n-1),p_n)`, whose separate
[increase proof](../entropic_column_energy_increase/REPORT.md) is unchanged.
Every fixed member of the present family nevertheless converges by the
[completed complementary-family theorem](../symmetric_complement_convergence/REPORT.md).
Changing U changes the fixed model and original initialization. There is
no increasing-energy infinite orbit or matrix-nonconvergence claim here.

All three independent FULL six-section/241-line mathematical,
exact-energy and SAME-original-history reviews pass:
[Agent2](AGENT2_ANALYTIC_AUDIT.json), [Agent3](AGENT3_ANALYTIC_AUDIT.json),
and [Agent4](AGENT4_ANALYTIC_AUDIT.json). The final gates and frozen
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) retain the exact proof,
all dependency pins and the unchanged141-file complementary formal packet.
The [author record](SOURCE_RECORD.json) retains its truthful status
before the later independent reviews.

This rules out pointwise decrease of this precise energy as a global
convergence argument. It does not refute eventual slow-step descent,
the invariant terminal, or a compensated cumulative/average-work bound.
General positive3x3/3xn/mx3 convergence remains OPEN. Specialized Lean
verification of this energy-increase proof is pending. No compiler,
solver, SAT/UNSAT query, orbit simulation, interval or numerical
coefficient evaluation was used; periods, variable/assertion counts and
arithmetic precision are not applicable to this manual analytic proof.
