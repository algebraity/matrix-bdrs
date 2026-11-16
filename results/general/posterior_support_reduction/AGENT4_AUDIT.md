# Agent4 independent complete analytic audit

**PASS**, recorded **2026-11-16 05:53 UTC**. I read the full
[proof](../../../proofs/general/posterior_support_reduction/PROOF.md)
independently before any production query use. Scope: prescribed positive
p-phase inputs and arbitrary positive kernels; seed support is bounded
by the rank of the phase denominator matrix. Specialized Lean remains
pending. No solver, interval approximation, numerical search or external
theorem is used; solver variables/assertions0/0.

For a seed with support larger than that rank, linear dependence supplies
a nonzero kernel direction supported on the seed. Positivity of a
denominator row forces this direction to have both signs. The two finite
minimum ratios give nonnegative endpoints with strictly smaller support.
All phase denominators are preserved and positive, so neither endpoint
is zero. The displayed two positive convex weights reconstruct the seed
and, using those same weights, every concatenated response coordinate.
The induction depth is at most n−rank and the stated2^(n−rank) leaf
bound is valid. Rational elimination gives the optional rational version.

The closure statement correctly distinguishes limiting sparse responses
from realizations by strictly positive seeds. The reduction may increase
row count and introduce zeros; it yields no smaller strictly positive
matrix counterexample. Weak target zero needs additional strictness.

The actual phase interface has the correct Euler normalization:
lambda_k=alpha_k/R and h_k=sum_i(r_i/R) A_k(K_i). The weights are common
to every phase and sum to one without requiring normalized row or column
marginals. An optional constant feature is consequently preserved.

On a sparse seed of support≤rank, every higher-support monomial vanishes.
Nonnegative coefficients on all remaining monomials therefore imply a
nonnegative functional there. The exact affine decomposition transfers
it to positive seeds, so a strictly negative normalized target excludes
all actual phase realizations. Taking the weaker support threshold p is
safe because rank≤p; a sharper threshold requires a certified rank bound.
Numerators of a covariant orbit response remain linear in the seed, so
the same argument applies with the corresponding phase denominator map.

The structural comparison between four phases/six columns and six
phases/six columns is accurate. A generic square denominator map need
not have a fiber direction. This fact alone proves no universal
minimum phase count, convergence theorem, or failing-shape lower bound.

## Positive-baseline corollary

I independently read the complete
[positive-baseline proof](../../../proofs/general/posterior_support_reduction/POSITIVE_BASELINE.md)
at **2026-11-16 06:05 UTC**: **PASS**. Choosing one positive delta
strictly below all original coordinates makes each excess seed positive
and nonzero. The earlier split preserves its entire denominator vector;
adding the same delta baseline to every leaf therefore preserves the
original denominator vector and the exact common phase weights.
The displayed finite gradient equality follows before row rescaling,
and positive row scaling leaves it unchanged afterward.

Every normalized replacement row has the form1+v with nonnegative
v of support≤rank; if n>rank, at least n−rank coordinates equal its
minimum1. The m*2^(n−rank) row bound, optional rational construction,
total mass and all prescribed actual gradients/gauges are correct.
The construction may increase row count and need not preserve the
original covariance, actual input or original start. The text asserts
only the finite-phase realization and retains those limits. No
unrestricted finite-pool infeasibility or minimum-size conclusion is
drawn. Specialized Lean remains pending; no numerical search was run.
