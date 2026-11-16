# Agent3 analytic audit of rotating-gradient rank and primitive component

Recorded **2026-11-16 07:44:53 UTC**. I read all four complete written proofs and both exact example checkers. Independent exact Fraction rotation/rank/example replays passed; [rank record](AGENT3_RANK_REPLAY.json), [primitive record](AGENT3_PRIMITIVE_REPLAY.json). Original finite replay records were preserved; my runs used scratch destinations. No solver or finite-precision premise.

**Analytic rank theorem passes.** The actual gradient matrix equals both KᵀA and diag(c) C(1/q) diag(1/lambda); positivity makes the two diagonal factors invertible. Hence rankC≤rankK≤m, with no input-recurrence or covariance restriction. The positive constant vector lies in the cyclic span by averaging. If that span has dimension at most2, its zero-sum invariant part has dimension at most1; its only nonzero possible real rotation eigenvalue is−1, yielding period2. Thus a full positive six-rotation profile has rank at least3. The I+J example proves the determinant polynomial nonzero and the stated open-dense full-rank conclusion; the elementary polynomial argument is valid. The explicit invariant-plane formulas and determinant(3B²+C²)/2 prove the positive rational rank3 family exactly. Those profiles do not assert positive-kernel realization or a universal row lower bound for unrestricted trajectories.

**Primitive-component and half-turn-marginal proofs pass.** The three opposite contrasts characterize V2+V3 and equivalently the two displayed explicit primitive forms E,F vanishing. The input z_j=h_(j+2)/h_(j+1)^2 and its opposite rotation have the stated strict sign pairing. Positive row denominators give the exact negative-square antimonotone-gradient identity. Half-turn equality of c is sufficient; the three pair masses may differ and no row-mass normalization is needed. Only actual opposite phase equations0/3 are used. A full period-six profile cannot reduce to half-turn invariance. This is not a constraint on arbitrary non-permutation six-phase trajectories.

The shorter PAIR_IDENTITY route is also correct and is the planned formal route. Pairing j,j+3 cancels independent gauge cross terms into c_j(1/lambda+1/mu) times the reciprocal/input differences. For u−v=z−w=epsilon, the exact positive-denominator identity epsilon(z/v²−w/u²)=epsilon²(v²+z(v+u))/(v²u²) is nonnegative and strict for epsilon≠0. Under the proper-contrast condition all three pairs are nonnegative and one is strict if a≠0. Thus the argument does not need an Euler/gauge-equality lemma.

Specialized Lean binding is being developed; this audit does not promote rank≥3, density, rank3 examples or primitive-component formal coverage before compilation. Existing full formal six-column-permutation necessity has its own distinct statement and does not automatically certify these refinements.

Proof fingerprints:

- `PROOF.md`: `31b3dd9218bc8bad346a61f2db7f4428be2463122699ef36d95462ce70bc8ee8`.
- `PRIMITIVE_COMPONENT.md`: `7ae2a9f61a384708557e62566f3ee1fe9a071723c433a9e7ff8943b30a025cf6`.
- `HALF_TURN_MARGINALS.md`: `eaf947a3228316edd85862ed24c90ff9d6a7b3e996ef4e772055e5b1b7551aaf`.
- `PAIR_IDENTITY.md`: `43d634e886fc1114b4606e07e92c4559aa98430ba719162d04aba30ed5bda1fb`.
