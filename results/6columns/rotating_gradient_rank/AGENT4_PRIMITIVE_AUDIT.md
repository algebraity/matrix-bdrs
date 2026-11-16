# Independent primitive-component audit

Agent 4. Complete [PRIMITIVE_COMPONENT.md](../../../proofs/6columns/rotating_gradient_rank/PRIMITIVE_COMPONENT.md)
read; analytic audit **PASS**, **2026-11-16 07:34 UTC**. The theorem
assumes uniform positive column masses, with no kernel covariance or
row-count restriction. Its specialized Lean proof retains a separate
pending status.

The three signed opposite-coordinate contrasts correctly characterize
V2+V3. Their two linear differences are exactly the displayed E,F, so
both vanish if and only if the three contrasts agree. Euler summation
forces the six phase gauges equal under uniform c, even when the
kernel has no symmetry. The two opposite actual gradient relations
therefore follow directly from actual phase equations.

Writing epsilon for the alternating common contrast gives
`h_(j+1)=v-epsilon` and `h_(j+2)=w+epsilon`. Clearing the positive
denominators yields exactly
`z_j-z_(j+3)=epsilon [v²+w(v+h_(j+1))]/[v² h_(j+1)²]`.
Multiplication by the opposite h difference makes every coordinate
pairing strictly positive when the common contrast is nonzero. This
contradicts the written negative-square gradient identity. The zero
case has projective period at most three, so cannot be a full six-profile.

The independent minor/determinant replay was extended at
**07:35:29.196875–07:35:29.430271 UTC**. The rank-four example has
all 36 five-minors zero and a four-minor equal to 432. Its six input
difference identities hold exactly, all deltas equal two, and the
strict gradient pairing is `47661/4900`. See
[AGENT4_REPLAY.json](AGENT4_REPLAY.json). This uses unbounded Fraction
Leibniz determinants, independently of Gaussian rank and without a
solver (zero variables/assertions).

The example is excluded for every positive row count at uniform c;
it is not a positive periodic matrix. The rank-three family retains
E=12B and F=4C and is correctly left undecided by this obstruction.
No numerical sample is used to justify the universal sign identity.
