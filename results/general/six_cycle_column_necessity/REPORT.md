# Six-phase permutation rotation requires a genuine six-column cycle

- Agents: 2 full proof; independent3+2 observation by2and4;
  1 general column-count consequence; 3 arbitrary-scalar strengthening.
- Recorded: **2026-11-16 05:03 UTC**.
- Shape: arbitrary positive finite matrix; a column permutation whose
  cycles have lengths1,2,3; period-six direction profile P^kq.
- Parameters: arbitrary positive equal-total marginals, with equal
  masses on each two-cycle. No kernel covariance premise.
- Solver/variables/assertions: none; exact ordered-field identity and
  the fully formal universal no-period-three theorem.
- Precision: exact real algebra; no numerical estimate.
- Verification: complete Lean theorem under P^6=identity; independent
  semantic source audits and fresh-cache rebuilds passed. Broader
  effective-pattern refinements remain analytic.

[The proof](../../../proofs/general/six_cycle_column_necessity/PROOF.md)
compares phases0and3. Every two-cycle contributes a nonnegative square
to the antimonotonicity pairing, while all one-/three-cycle coordinates
contribute zero. All two-cycle contrasts vanish, leaving a three-cycle,
which the universal theorem makes constant.

For P-invariant marginals and order dividing six, a nonconstant rotating
six-cycle needs a column cycle of length six carrying a genuine
period-six pattern. In particular the five-column partition3+2 is
excluded for every row count, and at six columns only the full6cycle
works. This explains a restriction of the known rotating mechanism;
it establishes no general minimum column count for BDRS failure.

For arbitrary P with a minimal-six q orbit and P-invariant c, the same
effective-pattern argument requires a literal column cycle of length a
multiple of six carrying a period-six q pattern. The literal length
need not be exactly six when the permutation has larger order.

The [formal semantic scope](../../../proofs/general/six_cycle_column_necessity/VERIFICATION.md)
requires P^6=identity and equal column masses only on literal two-cycles.
There is no kernel covariance, row-count, rank, equal-total-marginal
or reachability premise in the actual-phase theorem. A nonconstant
profile produces a literal six-point column orbit, hence at least six
columns; with six columns, the orbit covers them all. The explicit
five-column (012)(34) specialization needs only c3=c4.

```sh
bash code/general/six_cycle_column_necessity/check_lean.sh
```

Root independently rebuilt the complete chain in an empty isolated
artifact cache, with final object at **05:27:24.204279 UTC** on
2026-11-16, exit zero. All 12 frozen file hashes matched.
[Rebuild metadata](ROOT_REBUILD.json) and
[source manifest](LEAN_SOURCE_MANIFEST.json) preserve the evidence.
Final dependencies are propext, Classical.choice and Quot.sound.
Agents 2 and 4 separately audited the complete formal semantics;
Agent 4 also completed a second isolated full rebuild.
