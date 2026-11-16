# Independent ground-state companion audit

Agent2, 2026-11-16 16:09 UTC. **PASS.** I fully read all five sections
of `GROUND_STATE_COVARIANCE.md` and the complete standalone checker.
The [exact replay](AGENT2_COVARIANCE_REPLAY.json) passed at
16:09:39.361675–16:09:39.471505 UTC: 40 signed bilinear identities,
360 cross-state/pair expansions, 360 strict-correlation controls and
40 exact ranks. Arithmetic was unbounded rational arithmetic, without
an eigensolver, search or compiler.

The positive normalized measure is exactly
`nu_j=alpha*c_j*s_j/(s_j+x_star)`. Its sum-one identity follows from
the fixed-point equation, with arbitrary positive total mass. Direct
substitution establishes the entire bilinear covariance identity,
including signed vectors. The resolvent identity then supplies the
two error factors, and the positive pair sum supplies precisely the
cross-state sign asserted when at least two distinct poles occur.

The equality analysis correctly treats root shifts, repeated poles,
equal shifts and the two-distinct-pole case. With three distinct poles,
an affine relation between two different resolvents would make a
quadratic polynomial vanish at three points, which is impossible.
For general rank, the analogous cleared rational function has degree
at most the number of distinct shifts. Evaluating its zero polynomial
at the distinct negative poles proves independence modulo constants.
Consequently the stated Gram rank is `min(m,d-1)`.

These are static identities in the common positive form. They assert
no decrease under the actual two-step update, no period exclusion and
no convergence theorem. The proof SHA256 is
`31b208b64da9c20b426b2ebb042180ec788fe57916f8ac827b25b4cc81f2a49a`;
the main frozen operator proof is unchanged.
