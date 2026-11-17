# Agent4 complete builder and emitted-formula gate

PASS at 2026-11-16 23:36:46.890753 UTC. Builder4a6bcbd4 and emitted
inputc271b86f were read in full against the reviewed f37c3987/38e7bbe1
mathematical packet. All five mathematical source pins match.

An independent standard-library-only auditor expands the emitted
SMT-LIB let expressions, represents every linear term by exact rational
coefficient dictionaries, and compares all186 grouped Boolean formulas
with a reconstruction of the physical specification. It imports neither
Z3 nor the production builder and constructs/checks no solver. All58
Real and108 Boolean declarations match exactly. The grouped formulas
are8 normalizations,36 branch groups,108 branch implications,12 cyclic
equations,15 separation clauses,5 determinant guards and2 physical flat
stages. No nonlinear atom, hidden parameter box, extra phase equation,
missing scalar gauge or unapproved assertion is present.

The last-column kernel gauge and q1=0 phase gauge are substitutions,
not additional physical assumptions. Every maximum/minimum selector
is tied to the same a,rho,gamma and extrapolated phases. The common
output scalar remains free through the two output differences. The
two flat clauses have the correct times0,1 and copy the same input
coordinate across all three output coordinates at each stage.

The emission branch writes the immutable input/metadata and returns
before the sole solver.check call. The SMT-LIB contains one textual
check-sat command; this audit only parsed that text. A future --solve
branch requires the expected input, exact mathematical packet and
separate query-manifest pins, rebuilds the same assertions, and makes
one uninterrupted check. There is no timeout-resume loop. Rational SAT
values are exported as an unverified candidate; no UNSAT proof is
emitted and the source labels its sufficient-family scope correctly.

No solver was invoked, no actual witness was supplied and no finite-L
or original algorithm counterexample was claimed by this gate. The
independent exact candidate-checker source and final query-manifest
gate remain separate obligations before parent-owned solving.

The detailed receipt is AGENT4_PRELAUNCH.json. Its standalone auditor
is .work/agent4-biased-tropical-ast-audit.py, SHA13415968, preserved with
the exact input and builder hashes in that receipt.
