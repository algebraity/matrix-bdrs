# Global convergence under marginal-weighted row overlap

The complete original-algorithm theorem
`BDRS.MarginalOverlap.marginal_overlap_bdrs_converges` compiled successfully
at **2026-11-16 01:26:44 UTC**, with only standard Lean axioms.
Reproduce from source with
`bash code/general/marginal_overlap_convergence/check_lean.sh`.

Toolchain: Lean 4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc; read-only mathlib from
`/hdd/math/machine-proofs-omfg`. The generic checker supports path overrides,
uses one worker per module, and puts all new build artifacts in `.work/lean`.
Exact module start/stop events are recorded in the Agent3 provenance ledger.

## Exact formal condition

For arbitrary nonempty finite row and column types, let K,r,c,v be strictly
positive, with equal total row/column mass. Supply positive bounds B_li
satisfying, for every l,i,j,h,

`K_lj K_ih ≤ B_li K_ij K_lh`.

Define θ_i=r_i/(Σ_l r_l B_li). If Σ_i θ_i>2/3, the theorem produces
positive a,b and proves convergence of the **actual original** BDRS matrix
iteration from (K,v) to diag(a)Kdiag(b), together with both exact prescribed
marginal identities. Arbitrary positive auxiliary initialization and arbitrary
positive equal marginal total are covered. No restriction on c beyond these
conditions appears in the overlap test.

This certificate form accepts every valid upper bound on each row-pair
cross-ratio spread. In particular the exact spread used in the written
analytic theorem satisfies the displayed inequalities. The formal theorem
does not need a maximization routine or a pre-supplied differentiability,
contraction, fixed-point, scaling or convergence premise.

## Trusted chain

`OverlapPrimitives.lean` proves the common-row coordinate difference bound
for stochastic matrices and global geometric decay of nonnegative scalar
errors e(n+2)≤κ(2e(n+1)+e(n)) when 0≤κ<1/3. The proof uses a uniform
two-step factor 3κ, handles κ=0 directly, and proves the Tendsto conclusion.

`PosteriorOverlap.lean` derives normalized row probabilities from K,z,
their row-pair ratio bounds from the displayed cross inequalities, the
uniform posterior lower bounds θ_i, and the common overlap of the factored
Sinkhorn Jacobian. All finite-sum normalization and inequalities are proved.

`LogPath.lean` differentiates the actual log-Sinkhorn map along arbitrary
real affine paths using finite sums, exponentials and positive quotients.
It checks the exact Jacobian factorization and uses the scalar mean value
inequality to prove the global coordinate/Hilbert contraction. No Jacobian
or operator-norm assumption is accepted as input.

`Oscillation.lean` constructs oscillation as the finite maximum of all
coordinate differences. It proves the needed norm comparisons, uses Banach
with sup-norm factor 2κ<1 to construct the normalized fixed point, and then
uses oscillation with the sharper κ to prove convergence of every inertial
orbit. The Banach norm and inertial error norm are correctly distinguished.

`GlobalConvergence.lean` proves Σθ≤1, applies the preceding contraction,
derives the exact logarithmic recurrence from arbitrary original cumulative
vectors, and uses the existing formal R1/original-initialization reduction
to prove convergence of the original matrix iteration and its marginals.
It explicitly constructs both positive limiting diagonal factors.

## Scope and rate

This is full machine certification of global **convergence** under the
stated marginal-overlap condition, for all starts. The generic two-step
geometric projective-error estimate is also proved. The final top theorem
states Tendsto and exact limiting scaling/marginals; an explicit geometric
matrix-entry rate via smoothness is not separately stated/formalized.
The analytic proof includes that further rate conclusion.

This is a sufficient condition using the specified row marginal. It does
not prove convergence for arbitrary three-column matrices or increase a
universal threshold that must hold for all marginal vectors.

All accepted top theorem axiom reports contain only `propext`,
`Classical.choice`, and `Quot.sound`. No `sorry`, custom axiom, native-decide,
solver verdict, interval arithmetic or floating-point premise is used.
The analytic theorem is
[PROOF.md](../../../proofs/general/marginal_overlap_convergence/PROOF.md).
