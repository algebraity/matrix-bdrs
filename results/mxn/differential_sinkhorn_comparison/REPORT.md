# Differential and output-extrapolation comparison for the row map

Agent4, 2026-11-16 UTC. Complete
[proof](../../../proofs/mxn/differential_sinkhorn_comparison/PROOF.md)
submitted for independent review before use. No new formal status or
global two-row convergence is asserted.

For the ordinary transposed Sinkhorn map S and actual row-pair map H,
the exact component identity is

H_i(a,b)=S_i(a)^2/DS_i(a)[b].

Each S_i is a positive homogeneous concave harmonic-mean component.
Its positive tangent therefore gives the OUTPUT bound
H_i(a,b)<=S_i(a)^2/S_i(b). A finite sum of squares proves this
directly, including the correct image-ratio strictness condition.
The earlier INPUT bound H(a,b)<=S(a^2/b) remains distinct. Neither
bound orders the projective row ratio or compares full trajectories.

The standalone [exact checker](../../../code/mxn/differential_sinkhorn_comparison/check.py)
ran from **14:12:15.716696 to14:12:15.719486 UTC**, with unbounded
Fraction arithmetic and truncated polynomial dual numbers. Four fixed
fixtures of shapes2x3,3x3,2x2,2x3 covered nine row components,
including rank-deficient equal-image and equal-state boundaries.
The [receipt](exact_check.json) binds all checks and fingerprints.
No solver was used: zero solver variables/assertions, no searched
period, parameter-box search or numerical trajectory. The full
derivation holds at every positive finite shape and does not require
equal total masses for the displayed algebra.
