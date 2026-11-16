# All-support lag ordering and the current-orientation limitation

The complete analytic result extends the initial three-class sign
factorization to every finite number of distinct positive physical
ratios. At fixed current x, the reduced same-kernel output-defect
sign Z(x,y) is strictly increasing in the positive lag y whenever
there are at least three distinct ratios. There is at most one
positive reduced zero, it is simple, and any crossing is from
negative to positive. The independent forced zero(x-y)^2 remains.
Two ratio classes have constant minor ratio; one class is handled
directly by the original conditional products.

The first complete proof is
[ALL_CLASS_MONOTONICITY.md](../../../proofs/2xn/conditional_kappa_sign/ALL_CLASS_MONOTONICITY.md),
which constructs its two-dimensional positive Hankel pencil and
derives each node's negative-square derivative. The separate
[DETERMINANT_DERIVATIVE.md](../../../proofs/2xn/conditional_kappa_sign/DETERMINANT_DERIVATIVE.md)
proves the same sign by three finite polynomial minor identities:

    d/dt[(m1 m3-m2^2)/(m0 m2-m1^2)]
      =-p H3(n) sum_i[a_i k_i/(1+k_i t)^(p-1)]/D0^2,
    m_j=sum_i a_i k_i^j/(1+k_i t)^p,
    n_j=sum_i a_i k_i^j/(1+k_i t)^(p+1).

The Gram triple expansion proves strictness for at least three
distinct supports. Exact rational endpoint tests determine the
lag sign type without solving the higher-degree residual. Both
proofs handle repeated ratios by exact positive grouping and
retain the one/two-support zero guards. The direct identity also
gives an exact current derivative, but that derivative is a
difference whose sign does not follow from lag monotonicity.

The [CURRENT_ORIENTATION_CAUTION.md](../../../proofs/2xn/conditional_kappa_sign/CURRENT_ORIENTATION_CAUTION.md)
supplies two exact physical examples at balanced reducedzero(1,1).
The local curves y=h(x) have slopes-22/125 and46/27. Thus there
is no single current orientation valid over every physical kernel.
The result does not refute monotonicity for an individual fixed
kernel and does not refute actual convergence.

Root independently wrote and ran
`independent_root_moment_check.py` after the complete derivation.
Its `ROOT_DETERMINANT_REPLAY.json` records19:06:25.905890–
19:06:26.185811 UTC PASS: nine universal symbolic identities,
54general weighted derivatives,72Gram expansions,18zero guards,
32raw conditional identities,24each actual current/lag/R derivative
controls and24endpoint controls. Agent4 read the entire checker
source; this is an independently authored calibration, not an
Agent4 replay. `AGENT4_ROOT_CHECKER_AUDIT.md` records that source read.

Agent4's separate `check_current_orientation.py` computes exact
two-variable first jets of the physical moment expressions and
independently differentiates the cleared affine residual's root.
The19:08:26.426589–19:08:26.438269 UTC receipt checks both slopes,
mass normalization and actual balanced scalar binding. No floating
point, logarithm, quadrature, solver or trajectory search is used.

Agent2 and Agent3 independently read the complete all-class and
direct determinant proofs; both analytic gates pass. The current
caution is supplied separately for peer review. The extension
manifest preserves the unchanged initial `SOURCE_MANIFEST.json`
and adds a new frozen closure; its name does not replace or amend
the original four-file packet.

These are analytic finite-sum results, with exact implementation
controls. Specialized Lean binding remains pending. No signed work
budget, summability, complete branch/excursion contraction, universal
velocity decay, higher-period exclusion, global positive two-row
convergence or new live query condition follows from this packet.
