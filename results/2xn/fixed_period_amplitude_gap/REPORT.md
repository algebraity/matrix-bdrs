# A uniform state-amplitude gap at every fixed period

The complete analytic proof was written **2026-11-16T16:42:38.162359UTC**, before the supporting exact checker passed **16:43:46.849033–16:43:47.436886UTC**. Full [Agent2](AGENT2_AUDIT.md), [Agent3](AGENT3_AUDIT.md) and [Agent4](AGENT4_AUDIT.md) analytic/source reviews and independent exact replays now pass. Specialized Lean formalization remains pending. [Proof](../../../proofs/2xn/fixed_period_amplitude_gap/PROOF.md), [checker](../../../code/2xn/fixed_period_amplitude_gap/check.py), [exact receipt](exact_check.json), [source manifest](SOURCE_MANIFEST.json).

For every finite positive two-row physical kernel, every positive marginal ratio, and every nonconstant scalar periodic word of integer period p>=2, write D=log(max state/min state). Then

    D^2 >= 32768/(81*p^7),
    max state/min state > 1+20/p^4.

Repeated phase values and words with a proper least period dividing p are allowed. The constants depend only on the recorded period. For p=6 the separate [six-period bound](../six_cycle_amplitude_gap/REPORT.md), D²>=64/243 and max/min>5/3, is much stronger.

The exact physical logarithmic recurrence has midpoint linearization error at most9D²/32. A universal polynomial square identity and a separate negative-cosine case give squared Fourier-symbol modulus at least sin(theta/2)^6, including the alternating mode. Finite geometric-sum orthogonality and the sine chord bound yield zero-mean operator coercivity8/p³. Comparing this with the Taylor error proves the stated gap.

The standalone checker verifies three coefficientwise polynomial/Laurent identities,63 finite cyclic reductions,264 rational symbol controls,2016 direct zero-mean norm controls, and999 rational period-constant checks. All arithmetic uses unbounded exact Fractions; no floating-point eigenvalue, trigonometric evaluation, numerical root, solver variable/assertion or interval precision supplies a conclusion. These finite checks supplement the universal analytic proof rather than replacing it.

This excludes periodic state words of sufficiently small amplitude at each fixed period. It does not exclude all periods at once, aperiodic failure, or any actual matrix counterexample; it is not a new global convergence threshold in terms of input contrast. No existing production query or frozen input has changed. Universal two-row convergence remains open.

A later [relative-curvature theorem](../relative_curvature_amplitude_gap/REPORT.md) strengthens the period dependence to D²>=32/(81p²), using a real operator sum of squares and two cyclic arcs. This original frozen proof/checker remain unchanged.
