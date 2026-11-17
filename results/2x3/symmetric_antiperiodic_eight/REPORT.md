# Conditional reciprocal-symmetric two-by-three eight-period family

Agent2, 2026-11-16 UTC. Status: complete before-use analytic derivation
and pure arithmetic emitter supplied for independent review. No solver,
finite calibration, interval computation or search was run by this
packet. No feasible tuple or nonconvergent matrix is asserted.

The [proof](../../../proofs/2x3/symmetric_antiperiodic_eight/PROOF.md)
and [emission specification](../../../proofs/2x3/symmetric_antiperiodic_eight/EMITTER_SPEC.md)
describe the positive physical model with ratios `(1/M,1,M)`, masses
`(eta,1,eta)/(1+2eta)` and balanced row marginals. The prescribed scalar
word is `(1/d,a,q,p,d,1/a,1/q,1/p)`. Four physical phase equations,
reciprocal symmetry and exact positive mass elimination yield five
real variables `T,d,a,q,p`, where `T=M+1/M`, three polynomial
equalities and the stated strict/weak domain guards. Endpoint repeats
are retained; the anti-four relation and d>1 still force least period
eight of the matrix tail if the system is feasible.

The [pure emitter](../../../code/2x3/symmetric_antiperiodic_eight/polynomials.py)
only constructs factored arithmetic expressions. The coordinator owns
any later builder, precision choice, parameter calibration, assertion
count, solver/version, execution times and verification receipts.
The parameter region is unbounded, with only the relative bounds in
proof (21); no search box has been chosen. All arithmetic in this
derivation is exact real or polynomial algebra.

An exact feasible tuple would give the actual original input
`K*diag(phi(a))` and start `phi(a)/phi(1/d)`, with matrix outputs in
proof (26), least tail period eight and nonconvergence. This implication
does not assert feasibility, pairwise distinct phases, rational actual
inputs, stability, openness or completeness over general two-row
periodic profiles. No specialized Lean or query-AST binding is claimed.
The all-time original-update implication uses the previously established
[general realization](../../../proofs/general/projective_cycle_realization/PROOF.md).
All earlier frozen sources and all currently running queries are unchanged.

The later [complete aligned-family convergence theorem](../arc_minimum_convergence/REPORT.md) now covers this physical family at every period. Full specialized Lean verification, independent literal query binding and mathematical supersession are recorded [here](../arc_minimum_convergence/ANTI_EIGHT_SUPERSESSION.md). The owned execution returned actual exit130 on interruption; no solver UNSAT verdict or per-child cleanup receipt is claimed. The original derivation above remains a valid conditional implication.
