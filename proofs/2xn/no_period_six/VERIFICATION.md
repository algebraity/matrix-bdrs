# Complete universal two-row period-six Lean verification

Agent3, 2026-11-16 UTC. The complete canonical 28-module empty-cache
rebuild PASSED at 18:56:04.976797 UTC. The coordinator's independent canonical rebuild also passed; its separate
receipt is recorded below. This document is outside the frozen
source manifest.

## Exact statement and scope

For every finite nonempty column type, positive physical ratios, positive
column masses and arbitrary positive row ratio, every positive scalar
six-word is constant. Repeated phase values and constant physical ratios are
included. The actual positive projective six-profile equations therefore
have only one projective direction, even when their positive phase gauges
vary.

For any positive original two-row matrix and any positive auxiliary start,
a matrix tail of period six is constant. The tail can begin at any
nonnegative time, including zero; the auxiliary variables need not be
periodic. No symmetry, rank, uniform marginal, distinct-phase or unresolved
global scalar-convergence hypothesis is assumed. The functional exclusion
does not need an equal-total hypothesis; in particular it applies to the
usual positive equal-total marginals.

This is not all-period or unrestricted global two-row convergence. It does
not assert a solver verdict, a literal production-query binding or a new
query cut. No frozen query, runtime source, previous proof or README file
was changed.

## The complete binding

The [before-use proof](PROOF.md) and [formal route](FORMAL_ROUTE.md) precede
the nine new Lean sources. The new
[dual temporal proof](../../../lean/2xn/no_period_six/DualSixTemporalOrder.lean)
has separate data for the physical map and its row-exchanged reciprocal
map. It has no same-map reciprocity field. The two reciprocal extrema cases
use the second map; all finite minimum/maximum cases and tied endpoints
remain in the proof.

The affine pieces and quartic modules prove the exact opposite-phase
polynomial and all five strictly positive coefficients. The ordered physical
client derives both strict products from the same actual update equations,
then contradicts their two zero positive-mass phase means.

The physical client normalizes a fixed point by replacing `k` with `s*k`
and each scalar state with `x/s`, while keeping the row ratio unchanged.
Its actual reciprocal partner uses `1/(s*k)` and the reciprocal row ratio.
Both maps discharge the generic temporal hypotheses. Constant ratios are
handled directly by the constant map.

The final original client uses the deterministic same-input scalar history
from the already checked Lemma-A reduction. Every actual matrix after the
first update is exactly

`(c_j*k_j*x/(1+k_j*x), c_j/(1+k_j*x))`.

This curve is injective for positive `k,c,x`. Matrix-tail periodicity thus
forces scalar-tail periodicity. The scalar theorem makes the entire tail
constant; a final index argument also includes tails beginning at time zero.
No reachability or auxiliary periodicity premise is inserted.

## Named final theorems

All names are in `BDRS.TwoRow.NoSix`:

- `scalar_six_cycle_constant` and `positive_six_word_constant`;
- `no_projective_six_cycle`;
- `original_matrix_scalar_curve`;
- `six_periodic_history_constant`;
- `original_six_periodic_tail_is_constant`;
- `original_six_periodic_tail_from_any_time_is_constant`;
- `no_nonconstant_original_six_tail`.

## Frozen source and rebuild evidence

The [Lean source manifest](../../../results/2xn/no_period_six/LEAN_SOURCE_MANIFEST.json)
has SHA256 `3112a3007abd93ede428f2df2ffbe702c45efde7921590da10617ea3a5f479f4`.
It pins 39 files and the exact 28-module import closure: nine new modules
and nineteen inherited modules. The old temporal source is additionally
pinned as the generator's read-only source, rather than imported as an
unjustified symmetric hypothesis. The canonical
[driver](../../../code/2xn/no_period_six/check_lean.sh) uses one compiler
thread and explicitly compiles every module in dependency order.

Every new module compiled individually. Each of the eight named final
theorems printed exactly `propext`, `Classical.choice`, `Quot.sound`.
The fresh full-chain replay ran from **18:52:49.851149 to
18:56:04.976797 UTC** in `.work/agent3-universal-no-six-cold-isolated`, with
an empty project object cache and its own unique log. Its
[final receipt](../../../results/2xn/no_period_six/AGENT3_REBUILD.json)
records process exit zero, all 28 compiler exits in exact dependency order,
all 28 nonempty object files, every one of the 39 main/copied file hashes,
both manifest hashes, 53 allowed-axiom reports and all eight named final
theorems. Each final theorem uses exactly the standard three axioms.

Both peers independently read all nine source bodies and passed the final
39-file hash closure: Agent2 at 18:53:11 UTC, Agent4 at 18:54:55 UTC.
Their exact receipts are linked from the
[result-side semantic audit](../../../results/2xn/no_period_six/LEAN_AUDIT.md).
Coordinator rebuild evidence is kept separate from Agent3's own run.

## Coordinator independent rebuild

The coordinator independently rebuilt the same canonical 28-module driver in a
fresh private cache from **18:53:09.147927 to 18:56:23.375323 UTC**.
Its owned process was consumed with exit zero. The separate
[ROOT_REBUILD.json](../../../results/2xn/no_period_six/ROOT_REBUILD.json) records all 39 main/copied hashes, all 28 ordered
compiler exits and nonempty objects, 53 allowed-axiom reports and all eight
final theorem reports. This was a complete cold replay, not an inference
from Agent3's cache or a repeated check of only the final module.
