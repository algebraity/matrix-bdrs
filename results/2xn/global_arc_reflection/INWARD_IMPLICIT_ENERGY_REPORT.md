# Exact compatible inward increase of the implicit arc energy

The SAME extended-diagonal implicit arc energy can increase by more than
**40,000** at a genuine compatible inward step of a strictly positive
two-by-three model. This refutes universal one-step implicit-energy
descent, not convergence or a genuine full-excursion argument.

The complete [eight-section finite proof](../../../proofs/2xn/global_arc_reflection/INWARD_IMPLICIT_ENERGY_OBSTRUCTION.md),
SHA256 `4df9d15dd9ca2598339b457db271c5cea5062375555e3e95343caa0738749745`,
was written before implementation and independently read in full by the
coordinator and Agent4. Its exact positive parameters are

    n=8192, u=2^n, k=(u^-8,1,u^8),
    c=(1/2,2/5,1/10), rho=u, r=(u,1)/(1+u),
    older=u^-5, previous=u^-4,
    current=F(previous,older), next=F(current,previous).

Both predecessor states lie strictly in the same absorbing interval
`(u^-7,u^9)`, so the current pair belongs to D1. Exact inequalities give
`previous<current<next<fixedpoint`; no fixed point is approximated.
The same two literal original updates are realized with a positive
original matrix and auxiliary start, with their canonical-gauge energy
translation proved explicitly.

Write `L=8n log2>40000`. The physical arc differs uniformly by at most
6 from an explicit broken line with slopes3/10 and1/2. The inverse
diagonal is proved to exist on the WHOLE integration window and to
differ from a translation by at most4. These full-domain analytic bounds
give potential-change error at most8L and kinetic-change error at most8L.
The exact quadratic coefficients are

    potential: -19/3200,
    kinetic:    17/2560,
    total:       9/12800.

Consequently the actual energy increment exceeds
`(9/12800)L^2-16L>L>40000`. The proof evaluates no arc integral,
logarithm, square root or unknown root numerically.

The [exact binding checker](../../../code/2xn/global_arc_reflection/check_inward_implicit_obstruction.py),
SHA256 `cd413722e49ab12f7872c0d202d287a16f29970b9af7b50d064cafa9c296bde6`,
passed **2026-11-16 22:00:53.656146--22:03:27.620432 UTC**;
[author receipt](INWARD_IMPLICIT_EXACT_CHECK.json). This was ONE exact
run at the displayed n, with no parameter trial. Unbounded integers and
Fraction arithmetic reconstruct current and next, strict D1 membership,
the unique predecessor, same-side inward guards, all rational error
coefficients and both literal original updates. It computes no numerical
energy sign: that sign is the preceding analytic theorem.

Large exact values are recorded by their reconstructible exponent
definitions and canonical length-prefixed binary hashes/bit lengths.
The next scalar has numerator/denominator bit lengths991230/983037;
large decimal expansions are not stored. Exact positivity, cumulative
factor/profile bindings and original column targets are checked directly.

Independent checker-source and execution gates are separate records.
The [frozen source manifest](INWARD_IMPLICIT_SOURCE_MANIFEST.json)
preserves the six-file core. All earlier analytic/formal source bytes
remain unchanged. There is no solver, root solve, quadrature, interval
iteration, periodic-word search, divergent-orbit claim or README edit.

The outward/crossing correlation theorem remains valid, as does the
balanced-row all-column convergence theorem. Only a one-step comparison
that would make this implicit energy decrease universally is rejected.
The remaining target is true cumulative inward/outward/turn compensation
over complete excursions, without a deeper-image or fixed-period series.

Root also completed the [full proof/source gate](ROOT_INWARD_IMPLICIT_SOURCE_CHECK.json). Its [one independent exact replay](ROOT_INWARD_IMPLICIT_EXACT_REPLAY.json) passed22:07:22.109193–22:09:54.137546UTC, actual owned-session exit0 consumed. Every non-time author field and all six frozen hashes match, including both exact original-update binary fingerprints. No energy, logarithm, square root, integral or fixed point was evaluated numerically.
