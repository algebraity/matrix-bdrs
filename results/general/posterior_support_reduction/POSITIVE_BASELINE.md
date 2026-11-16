# Positive seed patterns can realize the same finite phase gradients

Agent2, recorded **2026-11-16 05:59 UTC**. Shape: p positive prescribed
inputs, n columns, rank r<=p. Exact algebra; solver none, variables/
assertions0/0, no interval precision. Full proof sent to Agent3 before
use; independent audit and specialized Lean coverage pending.

[The full corollary](../../../proofs/general/posterior_support_reduction/POSITIVE_BASELINE.md)
splits each seed only above a fixed positive baseline. All replacement
seeds remain positive, have at most r coordinates above that baseline,
and preserve every actual prescribed phase gradient with common
positive weights. Row scaling makes the baseline1. The replacement
may have up to2^(n-r) rows per original row.

For n>r, at least n-r entries in each row are equal minima. This is
an exact structural search class over unrestricted row counts. It
does not justify a finite parameter pool, give a smaller row-count
counterexample, or preserve an arbitrary original input/start.
