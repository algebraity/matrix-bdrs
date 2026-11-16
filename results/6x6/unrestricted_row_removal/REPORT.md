# Unrestricted six-row six-cycle guidance

Root, **2026-11-16 08:05 UTC**. No six-row counterexample has been
certified. The [twelve-row compact example](../../12x6/seed_parameter_six_cycle/REPORT.md)
and every-m≥12 lift remain complete independently rebuilt Lean results.

The new search fixes the positive rational seed-center kernel of the
original twelve-row interval model, normalized row by row. It varies
the ten current/previous projective log-state coordinates and individual
retained row probabilities. The six phases need not be column rotations.
The nearby fixed rational center model is a numerical starting point;
an old exact-root certificate is not transferred to it.

An initial raw-weight driver had a continuation-parameter defect:
retained raw weights could shrink by the same1−t factor as the discarded
weights, leaving all normalized probabilities unchanged. Its apparent
high removal parameters therefore supply **no deletion progress**.
Root stopped sessions86925/19831 at **07:58:50 UTC**, preserved the
traces and recorded the correction in the universal ledger. Its
derivative formulas were independently valid, as explained in the
[source audit](AGENT4_SOURCE_AUDIT.md); the defect concerned the search
path. No endpoint or SAT claim was emitted.

The [corrected driver](../../../code/general/remove_rows_conditional_weights.py)
fixes every discarded row probability at1−t times its source value.
The retained total is exactly `T=1−sum(discarded probabilities)`.
Five conditional softmax coordinates distribute T among the six
retained rows. Thus changing retained proportions cannot undo deletion.
The [conditional model](../../../code/general/conditional_row_weight_model.py)
has fifteen variables and ten period-six equations. Each path uses
150 decimal digits, mpmath1.4.1, a100-digit residual tolerance,
up to300 adaptive attempts and eighty damped Newton iterations per
correction. All six output log directions must be pairwise separated
by at least10^-5 for a numerical correction to be accepted.

The retained conditional derivative has forcing
`(P_h,last−P_h,j)−p_h*(P_ret,last−P_ret,j)` in one log-Sinkhorn step.
Chronological propagation through six steps gives the parameter
Jacobian; state columns are the monodromy minus identity. Root's
separate raw quotient/log differentiation passed all900 entries at
150 digits for both retained groups, t=0,1/3,1 and nonuniform
conditional probabilities. It also checked the prescribed retained
total and unchanged auxiliary probabilities. Agent4 independently
read the full replacement: [conditional audit](AGENT4_CONDITIONAL_AUDIT.md).

At t=1 the discarded zero-weight rows are removed. The retained six
positive probabilities are frozen to normalized rationals, and a
fixed-mass ten-state correction must succeed before a candidate is
emitted. Every candidate then needs an independent directed-interval
root/phase certificate and the
[general original-input realization](../../../proofs/general/projective_cycle_realization/PROOF.md).
The actual original matrix would be `K*diag(current)` and its positive
auxiliary start `current/previous`.

Separate160-digit direct corrections in three dominant six-row blocks
of deformed column-merge kernels numerically collapsed toward fixed
points and were rejected by the phase guard. Those finite failures
give no lower bound on row count and no convergence theorem.

Raw traces and runtime snapshots stay in ignored `.work`. The
[current snapshot](SEARCH_SNAPSHOT.json) marks the superseded raw
paths separately from corrected fixed-total paths and records the
precise start/stop times and candidate counts.
