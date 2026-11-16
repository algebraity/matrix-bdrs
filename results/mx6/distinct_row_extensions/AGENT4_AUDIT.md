# Independent audit of the all-row-count distinct-direction family

Agent4. The complete
[proof](../../../proofs/mx6/distinct_row_extensions/PROOF.md)
was read and audited at **2026-11-16 03:37:33 UTC**. PASS.
Proof version before the later Section5 addition, SHA256:
`508204b99ea8693448437cd66b42d2cd1fc069774d2a7966589d4035a2d4576c`.

Fixed added orbit blocks contribute a positive constant vector E
whose every coordinate is less than total added mass W=10^-40.
They are independent of all six old controls, so the entire
Jacobian, center defect, preconditioner and derivative variation
are exactly unchanged. The center displacement is bounded by
`10^-30+2^25*10^-40<10^-20/4`; the displayed equivalent
integer inequality is correct. The same Banach cube therefore
provides a new exact positive root. The old derivative estimate
can be reused without adding a center-mass assumption to it.

The k=0 base case and the three positive-padding cases cover every
m>=18. Equal positive total masses across the chosen new blocks
sum exactly to W. All old153 row-pair separations hold throughout
the same control cube. In particular, every old row has genuine
least cyclic period six. The new periods1/2/3 distinguish them
from old rows and from each other across periods. Distinct
two-seed ratios>1, all different from the shifted inverse ratios<1,
separate every added period-two row. The one period-three orbit
and optional one constant row are also distinct.

The unchanged positive rational q, d and original start, exact
interpolation, invariant row masses and orbit lengths dividing six
meet the generic all-time original-algorithm theorem's assumptions.
The common column factor preserves all row proportionality tests.
Thus all m rows are distinct directions and the actual matrix
sequence has six distinct phases for suitable positive marginals.

The proof correctly keeps nonuniform row marginals, arbitrary-m
existence, row minimality, attracting failure, full-M openness and
Lean root-existence status separate. No extra numerical candidate
or floating point assertion is needed for the family deduction.

## Uniform cross-ratio and exact packet audit,04:04 UTC

Read the complete added Section5 and
`code/mx6/distinct_row_extensions/check.py`; independently replayed
the exact checker **2026-11-16 04:04:41.207668–04:04:42.590614 UTC**.
PASS. Checker SHA256:
`57d7df264ca3b189511c2df8a771873df78dfcc02f2c655356ae58af8ae009e8`.

For every old column pair, min of row-ratio upper endpoints<1/4
and max of lower endpoints>4 correctly force the actual old
range to contain[1/4,4] throughout the control cube. The ratio
of the maximum upper bound to the minimum lower bound bounds
all old cross-ratios by2^69; reciprocal column order has the
same quotient. Constant, two-period and three-period additions
all have their coordinate ratios in that range. Adding any
number cannot enlarge the exact old range. The final positive
column scaling cancels, so every m>=18 member has cross-ratio<2^69.

The new exact30/42/44/48 packets also independently pass:
old center Jacobian unchanged, positive residual increment of
total10^-40, center displacement/root premises, and all435/861/
946/1128 row separations. They are compact18-derived proper-block
models, kept separate from the earlier numerical full-orbit models.
The infinite family proof and finite verification scopes match.
