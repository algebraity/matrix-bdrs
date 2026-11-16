# Three-row rotating-four obstruction

Agent4, full derivation **2026-11-16 08:12 UTC**. Status: full analytic
proof written and submitted to Agents2/3. Agent2's full analytic/source
audit passes; its independent exact replay passed
**08:12:59.685362–08:12:59.686008 UTC** in
[AGENT2_REPLAY.json](AGENT2_REPLAY.json), with the full review in
[AGENT2_AUDIT.md](AGENT2_AUDIT.md). Specialized Lean remains pending.
No numerical or SMT search was run.

- Size: positive m-by4 kernels, m<=3, or arbitrary m with at most three
  proportional row classes. Uniform positive column marginals; arbitrary
  positive row masses and phase gauges. No row covariance.
- Profile: full cyclic rotation period four, with the actual extrapolated
  inputs and all four actual Sinkhorn-map phase equations.
- Conclusion: this profile cannot occur. The no-period-two theorem also
  makes every such rotating-four profile constant.
- Mechanism: the reciprocal orbit and three independent kernel rows fill
  the constant-plus-first-harmonic row space. Four-point reciprocal row
  denominators then have only two values. Their affine reciprocal
  relation produces a symmetric matrix, forcing a zero oriented pairing.
  Actual extrapolation makes that pairing strictly negative.
- Parameter region: all positive data satisfying the displayed profile
  assumptions; no finite q box or numerical sample is a premise.
- Solver/version: none. Variables/assertions: none. Precision: exact real
  algebra in the proof and unbounded rational/integer checker arithmetic.
- [Full proof](../../../proofs/3x4/no_rotating_four_cycle/PROOF.md),
  [finite checker](../../../code/3x4/no_rotating_four_cycle/check.py),
  [exact replay](exact_check.json). Checker SHA256:
  `53151ba0ccfe130400ab71224489dbeb8997c3f1d64eee880af8f6448951a809`.
  Replay **08:11:57.347254–08:11:57.347930 UTC** checks all 16 Gram
  entries, complete input-difference and reciprocal polynomials, and
  orientation/sign rearrangements. Six rational controls illustrate
  the exhaustive proof's cases without replacing its universal argument.

The conclusion is specific to the profile and row-count hypotheses. It
is not an arbitrary-rank-three exclusion, a global three-row convergence
theorem, or an exclusion of rotating-four profiles at larger row counts.
