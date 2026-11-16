# Independent prelaunch audit of four free q coordinates

Agent4. Read the source delta and revised sequential launcher; **PASS
2026-11-16 05:34:47.028691–05:34:47.087426 UTC**. Source SHA256
`6beedc86f5fb87949dd721205cdabea050870c683ed2657d82384f0aef6d7dbd`;
launcher SHA256 `6947cd4547d369ee445b12c28df3c57a3810d4973e9e27afeda9bf7134bf8176`.

The four-control option varies q0,q1,q2,q3 and fixes q4=1,
q5=2^e with e>0. Every response/q derivative, accumulation array,
target derivative, finite-difference fallback and log-variable indexing
uses the dynamic control count. The direct equations remain current−p
with the uniform block masses, independent of the homotopy parameter.

The [independent checker](../../../code/mx6/uniform_row_search/audit_four_controls.py)
compared one complete four-control direct model to exact Fraction raw
quotient differentiation. All95 Jacobian entries and five residuals
matched160-digit execution with maximum absolute error1.43e-160.
It then evaluated only initialization for all five requested layouts
and four configured q-scale/fixed-q5 pairs. All20 cases had positive
normalized seeds, correct variable dimensions, fixed q4/q5 values and
recorded exponents exactly matching q after jitter. No correction or
continuation worker was run. The complete result is in
[AGENT4_FOUR_CONTROL_REPLAY.json](AGENT4_FOUR_CONTROL_REPLAY.json).

The new guard proves **nonconstancy**, whereas the older three-control
guard excluded periods1,2,3 directly. A successful four-control endpoint
therefore still needs its genuine six-period check at certification.
Alternatively, an exact positive covariant balance with q4≠q5 gives
a nonconstant orbit of period dividing six, and the already formal
universal no-period-two/no-period-three theorems force least period six.
An approximate numerical endpoint alone does not justify that deduction.

The launcher captures both its own and the imported probe's hashes
once at import. Nonempty distinct labels give different batch and
per-trial filenames, preserving the earlier round. Labels are restricted
to safe alphanumeric/underscore/hyphen names. It still calls the probe
sequentially in one process, with one direct attempt and a stop at an
approximate candidate. Existing running batches retain their original
imported three-control version. No old numerical data were reclassified.

Scope: uniform-row guidance at18/30/42/44/48 by6, period target six,
fixed exact evaluation data in the checker; solver none,
variables/assertions0/0, exact Fraction reference and160-digit evaluation,
no interval root or orbit existence assertion.
