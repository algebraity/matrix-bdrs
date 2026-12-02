# Actual circulant tails have a compact box uniform in s

For every fixed `0<t<=1`, every positive cumulative starting pair for

    K=I+tP+sP^2, P01=P12=P20=1, 0<=s<=t^2/2

eventually stays in ONE compact projective pair box depending only
on t. Its logarithmic size is `O(1+log(1/t)^2)`, independently of s
and the starting pair. The [complete analytic proof](../../../proofs/3x3/circulant_uniform_history_absorber/PROOF.md)
has all three independent full mathematical and actual-history gates.
Specialized Lean verification is pending and is not claimed.

This is a whole-history absorber, not a convergence theorem. The
entry time may depend on s and the start. For `s=0`, only the literal
nonnegative cyclic history constraint is asserted; a zero entry is
not reported as a strictly positive original example.

## Exact compact tail and its mechanism

Both prescribed target vectors are `C/3`, for any `C>0`. Their common
scale cancels from the ordinary column recurrence. The same positive
profiles, extrapolated inputs and original auxiliary are retained.
All row and column denominators stay positive even at `s=0`.

The actual positive row weights and the exact inverse cone first give,
at every produced output,

    Q_median/Q_min<3/t.

Define

    c_t=log(3/t), H_t=log(18/t^(3/2)), g_t=log(5/t),
    H1=max(H_t,3c_t+g_t), H2=2H1+2c_t+g_t,
    Babs(t)=2H2^2+2H2+c_t/2.

The proof derives a finite k such that every state n>=k satisfies

    osc(log Q_n)<Babs(t).

After anchoring any ONE fixed coordinate, the actual pair remains
in `[-Babs,Babs]^2 x [-Babs,Babs]^2` from k+1 onward. This is the
proved tail constraint on each actual orbit; no unproved statement
that every arbitrary pair in this box maps into the box is needed.

The new response estimate handles chirality directly. If an output
arm exceeds H_t, the exact row denominators force the same label to
be the UNIQUE largest bare-input label. Its signed arm shortens by
more than `log2`; it is also bounded by the bare top gap plus g_t.
There is no assumed global preservation of coordinate order.

A true largest-label switch therefore resets its own state and the
following state. Every later high arm has second difference below
`-1/2`, with the exact produced-state prefix and ties accounted for.
This derives finite low entry and bounds every later high excursion,
even if the orbit has infinitely many such excursions.

## Consequence for actual quiet flights

For `s>0`, the previously closed [actual quiet-flight theorem](../../../proofs/3x3/positive_cyclic_phase_payment/ACTUAL_QUIET_FLIGHT.md)
can now use `R=1+sqrt3*Babs(t)` on sufficiently late actual blocks.
Its horizon is therefore `O(1+log(1/t)^2)`, uniformly as s tends to
zero, instead of using the coarse all-input `log(1/s)` bound.

The finite quiet cutoff, actual current row tests, true preceding
bare inputs and derived final velocity are unchanged. For every
nonconvergent positive history this gives a model-specific bound on
the length of its quiet flights and a positive lower density of
nonquiet visits. No work sign is inferred at those active visits.

This appendix makes no change to the [earlier positive-phase freeze](../positive_cyclic_phase_payment/ANALYTIC_SOURCE_MANIFEST.json).
In particular it does not backdate a new absorber into that packet.
It supplies a separately reviewed actual-tail improvement for the
continuing global phase argument.

## Verification and remaining scope

The 238-line proof is copied unchanged from the fully reviewed private
source. Root, Agent2 and Agent3 independently checked its complete
mathematics, actual histories and boundary scope. The [final gates](ANALYTIC_FINAL_GATES.json),
[source check](AUTHOR_SOURCE_CHECK.json), [verification note](VERIFICATION.md)
and [source manifest](ANALYTIC_SOURCE_MANIFEST.json) bind that copy,
all three receipts and the unchanged direct dependencies.

No parameter, trajectory, arithmetic precision, solver, periodic query,
interval/CAS or compiler run belongs to this result. It is analytic;
no specialized Lean or numerical certificate is claimed. Actual entry
to the paid contact regime, weak contacts, medium/large-amplitude
active work and the complete positive cyclic itinerary remain open.
Unrestricted positive3x3/3xn/mx3 convergence is not settled. Earlier
source packets and README are preserved.
