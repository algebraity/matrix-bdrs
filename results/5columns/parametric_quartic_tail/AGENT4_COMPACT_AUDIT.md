# Agent4 full independent compact-tail audit

**PASS**, recorded **2026-11-16 06:45 UTC**. I read the complete
[compact proof](../../../proofs/5columns/parametric_quartic_tail/COMPACT.md),
literal packet and production checker independently. The tiny vector
V=(-192,t^2+1920t+8000,−523456,128t+896,320) proves the same complete
real tail t≥4096. This is separate from the preserved f8b5f8ae vector;
no proportionality or zero-slope identity is needed.

My [independent auditor](../../../code/5columns/parametric_quartic_tail/audit_compact.py)
convolves the four linear seed forms and translates their coefficient
polynomials by Horner composition. It imports only Agent4's hash-pinned
arithmetic functions, without executing that older auditor's main or
reading old coefficient data. It imports no production checker, SymPy
or solver. The replay passed at **06:34:04.247238–06:34:04.264107 UTC**;
the [record](AGENT4_COMPACT_REPLAY.json) pins its exact scope. The
production625/binomial checker also passed at06:34:04 UTC.

Compact packet SHA256:
`cbc5a1f753e8d6072782ca48ff3424d4e2ae066c9f2188b5a51afb4460015fad`.
Production checker SHA256:
`901ec13fac9a81753b66672aed2f6f7cbb6c1f4f07cc15bd0de9282aa2c43888`.
Independent auditor SHA256:
`00a2d47e99efb37c160af062fd2b1c732fab03e45350aedff2d320c8721e4f1c`.
Canonical digest of all independently reconstructed coefficient lists:
`fb939ab3caf8fcaa9c0db2c775600135e2f82a72702d30720976c331af7c8dc8`.

Every one of the69 noncentral quartic coefficients has nonnegative
translated coefficients and a positive translated constant; all727
positions and maximum degree12 match the packet account. The exact
uniform numerator is40960t^3−63680t^2+1966080t+8192000, and the target
numerator is−11456t^3+3752960t^2+1966080t+8192000. Their required
positive/negative signs follow on the entire real tail by translation.
The actual uniform quartic value is exactly4S^3*A. The independent
Laurent normalization reproduces all target weights and its positive
denominator. No sampled-sign inference occurs.

The fresh four-column numerator is obtained by subtracting81920t^2
and is negative throughout the tail with its own positive denominator.
The marginal-strip argument uses the strictly positive fixed separator
coordinate320 and the negative base numerator; its affine derivative
in the common moving mass is negative. Uniform five columns and the
positive fixed-column merge therefore follow through the independently
audited actual phase interfaces. No zero fifth marginal is used in a
positive five-column theorem.

All69 coefficient signs and the uniform/target signs are strict,
so freezing V(t0) gives the claimed local open q/common-marginal
neighborhood at every tail point. No uniform width is asserted. As
an additional exact observation, the scaled fiber-slope numerator is
227840t^2−1966080t−7864320>0 on this tail. This vector is therefore
covered by the direct uniform-seed theorem without relying on the
older decreasing-fiber sign condition. The slope is not a premise
in the compact proof.

The generic actual five-column coefficient criterion has a complete
independently rebuilt Lean proof. This finite compact coefficient/target
binding and its four-column/marginal/neighborhood applications retain
their separate formal status. Arithmetic is unbounded integer/Fraction
under Python3.14.8; solver variables/assertions0/0; no interval rounding
or external theorem. No universal C4 or matrix-convergence claim follows.
