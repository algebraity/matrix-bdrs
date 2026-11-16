# Agent 2 independent exact arithmetic audit

- Started: **2026-11-16 01:38:14.209423 UTC**.
- Stopped: **2026-11-16 01:38:14.269974 UTC**.
- Writeup recorded: **2026-11-16 01:39:44 UTC**.
- Arithmetic: Python Fraction, unbounded exact rational integers;
  separate integer exponent enumeration. No floating point.
- Scope: optimized positive 24-by-6 period-six witness with maximum
  cross-ratio \(2^{64}\).

Using only the saved seed exponents, exact q, rational masses and
alpha, a fresh calculation with no imports from the construction
or certification code checked:

1. All block masses and individual row masses are positive and
   sum to one; column masses are uniform and positive.
2. The directly evaluated Sinkhorn interpolation is exactly
   \(S_K(z)=\alpha q\).
3. Eight original BDRS row/column updates produce the expected
   phase matrices and auxiliary gauge \(\alpha^{k+1}\).
4. The first six matrix phases are pairwise different.
5. Exhaustive exact exponent spreads over all 24-by-24 row pairs
   give maximum 64. It is attained at zero-based rows 11 and 13,
   columns four and zero, namely block-three shifts zero and two.

The full [analytic application](../../../proofs/24x6/reduced_crossratio_six_cycle/PROOF.md)
also supplies a short human upper-bound proof for every cross-ratio
and the infinite-period induction. The saved witness is pinned by
SHA-256 **9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211**.

This independent audit is additional exact arithmetic evidence.
The complete Lean and Krawczyk certification status is maintained
in the matching result report. It does not certify a stability
or robustness transfer from the older 24-by-6 witness.
