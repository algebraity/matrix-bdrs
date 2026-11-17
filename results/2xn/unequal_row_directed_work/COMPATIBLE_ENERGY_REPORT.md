# Exact direct-energy increase on a compatible positive history

The SAME raw-log logit-force energy increases by **more than 7** at
a positive two-column pair in the compact physical image D1. The complete
[six-section proof](../../../proofs/2xn/unequal_row_directed_work/COMPATIBLE_ENERGY_OBSTRUCTION.md)
was written before its checker, SHA256
`5dfcc6b6376ae4c2a1ced5709e2284c0e541fb3cc4d021e8ede2042e6b10c959`.
This rejects a one-step energy target, not convergence: the actual
two-column algorithm on this shape is already known to converge.

The exact parameters are

    E=2^8, B=2^32, L=2^120, k=(1,L), c=(1,B)/(1+B),
    rho=[2(L+E)^2+B*L*(L+1)*(E+1)^2]
                         /[2(L+E)^2+B*(L+1)*(E+1)^2],
    r=(rho,1)/(1+rho), older=1, previous=1/E.

The actual next current is exactly 1. Its following output z satisfies
`2^20<z<2^22`, while `1<rho/B<2^16`. A positive polynomial identity
proves the full-line force bound `logit p(log X)>log B+log X`.
Integration and the raw kinetic difference then give the strict lower
bound `16(log2)^2>64/9>7`, without evaluating a logarithm or integral.
Both older and previous lie strictly in the same absorbing interval, and
the literal first and second original updates are bound in the proof.

The [exact Fraction checker](../../../code/2xn/unequal_row_directed_work/check_compatible_energy.py),
SHA256 `a7fbba08d70447af6afde9f26fe44e0c60b95c02504d55a1b89e28a1c9719e55`,
passed **2026-11-16 21:16:30.863157--21:16:30.864367 UTC**;
[author receipt](COMPATIBLE_EXACT_CHECK.json). It reconstructs the two
raw quotients and the unique predecessor independently of the displayed
closed formulas, verifies all rational bounds and the two universal
positive force coefficients, and performs two literal original updates
with positive cumulative factors and exact column targets.

Arithmetic is unbounded integer/Fraction, with zero numerical logarithms,
square roots, integrals, fixed-point solves, solvers, simulations or
parameter trials. No period was searched; there is no SMT variable or
assertion count. The analytic bound, rather than a finite numerical energy
evaluation, supplies the sign. [Agent4's full independent proof and
source audit](AGENT4_COMPATIBLE_ENERGY_AUDIT.md) passes and explicitly
attributes the author execution correctly. The coordinator's independent
[exact replay](ROOT_COMPATIBLE_EXACT_REPLAY.json) passed
**21:26:10.990244--21:26:10.991457 UTC**. A separate JSON-only
[receipt comparison](AGENT2_RECEIPT_COMPARISON.json) confirms that every
non-time mathematical field agrees; it did not execute the checker again.
The coordinator also completed a full six-section analytic review.

The exact [Radau majorant](../../../proofs/2xn/unequal_row_directed_work/RADAU_PREDECESSOR_REDUCTION.md)
remains valid, but its proposed relaxed universal nonpositive sign cannot
hold: the displayed actual compatible pair satisfies its necessary
conditions and has positive drift. The conditional compactness theorem
also remains mathematically correct, with a contradicted premise.

The balanced-row all-n convergence theorem, the unequal-row directed law
and the exact paid-turn law are unaffected. There is no deeper-image
sequence, divergent orbit, new global unequal-row theorem, specialized
Lean promotion, README change or live-query assertion in this result.

Root also completed the full six-section obstruction and checker-source review: [audit](ROOT_COMPATIBLE_ANALYTIC_AUDIT.json). The [independent exact replay](ROOT_COMPATIBLE_EXACT_REPLAY.json) passed21:26:10.990244–21:26:10.991457UTC with actual exit0, matching every non-time author field. All six frozen core hashes match. This supplies no convergence counterexample or new image-depth target.
