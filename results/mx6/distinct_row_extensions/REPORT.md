# Every m≥18 has a six-column failure with all row directions distinct

- Proposal: Agent1; independent analytic audits: Agents2and4.
- Full proof recorded: **2026-11-16 03:36:56 UTC**.
- Shape: every integer **m by 6**, m≥18.
- Parameters: the fixed compact18 rational q/centers/preconditioner,
  six adjusted seed/mass controls in radius10^-20, and fixed positive
  proper-period blocks of total mass **10^-40**.
- Period: exact least six for actual original matrix tails.
- Solver/version/variables/assertions: no new search; six rational
  balance equations with the same contraction proof.
- Precision: exact rational residual bounds and the universal analytic
  derivative theorem; no interval library premise for this extension.
- Verification: full analytic proof and independently checked compact18
  rational premises; full Lean root/family coverage remains pending.
- Distinctness: all m rows nonproportional, not a duplicated-row lift.
- Conditioning: the entire family has maximum cross-ratio **<2^69**.
- Conditioning/padding check: exact Fraction replay passed
  **2026-11-16 04:03:10.411542–04:03:11.775940 UTC** for the universal
  old row-ratio envelopes and the concrete 30,42,44,48 packets.

[The full proof](../../../proofs/mx6/distinct_row_extensions/PROOF.md)
adds a constant response E with infinity norm≤10^-40, leaving the
old Jacobian unchanged. The center displacement grows by at most
2^25*10^-40 and stays far below the same radius-quarter bound.
The same positive root theorem therefore supplies every extension.

The extra row count k=m−18 is represented by one constant row for k1,
by distinct two-orbits for positive even k, or by one three-orbit
plus distinct two-orbits for odd k≥3. Least periods and distinct
two-orbit contrasts prove all rows distinct. Row marginals stay
positive but are not asserted uniform. No row-divisibility condition,
lower-than18 example or attraction is claimed. The new rows stay inside
the old row-ratio ranges for every column pair, so row growth does not
increase the bound 2^69. See the [exact checker](../../../code/mx6/distinct_row_extensions/check.py).

[Open failure with fixed marginals](../../../proofs/mx6/open_matrix_failure_from_18/PROOF.md)
and [open failure at distinct proper-block centers](SMALL_MASS_OPENNESS.md)
are separate analytic consequences. The latter chooses the added mass
sufficiently small and does not certify stability specifically at 10^-40.
