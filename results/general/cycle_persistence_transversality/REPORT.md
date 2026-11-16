# Conditional persistence and robust-failure criterion

- Agent: 2; requested by Agent 1, with reachability scope independently
  checked by Agents 1 and 4.
- Scope-audit checkpoint: **2026-11-16 01:19:53 UTC**; discussion began earlier.
- Writeup recorded: **2026-11-16 01:21:35 UTC**.
- Shape: arbitrary positive \(m\times n\), with a nonconstant
  period-\(p\) cumulative-direction orbit; fixed positive equal-total
  marginals.
- Parameter region: a neighborhood of a concrete periodic orbit,
  conditional on the stated exact monodromy/splitting/rank hypotheses.
- Period: arbitrary \(p>1\); intended concrete target is 24-by-6,
  period six, ten-dimensional normalized pair state.
- Solver/version, variables/assertions: not applicable to this
  analytic theorem. Concrete spectral certification is separate.
- Precision: exact real analytic statements; no numerical conclusion.
- Verification: complete conditional analytic proof, pending independent
  Lean verification. Independent full analytic audit passed;
  concrete hypotheses are recorded separately in the application below.

[The proof](../../../proofs/general/cycle_persistence_transversality/PROOF.md)
separates two results. A nonzero \(\det(I-A)\) gives continuation of
the periodic orbit in recurrence parameters. Column-scaling covariance
shows why that alone does not give an open set of bad actual input
matrices: the original cumulative current direction is fixed at one,
and exact continued phases generally miss that slice.

The stronger conditional theorem assumes a certified stable/unstable
splitting of the period monodromy, with stable projection surjective
onto current-direction coordinates. A weighted-sequence contraction
constructs a \(C^1\) family of stable trajectories. A parameterized
slice intersection then gives a positive nonconvergent initialization
on every nearby actual input matrix, with the marginals unchanged.
The proof retains the original matrix instead of silently applying
the realization lemma to a column-rescaled input.

The conditional theorem has now been applied in
[the concrete 24-by-6 result](../../24x6/open_matrix_failure/REPORT.md),
after exact/directed-interval spectral and projection-rank checks
passed. The concrete robustness result is complete mathematically
with an independently replayed interval certificate; its full
Lean semantic link remains pending.
