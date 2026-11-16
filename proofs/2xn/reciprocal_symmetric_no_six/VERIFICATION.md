# Reciprocal-symmetric six-cycle exclusion: formal scope

The new nine-module Lean layer proves that every positive period-six
scalar word for balanced two-row data with a reciprocal-invariant finite
column-ratio measure is constant. Repeated ratios, arbitrary positive
column masses, repeated phase values, and periods smaller than six are
included. The all-ratios-one branch is proved separately.

`SymmetricMeasure k c` states equality of the finite physical measure
and its reciprocal pushforward by equality of every finite weighted
test-function sum. This includes grouped equal reciprocal masses and
has a concrete mass-preserving-permutation certificate. Symmetry is an
explicit physical hypothesis; two rows alone do not supply it.

The new proof chain binds the exact paired-response sign, the physical
bare-extrapolation and crossing inequalities, and same-map reciprocity.
Actual current monotonicity follows from positive finite weighted
Cauchy, not an assumed root function. The two needed lag products then
follow from that bound and the previously formal strict lag-product
identity. A four-term positive polynomial sum is the final contradiction.

The full finite minimum/maximum argument is proved in `SixTemporalOrder`.
It covers every six-tuple by rotation, reciprocal rotation, tied extrema
and all possible extremal placements. Thus the final scalar theorem
does not assume the ordered six-profile normalization. The older
analytic order proof was the before-use specification for this finite
step, rather than an axiom or an unbound premise.

`no_projective_six_cycle_of_reciprocal_symmetry` applies the existing
actual arbitrary-two-row scalar reduction to positive projective
six-phase equations. It explicitly assumes equal row masses and
reciprocal symmetry of the literal physical ratios `K(0,j)/K(1,j)`
with column masses c. Every phase is then a positive multiple of phase
zero. The original matrix, its Sinkhorn map and all gauges are the same
through this reduction; covariance or a permutation profile is absent.

The separate literal `symmetric_three_family_infeasible` client binds
the proposed physical Fin3 ratios `(1/M,1,M)` and normalized masses
`(eta,1,eta)/(1+2eta)` on its strict temporal domain. It excludes the
three actual phase equations. It does not prove a query-parser theorem
or by itself bind the emitter's cleared polynomial syntax.

The canonical driver is
`code/2xn/reciprocal_symmetric_no_six/check_lean.sh`.
The [frozen manifest](../../../results/2xn/reciprocal_symmetric_no_six/LEAN_SOURCE_MANIFEST.json)
has SHA256
`854da86f4e6516080300c58a8ed38727a5b17827793f3c63311fbaaaaedf0761`:
24 Lean modules and 32 files. The nine new sources have 1,021 lines.
The fifteen inherited modules and their source files are unchanged.

All new proof modules compiled individually with only `propext`,
`Classical.choice`, and `Quot.sound`. Agent3 then ran the complete
canonical driver in a fresh empty private cache at
**2026-11-16 17:23:34.018909–17:25:34.078572 UTC**. Every one of the
24 ordered compiler exits was zero; all 32 main/copied hashes matched;
all 24 objects were nonempty; all 40 printed axiom reports used a subset
of the standard three, and all ten named tops were found. See
[AGENT3_REBUILD.json](../../../results/2xn/reciprocal_symmetric_no_six/AGENT3_REBUILD.json).
Additional independent peer and coordinator evidence is recorded in
the matching results directory as it finishes.

The coordinator's independent complete canonical empty-cache replay
passed at **17:56:23.888762–17:58:50.673615 UTC**. All 32 main/copied
hashes matched; all 24 ordered compiler exits were zero; all 24
objects and ten named standard-three-axiom tops were checked, along
with all 40 printed axiom reports. See
[ROOT_REBUILD.json](../../../results/2xn/reciprocal_symmetric_no_six/ROOT_REBUILD.json).
Agent4's full nine-source/hash audit passed at 17:28:45 UTC, and
Agent2's separate final nine-source/hash audit passed at 17:40:12 UTC.

This formal result is period-six and restricted to the stated physical
symmetry class. It proves no all-period or global two-row convergence,
no absence of aperiodic failure, no result for arbitrary balanced-row
kernels, and no solver SAT or checked UNSAT. The staged family search
and its inputs are unchanged by these proofs.
