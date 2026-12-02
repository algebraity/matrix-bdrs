# Coercive kinetic payment across the directed-path scattering history

The literal nonnegative path matrix

    K = [[1,1,0],[0,1,1],[0,0,1]]

has an amplitude-independent coarse scattering bound. Let Q be its
actual positive cumulative-column history and, at a produced time l>=2,
write R_l=(r_l,h_l,k_l)=Q_l/Q_(l-1), q_l=Q_l,2/Q_l,0 and

    L_l = log(r_l+h_l+k_l) - (log r_l+log h_l+log k_l)/3.

If r_l<=h_l<=k_l and q_l<=q0, then its established finite outgoing
velocity limit satisfies

    L_out <= (31/32)*L_l + Cstar,
    q0 = a0^3/48, a0 = 1/(9*28^6).

Cstar is one explicit finite constant defined in Section5 of the
[complete endpoint proof](../../../proofs/3x3/directed_path_coercive_scattering/PROOF.md).
It depends on these fixed support cutoffs, independently of incoming
position, velocity amplitude, collision depth and duration. Its value
was not evaluated or claimed practical. Taking an actual incoming-quiet
two-sided complete-collision limit gives the same endpoint inequality.
This pays at least L_in/32-Cstar, and therefore pays all sufficiently
large incoming kinetic amplitudes.

The ordinary response is unchanged when both original targets are C/3
for arbitrary C>0. The estimate concerns actual generated histories with
the displayed ordered, produced, quiet-start hypotheses. It does not
assert that every arbitrary original auxiliary already meets those
incoming hypotheses. The earlier
[boundary convergence packet](../directed_path_boundary_convergence/REPORT.md)
separately handles every positive starting pair of this nonnegative
kernel and its matrix limit.

Four complete proofs, totaling 689 lines, were written before use and
copied here without changing their reviewed bytes:

| Proof | Exact conclusion |
| --- | --- |
| [Velocity bottleneck](../../../proofs/3x3/directed_path_coercive_scattering/VELOCITY_BOTTLENECK.md) | The first outer-velocity crossing has all velocity ratios below 216 and L<log108. |
| [Post-cross force control](../../../proofs/3x3/directed_path_coercive_scattering/POSTCROSS_FORCE_CONTROL.md) | Every later h/r lies between 1/6 and 38; literal bare column masses have fixed positive lower bounds. |
| [Deep-excursion payment](../../../proofs/3x3/directed_path_coercive_scattering/DEEP_EXCURSION_PAYMENT.md) | Any finite actual q>=2 visit has L_exit<=(31/32)L_entry+60. |
| [Complete endpoint assembly](../../../proofs/3x3/directed_path_coercive_scattering/PROOF.md) | A uniform quiet-region error sum and finite intermediate-band residence give the full endpoint bound above. |

Root, Agent2 and Agent3 independently read each complete proof and
closed all twelve mathematical/history/scope gates. The copied receipts,
canonical/private byte map and dependency pins are recorded in
[AUTHOR_SOURCE_CHECK.json](AUTHOR_SOURCE_CHECK.json) and
[ANALYTIC_FINAL_GATES.json](ANALYTIC_FINAL_GATES.json). The
[verification note](VERIFICATION.md) states the exact semantic scope.
Specialized Lean formalization and an independent executable arithmetic
checker are pending and are not claimed.

This was analytic work on 2026-11-17 UTC. There was no periodic search,
solver, interval run, symbolic coefficient program, numerical orbit,
compiler or evaluated parameter. Period, solver version, numbers of
search variables/assertions and numerical precision are inapplicable;
the proof uses exact real identities and inequalities. The publication
and review timestamps are recorded in the JSON receipts. No search
start/stop time or numerical PASS is fabricated.

The finite allowance leaves the bounded-gap endpoint sign unresolved.
No uniform positive loss at every prescribed small incoming gap is
proved. Positive cyclic event coverage, positive-wrap approximation
and the payment of phase/switch errors remain open. This packet proves
no new positive-kernel global convergence or failure theorem. The old
24-file path packet, all 166 signed-family source pins and README were
checked unchanged at publication.
