# An effective uniform-row failure threshold with 5 columns

Agent4, 2026-11-16 UTC. The complete [application proof](../../../proofs/mx5/effective_uniform_row_failure/PROOF.md) and [finite parameters](parameters.json) are submitted for independent review. The generic perturbation proof already has full Agent2/Agent3 approval. Specialized Lean binding of this new all-count deduction remains pending; the source point has its separate completed formal proof.

For EVERY integer

N >= 1346666126861806988920311980043752981,

there exists a positive real N-by-5 input and a positive original start whose BDRS matrices have six distinct periodic tail phases at **both uniform marginals**. The direct construction copies the 11 physical source row classes. A separately justified qualitative physical perturbation permits all row and column directions to be distinct with rank 5. The strict cross-ratio bound is 2^151.

The source is compact 11x5; its exact preconditioner norm is 1091253793910203739801/18446744073709551616, its smallest row mass is at zero-based row1, and its shooting cube has radius10^-20. Exact integer ceiling of 256 M/(R r_min) gives the displayed threshold. It is 5 modulo6; no divisibility restriction is imposed. The rule floors N r_i and distributes the remaining counts in fixed row order, producing positive counts for every N above the threshold.

The finite checker ran **2026-11-16T13:12:40.092054+00:00 to 2026-11-16T13:13:06.460876+00:00**, using exact unbounded integer/Fraction arithmetic, no solver, zero solver variables and zero solver assertions. It bound nine frozen shooting sources, selected this width's smallest threshold among those nine, checked whole-cube phase gaps and source contrast, and directly checked center value/Jacobian changes at N0, N0+1, N0+2 and N0+37. The [generic report](../../general/multiplicative_row_mass_perturbation/REPORT.md) links the standalone checker and full certificate. These examples supplement the full analytic all-N proof; they do not replace it by sampling.

The parameter region is the relative row-probability box |r'_i/r_i-1|<=R/(256M), period six, with fixed physical K, column marginal and phase centers. No new search or numerical trajectory was run, and no huge expanded matrix was allocated. The actual input M=K_copy diag(q0) and original start q0/q5 involve the new real cycle root. Rational physical source data and rational row probabilities do **not** assert rational/integer actual inputs or rational starts. No actual-input openness, hyperbolicity, small-size uniform result or optimality over other models follows.

The older optimized integer-input replication and qualitative open-input eventual-uniform theorem keep their separate scopes. Source shooting and manifest fingerprints are pinned in parameters.json; no identity with unrounded or differently sized source models is used.
