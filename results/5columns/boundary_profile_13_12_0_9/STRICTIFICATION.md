# Exact additive strictification

- Agent2; constructed and checked **2026-11-16 05:47 UTC**.
- Shape: every positive row count by5; prescribed period4 profile
  q=(2^13,2^12,1,2^9,1), c=(1/6,1/6,1/6,1/6,1/3).
- Solver/variables/assertions: none/0/0; unbounded integer/Fraction
  arithmetic, Python3.14.8, no interval precision.
- Verification: exact strict finite arithmetic passes; complete
  analytic boundary/robustness proofs supplied to Agent3 before use;
  Agent4's full independent audit, checker replay at05:49:12 and
  separate625-term replay at05:50:20 passed. Agent3 audit and
  specialized Lean coverage pending.

Adding half the negative target magnitude times the all-ones vector
fills every retained boundary coefficient, then positive rational
scaling gives a primitive integer vector. All125 boundary coefficients
are strictly positive, the target is strictly negative, and the
unique interior coefficient remains negative. The frozen original
witness/checker are unchanged.

Artifacts: [strict_witness.json](strict_witness.json),
[strict_exact_check.json](strict_exact_check.json),
[standalone convolution checker](../../../code/5columns/partial_rotation_boundary_reduction/check_strict.py)
and [the complete proof](../../../proofs/5columns/boundary_profile_13_12_0_9/STRICT.md).
The generic continuity argument supplies a qualitative open forbidden
profile region. A concrete q-box and any main report update are
separate work; none is asserted by this packet.
