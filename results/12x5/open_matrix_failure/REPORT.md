# Open actual-matrix failure with uniform five-column marginals

Root, **2026-11-16 09:05 UTC**. Every actual positive12×5 input in
some open neighborhood of the compact example admits a local
two-dimensional C1 family of positive normalized starts whose matrix
subsequences approach six distinct limits. The selected rational row
marginals and uniform c=1/5 stay fixed. This is a full analytic result
with independently audited directed linear certificates; its complete
nonlinear Lean theorem remains pending.

The [full six-section proof](../../../proofs/12x5/open_matrix_failure/PROOF.md)
uses the compact model's explicitly associated root and the
[same-root graph certificate](../nondegenerate_cycle/REPORT.md).
Six stable/two unstable directions and onto projection to all four
current coordinates provide stable-slice transversality. The valid
original center is M0=K diag(current_root), with positive start
current_root/previous_root. Column covariance shifts its current log
coordinate to zero without changing the tangent graph.

The general persistence/transversality theorem then varies **all60
actual matrix entries** while keeping r,c fixed. It supplies starts
on the original initialization slice for each same nearby M. A
six-dimensional stable chart intersects that slice in a local
two-dimensional family. Smooth original matrix formulas and the
strict phase distinctions give six different subsequential limits.
The result concerns the actual input neighborhood; column recentering
of varied recurrence kernels alone would not establish this openness.

Rank5 and all twelve row directions remain distinct after shrinking
the neighborhood. Rational positive inputs are dense there, so such
rational inputs exist with the same rational marginals and positive
bad starts. Clearing their input denominators by a positive scalar
also yields positive integer inputs: the first row factor cancels
the scalar, leaving every updated matrix from time one identical.
This is existential; no particular integer entry list or rational
bad start is claimed.

Agent2's complete proof and independent graph/root replay passed,
and Agent4 independently read the full argument and replayed its
linear hypotheses, including a different raw monodromy calculation.
The graph was first certified **08:54:47 UTC**, the full proof was
written **08:59 UTC**, and the independent raw graph replay passed
**09:03:44 UTC**. Exact source hashes,250-digit arithmetic and same-root
checks are preserved in the [graph result](../nondegenerate_cycle/REPORT.md).
The associated [compact point proof](../compact_state_six_cycle/REPORT.md)
now has a complete independently rebuilt Lean theorem. The nonlinear
openness theorem and its same-root/linear certificate bindings retain
their separate analytic status.

The two bad-start parameters live in a four-dimensional normalized
start space; no full-dimensional bad-start set is asserted. Two
unstable directions remain. No robustness is transferred to the
different original-uniform5b62680 or weightedb92fa32d models.
