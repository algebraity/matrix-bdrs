# Formal convergence from paired-column synchronization

**The generic sector theorem and the complete positive paired-matrix
clients are verified in Lean.** Every positive finite nonempty-row,
three-column kernel whose actual ordinary response preserves one
column-pair log gap with gain in `[0,11/16]` has whole-history
convergence from every positive current/previous pair. The original
matrix theorem preserves the same kernel, positive auxiliary vector,
positive equal-total individual targets, positive factors and both
prescribed margins. The [generic original theorem](../../../lean/3x3/paired_column_synchronization_convergence/SectorOriginal.lean)
and [concrete clients](../../../lean/3x3/paired_column_synchronization_convergence/PairedClients.lean)
are linked directly to their sources.

For the literal matrix

\[
K=\begin{pmatrix}a&1&1\\1&a&1\\1&1&e\end{pmatrix},\qquad
a,e>0,\qquad\left(\frac{|a-1|}{a+1}\right)^2\le\frac{11}{16},
\]

the all-input criterion is **derived**. Both intermediate maps reverse
when `a<1`; their composition restores the required sign. Every positive
`e`, ties, rank loss and indefinite cases are included. The interval
`1/5 <= a <= 5` and the earlier positive `J+diag(b,b,d)` enhancement
are proved corollaries.

For every original total `C>0`, targets `C/3`, and positive auxiliary,
put

\[
R=\frac{\sqrt{1+4e(a+1)}-1}{2e},\quad q=(1,1,R),\quad H=a+1+R.
\]

The explicit limit is `C/(3H) * diag(q) * K * diag(q)` and both margins
are `C/3`. Arbitrary positive row and column gauges and a simultaneous
permutation are also verified, retaining both actual cumulative seeds
and the same original auxiliary. Their positive factors and permuted
explicit matrix limit are supplied by the [gauge theorem](../../../lean/3x3/paired_column_synchronization_convergence/PairedGauge.lean).

The generic theorem derives the positive grouped two-column model,
its common fixed direction, a full-system local basin about the actual
possibly nonzero fixed state, compact-cluster entry and whole pair
convergence. The concrete tops supply no fixed-point, rank, local
stability, entry, work, velocity or future-tail hypothesis.

The [source manifest](LEAN_SOURCE_MANIFEST.json) freezes eleven new
bodies, 1,523 lines, 155 files, 136 dependency modules, 205 import edges
and 36 named theorem reports. Root, Agent2 and Agent4 independently
completed full final source and API reviews. Agent3 separately audited
the whole package. All 1,292 earlier frozen references and README remain
unchanged.

Two independent runs of the unchanged [canonical driver](../../../code/3x3/paired_column_synchronization_convergence/check_lean.sh)
started with empty private project caches. Both compiled all 136
modules with actual exit zero and nonempty objects. Every one of the
383 raw axiom reports was checked; the two inherited duplicate names
leave 381 distinct names. All 36 named tops use exactly `propext`,
`Classical.choice` and `Quot.sound`. The full logs and every compiled
object are byte-identical between the runs. Both owned terminal handles
were consumed; no rebuild was repeated.

The [author final gates](AGENT3_FINAL_GATES.json),
[parent final gates](ROOT_FINAL_GATES.json),
[independent reconciliation](AGENT3_BOTH_BUILD_RECONCILIATION.json)
and [semantic audit](LEAN_AUDIT.md) bind the actual evidence. The
[formal verification interface](../../../proofs/3x3/paired_column_synchronization_convergence/VERIFICATION.md)
and [before-code route](../../../proofs/3x3/paired_column_synchronization_convergence/FORMAL_ROUTE.md)
describe the mathematical and original-history connection.

The earlier eighteen-file analytic packet and its report are preserved.
The generic theorem has an explicit all-input sector criterion; the
concrete paired clients discharge it. Unrestricted positive
`3x3`, `3xn` and `mx3` convergence remains open and research remains active.
