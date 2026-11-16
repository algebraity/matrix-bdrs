# All-start convergence for at most two proportional column classes

The complete theorem
`BDRS.GroupedColumns.convergence_of_at_most_two_column_directions`
compiled successfully **2026-11-16 02:08:04 UTC**, standard Lean axioms only.
Run `bash code/mxn/two_column_directions/check_lean.sh` for the complete
current source chain using Lean 4.35.0 and the generic read-only mathlib
setup. Each module uses one worker and new artifacts stay in `.work/lean`.

## Exact structural hypothesis

`HasAtMostTwoColumnDirections M` is an explicit positive representation:
either M_ij=p_i b_j with positive factors, or M_ij=a_j B_{i,g(j)} where
B has two positive columns, a_j>0 and g maps surjectively onto Fin 2.
These are precisely the one-class or two-nonempty-class representations
of positive proportional columns. The first branch includes matrices
with a single column. No numerical rank, tolerance or cross-ratio bound
appears in the definition.

For every such matrix, every positive r,c with arbitrary equal total,
and every positive original auxiliary initialization, the theorem produces
positive diagonal factors for a limit, proves convergence of the **actual
original BDRS matrix sequence**, and proves both prescribed marginals.

## Checked grouping and delayed recurrence

`GroupedAlgebra.lean` defines grouped column masses C, weighted push-forward
E and the positive lift L(Q)_j=[c_j/(a_j C_{g(j)})]Q_{g(j)}. It proves
positivity, E∘L=id, exact row/column denominator identities, the actual
Sinkhorn push/lift identities and commutation of L with componentwise
extrapolation. No grouping or image proportion premise is assumed.

`GroupedConvergence.lean` starts from the formal cumulative recurrence of
an arbitrary original initialization. It proves that Q(n+2) has the lift
proportions, then groups the shifted tail Q(n+2). Only after both states
are images does it prove the exact two-column recurrence. It does not
commute grouping with extrapolation of the arbitrary original initial pair.

The complete all-initial-pairs mx2 theorem gives convergence of the grouped
column ratio. Positive lift weights yield a positive normalized limit for
every original column. The formal R1 theorem reconstructs actual BDRS
matrix convergence and both marginals, retaining arbitrary scalar drift.

`RankOne.lean` handles the one-direction case directly. It proves the
Sinkhorn output ratio is constant, so normalized cumulative vectors are
constant after the first image. This covers all positive row/column counts,
including a single column, without requiring an artificial nonempty second
group or dividing by a zero contraction constant.

`TwoColumnDirections.lean` combines the two complete cases into the top
structural theorem. All positivity and initial-prefix cases are explicit.
The top conclusion states convergence and positive scaling/marginals; the
closed-form grouped-column splitting rule is not separately a Lean theorem.

## Scope

This gives a structural convergence condition for arbitrary dimensions,
including three-column classes with unbounded cross-ratios. It does not
cover every ordinary rank-two matrix: such a matrix can have three or more
distinct column directions. It also does not assert transpose symmetry or
universal convergence for two-row matrices.

All final axiom reports contain only propext/Classical.choice/Quot.sound.
There are no `sorry`, custom axioms, native-decide, solver verdicts,
interval or floating-point premises. Analytic proof:
[PROOF.md](../../../proofs/mxn/two_column_directions/PROOF.md).
