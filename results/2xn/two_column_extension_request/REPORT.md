# Requested extension from two columns to two rows

**Update, 2026-11-16 16:38UTC:** universal2×n convergence remains open. The [strict Hermite physical-witness criterion](../strict_hermite_stieltjes_realization/REPORT.md) now has a complete independently rebuilt21-module Lean proof under explicit feasibility premises; no feasible word is asserted. The complete singular bounded-pole converse remains analytic. A fully peer-reviewed analytic [six-cycle amplitude theorem](../six_cycle_amplitude_gap/REPORT.md) forces max/min state>5/3. The [corrected campaign](../../general/uninterrupted_smt_campaign/REPORT.md) owns36 actual solving workers, including the twenty requested3×3 shards and nine physical two-row queries. No two-row or3×3 counterexample or checked general UNSAT is known. Earlier runtime counts below are historical.

Coordinator, 2026-11-16 UTC. User direction observed at 13:36:25 UTC;
verbatim prompt archived at 13:36:34 UTC in
[USER_PROMPTS.md](../../general/provenance/USER_PROMPTS.md).

Universal convergence for every positive two-row matrix is still open.
The complete two-column theorem covers every positive m×2 matrix,
all positive equal-total marginals and all positive starts. The
[two-column-direction theorem](../../../lean/mxn/two_column_directions/VERIFICATION.md)
also covers arbitrary shapes with at most two proportional column
classes. The outstanding requested extension is two rows with three
or more distinct column ratios. No obstruction below is a divergence
example or a proof that this extension is false.

## Why the same scalar proof does not transfer

The two-column proof uses

    t_next = sigma(2*t_current-t_previous),

with an increasing strict contraction sigma and an inverse-potential
energy. Normalizing a two-row kernel to rows (k_j) and (1), its
actual positive row-ratio recurrence instead is

    x_next = rho*(A(x)+y*B(x))/(B(x)+y*C(x)),
    (A,B,C)(x) = sum_j c_j*(1,k_j,k_j^2)/(1+k_j*x)^2.

It depends separately on the current ratio x and previous ratio y.
The [complete reduction](../../../proofs/2xn/row_ratio_reduction/PROOF.md)
binds this equation to actual original starts.

There is a precise obstruction to recovering the original proof by
a pointwise smooth coordinate change. If at least three k_j differ,
the [reviewed conjugacy calculation](../../../proofs/2xn/inertial_conjugacy_obstruction/PROOF.md)
rules out C³ functions h and sigma, with h' nonzero, satisfying

    h(F(x,y)) = sigma(2*h(x)-h(y))

on a neighborhood of a positive diagonal point. This analytic
obstruction has separate formalization scope; it is not labeled a
complete Lean theorem here.

For a small exact example, take K=[[1,2,3],[1,1,1]], uniform column
masses and equal row masses. Its diagonal and the slice fixing the current ratio to one are

    T(x)=F(x,x)=(11*x^2+12*x+3)/(18*x^2+22*x+6),
    F(1,y)=(61+95*y)/(95+181*y).

At x=y=1, T'=14/529 and F_y=-14/529. The Schwarzian derivatives
are respectively 9/392 and zero, as independently checked using
[exact rational Taylor arithmetic](ROOT_CONJUGACY_EXAMPLE.json)
at 13:44:58 UTC. The chain rule applied to the proposed identity
along the diagonal and along the frozen-y slice would require the
two Schwarzians to agree. Their mismatch gives a concrete instance
of the general obstruction.

## Current proof work

The theory team is pursuing a different energy or global stability
argument, preserving the running 3×3 SMT and larger numerical work.
The exact [Bernoulli-mixture momentum reformulation](../../../proofs/2xn/bernoulli_momentum/PROOF.md)
has passed 75 rational fixtures and full Agent3/Agent4 analytic
reviews. It exposes strict probability mixing and a state-dependent
momentum coefficient in [0,1); these facts alone do not prove
global convergence. The core identities and their binding to the SAME original input/start now have complete independently rebuilt Lean proofs: [Bernoulli verification](../bernoulli_momentum/REPORT.md).

A new fixed-row Bernoulli kinetic energy and its reverse orientation
have both been ruled out as globally decreasing candidates. The
[separate obstruction](../../../proofs/2xn/row_bernoulli_energy_obstruction/PROOF.md)
uses an exact positive update and 180-digit directed arithmetic;
it is an obstruction to those energies, with no failure of orbit
convergence inferred.

Already formal periodic restrictions rule out periods two and three
at every shape and periods four and five for all two-row matrices.
A periodic two-row failure, if one exists, therefore has least period
at least six. Ruling out these short periods is not a substitute for
the requested all-start convergence theorem.

The new [input-transposition comparison](../transposition_comparison/REPORT.md) has a complete independent15-module Lean rebuild, passed14:54:54UTC. Its actual scalar logarithmic error is bounded by2logcosh(v/2)<=v²/4. Decay or summability of v remains unproved. A separate [conditional scalar-to-original transfer](../scalar_convergence_transfer/LEAN_AUDIT.md) also has an independent Lean proof, with the unresolved global scalar convergence premise explicit.

The corrected force-matched metric has a reviewed analytic [equal-state dissipation lemma](../../../proofs/2xn/secant_metric_diagonal_dissipation/PROOF.md). Its proposed general unequal-state energy is nevertheless false: an exact positive, already convergent2×2 example has energy increase greater than1/8. The [finite analytic obstruction](../secant_metric_energy_obstruction/REPORT.md), exact original-step checks and independent root/A2 audits preserve that distinction; specialized Lean binding is separate.

Exact-real searches now cover complete finite-column periodic words at periods6,7,8 through the [Stieltjes formulations](../stieltjes_periodic_search/REPORT.md), alongside the running3×3 campaign. No certified counterexample or checked UNSAT answer has resulted.

The requested extension remains open at15:43UTC. New independently reviewed analytic results include [weak two/three-phase separators](../weak_phase_separator/REPORT.md), [open six-word exclusion regions for all row-mass ratios](../all_rho_six_word_exclusion/REPORT.md), and an [exact bounded-pole Hermite realization criterion](../semidefinite_hermite_stieltjes_realization/REPORT.md), including singular measures. Specialized Lean bindings remain separate from the already formal scalar/original interfaces.

The [targeted2,000-word separator sweep](../coefficient_cycle_exclusions/ADMISSIBLE_REPORT.md) finished with all2,000 fixed data sets excluded, each independently replayed by exact polynomial convolution. Two [strict Hermite witness searches](../strict_hermite_periodic_search/REPORT.md) are now live, alongside the original twenty3×3 processes. No physical two-row periodic witness or checked general UNSAT result has been found.

A [directed finite certificate](../secant_metric_image_energy_obstruction/REPORT.md) now also shows the proposed corrected energy increases by more than1/800 on an actual pair in the first positive image, after two literal original updates. It leaves deeper-image, eventual and several-step approaches open. This is an energy obstruction, not an example of BDRS divergence.

## Further analytic restrictions, 2026-11-16 16:56 UTC

The [relative-curvature amplitude theorem](../relative_curvature_amplitude_gap/REPORT.md) now gives D²exp(3D)>=256/(81p²) and D²>=32/(81p²) for every fixed nonconstant physical period p>=2. A real operator square identity and two arcs joining extreme states yield the improved inverse-period amplitude bound. Five [monotone lag-root product cuts](../lag_root_product_constraints/REPORT.md) further restrict ordered six-words at every positive row-mass ratio. Both have full independent analytic/source reviews and exact replays; their combined Lean bindings remain separate. They are periodic-state restrictions and do not establish global convergence. All live solver inputs are preserved.
