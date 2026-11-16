# Agent4 complete marginal-strip audit

**PASS**, recorded **2026-11-16 06:23 UTC**. I independently read
[MARGINALS.md](../../../proofs/5columns/parametric_quartic_tail/MARGINALS.md)
in full. It uses only the already exact-checked tail signs and
positive row responses, which do not depend on the marginal c.

From Y4>0 and the old negative unnormalized numerator, W+2Y4<0.
The new numerator is exactly
`N(a)=N0+(a−1/6)(W−4Y4)` and W−4Y4<−6Y4<0. Thus it stays
negative for every1/6≤a<1/4. The new Euler normalizer is positive,
all five marginal entries are positive and the same permutation
invariance supplies the actual common row mixture. Uniform five
columns correspond to a=1/5 and are included.

Adding any number of fixed input/output coordinates1 with positive
masses summing to1−4a and then merging them preserves the actual
row denominators and sums their inferred gradients. No proportional
column assumption enters. Uniform six columns occur at a=1/6 with
two fixed masses1/6. Uniform larger column counts are not inferred
merely from this strip.

The excluded endpoint a=1/4 is correctly handled by a separate
positive four-column target and phase mixture. No zero fixed mass
is inserted into a claimed positive five-column theorem.

This is a profile/marginal exclusion on an entire real parameter
strip. It uses no new solver, numerical calculation or external
theorem; variables/assertions0/0 and no interval approximation.
Specialized Lean remains pending. General convergence and other
profiles remain open.
