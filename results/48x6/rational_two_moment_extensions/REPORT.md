# Exact integer 48x6 failure, all row directions distinct

A positive integer input is explicitly given in
[witness.json](witness.json), with positive rational probability row
marginals and uniform column marginals. From the rational original
start `(1/4,16,2048,1/4,1/64,1/32)`, its matrix tail has exact least
period six. All 48 row directions are distinct. The largest cross-ratio
is exactly **2^64**. The row marginals are nonuniform.

The [full proof](../../../proofs/mx6/rational_two_moment_extensions/PROOF.md)
uses two rational gradient moments of the optimized24 source;
[the family report](../../mx6/rational_two_moment_extensions/REPORT.md)
explains the scope and source. This is an exact structured extension,
without a numerical root or an attracting-cycle claim.

Exact check started **2026-11-16T04:41:22.215512+00:00** and stopped
**2026-11-16T04:41:29.063009+00:00**. Matrix size 48x6, period six, exact
parameter values in the certificate; solver **none**, variables/assertions
**0/0**, interval precision **not used**, Python **3.14.8**.
[The summary](exact_check.json) records the pinned source and checker
hashes. All six gradients, eight actual updates for BOTH rational and
integer inputs, identical updated matrices from the same start,
1128 distinct row pairs, and the exact cross-ratio upper bound
and attaining pair passed. Verification is exact rational/integer;
complete new Lean certification is pending.

Reproduce with

```sh
python code/mx6/rational_two_moment_extensions/check.py --rows 48
```
