# Formal semantic verification of positive real rotating six-cycles

Agent 3 verification completed at **2026-11-16 03:40:20 UTC**. The canonical rebuild started
2026-11-16 03:35:29 UTC and was observed completed with exit 0 by
2026-11-16 03:39:20 UTC. Lean 4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, ran with one thread per module.
All printed theorem dependencies are `propext`, `Classical.choice`, and
`Quot.sound`. No solver, interval precision, search variables or assertions
enter this formal rebuild; those belong to the separate root certificates.

## Exact scope

[RotatingData](../../../lean/mx6/seed_parameter_six_cycle/RotatingData.lean)
accepts any positive real six-vector q. Its extrapolated input is
z_j=q_(j+1)^2/q_(j+2), alpha is the mean of z_j/q_j, and its normalized
balance target is z_j/(6 alpha q_j). The two inequalities q_2!=q_4 and
q_2!=q_5 suffice for a formal full-rotation-period test; there is no restriction
to powers of two or to the earlier 24-row q.

[RealCovariantSix](../../../lean/mx6/seed_parameter_six_cycle/RealCovariantSix.lean)
proves the original BDRS consequence for any positive finite kernel K with
rotation covariance and invariant positive row masses. The six exact balance
equations imply unit total row mass automatically. The constructed actual
input is K diag(R^-1 q), its positive initial auxiliary vector is
(R^-1 q)/(R^-2 q), and the column masses are all 1/6. The theorem proves
all-time original matrix identities, an exactly periodic tail, six distinct
matrix phases, and failure of matrix convergence.

[OrbitBlocks](../../../lean/mx6/seed_parameter_six_cycle/OrbitBlocks.lean)
and [OrbitCounterexample](../../../lean/mx6/seed_parameter_six_cycle/OrbitCounterexample.lean)
discharge covariance and the gradient/balance identity for arbitrary positive
REAL seeds of orbit lengths 1, 2, 3 or 6, including mixed divisors. This
includes the 44-row certificate's proper two-row orbit. The row-cardinality
identities include 18, 23, 24, 30, 42, 44 and 48. These are construction
interfaces, rather than an existence theorem for every indicated size.

## Literal certificate bindings and the remaining boundary

The generated `Certificate18/30/42/44/48.lean` files contain the exact fixed q,
seed centers, mass centers, control maps and box radii from the corresponding
interval JSON. Their saved z, alpha, balance target, input column factors and
initial vector are proved equal to the generic definitions. Every positive
real zero of the exact six residuals, and every zero in the declared box,
therefore gives the full original-algorithm counterexample above.

The separate `RationalNewton18/30/42/44/48.lean` files bind the rounded rational
Newton certificates. They are nearby SECOND models with their own fixed q
and seed centers. No equality with the interval model's root is asserted.
The analogous positive-point and box-root implications compile for all five.

**Root existence is still a premise of these formal theorems.** The directed
interval root checks, compact rational defect/norm checks, analytic Banach
bounds and row-pair separation have their own audited computational/analytic
status. None is silently promoted to a Lean theorem by this binding.
In particular, the literal modules do not themselves prove root existence or
153/435/861/946/1128 pairwise row separations. A future Newton layer must
remove the root premise before the 18-row existence claim is fully formal.

Agent 2 independently read all four generic sources at 2026-11-16 03:29:12 UTC,
matched every interval18 literal field at 03:33:09 UTC, and independently
parsed every interval model plus the distinct RationalNewton18 model and the
generator at 03:38:12 UTC. All audited values matched their JSON/Fraction
sources, including the padded storage of short seeds.

Replay from the repository root:

```sh
bash code/mx6/seed_parameter_six_cycle/check_lean.sh 18 30 42 44 48
```

The [analytic proof](PROOF.md) supplies independent mathematical context.
Per-shape `LEAN_BINDING.md` reports and SHA256 manifests bind each model's
sources and data. The canonical driver only recompiles; regeneration is
explicit through [the generator](../../../code/mx6/seed_parameter_six_cycle/generate_lean_parameters.py).

## Subsequent compact18 root closure

The separate rounded rational18 model now has full kernel-checked root existence,18 distinct actual input rows and original nonconvergence, completed2026-11-16 04:10:43 UTC. See [the complete18 proof](../../18x6/seed_parameter_six_cycle/VERIFICATION.md). The original interval model and other shapes remain separately scoped.
