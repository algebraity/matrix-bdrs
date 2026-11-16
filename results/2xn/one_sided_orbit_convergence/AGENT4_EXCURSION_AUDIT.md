# Full finite-excursion companion review

Agent4, 2026-11-16 17:52 UTC. **PASS** for all four sections of
UNIFORM_EXCURSION_BOUND.md, SHA256
440e6659a5f81b35bb6b5b7beb77ae54c0e7c1a0bd5e471d5d25fb57a932d4f5.
This is an analytic peer review without a numerical run or search.

The closed local attracting square is an explicit fixed-data premise.
Every nonconvergent absorbed orbit avoids it. The mean-value lag
coefficient satisfies0<=beta<=1 on the actual positive map, so an
outward velocity above delta loses at least h per step. An inward
velocity at that level decreases the actual state by at least h.
The derivative bound on sigma is used only within the absorbing
interval, which also contains the fixed point.

In an outward run, every index except possibly the first has two
strictly positive-side states; a small current would place both in
the attracting square. Thus the counted outward indices all lie
above the delta level and their positive velocities successively
decrease from at most W. The N+2 allowance is safe. There is at most
one flat maximum. During the inward run, a small state that is not
the last positive one would give two consecutive local states; the
remaining consecutive steps decrease the state by h with total
decrease at most W. The N+1 bound is safe. Their sum is at most
2N+4, hence below the displayed conservative B=2N+6.

Reflection is coordinate/order reflection of the proven scalar
properties and does not assume reciprocal physical masses. Fixed
axis visits are isolated for a nonconvergent history; one axis state
at each transition yields the same-direction entry horizon2B+2.
The finite absorbed-segment version follows from the same count
with one possible terminal small state or entry into the local basin.

The result does not make delta effective without its separate local
certificate, give a uniform bound over changing physical models,
bound the number of excursions in a periodic word, prove global
convergence, or introduce any solver assertion. No coefficient
switching stability, reciprocal-measure symmetry, or topological
separation assumption is imported.
