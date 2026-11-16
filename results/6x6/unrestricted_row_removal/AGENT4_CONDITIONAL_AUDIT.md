# Fixed-total conditional-weight replacement

Agent4 full source and mathematical audit, **2026-11-16 08:03 UTC**:
**PASS** for the replacement evaluator and driver. This audit concerns
numerical guidance only; no six-row endpoint is asserted.

The sources are
[conditional_row_weight_model.py](../../../code/general/conditional_row_weight_model.py),
SHA256 `caecd66158344b8a2a210adec5e59408f2147b878c908dd1e6a55e8080094b14`,
and [remove_rows_conditional_weights.py](../../../code/general/remove_rows_conditional_weights.py),
SHA256 `332250e15125d7ae1b445638420c0fd1bde6e3c172aef854c33136fa0bc43eb5`.
The matching archived runtime copies were found. The sources use the
audited current-first log map and its derivative from
[merge_six_columns.py](../../../code/general/merge_six_columns.py),
and the rectangular minimum-norm Newton routine in
[six_column_shape_continuation.py](../../../code/general/six_column_shape_continuation.py:58).
The latter accepts the supplied evaluator and forms J^T(JJ^T)^-1 without
assuming a square system.

For a chosen six-row retained group, auxiliary probabilities are fixed
at `(1-t)*source_probability`. Their sum is below one. The retained total
is exactly `T=1-sum(auxiliary)`; six positive conditional proportions
have five logarithmic ratio coordinates, with the last unnormalized
proportion fixed to one. Thus 10 phase-state coordinates plus 5
conditional coordinates give **15 variables and 10 equations**.

Writing the conditional proportions as p, their derivatives give
`dr_i/dtheta_h=T*p_i*(1_(i=h)-p_h)` in the retained group and zero on
auxiliary rows. Therefore

`D'_j/D_j=P(h|j)-p_h*P(retained group|j)`.

Subtracting the j contribution from the last-column contribution gives
exactly the implemented forcing

`(P(h|last)-P(h|j))-p_h*(P(group|last)-P(group|j))`.

The upper block is the forcing and the lower block is zero. Its sixfold
propagation `V_next=L*V+B`, the state monodromy, and final residual
derivatives `(A-I,V)` are correct. The external continuation parameter
is held fixed in each correction, so no derivative with respect to t is
missing. This parameterization fixes the retained total and removes
the raw common-scale escape described in
[AGENT4_SOURCE_AUDIT.md](AGENT4_SOURCE_AUDIT.md).

The driver starts from the same rational-center kernel model and source
probability allocation as the stopped raw driver. The initial ratio
coordinates reproduce its six retained proportions. Row normalization,
source preparation, state ordering and all-phase numerical guard match
the previously audited interfaces. Each continuation t now measures a
prescribed auxiliary probability mass, independently of the free
conditional proportions.

At t=1 auxiliary probabilities are zero and their rows are explicitly
discarded. The six remaining probabilities are positive; the driver
converts them to rational numbers, renormalizes exactly, and reruns the
ten-state **fixed-mass** corrector before emitting an approximate
candidate. This is still not an interval or Lean certificate. A future
candidate needs root existence, six distinct exact phases and the
original input/start realization. The emitted K is a kernel, with
original input K diag(current) and start current/previous. No uniform-row
marginal or rotating-direction restriction is imposed.

Parent separately checked all 900 raw-recurrence Jacobian entries at
150 digits for both groups, t=0,1/3,1 and perturbed proportions, reporting
maximum discrepancy 1.16e-141. I did not repeat that finite calculation.
The corrected paths and their traces are distinct from the stopped raw
paths. No SMT variables/assertions or new numerical workers were
created by this source audit, and no row lower bound, endpoint or
convergence statement follows from it.
