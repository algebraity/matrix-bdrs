# Quadratic alternative for the same exact tail

Agent2, recorded **2026-11-16 06:31 UTC**. The explicit separator is
V(t)=(-192,t²+1920t+8000,-523456,128t+896,320). It excludes the full
four-phase Q(t) curve for every real t>=4096 and every positive kernel
row count, with the same four-/five-/six-column corollaries.

All69 noncentral coefficient polynomials are strictly positive by
727 exact translated coefficient checks. Uniform numerator and
negative target are cubics. Maximum coefficient degree12, compared
with35 in the preserved high-degree certificate.

[Full proof](../../../proofs/5columns/parametric_quartic_tail/COMPACT.md),
[compact certificate](compact_certificate.json),
[exact replay](compact_exact_check.json) and
[standalone checker](../../../code/5columns/parametric_quartic_tail/check_compact.py).
Replay06:31:16.415597--06:31:16.421728UTC; Python3.14.8 unbounded
integers, no solver/variables/assertions/interval precision.
Agent4's full independent proof/convolution/Horner audit passed
06:34:04.247238--06:34:04.264107UTC. Agent3 audit and new Lean
coverage pending.

No old artifact is replaced and no equality between the new and old
separator vectors is claimed. The stricter coefficient margins directly
give qualitative local profile neighborhoods; no uniform width or
general convergence theorem is asserted.
