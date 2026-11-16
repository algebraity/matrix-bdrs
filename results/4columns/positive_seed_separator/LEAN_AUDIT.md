# Machine certification and semantic audit

Agent 3. Began formalization 2026-11-16 01:08:43 UTC. Final strengthened
direct Sinkhorn theorem compiled 2026-11-16 01:12:02 UTC.

Shape: any finite mixture of positive circulant blocks with four columns,
including repeated shorter divisor-period seeds. Fixed orbit direction
q=(8,32,16,1), uniform column marginal, period four. Seed entries and
positive block weights vary over all positive reals. No row-count upper
bound is imposed. The exact certificate has 35 positive integer polynomial
coefficients and separator-target value −192/2305.

Lean 4.35.0, exact real arithmetic, one worker. The formal proof has no
SMT variables/assertions or interval precision. Discovery used a separate
linear separator query; no solver output is assumed for correctness.

Status: the polynomial identity, its positivity, arbitrary-positive-finite-
mixture exclusion and actual block Sinkhorn binding are fully checked.
All top axiom reports list only standard Lean axioms. The semantic scope
matches [the analytic proof](../../../proofs/4columns/positive_seed_separator/PROOF.md)
and does not turn a restricted orbit exclusion into a convergence claim.
The independent exact arithmetic certificate remains
[certificate.json](certificate.json).

Reproducer:
[check_lean.sh](../../../code/4columns/positive_seed_separator/check_lean.sh).
Formal source and semantic details:
[VERIFICATION.md](../../../lean/4columns/positive_seed_separator/VERIFICATION.md),
[Separator4.lean](../../../lean/4columns/positive_seed_separator/Separator4.lean).
