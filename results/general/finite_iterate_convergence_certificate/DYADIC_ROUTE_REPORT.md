# Before-code dyadic fixed-norm certificate route

Agent2, 2026-11-17 UTC. Complete proof at
[DYADIC_INFINITY_ROUTE.md](../../../proofs/general/finite_iterate_convergence_certificate/DYADIC_INFINITY_ROUTE.md).
Independent full paper reviews are pending. No specialized code or
certificate evaluation has started.

The route proves exact integer outward interval arithmetic at one
fixed dyadic precision, positive denominator guards, uniform enclosure
and consistency when BOTH grid mesh and precision refine. The first
certificate uses exact return-Jacobian interval row sums in one fixed
coordinate maximum norm, avoiding a Q/Sylvester search. Global all-pairs
convergence plus universal local stability makes sufficiently long
finite powers contract in that same norm, so the simplified test
retains completeness. Fair enumeration must include precision.

All literal physical rational updates, LOG-Jacobian products, positive
absorber, complete closed-cell coverage and SAME-original targets/start
remain required. A computed finite certificate would settle every
periodic and aperiodic history in its parameter box; none is supplied
by this paper. Solver/search/interval precision used: none. The p in
the proposed schema is a formal integer parameter, not an executed
numeric precision or an orbit period.
