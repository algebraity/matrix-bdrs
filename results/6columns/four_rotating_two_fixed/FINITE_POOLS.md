# Exact finite-pool searches for the four-moving/two-fixed branch

Recorded **2026-11-16 05:12 UTC**. All **640 queries** were exactly
infeasible in their sampled positive row pools. Queries may repeat a
direction with different pools. This excludes no unsampled rows or
directions and proves no global period-four or low-column convergence
statement. No positive interpolation candidate was found.

The shape has six columns, uniform column marginals and the period-four
permutation `(0123)(4)(5)`, with the two fixed q coordinates equal to
one. Positive seed blocks have row-orbit lengths 1, 2 or 4 and uniform
mass within each block. Equal fixed seed entries reduce the response
to five independent projected equations. The exact direction and pool
parameters are recorded in each ignored raw trace; the reproducible
[search code](../../../code/general/embedded_four_cycle_search.py) and
small [independent replay metadata](exact_pool_replay.json) are retained.

| Batch | Start–stop UTC, 2026-11-16 | Guidance precision | Blocks per pool | Exact pool exclusions |
| --- | --- | --- | --- | --- |
| Initial | 04:33:59.032558–04:34:06.081192 | 120 digits | 527–539 | 40 |
| Necessary-filter-admissible directions | 04:41:00.745668–04:43:11.531743 | 140 digits | 974–1007 | 300 |
| Additional reflection-asymmetric rational families | 04:55:10.464334–05:00:24.405016 | 160 digits | 2183–2224 | 300 |

The LP has one nonnegative mass variable per block and five equalities,
so the recorded natural variable/assertion counts are N and N+5.
mpmath 1.4.1 Phase-I calculations only propose a basis. Python 3.14.8
unbounded rational arithmetic reconstructs the inverse and checks a
Farkas vector with negative target dot product and nonnegative dot
product on **every sampled block**. No SMT proof object is stored.
An uncertifiable numerical basis would be UNKNOWN.

The second and third batches use exact necessary support,
cross-concavity and strict gradient-order filters to select directions.
Rejected draws are guidance only. After the repeated initial profiles,
four distinct moving exponents are sampled from 0 through 25 and
shifted to minimum zero. The period-two/random contrast correlation
found in the [pool review](POOL_REVIEW.md) was removed in the third
batch, which also includes both isolated orientation channels,
reflections and exact fixed-response brackets. The
[structured-family audit](structured_pool_audit.json) verifies those
formulas and full five-coordinate span.

The independent [pool checker](../../../code/6columns/four_rotating_two_fixed/check_pools.py)
imports neither the search response nor a solver. It reconstructs every
raw quotient and target and checks all 640 dual certificates over
**3,452,784 expanded sampled rows**. Replay ran
**05:04:14.596292–05:07:20.812925 UTC**, with exact rational arithmetic,
zero solver variables/assertions. Trace and checker hashes are in the
metadata. This is a finite exact certificate replay; it has no complete
new Lean search binding.

```sh
python code/6columns/four_rotating_two_fixed/check_pools.py \
  .work/orbits/embedded-four-cycle-pools.jsonl \
  .work/orbits/embedded-four-admissible-pools.jsonl \
  .work/orbits/embedded-four-chiral-pools.jsonl
```

The raw traces remain under `.work`. Reproduce the three searches with
RNG seeds 2401/2402/2403, respectively; query counts 40/300/300;
seed-trial counts 512/1024/2048; precisions 120/140/160.
Use `--admissible-only` for the latter two and
`--seed-family chirality` for the third. Continuous seed optimization
is a separate next search. Its failed descent cannot prove infeasibility.

The [fixed-column merge](../../../proofs/mx6/fixed_column_four_cycle_reduction/PROOF.md)
would convert any genuine example here into a five-column failure.
The separately [certified polynomial profile exclusion](../../5columns/partial_rotation_polynomial_separator/REPORT.md)
covers all positive row seeds at one profile; it is stronger than the
finite-pool results and remains separately identified.
