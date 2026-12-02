# Global convergence for the entire symmetric complementary family

**Complete specialized Lean verification for 0<=a<1 closed
2026-11-17 07:07 UTC.** All three full source/semantic audits and two
independent complete134-module empty-project-cache builds passed.
The separately reviewed
[eight-section analytic proof](../../../proofs/3x3/symmetric_complement_convergence/PROOF.md)
also includes the nonnegative endpoint a=1. General positive3x3,3xn
andmx3 convergence remains open.

For every

    K_a=J-aI, 0<=a<1,

where J is the all-one3x3 matrix, the literal matrix BDRS algorithm
converges from **every positive original auxiliary initialization**, for
both uniform target vectors C/3 at **any C>0**. Thus its diagonal is
1-a and its off-diagonal entries are one. Every member with0<a<1
has rank three, and the contrast is unbounded as a approaches one.
The proof also covers **every positive cumulative starting pair**.

The limit is

    [C/(3(3-a))] K_a.

It has BOTH original target margins and positive row/column factors
of the SAME original input. The analytic theorem additionally treats
the nonnegative boundary a=1 directly: its diagonal stays zero and
its row and column denominators remain positive. No strict positivity
is claimed for that boundary matrix.

The main new mechanism is synchronization of one fixed coordinate
pair. A five-produced-state ordering argument finds two coordinates
whose gaps are small in two consecutive states. A single norm then
contracts that pair's actual inertial gap by99/100, regardless of
later largest-coordinate changes. Its sector and all norm constants
are derived from the physical response, with exact rational margins.
This is a finite-prefix structural argument, not a period bound.

The already proved uniform history absorber supplies a compact tail.
Every limit point then lies on the same exact two-class axis. On that
axis, a scalar inverse force has a convex potential and a genuine
implicit energy loss, including at a=1. Its entire orbit converges
to the balanced direction. Forward invariance and closedness of the
actual limit set therefore place the fixed pair in that set. The
actual trajectory enters the independently derived local basin, whose
invariance proves convergence of the WHOLE history.

No eventual fixed label, assumed scalar limit, supplied local entry,
unproved energy/work budget, periodicity or maximum-period premise
remains. In particular the proof does not assume decrease of either
the old row Jensen energy or the
[exact dual-column entropy energy](../entropic_column_energy_increase/REPORT.md),
which can increase on this very family.

[Analytic final gates](ANALYTIC_FINAL_GATES.json) retain the three
independent full reviews. The
[frozen16-file manifest](ANALYTIC_SOURCE_MANIFEST.json), SHA256
`c236e12eb49d183a2246ccf8e6835fbfc7667d6e6cb4bb03395b8186bad17203`,
pins the374-line proof52b6b36b, all three component proofs and their
full independent gates. The
[publication check](ROOT_PUBLICATION_CHECK.json) also rechecks all
prior68,153 and26 frozen source files and the unchanged README.

The completed first Lean theorem covers the strictly positive domain
0<=a<1, including the rank-one a=0 case. Its principal original statement,
`BDRS.SymmetricComplement.actual_symmetric_complement_original_converges`,
is in
[ComplementOriginalConvergence.lean](../../../lean/3x3/symmetric_complement_convergence/ComplementOriginalConvergence.lean).
It retains the SAME original matrix, positive start and arbitrary
positive common total, proves the displayed explicit limit and BOTH
original margins, and has no supplied scalar, work, energy, rank,
local-stability, entry or future-tail premise. The scaling corollary
supplies the positive factors explicitly. The analytic a=1 boundary
is not assigned this formal status.

The formal proof uses the unchanged positive-kernel compact absorber,
the literal Mobius response and the frozen scalar convergence theorem
on exact axes. A compact cluster and continuity of one finite iterate
derive actual local entry; no limit-set classification is assumed.
The actual local basin is derived from the positive physical fixed-
column frame, C1 regularity, a convex mean value bound and Banach's
theorem. See the
[semantic verification](../../../proofs/3x3/symmetric_complement_convergence/VERIFICATION.md)
and [Lean audit](LEAN_AUDIT.md).

[Frozen formal source manifest](LEAN_SOURCE_MANIFEST.json), SHA256
`08a6001fc7cb630386127e5cffe2919291a57c1f05e93a979651a1d5281c4f98`,
binds17 complete new bodies/2,007 lines and the full134-module,
141-file closure with200 actual import edges. The
[canonical driver](../../../code/3x3/symmetric_complement_convergence/check_lean.sh)
was run unchanged in TWO separate empty project caches:

* [Author rebuild](AGENT3_LEAN_REBUILD.json):
  06:56:04.771258--07:03:53.872329 UTC, actual terminal exit0 consumed.
* [Coordinator rebuild](ROOT_LEAN_REBUILD.json):
  06:57:30.503337--07:05:18.979515 UTC, actual terminal exit0 consumed.

Both have134 ordered zero compiler exits/nonempty objects, all141
main/private source hashes and ALL21 named tops using exactly
`propext`, `Classical.choice`, `Quot.sound`. The two logs and ALL134
objects are byte-identical. Every one of364 raw allowed-axiom records
was checked;362 names are unique, with two identical inherited
left/right chord-comparison repetitions. All source and build gates
are closed in the independent
[coordinator final reconciliation](ROOT_FINAL_GATES.json) and
[author final reconciliation](AGENT3_FINAL_GATES.json). All earlier
68/153/132/26 frozen packages remain unchanged.

Scope: shape3x3; entire parameter interval stated above; arbitrary
positive original starts and uniform positive target total; no period
searched; solver/version none; variables/assertions none; arithmetic
exact rational inequalities, exact logarithms and analytic arguments;
no numerical, interval or finite-orbit execution. Lean compilation and
its exact source/build checks are recorded above. No README edit was made.
