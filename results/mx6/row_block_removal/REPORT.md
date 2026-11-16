# Removing full six-row blocks from the eighteen-row model

Root, first recorded **2026-11-16 06:43 UTC**, updated **06:57 UTC**.
One path has now produced the separately
[twelve-row counterexample](../../12x6/seed_parameter_six_cycle/REPORT.md).
Its separate compact model's complete Lean proof and every-m≥12 lift
passed an independent fresh rebuild, matching all 56 frozen files.
The original interval model retains its full analytic valid-start
binding and separate certificates. Other paths remain numerical guidance toward
12×6 or 6×6 cycles. No six-row example or nonexistence result is claimed.
The five user-requested shapes already
have complete independently rebuilt proofs in the
[targeted campaign](../targeted_shape_search/REPORT.md).

The starting point is the certified compact eighteen-row model's
[rational center](../../18x6/seed_parameter_six_cycle/rational_newton_certificate.json).
Its three row blocks each contain a full length-six orbit. Retained
seed entries and block masses vary through positive exponential
parameters. Removed blocks keep their seed directions and have their
mass multiplied by `1−lambda`. At lambda=1 only the retained blocks
remain. The six balance equations include total-mass normalization.
At intermediate parameters, the removed rows still occur; a path with
lambda<1 is not a twelve- or six-row example.

Four [initial paths](../../../code/general/remove_six_row_blocks.py)
varied q coordinates 0,1,3. They stopped at parameters approximately
0.5218940, 0.3384003 and 0.1883719 for the three retained pairs,
and 0.0075246 for the first block alone. The
[flexible follow-up](../../../code/general/remove_six_row_blocks_flexible.py)
resumes their last successful checkpoints. Four-coordinate paths fix
q4=1 and q5=4. Five-coordinate paths fix q4=1 and add the equation
`sum(q)=anchor`, with anchor>6 chosen at the resume point. These
guards prevent a constant profile. A candidate still requires exact
period and original-initialization checks.

Eight follow-up processes began **06:36 UTC**, one per retained set
and q mode, each at 120 decimal digits with up to 250 adaptive
continuation attempts. There are 10/16 variables and six equations
in the four-coordinate six-/twelve-row modes, and 11/17 variables
and seven equations with the profile-sum anchor. Each Newton
correction allows 80 damped steps and requires 80 residual digits.
No SMT solver is used. Trace hashes and precise start/stop times,
source hashes and current parameters are recorded in the
[snapshot](SEARCH_SNAPSHOT.json). Running paths are not described
as finished merely because they reached an iteration limit elsewhere.

Root independently compared 352 Jacobian entries and all corresponding
residuals with a separate raw quotient evaluator and arbitrary-precision
differentiation at 140 digits; the maximum scaled discrepancy was below
6e−141. Agent4's independent exact-Fraction quotient-rule reference
then checked 4,692 entries and 312 residuals across 48 cases at
180 digits, including all retained sets, both q modes, perturbed
states and lambda=0,1/3,1. Every check passed, as did all eight
checkpoint mappings. The [independent replay metadata](AGENT4_FLEXIBLE_REPLAY.json)
pins its evaluator and imported dependencies. These audits verify
the search equations and derivatives, not existence of any endpoint.

Every approximate endpoint must pass independent directed-interval
root certification, positive marginals, a valid original start and
distinct actual phase checks before SAT is reported. A stopped
positive continuation path supplies no lower bound on row count.

The successful path drops original block 0 and retains blocks 1,2.
After the anchored paths, a separate guarded parametrization frees
all five projective q coordinates with `q4=1` and
`q2=1+2^-20+exp(v)`. It imposes six balance equations and no
profile-sum equation. The tiny positive floor keeps a quantitative
nonconstant contrast at working precision. Its entire q2 Jacobian
column is multiplied by the stable chain factor `exp(v)/q2`.
The twelve-row endpoint was reached **06:48:51.088237 UTC**;
its certificate and actual-algorithm proof are reported separately
and supply the result, rather than the numerical trace alone.

Two new guidance paths now start from the twelve-row model and try
removing either remaining block. The
[two-block preparer](../../../code/general/remove_six_row_blocks_from_twelve.py)
shares the audited guarded evaluator. Root independently checked all
396 Jacobian entries against raw quotients at 140 digits across
lambda=0,1/3,1 and both retained choices. These paths do not affect
the status of the certified twelve-row result.
