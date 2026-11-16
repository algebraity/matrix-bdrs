# Exact four-column seed separator

First complete check of the polynomial and arbitrary-mixture theorem
succeeded 2026-11-16 01:09:49 UTC. The strengthened direct Sinkhorn
binding compiled successfully 2026-11-16 01:12:02 UTC. All calculations
use exact real numbers and integer/rational coefficients.

Run `bash code/4columns/positive_seed_separator/check_lean.sh`.
Toolchain: Lean 4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc, with read-only mathlib from
`/hdd/math/machine-proofs-omfg`. One worker per module; new build
artifacts remain in `.work/lean`. Start/stop events are appended to
[Agent3 provenance](../../../results/general/provenance/AGENT3.md).

`Separator4.lean` defines the exact positive input Z=(512,2048,1,16),
separator y=(-1,1,64,-1), and target p=(1024,1024,1,256)/2305.
The 35-term polynomial identity is checked by `ring`, and every monomial
is positive for all four strictly positive seed entries. Clearing the
four positive row denominators proves positivity of the separator on
the exact normalized response of every positive circulant seed. The
target separator is exactly −192/2305.

`no_positive_seed_mixture` quantifies over any nonempty finite index
type, arbitrary strictly positive real block weights, and arbitrary
strictly positive real seeds. It proves that their weighted responses
cannot equal the target. It imposes no finite exponent pool or upper
bound on the number of blocks. Normalization of the block weights is
not needed for this stronger separating-hyperplane contradiction.

`no_circulant_sinkhorn_relation` defines the actual block-circulant
matrix K[(i,h),j]=s_i[j−h], row masses w_i/4 and uniform column marginal.
It proves the exact column-denominator-to-mixture identity and excludes
S_K(Z)=8αq, where q=(8,32,16,1), α=2305/512. The source separately
checks Z=8z, z_j=q_{j+1}²/q_{j+2}, and the target relation p_j/Z_j=
(1/4)/(8αq_j). Thus the certificate is bound to the intended rotating
orbit direction and to the actual Sinkhorn formula.

`no_proportional_sinkhorn_relation` further excludes S_K(Z)=βq for every
β>0. It scales all positive block weights by β/(8α) to reduce such a
relation to the preceding contradiction. This removes any implicit scalar
normalization premise; no row-weight total is assumed.

A divisor-period seed is represented by repeating it to length four;
the finite mixture theorem covers that repeated positive seed without
restriction. The written analytic proof supplies the simple duplicate-row
interpretation for shorter blocks.

Scope: fixed q, uniform column marginal and circulant block symmetry.
This is an exact UNSAT family for the structured orbit query at that
direction. It is not universal four-column convergence, a general
period-four exclusion, or a three-column result.

The axiom reports contain only `propext`, `Classical.choice` and
`Quot.sound`. No `sorry`, custom axioms, native-decide, solver oracle,
floating-point premise or interval approximation is used.
