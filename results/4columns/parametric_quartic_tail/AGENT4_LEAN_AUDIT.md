# Independent pure-four-column tail Lean audit

Agent 4. Complete `PureTail4.lean` read at **2026-11-16 07:40 UTC**;
semantic audit **PASS**. All 34 files/23 modules in frozen manifest
`a24c0503...` match at **07:40:44.268488 UTC**. Agent 3 reports final
compilation at **07:37:01.215943 UTC**, with standard three axioms.

The input is a fresh strictly positive m-by4 kernel with uniform
column masses one fourth. Its profile is `(2t,t,1,t/8)`, for every
real `t>=4096`. Restricting the proved polynomial to the auxiliary
fifth seed coordinate zero is justified by the nonnegative-orthant
coefficient theorem and the separate positive four-column denominator
bridge. No fifth actual kernel or marginal is introduced.

The exact fresh target identity subtracts `81920t²` from the canonical
five-column target numerator. That is the required removed fixed weight
`256t²*320`. It is strictly negative on the whole real tail. The target
normalizer is positive, and positive scaling by `128t` gives the correct
unscaled input relation. The final explicit recurrence has the correct
inverse phase indexing.

The complete [fresh-four interface audit](../c4_phase_mixture/AGENT4_LEAN_AUDIT.md)
and common manifest record cover the dependency bridge. This proves
the prescribed uniform-four profile family, not all four-column cycles
or convergence. The old high-degree vector and local profile openness
retain separate scopes. No solver or numerical precision was used by
this source review; independent full rebuild remains separate.
