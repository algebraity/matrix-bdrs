# Agent4 controlled-backend source gate

**PASS**, full `solver_backend_compare.py` source read before solving.
The independent [receipt](AGENT4_BACKEND_PRELAUNCH.json) passed from
**14:22:03.761225 to14:22:04.197864 UTC** and binds driver1bfe1741,
both immutable SMT-LIB inputs and all four waiting worker source keys.

The standalone [independent auditor](../../../code/2xn/stieltjes_periodic_search/independent_backend_audit.py)
reconstructed the already reviewed a1915d4c builder at(p,N)=(6,3)
and(7,3), seed17. Every original/parsed assertion serialization was
identical. It ALSO independently expanded exact commutative polynomial
coefficient dictionaries, proving equality across nary/binary term
groupings and multiplication order for all117/134 assertions. It did
not rely on AST identity or a simplifier to establish that roundtrip.

For each immutable input, all three backend constructors forwarded
the SAME parsed assertion ASTs unchanged. `default_smt`,
`smt_no_elimination`, and the explicit simplify/propagate-values/nlsat
pipeline change preprocessing/backend parameters only. The driver
captures raw input bytes once before its audit wait, hashes the same
bytes it later parses, and checks source/input gate keys exactly.

The explicit single-thread/memory limits, fifteen-minute slices and
four-hour budget are retained. Unknown or memory failure is not an
exclusion; SAT requires exact evaluation of EVERY original assertion
and remains an independently uncertified candidate. Algebraic sexprs
are kept as exact model descriptions; decimals do not become exact
roots. UNSAT remains unverified without a separately checked proof,
and no solver proof is stored. There are no extra process launches or
signals to unrelated workers in this driver.

This audit used zero solver checks, workers or compilers. It approves
the controlled comparison setup, not a performance conclusion, a
physical two-row witness, a checked UNSAT result, a broader period
exclusion or the requested universal two-row convergence theorem.
