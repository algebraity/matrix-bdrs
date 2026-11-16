# Independent audit of direct solves, initialization jitter and the batch wrapper

Agent4. Full revised source and launcher audit **PASS 2026-11-16
05:18:44.053604–05:18:44.124409 UTC**. Frozen source SHA256
`0a0a12eacfa528d589226b27fc10e8828d0e95f3e14913ec1a60a7d5cace1d49`;
launcher SHA256 `67052fd2b4d77828366254568274d99e864a63883d3c8807cc0697cb8398d498`.

The direct path uses the uniform masses d/m and residual current−p,
with q derivative current_q−dp independently of the continuation
parameter. Its first attempted parameter is one; the revised branch
exits on the first failed direct correction. Before this fix, ordinary
CLI retries could halve the parameter while baseline remained zero.
The active batches already used max-attempts1, so their endpoint model
was correct and that retry issue did not affect them.

The [independent checker](../../../code/mx6/uniform_row_search/audit_direct.py)
compared one direct system to exact Fraction raw quotient derivatives.
Its full90-entry Jacobian and five residuals matched160-digit execution
with maximum absolute error7.12e-161. Evaluations at parameter0,1/3,1
were literally identical, confirming that the direct equations do not
vary with that bookkeeping parameter. No correction was executed.

The checker also ran only the production initialization AST for20
cases: all five requested row counts and all four configured q-exponent
scales. Only q0,q1,q3 are jittered; q2,q4,q5 remain fixed and enforce
full period six. Recorded exponents exactly reconstruct q after jitter.
Seed jitter remains positive, each seed is normalized to first entry
one, and every requested row layout is unchanged.

The batch launcher calls the imported probe sequentially in one
interpreter and creates no worker children. Its source/layout selection,
one-attempt direct solve, per-trial output paths and stop-on-approximate-
candidate logic have the stated guidance-only semantics. Different
pre-jitter q scales and seed jitters cycle through all configured
combinations. No certified endpoint or exclusion is implied by this
audit or a failed numerical correction.

For live provenance, an already running batch retains the probe function
imported at startup; a later on-disk source edit does not update that
function. The per-trial source hash is read from disk at logging time.
The original runtime version therefore needs to be pinned separately
for batches spanning an edit. In this particular direct fix, old and
new equations agree at parameter one, as independently checked above.

Scope: six-column uniform-row guidance at18/30/42/44/48 rows, period
target six; fixed exact evaluation parameters specified in the checker.
Solver none, variables/assertions0/0, no continuation worker; exact
Fraction reference and160-digit mpmath evaluation, no interval arithmetic.
