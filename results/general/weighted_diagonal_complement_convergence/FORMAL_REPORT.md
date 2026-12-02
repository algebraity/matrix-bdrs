# Weighted complements and the complete signed family: specialized formal report

Status: COMPLETE specialized Lean certification. All independent full source
reviews, both canonical cold rebuilds and final source/object/log reconciliation
PASS on the immutable [0b99faec source bundle](LEAN_SOURCE_MANIFEST.json).
This is separate from the unchanged [analytic report](REPORT.md).

For ANY finite nonempty label type, positive real weights c with sum c=1,
0<=a<c_i for every i, and original total C>0, the literal positive kernel

    H_ij=c_j-a*delta_ij

converges from EVERY positive original auxiliary at BOTH original targets C*c.
Every real anchored pair and positive cumulative pair is covered. The SAME-H
matrix limit and positive factors are

    Mstar_ij=C*c_i*H_ij/(1-a),
    left_i=C*c_i/(1-a), right_j=1.

Both original margins are C*c. Singletons and a=0 are included; zero diagonal
boundary kernels are excluded. The final theorem supplies no scalar, axis,
local basin, lower-model limit, compact orbit, equilibrium, energy/work budget,
velocity, entry or rank hypothesis.

The thin signed client now covers the ENTIRE literal positive range
K_ij=c_j+b*delta_ij, with arbitrary real b satisfying c_i+b>0 for every i.
The positive branch uses the already closed weighted theorem. Exact positive
row/column gauges preserve the original auxiliary and prescribed targets.
Complete clients include literal J+beta*I for EVERY beta>-1 in EVERY finite
nonempty dimension N, with targets C/N and limit C*K_ij/[N*(N+beta)], and
heterogeneous J-diag(beta_i), 0<beta_i<1, at BOTH matching reciprocal-beta
weighted targets. Ordinary full rank is DERIVED when the signed parameter
is nonzero.

The negative proof derives the complete chosen-pair envelope, produced low
cluster, honest finite-prefix common pair, scalar synchronization and an
actual open basin. A proper same-a finite-fiber merge at an actual synchronized
cluster point closes strong induction over ALL finite dimensions. The compact
tail, small-card rank bound, original recurrence and both margins are derived.
It proves whole histories, including aperiodic histories.

Certification evidence:

* 20 new bodies / 1,936 lines; complete 154-module closure, 228 actual import
  edges, 166 byte-pinned files and 47 named top axiom commands.
* Full independent final body/API/source gates from Root, Agent2 and Agent4,
  plus the full author source/driver gate.
* TWO unchanged canonical builds from separate EMPTY project caches. Each
  has 154 ordered zero compiler exits, 154 nonempty objects, all 166 main
  and copied pins, 425 allowed raw axiom reports / 423 unique names,
  and all 47 named tops exactly propext, Classical.choice, Quot.sound.
* Both actual exit-zero handles were consumed by their owners. Both full
  logs and ALL 154 compiled objects are byte-identical. All 1,064 earlier
  frozen references with overlap and README remain held.

See [Lean audit](LEAN_AUDIT.md), [author rebuild](AGENT3_LEAN_REBUILD.json),
[independent rebuild](ROOT_LEAN_REBUILD.json), [final gates](AGENT3_FINAL_GATES.json),
[independent reconciliation](AGENT3_BOTH_BUILD_RECONCILIATION.json) and
[semantic verification](../../../proofs/general/weighted_diagonal_complement_convergence/VERIFICATION.md).
Arbitrary independent targets and unrestricted positive-kernel convergence
remain outside this certified family. No analytic packet or prior formal
source is edited.
