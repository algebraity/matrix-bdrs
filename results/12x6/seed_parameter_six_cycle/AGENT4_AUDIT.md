# Independent twelve-row analytic and certificate audit

Agent 4, **2026-11-16 UTC**. Matrix size **12×6**; searched period **6**;
six normalized root controls. This is an audit, not a numerical search.
No SMT solver was used (zero solver variables/assertions). Exact arithmetic
below uses unbounded Python `Fraction`; the separate original certificate
replay uses 250-decimal-digit directed intervals.

## 1. Original interval model

The frozen interval certificate has SHA256
`17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f`.
Its two length-six blocks use the multiplicative controls
`weight1, weight0, seed1[5], seed1[3], seed1[2], seed1[1]`, with radius
`10^-30` about the all-one normalized center.

The standalone raw-quotient checker independently replayed successfully
at **06:52:34.263619–06:52:34.311339 UTC**, at 250 decimal digits. It
verified the strict Krawczyk inclusion, contraction below one half,
positive quantities and all 66 nonproportional-row witnesses. The saved
record is [AGENT4_INTERVAL_REPLAY.json](AGENT4_INTERVAL_REPLAY.json).

I read the complete [application proof](../../../proofs/12x6/seed_parameter_six_cycle/PROOF.md)
and the [generic real-seed proof](../../../proofs/mx6/seed_parameter_six_cycle/PROOF.md).
The analytic audit passes. In particular:

* Summing the exact six balance equations forces the two positive block
  masses to sum to one. No independently normalized numerical masses are
  substituted for the exact root masses.
* Row rotation preserves the orbit masses, giving all six exact Sinkhorn
  relations from the single balanced relation.
* With `d=R^-1 q`, `e=R^-2 q`, the actual input is `M=K diag(d)` and the
  valid positive rational auxiliary start is `d/e`. Its first row product
  is exactly `K(d²/e)`.
* The displayed all-time original-update induction has the correct
  powers of alpha, and supplies the six matrix phases from time one.
  Equality of two positive scaled matrices would force their rotated
  column directions to be proportional. The exact q has full projective
  rotation period six, so these phases are pairwise distinct.
* Two block-response columns have rank at most two. The root certificate
  instead varies four seed entries and two masses; it does not assert an
  invertible six-column block-weight basis.

This proves an analytically certified actual failure from a valid start.
It does not assert rational seed roots, rational input entries, uniform
row marginals, attracting failure, or a smallest possible failing size.

## 2. Separate compact rational-center model

The compact model is a **different exact model**, with hashes:

| File | SHA256 |
| --- | --- |
| `rational_newton_certificate.json` | `93f6fc667070709fd09e3cefd1c8a0559b60a8c7d92bc5691014dd4dc53ffeee` |
| `rational_center_data.json` | `718c98b98d153cd112d01fd037bef0a0497da5e12dbeb8ad7919522be20e610b` |
| `rational_row_data.json` | `dd0a87c18b82be8b02c026556359df9f6e74dd1daab8f87e56cf383aa65c1ff7` |

Its fixed q and fixed seed data have been rounded to 40 significant
digits. Its normalized cube has radius `10^-20`. Neither its exact root
nor its larger-cube row distinctions can be inherited from the original
interval model.

The exporter `--check-only` passed at
**06:57:01.037269–06:57:01.295127 UTC**. I read its complete source and
the generic rational checker. In addition, the independent
[raw-quotient dual-number auditor](../../../code/12x6/seed_parameter_six_cycle/independent_audit_compact.py)
imports no production, Agent 2, interval or solver arithmetic. Its exact
replay passed at **06:58:03.806703–06:58:04.009292 UTC**; the complete
source/data hashes and finite checks are in
[AGENT4_COMPACT_REPLAY.json](AGENT4_COMPACT_REPLAY.json).

The auditor reconstructs and matches all six F0 entries, all 36 J0
entries and all 72 normalized posterior entries by forward differentiation
of the raw row quotients. It checks the full control, C, target and
normalized-center metadata, not just the exporter’s subset of saved
fields. For every raw numerator, its exact affine coefficient vector is
the center numerator times its selected-control indicator. Factoring
the center denominator therefore proves the saved normalized-row model
for every control tuple with positive denominator, beyond a comparison
at the center. All input 40-significant-digit roundings and hash links
are also independently verified.

Exact arithmetic checks `||C||∞≤2^47`, center defect and displacement
strictly below `10^-30`, and an exact Gaussian proof that C is
nonsingular. With `r=10^-20`, both
`10^-30+2304·2^47·r<1/2` and the compiled generic theorem’s stronger
`10^-30+360·2^47·r<1/2` pass; `10^-30<r/4` passes. All 66 row pairs
are separated on the entire new cube by independent rational product
intervals. These are new witnesses at the new radius, rather than
copies of the original interval assertions.

## 3. Complete analytic implication and formal scope

I read the complete [compact application](../../../proofs/12x6/seed_parameter_six_cycle/RATIONAL_MODEL.md)
and [uniform rational-root theorem](../../../proofs/mx6/rational_seed_parameter_certificate/PROOF.md).
Both analytic audits pass. Positive affine controls put the full cube
inside `[1/2,3/2]^6`; the Hessian-64 estimate gives the safe `2304r`
Jacobian-variation bound. The exact center inequalities make
`G(t)=t-CF(t)` a strict contraction and self-map of that complete closed
cube. Its fixed point is an exact positive zero because C is invertible.
The same all-time original-update proof then applies to the new q and
new exact root.

The generic normalized-posterior root theorem is already Lean-proved;
its concrete twelve-row literal/root binding was **still in progress
when this audit was recorded**. This audit does not promote that pending
formal chain, nor identify the two parameter models. Later formal status
belongs in their own verification records.

Subsequent milestone: the complete compact model's actual failure,
same-root distinct-row and every-m≥12 row-lift chain compiled and passed
the independent full rebuild at **2026-11-16 07:07:32.724352 UTC**.
The [separate full semantic/literal audit](AGENT4_LEAN_AUDIT.md) and
[ROOT_REBUILD.json](ROOT_REBUILD.json) record that promotion without
changing the original interval-model or nonlinear robustness scope.
