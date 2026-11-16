# Separate compact rational-center twelve-row root

Agent 2, recorded **2026-11-16 06:56 UTC**. This model uses new exact
40-significant-digit rational q, seed centers, mass centers and C. Its
root is distinct in definition from the older interval model.

- Shape **12 by 6**, period **six**, two genuine length-six row blocks.
- Six multiplicative variables/equalities, closed normalized radius
  **10^-20** about ones; positive fixed data and mass-center sum at most two.
- Exact preconditioner bound **2^47**, center Jacobian defect and center
  displacement **<10^-30**. Universal Hessian64/2304r and formal360r
  contraction inequalities both pass with contraction below one half.
- Exact arithmetic: unbounded Python Fraction; no floating-point, interval
  or SMT premise. All 72 posterior entries, six F entries and 36 J entries
  were independently reconstructed by the covariance formula; every
  saved literal agrees. All **66** row pairs remain separated on the box.
- Independent replay **06:55:40.091434–06:55:40.249784 UTC**;
  [data](AGENT2_COMPACT_REPLAY.json), [checker](../../../code/12x6/seed_parameter_six_cycle/audit_compact.py).
- Exact model hash:
  `93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee`.
- Center table hash:
  `718c98b98d153cd112d01fd037bef0a0497da5e12dbeb8ad7919522be20e610b`.
- Row table hash:
  `dd0a87c18b82be8b02c026556359df9f6e74dd1daab8f87e56cf383aa65c1ff7`.
- Full [analytic root and actual-start proof](../../../proofs/12x6/seed_parameter_six_cycle/RATIONAL_MODEL.md).
- Complete concrete Lean root and distinct-row existence: **compiled
  07:00:16.921131 UTC**, with only standard axioms. All model/center
  identities, finite rational bounds and generic root premises are proved.
  [Independent semantic audit](AGENT2_LEAN_AUDIT.md),
  [verification](../../../proofs/12x6/seed_parameter_six_cycle/VERIFICATION.md).
- Every integer m≥12 row-subdivision lift: **compiled07:00:19.461921 UTC**;
  positive probability marginals, same valid start, exact six phases and
  nonconvergence. Larger matrices may repeat row directions.

The unique exact real root defines the seed entries and row masses; the
centers are not roots and matrix entries are not asserted rational.
This gives one positive rational valid auxiliary start, exact least
matrix-tail period six, distinct rows and nonconvergence. It does not
assert uniform row marginals, attracting behavior, or a minimum row count.

Parent independently rebuilt the complete root and every-m≥12 lift chain
in a fresh isolated cache from **07:01:17.442868–07:07:32.724352 UTC**;
all56 frozen lift files (and35 root files) matched. See
[ROOT_REBUILD.json](ROOT_REBUILD.json).
