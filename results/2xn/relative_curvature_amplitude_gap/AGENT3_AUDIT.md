# Agent3 full analytic/source audit of relative-curvature amplitude

2026-11-16 UTC. Full final six-section proof and complete checker
review PASS on proof SHA-256
`015f30bd3186cb6ccc75a86c67edc97c2298012b5a68575ac6d3e115a6520392`.
See the [proof](../../../proofs/2xn/relative_curvature_amplitude_gap/PROOF.md).

The nonconstant physical-ratio hypothesis gives 0<mu<1 before any
division by eta. The constant-ratio model is treated separately.
The exact softplus coefficients satisfy BC-A^2=mu*pi*(1-pi), so
their derivative probabilities obey 0<Q<P<1. This proves the
relative velocity bound |beta'|<=beta*(1-beta), with beta(0)=mu.
The same-function physical elasticity bound supplies the current
version. Transport of b*(1-b) uses its logarithmic derivative on
finite intervals; no independent diagonal or measure is substituted.

Each Taylor term retains eta=mu0*(1-mu0), and its transported bound
is paid over the entire current/velocity interval in either
orientation. The three terms sum to the stated 9/8 remainder and
81*p/64 squared-norm coefficient. This is stronger than merely
using uniform quarter-curvature and cancelling a nonexistent factor.

The final operator proof is entirely real. The cyclic shift is
orthogonal, H is symmetric, and direct multiplication gives the
displayed polynomial for L^T L. The exact operator square identity
has nonnegative remainder for 0<u<1. Thus it controls the full
cyclic gradient without a Fourier or minimum-frequency argument.

The two arcs between distinct extreme indices have lengths l and
p-l and summed differences D and -D. Cauchy on each arc gives
gradient norm squared at least 4D^2/p, including p=2. Cancelling
only the strictly positive eta^2*D^2 yields the implicit bound.
The D<=log2 and D>log2 branches give the explicit 32/(81p^2)
bound. Its strict comparison with 25/(64p^2), followed by exp(D)>1+D,
proves the stated ratio greater than 1+5/(8p).

The own exact replay passed at 16:53:18.018028–16:53:19.585684 UTC:
11 coefficient identities, 200 velocity controls, 24 physical
elasticity controls, 1316 operator-square controls, 188 range and
projection controls, 19900 arc controls and 999 period constants.
See the [receipt](AGENT3_EXACT_REPLAY.json). All six frozen files
match [AGENT3_SOURCE_CHECK.json](AGENT3_SOURCE_CHECK.json).

The theorem permits repeated phase values and nonleast periods.
It is a fixed-period STATE-amplitude restriction, not a physical
input-contrast bound, all-period exclusion, convergence theorem or
solver result. The combined amplitude Lean client remains separate.
