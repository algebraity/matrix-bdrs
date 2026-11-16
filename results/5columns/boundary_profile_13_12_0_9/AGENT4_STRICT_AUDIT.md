# Agent4 full strictification and robustness audit

**PASS**, recorded **2026-11-16 05:51 UTC**. I read the complete
[generic robustness proof](../../../proofs/5columns/partial_rotation_boundary_reduction/ROBUSTNESS.md),
[literal strict proof](../../../proofs/5columns/boundary_profile_13_12_0_9/STRICT.md)
and production strict checker independently. This is an analytic
boundary-profile exclusion and qualitative neighborhood result;
specialized Lean formalization remains pending.

The production sparse-convolution checker passed at
**05:49:12.588603–05:49:12.595682 UTC**. My separately written
[direct625-term auditor](../../../code/5columns/partial_rotation_boundary_reduction/audit_strict.py)
passed at **05:50:20.474285–05:50:20.497933 UTC** and saved the
[independent replay](AGENT4_STRICT_REPLAY.json). It imports neither
the production checker nor the search code. Both reconstruct the
same125 strictly positive boundary coefficients, one negative
interior coefficient, exact negative target and negative fiber slope.
Arithmetic is unbounded integer/Fraction under Python3.14.8;
solver variables/assertions0/0; no interval approximation.

Frozen strict witness SHA256:
`ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6`.
Production strict checker SHA256:
`726e1318399167fa396092601570dcfb327376f63f016f78ec2cc6a831740c96`.
Independent auditor SHA256:
`f01fa321ffd863a755d36b40af01a116dfaaf1ec8d3e3c6bbeb2d5cb98a0a0da`.
The old3daea3f8 witness and a336c854 checker are unchanged.

The Euler identity supplies the exact correction
`G_(y+epsilon*1)=G_y+4 epsilon H L`. All coefficients of H L are
positive because all five coefficients of every denominator form
are positive. Taking epsilon=−(y dot p)/2 keeps the target negative
and fills every retained boundary zero. The integer scale4433379329
is positive and the resulting vector is primitive. The full-support
coefficient is allowed to remain negative and is not used on a face.
Adding a constant does not alter the fiber slope before scaling.

Strict retained coefficients imply positive value on every nonzero
boundary seed through a positive pure-power term. Positive denominator
and affine response transfer then give positivity at every positive
seed. The target and finitely many retained coefficients vary
continuously with positive normalized q and invariant c, so their
strict signs persist in a relative neighborhood. The phase-averaging
argument covers arbitrary positive kernels and row counts.

The optional quantitative formula is also valid. For delta≤1/100,
moving z changes relatively by at most4delta; each positive feature
coefficient, a sum of four-z products, by at most20delta. Each target
summand changes relatively by at most8delta, including the fixed
marginal1−4a. Thus delta≤min(1/100,kappa/40,tau/16) retains at least
half each boundary margin and half the negative target numerator.
This is a sufficient formula; no concrete new radius was calculated
by this point-packet audit.

No whole-polynomial positivity, universal C4 theorem, actual-matrix
convergence openness, positive periodic example or external theorem
is asserted by these artifacts.
