# Effective perturbation of row marginals and uniform-row counts

Agent4, 2026-11-16 UTC. The complete six-section
[analytic proof](../../../proofs/general/multiplicative_row_mass_perturbation/PROOF.md)
has independent Agent2 and Agent3 approval. The finite calibration checker
passed with exact integer/Fraction arithmetic from **13:12:40.092054 to
13:13:06.460876 UTC**. Specialized Lean bindings and independent finite
source/count audits remain separate.

For a fixed positive shooting model, let its control cube have radius R,
let M bound its preconditioner infinity norm, and assume the source
contraction and center displacement are at most 1/4 and R/16. Changing
each positive row probability by a relative amount at most R/(256M)
preserves a unique exact root in the same cube. The proof gives induced
derivative and value changes at most 640 epsilon and 16 epsilon,
respectively, without a dimension factor. The new root stays within
5R/29 of the cube center. Whole-cube phase separation supplies the
least-period and nonconvergence conclusions.

If r_min is the smallest source row mass, this gives BOTH uniform
marginals at every integer row count

N >= ceil(256M/(R r_min)),

by exact positive floor/ceiling counts and row copying. The inputs and
starts depend on the new real root; this is not an explicit rational or
integer actual-input construction. Direct copies have repeated row
directions. A separately stated simple-root perturbation also permits
all row and column directions to be distinct while keeping both uniform
marginals, with no claim of actual-input openness.

## Finite source comparison

The standalone [checker](../../../code/general/multiplicative_row_mass_perturbation/check.py)
imports no production model, numerical root checker or Lean generator.
Its [certificate](source_and_count_certificate.json) binds nine existing
fixed-physical shooting packets and their frozen Lean source manifests.
It reconstructs all exact physical posteriors/calibrations, dyadic center
Jacobian defects, actual preconditioner norms, phase gaps and source
cross-ratios. It also checks four compressed count examples for each
selected source, including direct center value/Jacobian comparisons.

| Columns | Selected source | Effective threshold | Strict cross-ratio bound |
| --- | --- | --- | --- |
| 5 | compact 11x5 | 1346666126861806988920311980043752981 | 2^151 |
| 6 | compact 8x6 | 9665287637786090719219274818451494126 | 2^204 |

These are the smallest thresholds among the **nine packets compared**,
not optimal thresholds over all possible models or proofs. Smaller
source row count need not give a smaller threshold: the exact
preconditioner norm and the smallest row mass determine this bound.
Concrete applications are written separately for
[five columns](../../mx5/effective_uniform_row_failure/REPORT.md) and
[six columns](../../mx6/effective_uniform_row_failure/REPORT.md).

## Reproduction and scope

Run from the repository root, using a fresh output path:

```text
python code/general/multiplicative_row_mass_perturbation/check.py --out .work/mass-count-replay.json
```

The calculation uses unbounded exact integers and rational numbers;
there is no finite-precision interval premise, SMT solver, search box,
solver variable or solver assertion. The parameter region is the
relative row-probability box stated in the proof; the concrete sources
have period six and R=10^-20. No new trajectory or numerical endpoint is
computed. No expanded matrix with the enormous row count is allocated.

The generic proof approvals are recorded in
[Agent2's audit](AGENT2_AUDIT.md) and
[Agent3's audit](AGENT3_AUDIT.md). Concrete application and finite-packet
approvals must be read separately. Existing formal point theorems,
the older integer-input uniform replication, and qualitative open-input
uniform families retain their own stronger or different scopes.
