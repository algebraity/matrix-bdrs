# Certified convergence of positive three-block complementary lifts

The actual original iteration converges for every positive finite matrix

    H_ij=d_i*(J-aI)_(pi(i),tau(j))*e_j, 0<=a<1,

with positive gauges, three nonempty row and column blocks, and positive
original marginals whose six block totals are C/3. Individual target
masses within a block may differ. EVERY positive original auxiliary is
covered, and the WHOLE original matrix sequence converges to

    Mstar_ij=3*r_i*c_j*(J-aI)_(pi(i),tau(j))/(C*(3-a)).

Its positive factors of the SAME H are
`r_i/[d_i(3-a)]` and `3c_j/(C e_j)`. BOTH individual original margins
are r,c at their original common total C. The all-pair theorem covers
arbitrary positive cumulative seeds; grouping is justified only after
the two actual outputs Q2,Q3 have acquired the produced shape.

For a>0 the family has ordinary rank exactly three, proved by a positive
selected minor. It therefore supplies genuine 3xn and mx3 rank-three
families for every opposite size at least three, under the explicit
block targets. Uniform individual marginals additionally require equal
block cardinalities, and thus divisibility by three on the longer side.
The a=0 rank-one case is included without a rank assumption.

The same formal closure also DERIVES ambient open convergence
neighborhoods about every such base. Nearby positive matrices and both
target vectors may break the block structure and its mass conditions.
At THEIR arbitrary equal total, EVERY positive original auxiliary
converges to positive factors of the SAME nearby matrix with BOTH
individual nearby margins. The neighborhood is selected before the
auxiliary; its fixed point, local frame, compact absorber and robust
finite entry are derived from the proved all-pair base.

The principal tops are `Data.original_converges`,
`Data.positive_scaling_limit`, `Data.rank_eq_three` and
`Data.original_convergence_neighborhood` in the namespace
`BDRS.ThreeBlockComplement`. Their sources are
[ThreeBlockConvergence.lean](../../../lean/general/three_block_symmetric_complement_convergence/ThreeBlockConvergence.lean),
[ThreeBlockRank.lean](../../../lean/general/three_block_symmetric_complement_convergence/ThreeBlockRank.lean)
and [ThreeBlockNeighborhood.lean](../../../lean/general/three_block_symmetric_complement_convergence/ThreeBlockNeighborhood.lean).
Data contains only the stated structural, positivity and block-mass
facts; no scalar, energy, work, basin, entry, future-tail or rank-only
convergence premise is supplied.

All certification gates closed on 2026-11-17 UTC. The
[frozen manifest](LEAN_SOURCE_MANIFEST.json), SHA `8aef531f`, pins seven
new bodies with 685 lines, 183 files and the exact 157-module closure
with 237 local import edges. Root, Agent2 and Agent4 independently read
every final new body and checked its actual APIs, driver and source
hashes. Two separate unchanged canonical whole-closure builds started
from EMPTY project caches:

- Author: 08:13:00.282430–08:22:13.510311, actual exit 0 consumed.
- Coordinator: 08:13:54.274654–08:23:07.411794, actual exit 0 consumed.

Each build checked all 183 main/private pins, all 157 ordered zero exits
and actual nonempty objects, 418 raw /416 unique allowed-axiom reports
and all 25 named tops with exactly `propext`, `Classical.choice`,
`Quot.sound`. Both whole logs AND all 157 objects are byte-identical.
The two repeated inherited chord-projection reports have identical
axiom sets. [ROOT_FINAL_GATES.json](ROOT_FINAL_GATES.json) and the
independently reconciled [AGENT3_FINAL_GATES.json](AGENT3_FINAL_GATES.json)
record complete closure. All 718 listed prior references and the
additional 79-file historical provenance packet remain unchanged.

The result supplies no numerical radius, claim at the nonnegative a=1
boundary, or theorem for all rank-three matrices. General positive
3x3/3xn/mx3 convergence remains open. The earlier eight-file analytic
packet, including its [REPORT.md](REPORT.md), is preserved; this is its
separate formal follow-on. No solver, interval experiment, Python status
or README edit is used in the proof.
