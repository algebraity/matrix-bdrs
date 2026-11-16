# Agent4 structure and row-lift extension audit

Recorded2026-11-16 09:26 UTC. **PASS** after reading all three new
sources in full: `CompactFiveStructure.lean`,
`CompactFiveStrongCounterexample.lean`, `CompactFiveRowLifts.lean`.
The unchanged concrete root and original-realization chain has the
separate [full audit](AGENT4_LEAN_AUDIT.md).

At09:25:48.159269–.180106 UTC all41 structure-manifest and58 lift-manifest
file hashes matched. Manifest hashes are respectively
`79e7d5d0bb7a00541a3daf87489b98790aa507371e995aa428ea46708f65cdea` and
`a62111ff66faaf5082379f562bab6af96756f50cc04ee5eaa84b568220d35925`.
Full finite comparison: [AGENT4_LEAN_EXTENSION_CHECK.json](AGENT4_LEAN_EXTENSION_CHECK.json).
No compiler or numerical solver was invoked by this audit.

The exact positive integer leading5×5 minor has nonzero determinant;
positive row-denominator scaling transfers this to K, whose five-column
rank is therefore5. Multiplication by a positive diagonal phase vector
preserves rank. Each pair of distinct kernel rows has a nonzero columns0/1
minor; the same remains nonzero after positive column scaling. These
integer data already match all source literals and the independently
checked physical model. The stronger theorem constructs its actual M
from the same shooting root used for its cycle conclusion, so the rank,
all12 nonproportional row directions and failure hold simultaneously.

For every m≥12, the explicit surjection keeps one representative of each
old row and assigns extra rows to row0. Positive equal splits inside
fibers give positive row probabilities summing to one. The previously
audited exact grouped-row theorem gives equality of tail matrix states
if and only if their old aggregated states agree. Hence period6,
injectivity, least tail period and nonconvergence all transfer. Uniform
c=1/5 is unchanged; lifted row directions may repeat. The source does not
claim that all lifted row marginals are uniform or that arbitrary starts
fail.

These optional formal results strengthen the base theorem by same-root
rank5/distinct12 rows and by exact duplicate-row lifts. They do not
formalize the separate numerical-root identity, stable graph, openness,
all-distinct larger lifts, or integer/rational original inputs. Parent
owns the fresh independent rebuild; this is a source/semantic/hash audit.
