# Formal statement and verification interface

The Lean package implements the complete [formal route](FORMAL_ROUTE.md),
which received three full mathematical and installed-API reviews before
specialized source was written. The earlier analytic report and its eighteen
frozen sources remain unchanged. Runtime closure is recorded separately in
the result directory's `FORMAL_REPORT.md` and actual rebuild receipts.

The generic theorem `sector_all_pairs_attracted` concerns every positive
finite nonempty-row, three-column kernel, positive row and column targets
with equal total, and every anchored current/previous pair. Its sole
additional input is the literal all-positive-input `GlobalPairSector`
criterion for columns zero and one, with gain in `[0,11/16]`. It derives
synchronization, the actual tied-column response and grouped individual
targets, a positive common fixed column, a full-system open basin, compact
cluster entry, and whole pair convergence. The grouped rank-at-most-two
condition is proved inside the package. A positive fixed column's local
basin is derived about its actual, potentially nonzero, anchored state.
Neither an initial-pair restriction nor a supplied entry, fixed point,
rank, local-attraction, work, velocity or future-tail assumption is present.

`sector_history_has_profile_limit` transfers this result to every positive
raw cumulative pair satisfying the literal recurrence. The rank-free
`sector_original_converges` then preserves the same original kernel,
positive auxiliary vector, and both original individual target margins.

The concrete kernel is `[[a,1,1],[1,a,1],[1,1,e]]`, where `a,e>0` and
`(|a-1|/(a+1))^2 <= 11/16`. `paired_global_sector` proves the required
all-input criterion using two actual same-input denominator half maps.
For `a<1` both halves reverse order; the exact square restores the final
sign. Ties and every positive third diagonal entry are included. No PSD,
ordinary-rank or fixed-point premise is supplied. `paired_original_limit`
applies at every original total `C>0`, targets `C/3`, and positive
auxiliary vector. The interval `1/5<=a<=5` and the earlier positive
`J+diag(b,b,d)` enhancement are derived clients.

Set `R=(sqrt(1+4*e*(a+1))-1)/(2*e)`, `q=(1,1,R)` and `H=a+1+R`.
The package proves `R>0`, `e*R^2+R=a+1`, its positive-root uniqueness,
`q_i*(K*q)_i=H`, the actual fixed profile, and the explicit matrix limit
`C/(3*H) * diag(q) * K * diag(q)`. Both margins equal `C/3`.

`gaugedPaired_original_limit` additionally permits arbitrary positive row
gauges `d`, positive column gauges `f`, and a simultaneous permutation
`sigma`. Its literal input is `d_i*K_(sigma i,sigma j)*f_j`. The actual
raw history is transformed by `Z_(n,l)=f_(sigma^-1 l)*Q_(n,sigma^-1 l)`;
both original seeds are retained. The moving anchor under the permutation
is divided out from the actual positive limit. The matrix limit is the
permuted explicit matrix above, with positive factors
`C*q_(sigma i)/(3*H*d_i)` and `q_(sigma j)/f_j`. The original auxiliary,
original kernel and both original margins are preserved.

Root owns only `SectorAxisMerge.lean` and `PairedHalfLog.lean`; Agent3
owns the remaining bodies. The scalar helper and gauge module are
dependency subdivisions of the reviewed route. The canonical driver
lists the complete local-import closure in dependency order and invokes
the unchanged shared Lean helper once per module, with one compiler at
a time. Each independent cold build copies every frozen source into a
new private tree with no project `.olean` files. Installed Mathlib
objects are reused read-only. Actual ordered compiler exits, nonempty
objects, copied and main source hashes, all printed axiom lists, and
every named top must be checked. Named tops must use exactly
`propext`, `Classical.choice` and `Quot.sound`; no paper, solver,
runtime status or Python result is an axiom.

The analytic boundary `a=0` or zero matrix entries is not claimed by
the concrete positive paired theorem. The generic sector remains an
explicit input criterion, while the concrete clients derive it. This
package does not prove convergence for unrestricted positive kernels,
general circulants, arbitrary large paired contrasts, or a new open
neighborhood. Broader research remains active.
