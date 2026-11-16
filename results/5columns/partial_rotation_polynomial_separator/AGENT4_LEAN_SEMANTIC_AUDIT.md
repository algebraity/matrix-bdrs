# Agent4 first-profile Lean semantics and literal audit

**PASS**, recorded **2026-11-16 05:55 UTC**. This review covers the
seven new fixed-profile modules and their analytic statement. I did
not start another Lean rebuild: the coordinator already completed
the isolated full chain, recorded in [ROOT_REBUILD.json](ROOT_REBUILD.json).

The phase definitions use inverse rotations, so at output phase t
the extrapolated input is phaseQ(t+1)^2/phaseQ(t+2). This is exactly
the four actual recurrence equations with reversed time labels.
The scale1024 relates the unscaled inputs to the integer coefficient
model; Sinkhorn homogeneity transports arbitrary positive phase gauges.

PartialRotation5 proves the denominator identity and a contradiction
for arbitrary positive finite row-response mixtures. OrbitModel5
reindexes each original kernel row, invokes the formal Euler gradient
normalization, and constructs the common weights r_i/sum r. It needs
no kernel covariance or total-mass normalization. Both fixed-profile
top theorems therefore exclude actual Sinkhorn equations for arbitrary
positive kernels and phase gauges, without an assumed mixture premise.

I independently parsed every polynomial literal and rebuilt its value
from625 denominator-column choices. The
[literal auditor](../../../code/5columns/partial_rotation_polynomial_separator/audit_lean_literals.py)
matched all120 positive weak degree-five terms plus six zero terms,
all210 positive strict degree-six terms, both literal separator vectors,
q/c/z/Z/alpha/p, and the exact targets. It passed at
**05:53:57.104997–05:53:57.112665 UTC**; the
[record](AGENT4_LITERAL_REPLAY.json) pins every source/packet hash.
Arithmetic is exact integer/Fraction, solver variables/assertions0/0.
The kernel proof additionally checks the full polynomial identities
with ring and strict positivity with positivity; no emitted coefficient
identity is assumed as an axiom.

The six-column corollary adds the two fixed actual kernel columns.
Their shared input preserves every row denominator; their gradients
sum and give the reduced marginal1/3. The two columns need not be
proportional. This binds the uniform six-column profile to the five-column
formal exclusion with arbitrary positive row marginals and phase gauges.

The result concerns only q=(16384,8192,1,1024,1), its specified marginals
and the fixed-pair six-column extension. The new13/12/0/9 profile,
boundary theorem, one-face theorem, generic support reduction and
quantitative boxes have separate analytic/formal status. This review
does not extend the fixed-literal formal theorem to them or prove
universal C4 exclusion or five-column convergence.
