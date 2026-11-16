# Independent audit of the six-phase column-cycle necessity theorem

Agent4. Read the full general proof and five-column application;
**analytic audit PASS 2026-11-16 05:04 UTC**. Full Lean coverage is
pending at this checkpoint.

Checked the exact negative-square identity for the sum-log gradient,
the two phase inputs separated by three, and the arbitrary-positive
lambda/mu pair contribution

`c(1/lambda+1/mu)(u-v)^2(u^2+uv+v^2)/(u^2 v^2)`.

Every other coordinate has identical inputs at those phases and
contributes zero, even without equality of its inferred gradient.
Thus only equality of the two prescribed column masses in each
two-cycle is needed; kernel covariance, full rank and c-invariance
on three-cycles are unnecessary. Termwise vanishing fixes every
two-cycle coordinate pair, and the existing fully verified universal
no-period-three theorem then forces the whole profile constant.

Also checked the order-dividing-six column-count corollaries, the
effective replacement of proper-period patterns on literal six-cycles,
and the only available order-six partitions at five/six columns.
The theorem excludes the rotating six-phase mechanism at at most
five columns; at six columns it requires one full six-cycle permutation
orbit with a genuinely period-six direction pattern. It does not imply
global convergence for four/five columns or exclude non-rotating cycles.

Agent2's additional arbitrary-permutation effective extension was
independently checked in messages: for P^6q=q, every literal cycle's
least q-pattern period divides its length and six. If all patterns are
proper, refine them into repeated1/2/3 cycles; P-invariant masses give
equal masses on every new two-cycle. The same theorem excludes the
resulting identical trajectory. Thus some literal cycle must have
length a multiple of six and carry a genuine period-six q-pattern.
The current main formalization target remains the order-dividing-six
version, and the added analytic corollary is separately scoped.
