# Weighted seven-by-five point: formal verification

`BDRS.CompactSevenFive.seven_by_five_counterexample` constructs one
positive actual input matrix `M : Fin 7 → Fin 5 → ℝ` and one positive
original auxiliary start at the fixed positive rational probability
marginals `r,c`. The column marginal is weighted. For the original
`bdrsStep r c` iteration, the theorem proves:

- the matrix sequence repeats every six updates from update one;
- the six matrix phases at updates one through six are distinct;
- every positive tail period is at least six;
- the matrix sequence does not converge.

The literal top is
[CompactSevenFiveCounterexample.lean](../../../lean/7x5/compact_state_six_cycle/CompactSevenFiveCounterexample.lean).
It obtains its real root inside the proof, without an assumed interval
certificate or orbit. The resulting `M` and auxiliary start depend on
that real root. Rationality of the fixed kernel and marginals does not
assert rationality of `M` or the start.

## Exact model and weighted binding

The fixed model is the compact forty-significant-digit preparation,
followed by exact row normalization. Its state packet is
`632280120e6c4fb5d2d1224155fe1c8ad1842b0de4554240d6f205458ee24246`;
its twenty-four-control shooting packet is
`3521b4e883816bacd5fe025e06ea2db22815459d1187cb0910701072220a23bd`.
These arrays define a separate rational model from the two earlier
300-digit preparations and from the incoming unrounded guidance.

The new concrete layer retains `c_j/c_4` both in its actual normalized
Sinkhorn coordinate and in its exact center prefactor. Common positive
integer column numerators and a common denominator prove positivity
and total one for `c`. The weighted prefactor identity is checked as
an exact natural-number cross product before conversion to real
quotients. The before-use specification is
[FORMAL_WEIGHTED_ROUTE.md](FORMAL_WEIGHTED_ROUTE.md).

Nearest posterior rounding uses the new scale `2^8192`. Identifiers
named `p512` or `L512` in the fresh concrete layer refer to this scale;
older packets are unchanged. The positive posterior tables, their
ranges, all denominator enclosures, the weighted prefactor, 576
selector-Jacobian entries and 576 defect entries are bound to these
literal data. The twenty-four-column factor is retained in the
entrywise Newton derivative bound.

The generic finite-Newton theorem supplies a root in the multiplicative
cube of radius `10^-20`, using `||C||∞ ≤ 64`, center defect at most
`10^-38`, center derivative error at most `10^-10`, and the existing
`8000R` entry variation bound. The resulting formal contraction bound
is `56328131/48828125000000`. All fifteen current-phase pairs are
separated over the entire cube.

The actual initialization is `M = K diag(x⁰)` and
`v = x⁰/x⁵`. The current-first positive-state realization proves the
original updates for every time. Positive variable scalar gauges are
allowed; their cancellation in the actual matrices proves the matrix
tail and phase conclusions. No auxiliary-periodicity premise is used.

## Frozen sources and checks

The canonical complete driver is
[check_lean.sh](../../../code/7x5/compact_state_six_cycle/check_lean.sh).
The [manifest](../../../results/7x5/compact_state_six_cycle/LEAN_SOURCE_MANIFEST.json)
has SHA256
`3fc86a077e27220659f110b1ef0d3a2ba6cfc288beb151e4b60bfa455fdf13b6`.
It binds 31 Lean modules and 41 files: nine fresh concrete modules,
22 unchanged generic modules, the driver, the exact packets and
their supporting producer/parser sources. Every generic source hash
matches the previous frozen eight-by-five closure.

Agent3 produced the new posterior packets with
`export_binding8192.py`; compatibility filenames retain an `AGENT4`
prefix. That prefix does not assert independent authorship. The
separate Agent4 audit reconstructs all 420 posterior entries, the
24 weighted prefactors, all selector and defect entries, and all
phase gaps. Agent3's safe literal parser independently matches all
25 definitions and 2,844 integers to the exact packets. Agent4's
complete nine-source, literal and frozen-hash audit passed at
2026-11-16 17:48:35 UTC. Agent2's separate full nine-source audit,
25-definition literal match and all 41 frozen-hash checks passed
at 17:52:53–17:53:06 UTC. See the matching result-directory receipts.

All nine fresh sources compiled individually; the final top printed
only `propext`, `Classical.choice` and `Quot.sound` at
2026-11-16 17:46:08.212534 UTC. Agent3's complete canonical
empty-cache replay passed at
**17:50:06.199856–17:54:14.662618 UTC** in the private
`.work/agent3-compact-seven-five-cold-isolated` tree. All 41 main
and copied hashes matched; all 31 ordered compiler exits were zero;
all 31 objects were nonempty. All 51 printed axiom reports used
subsets of the standard three, every named top was found, and the
final point theorem reported exactly those three. See
[AGENT3_REBUILD.json](../../../results/7x5/compact_state_six_cycle/AGENT3_REBUILD.json).
The compiler handle was consumed with exit zero; no job remains.

The coordinator's complete canonical empty-cache replay passed at
**2026-11-16 17:47:58.218255–17:52:05.646721 UTC**. It independently
matched all 41 source/copied hashes, all 31 ordered zero compiler
exits and nonempty objects, and all eight named top axiom reports.
See [ROOT_REBUILD.json](../../../results/7x5/compact_state_six_cycle/ROOT_REBUILD.json).

## Scope kept separate

This base top does not explicitly assert rank five, distinct row
directions, stability, openness, a sharper root displacement,
uniform marginals or any larger-shape family. Exact rank/row checks
and analytic consequences have their own records.

[ROOT_IDENTITY.md](ROOT_IDENTITY.md) gives a separate same-model
center-containment and uniqueness bridge to the eight-state
certificate. The base top needs neither that bridge nor an identity
with another certified root. It proves no universal two-row
convergence theorem.
