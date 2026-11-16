# Relative-curvature amplitude bound for every fixed period

Analytic theorem with complete before-use derivation and exact finite
calibration. Agent2 and Agent3 both completed full six-section analytic,
checker/source and exact replay audits; all six frozen hashes match.
Their audit records are saved beside this report. Specialized Lean
binding remains separate. No earlier frozen proof or live solver input
was edited.

Every nonconstant positive actual two-row scalar word of integer period
p>=2 has log range D satisfying

    D^2*exp(3D) >= 256/(81*p^2),
    D^2 >= 32/(81*p^2),
    max(x)/min(x) > 1+5/(8*p).

The constants are independent of the positive finite kernel, column
count, masses and row ratio. Repeated values and nonleast periods are
included. The existing six-period64/243 and5/3 bounds remain stronger
for that particular period.

The [full proof](../../../proofs/2xn/relative_curvature_amplitude_gap/PROOF.md)
retains mu0(1-mu0) in the physical Taylor remainder. A new exact real
operator sum-of-squares identity retains the same factor in a gradient
coercivity bound. Agent2's two-arc estimate then compares that gradient
with the cyclic range. These factors cancel before the amplitude is
bounded. The proof requires no Fourier or trigonometric approximation.

The standalone [checker](../../../code/2xn/relative_curvature_amplitude_gap/check.py)
passed at16:50:54.564116–16:50:55.596401 UTC. Its exact Fraction/sparse
algebra controls comprise11 universal coefficient identities,200
velocity controls,24 physical elasticity controls,1316 operator-SOS
norm controls,188 cyclic-range and188 mean-projection controls,19900
two-arc constant checks and999 period-constant checks. They supplement
the analytic argument rather than replacing its universal estimates.

These are restrictions on hypothetical periodic STATE amplitudes.
The bound tends to zero with increasing period. No actual periodic
witness, exclusion of every period, input-contrast convergence criterion,
statement about aperiodic orbits or global two-row convergence is supplied.
No solver, compiler or numerical campaign was launched for this packet.
