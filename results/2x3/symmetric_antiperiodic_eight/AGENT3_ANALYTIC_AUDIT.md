# Agent3 full before-use family review

2026-11-16 UTC. All six sections of the complete
[proof](../../../proofs/2x3/symmetric_antiperiodic_eight/PROOF.md),
the entire [emission specification](../../../proofs/2x3/symmetric_antiperiodic_eight/EMITTER_SPEC.md)
and the complete pure arithmetic emitter were read: **PASS**.
Exact current hashes and a timestamp are in
[AGENT3_SOURCE_CHECK.json](AGENT3_SOURCE_CHECK.json).

The physical kernel and marginals are fixed at every phase. Equal outer
masses and balanced row masses give the same-map reciprocal identity;
this operation neither reverses time nor changes the physical model.
The four chosen current/previous/next triples and their reciprocal
partners are exactly the eight transitions of
`(1/d,a,q,p,d,1/a,1/q,1/p)`. The closed bounds retain endpoints and
repeated states. A genuine output is strictly between `1/M` and M,
justifying the necessary relative bound M>d.

The reciprocal-pair moment sums and their homogeneous forms agree with
the independently reviewed three-moment compression. Multiplication by
the displayed factor `R*S*(U+V)^2*P_h^2/V^2` is strictly positive on
the full domain and produces exactly the emitter's G and P. I checked
all four triples and the signs. In particular G0<0 holds throughout
the domain, whereas other G values may be zero. The exact elimination
uses only P0>0; eta=-G0/P0 recovers every phase equation without
division by another G. The essential strict P0 guard is retained.

For T>2 the unique real M>1 is well defined, and M>d>1 is equivalent
to T*d>d^2+1. The written domain forces every phase numerator positive
without adding mass floors, parameter ceilings or an unproved order
restriction. Rational compressed data may have an algebraic M, as
explicitly stated.

The word need not have eight distinct values. Nonetheless its least
sequence period is eight: any other period induces the gcd shift in
the cyclic group of order eight, every proper divisor divides four,
and the four-shift would equate d with 1/d. The literal matrix map B
is injective in its positive scalar argument, so it preserves all
sequence periods. This correctly proves least tail period rather than
pairwise phase distinctness.

The actual seed is K*diag(phi(a)) with auxiliary start
phi(a)/phi(1/d). Its first original output is B(q), followed by the
seven displayed outputs. The row-coefficient ratio, positive gauge and
matrix formulas give the same original trajectory at every update.
Column sums, positivity, rank two and the three distinct column
directions are correctly bound. The seed itself need not belong to
the periodic tail, and literal auxiliary-vector periodicity is absent.

The pure emitter creates no solver, assertions, query or process. This
review records a conditional sufficient family, not feasibility or a
classification. No solver check, worker or numerical campaign was
launched. A separate actual builder/input gate and independent candidate
certificate are required; an unchecked UNSAT remains unverified and
family-specific. No all-period convergence, rational-input, openness
or stability conclusion is inferred.
