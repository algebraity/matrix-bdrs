# Agent2 quantitative auxiliary-gain audit

**Complete analytic PASS, 2026-11-16 UTC.** The full separate
[AUXILIARY_GAIN.md](../../../proofs/7x6/phase_advance_structure/AUXILIARY_GAIN.md)
was read, including its exact whole-cube data, logarithmic
inequalities, product identity and every original auxiliary index.
It uses only the elementary KL/cycle identities, not the stronger
local-basin convergence/drift theorem.

The three source bounds were already independently reconstructed
in AGENT2_INDEPENDENT_REPLAY.json: target masses<2^-50,<2^-48,
<2^-53 and the displayed w>1023/1024. The identity h_j=r_i*p_ij/w_ij
with p<=1 gives h_j<(4/3)2^-e, hence c_j/h_j>2^(e-3).
Applying log s<=s-1 to the other coordinates gives the lower gain
((e-3)log2-1)/6. The three exponents total151, subtracting9 gives
142; all other phase gains are nonnegative. Thus
logLambda>(142log2-3)/6>22log2, since log2>=1/2.

The scalar lift b_t=a_(t+1)/a_t satisfies b_t=lambda_t*b_(t-1).
Its six-step ratio is Lambda; the direction ratio is periodic.
Therefore v^(t+6)=Lambda*v^t literally for every t>=0. The matrix
tail remains exactly six-periodic. No coordinatewise adjacent-step
monotonicity, normalized-storage claim, new root or new numerical
certificate is inferred. Specialized quantitative Lean closure
and any production use are separately gated.
