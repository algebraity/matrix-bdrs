# Strict endpoint payment for actual directed-PATH collisions

The literal nonnegative kernel is `K=[[1,1,0],[0,1,1],[0,0,1]]`,
with both uniform original target vectors `C/3`, for any common total
`C>0`. The ordinary response uses raw ones. Three complete analytic
proofs, totaling 445 lines, have all nine independent Root/Agent2/Agent3
mathematical and actual-history review gates closed. No specialized
Lean, solver, interval, CAS or numerical result is claimed.

For an actual cumulative history, write `R=(r,h,k)=Q_n/Q_(n-1)` and
`L=log(r+h+k)-(logr+logh+logk)/3`. A complete collision has strictly
positive finite incoming and outgoing raw velocity limits and both
separate position ratios `Q1/Q0,Q2/Q1` tending to zero at both ends.
The incoming velocities are strictly ordered. These are actual-history
hypotheses; the report does not assert that every positive cyclic
trajectory has been decomposed into such events.

## Overlapping contacts below an exact incoming threshold

The [complete trace proof](../../../proofs/3x3/directed_path_strict_endpoint_payment/PROOF.md)
derives, at every produced current, the actual delayed trace

    u=Q1/Q0 in(0,1), v=(Q2/Q1)(1-u) in(0,1/2),
    A=r+h/(1-u)+k/(1-v), Gamma=log A-mean(log R).

A nondecreasing raw-trace step forces
`Gamma>GammaBar=log3+(1/3)log(25/16)`. Thus a single finite entry
`Gamma<=GammaBar` derives its own future invariance and actual
`Gamma_n-Gamma_(n+1)>K_n`, where `K_n` is the actual column relative
entropy. This uses the same previous row projection and next input.

Quiet incoming data with `L_in<GammaBar` supply that entry. Taking
the true quiet endpoint limits gives

    L_in-L_out >= sum_(n in Z) K_n > 0.

This allows arbitrary contact overlap, impact phase and duration.
There is no auxiliary curvature or assumed future-velocity premise.
The [information floor](../../../proofs/3x3/directed_path_strict_endpoint_payment/INFORMATION_FLOOR.md)
makes the loss uniform when the incoming log diameter is at least
`g>0`: take `h=min(g/4,1), H=3`,
`delta=h(1-exp(-h/2))*exp(-H-log228)/32` and
`kappa=2delta^2/9`; then `L_in-L_out>=kappa`.

## Separated contacts at a prescribed bounded incoming gap

Independently of that trace threshold, let the incoming log diameter
lie in `[g,H_in]`, with `g>0`. The
[vanishing quiet-work proof](../../../proofs/3x3/directed_path_strict_endpoint_payment/VANISHING_QUIET_WORK.md)
gives a uniform total allowance `Cweak*epsilon^(1/4)` on actual
transitions with endpoint ratio `q=Q2/Q0<=epsilon`. With

    a0=1/(9*28^6), q0=a0^3/48,
    Cweak=(100/a0+32)*(10*sqrt(3/a0)+8),
    h=min(g/4,1), H=H_in+1,
    delta=h*(1-exp(-h/2))*exp(-H-log228)/32,
    kappa=2delta^2/9,

the condition `sup q<=epsilon<=min(q0,(kappa/(4*Cweak))^4)` implies
`L_in-L_out>=kappa/4>0`. The constants are exact proof expressions;
none was evaluated or claimed practical. The information floor itself
does not require separation.

## Verification and the remaining work

[All nine full peer gates](ANALYTIC_FINAL_GATES.json),
[source/dependency checks](AUTHOR_SOURCE_CHECK.json) and the
[verification note](VERIFICATION.md) bind the three final proof bodies.
Canonical copies are byte-identical to their reviewed sources.
The quiet-work endpoint hypothesis was clarified to require strictly
positive finite raw limits; its archived history and sole correction
are recorded in [the correction receipt](QUIET_SCOPE_CLARIFICATION.json).
No insufficient initial wording is used.

The earlier [coercive full endpoint bound](../directed_path_coercive_scattering/REPORT.md)
and [whole-history boundary convergence](../directed_path_boundary_convergence/REPORT.md)
remain frozen. The new trace proof displays its actual identities in
full and has an independent Root review; intermediate private slow-W
and smaller-barrier drafts are not required premises of this packet.

Larger incoming amplitudes with genuinely overlapping contacts still
need endpoint payment beyond these regimes. Actual positive cyclic
event coverage, approximation and switch work remain unproved. This
packet does not settle unrestricted positive `3x3`, `3xn` or `mx3`
convergence. The two earlier 24-file PATH packets, the 166-file signed
formal packet and README are unchanged.
