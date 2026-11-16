# Agent 2 independent audit of the rational two-moment family

Full analytic proof and checker source were read independently. Every step passes:

- The low contrasts give positive eta values below the old weighted target.
- For each parity, the target lies strictly between the low average and high eta,
  giving positive rational masses with exactly the required total and moment.
- The row count is correct, all old/new directions are nonproportional, and
  the source envelope plus retained attaining rows gives exact cross-ratio 2^64.
- The direct original-update induction gives six distinct phases at every time.
- Global scalar denominator clearing preserves the same first updated matrix,
  auxiliary vector and all later states with the same rational original start.

Independent exact replays used Python 3.14.8 and unbounded Fraction/integer
arithmetic. No interval implementation, floating point, solver or root finder
is used. Controls 24,25,26 passed during **2026-11-16 04:43:31.656667–04:43:32.158662 UTC**.
The requested cases passed as follows:

| Rows | Replay start UTC | Replay completion UTC | Distinct row pairs |
| --- | --- | --- | --- |
| 30 | 2026-11-16 04:43:32.159740 UTC | 2026-11-16 04:43:32.617507 UTC | 435 |
| 42 | 2026-11-16 04:43:32.619138 UTC | 2026-11-16 04:43:36.126792 UTC | 861 |
| 44 | 2026-11-16 04:43:36.135100 UTC | 2026-11-16 04:43:40.563631 UTC | 946 |
| 48 | 2026-11-16 04:43:40.573941 UTC | 2026-11-16 04:43:47.394553 UTC | 1128 |

Each replay independently reconstructed all six gradient phases and eight
original updates for both rational and integer inputs, checked identical
updated matrices and the same start, and verified every row pair, exact
cross-ratio upper bound and attaining pair. Saved witness data matched
the independently reconstructed data.

Checker SHA256: `7982c20166eabd55afee37bffce962bcef5e84edded5c10e101b5957f4bc650c`.
Source SHA256: `9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.

[The full theorem](../../../proofs/mx6/rational_two_moment_extensions/PROOF.md)
covers every integer m≥24. The finite replays are independent validation of
its concrete requested cases. The all-time induction supplies the infinite
nonconvergence assertion. Complete new family Lean coverage remains pending;
the source optimized24 theorem has its own completed formal record.
