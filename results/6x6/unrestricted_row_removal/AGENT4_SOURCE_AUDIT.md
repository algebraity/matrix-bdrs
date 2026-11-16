# Controlled raw-weight evaluator and stopped removal driver

Agent4 independent source and mathematical audit, recorded **2026-11-16
08:03 UTC**. Status: the derivative evaluator is correct; the stopped
continuation parameter does **not** certify progress toward row deletion.
No endpoint or periodic-orbit result is asserted.

## Source and scope

The audited sources are
[periodic_row_weight_model.py](../../../code/general/periodic_row_weight_model.py),
SHA256 `435733b2e90a9d4afd720e2fe79816cba82bf1f713ef7b5e478e8abb2d783120`,
and [remove_rows_unrestricted_cycle.py](../../../code/general/remove_rows_unrestricted_cycle.py),
SHA256 `152772a1fa2f8b003b481f927c5a38c29d78ad1c23d154598f5ccbbf8410238a`.
They use the previously audited current-first log recurrence in
[merge_six_columns.py](../../../code/general/merge_six_columns.py),
SHA256 `c315427fb9f7b9a590a15c52623bfe7ed716541409c0b77b8bd283b3d1b18833`.
Archived runtime copies are preserved under `.work/runtime_sources`.

The proposed endpoint has six rows and six columns, period six, ten
normalized previous/current state coordinates and six retained raw-weight
coordinates: 16 variables and 10 numerical residual equations. The
optional contrast anchor adds one equation. This is numerical guidance,
with no SMT solver, assertions, interval enclosure or formal certificate
produced by this audit. Parent reported its separate 150-digit,
656-entry raw differentiation check; I did not duplicate that check.

## Controlled-weight differentiation

For valid distinct controlled row indices, the helper replaces their raw
weights by positive exponentials and normalizes the complete nonnegative
weight vector. If theta_h is the logarithm of raw weight h, then
`dr_i/dtheta_h = r_i (1_(i=h) - r_h)`. Writing
`D_j = sum_i r_i K_ij/(Kz)_i`, differentiation gives
`D'_j/D_j = P(h|j) - r_h`. Thus the normalized log-output forcing is

`P(h|last column) - P(h|column j)`.

This is exactly the implemented upper block B; the lower block is zero.
The recursions `V_next=L V+B` and `A_next=L A` therefore give the sixfold
weight derivative and state monodromy. The residual derivatives are
`A-I` and V. Zero weights on auxiliary rows at the endpoint cause no
division by zero because the retained positive rows keep all D_j and
row denominators positive.

The optional anchor compares the initial current coordinate with the
first following coordinate and a fixed nonunit contrast. Its state
derivative is `e_coordinate-L_coordinate` and its weight derivative is
`-B_coordinate`, using the captured first step. It excludes a fixed
direction when imposed exactly, but does not itself exclude periods two
or three. The numerical all-six-phase gap guard is useful guidance, not
a period certificate.

## Driver semantics and its scaling defect

The driver constructs two six-row rotation blocks from the rational
source centers, normalizes each kernel row, and assigns their source
probability masses. The ten initial state coordinates come from the
source q direction and two preceding rotations. These rational centers
define a nearby fixed rational model; they are not identified with the
unknown exact root of the source interval certificate. The initial
corrector addresses this distinction.

The retained six raw row weights are free, while auxiliary raw weights
are multiplied by `1-t`. This permits multiplying **all** retained raw
weights by the same factor `1-t`. Normalizing then restores the original
relative probabilities for every t<1. Consequently a high continuation
parameter can be reached without reducing auxiliary probabilities. The
two stopped traces, including their high-t values, establish no
row-removal progress. This defect concerns the search parameterization,
not the derivative formula above. The raw helper remains suitable for
models in which raw normalization is intended.

At a hypothetical exact endpoint, auxiliary zero-weight rows must be
discarded before invoking the positive-marginal original problem. The
saved driver does perform that discard, freezes the six retained
positive probabilities to rational values and normalizes them exactly,
then reruns the ten-state fixed-mass corrector and phase gap guard. This
is an appropriate candidate-generation interface, but no endpoint was
emitted. A future certified endpoint would still need the independent
root and all-time original-start binding from
[projective_cycle_realization](../../../proofs/general/projective_cycle_realization/PROOF.md).
Its emitted K is a kernel: the original input is K diag(current), with
start current/previous. Individual row weights break orbit-marginal
covariance, so rotating-block rank-budget restrictions are not automatic
constraints on this unrestricted state model.

Parent stopped both raw-weight removal paths after detecting the
normalization defect. A replacement that fixes auxiliary probabilities
and the retained total is a different model and requires its own audit.
