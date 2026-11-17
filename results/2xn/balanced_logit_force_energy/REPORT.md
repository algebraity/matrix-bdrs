# Every positive two-row matrix converges with balanced row targets

The complete [eight-section analytic proof](../../../proofs/2xn/balanced_logit_force_energy/GLOBAL_CONVERGENCE.md)
proves convergence for **every strictly positive2×n matrix**, every
finite n≥1, **every positive original auxiliary start**, and arbitrary
positive column targets, whenever the two prescribed row masses are
equal. Column targets may have any common total R; row targets are
(R/2,R/2). Contrast is unrestricted, repeated column ratios are
included, and no symmetry of the matrix or start is required.
The limit has positive row/column scaling factors and BOTH original
prescribed marginals. This includes all uniform-row/uniform-column
problems, with arbitrary positive matrix entries.

The full SAME-original theorem is now **machine verified in Lean**.
The [verification document](../../../proofs/2xn/balanced_logit_force_energy/VERIFICATION.md)
explains the exact correspondence and final statement. The
[frozen formal manifest](LEAN_SOURCE_MANIFEST.json), SHA51c4b328,
contains43modules and54files, including21new sources with2,008lines.
All16named top theorems use only propext, Classical.choice and
Quot.sound. Full source reviews by [root](ROOT_LEAN_AUDIT.json),
[Agent2](AGENT2_LEAN_AUDIT.md) and [Agent4](AGENT4_LEAN_AUDIT.md)
pass. Two independent canonical builds from empty project caches
pass: [Agent3](AGENT3_REBUILD.json), **21:45:52.569310–21:48:30.855408 UTC**,
and [root](ROOT_REBUILD.json), **21:46:16.212191–21:48:53.679993 UTC**.
Both verify all54main/copied hashes,43ordered zero compiler exits,
all project objects,113allowed axiom reports and the16final tops.

The result is an all-time analytic convergence theorem. It rules
out periodic and aperiodic failure together, without a maximum
period, a finite return classification or an assumed decay budget.
**Unequal target row masses remain open outside earlier sufficient
conditions.** General3×3/3×n/m×3 convergence is also still open.

For normalized column weights define p(t)=sum c_j*k_j*exp(t)/
(1+k_j*exp(t)) and phi(t)=logit(p(t)). The actual raw-log pair
energy is integral(phi)+(incoming velocity)^2/2. Exact first and
second physical moments determine the next displacement from
G=phi(t), alpha=phi'(t), and the incoming velocity. The strict
finite-measure elasticity bounds its potential increment by one
explicit scalar integral. Earlier [sharp reduction](../../../proofs/2xn/balanced_logit_energy/PROOF.md),
[ordered minimization](../../../proofs/2xn/balanced_logit_force_energy/CALCULUS_REDUCTION.md)
and [small-jump argument](../../../proofs/2xn/balanced_logit_force_energy/SMALL_DISPLACEMENT.md)
left the large-jump scalar inequality open. The new proof closes
it at every real displacement.

The key step locates the unique constrained minimum strictly above
G0=log(1-alpha+alpha*exp(H)). An elementary logarithmic inequality
and a positive rational factorization establish that location.
Differentiating the minimum then exposes a strictly positive
probability variance. Its derivative exceeds that of the scalar
integral, from their common zero boundary value. This yields strict
descent of the SAME actual energy away from the fixed pair.
Compactness of the actual scalar absorbing square forces the
whole history to converge. The final section retains the original
K, auxiliary start, cumulative factors and unnormalized marginals.

The proof SHA256 is
83a99e2599fc10fab255c6f66e43d5397673ace57d888808f06aecbbb94fa209.
It was completed before the specialized implementation. Full
independent [Agent2](AGENT2_GLOBAL_ANALYTIC_AUDIT.md),
[Agent3](AGENT3_GLOBAL_ANALYTIC_AUDIT.md) and
[Agent4](AGENT4_GLOBAL_ANALYTIC_AUDIT.md) mathematical reviews pass.
The sharp dependency's opening provenance paragraph was corrected:
the old rho1000 energy indication was ordinary100-digit guidance,
not a certified obstruction. Its corrected source is a2b9a76c;
that indication is not used anywhere in this positive proof.

The [exact checker](../../../code/2xn/balanced_logit_force_energy/check.py),
SHA71aa55c3, passed **2026-11-16 20:58:40.525200–20:58:41.503683 UTC**;
[receipt](EXACT_CHECK.json). It verifies17universal symbolic identities
for actual derivatives, minimizer algebra, the logarithm/tau bound,
the variance and physical curvature gaps. Six exact rational models
check18physical moment/force controls,16literal original/cumulative
updates and four scalar-prefix identities. Controls include constant
ratios, repeated classes, n=1,2,3,4,5, nonunit total7/3 and ratios
through2^80. Arithmetic is exact Sympy1.14 and Fraction. There are
no approximate logarithms, square roots, integrals, fixed points,
solver calls or trajectory-convergence tests. The universal theorem
is the analytic argument, not a conclusion from these finite controls.

The first checker attempt11c5 was stopped by its owner with exit130
to canonicalize nested rational expressions; no assertion failed or
completion receipt was produced. Its executed source/stop record are
preserved under .work/balanced-global-check-initial-*. The successful
canonicalized run21018completed with exit0. The
[source manifest](SOURCE_MANIFEST.json) freezes the six-file analytic
core. Independent checker-source/replay records are separate.

The final theorem retains the SAME arbitrary positive K and original
auxiliary v. It derives scalar convergence and the compact absorbing
history, handles constant/repeated ratios, and restores the original
unnormalized targets. No velocity decay, one-sidedness, local basin,
energy budget or unresolved scalar-convergence premise remains.
The earlier [aligned-three-class physical Lean chain](../../2x3/arc_minimum_convergence/REPORT.md)
is a separate verified theorem. No SMT UNSAT verdict, source change to
a live query, uniform rate or README edit is inferred here. The user's
broader unrestricted2xn goal remains active because unequal target
row masses are not settled.

The final checker also has full independent [Agent2](AGENT2_CHECKER_SOURCE_AUDIT.md) and [Agent4](AGENT4_CHECKER_SOURCE_AUDIT.md) source reviews. [Agent4's independent replay](AGENT4_EXACT_REPLAY.json) passed **20:59:55.233897–20:59:56.225610 UTC** and matches every non-time mathematical field of the root receipt, with corrected sharp dependency a2b9a76c. These exact controls are separate from the complete universal Lean proof.

The independently reviewed [compact-minimum alternative](../../../proofs/2xn/balanced_logit_force_energy/COMPACT_MINIMUM_ROUTE.md) proves the same strict scalar budget on one closed bounded triple set. It avoids differentiating a chosen minimizer and the bivariate implicit-function theorem. Root's [full six-section review](ROOT_COMPACT_MINIMUM_AUDIT.json) passes. The completed formal implementation uses this route while preserving the frozen analytic theorem and scope.
