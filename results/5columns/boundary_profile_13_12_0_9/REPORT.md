# A new fixed-profile exclusion using boundary faces

Recorded **2026-11-16 05:43 UTC**. The four-cycle profile
`q=(8192,4096,1,512,1)`, rotating its first four coordinates, is
impossible for every positive row count and positive probability row
marginal when `c=(1/6,1/6,1/6,1/6,1/3)`. It also excludes the
six-column fixed-pair version with uniform c. No positive periodic
matrix was found. This is an analytically audited exact exclusion;
its specialized Lean theorem is pending.

The [full proof](../../../proofs/5columns/boundary_profile_13_12_0_9/PROOF.md)
uses a new [boundary-response reduction](../../../proofs/5columns/partial_rotation_boundary_reduction/PROOF.md).
Every positive row-orbit response is a convex combination of two
nonnegative boundary-seed responses. A strict negative-target
separator therefore needs nonnegative coefficients only on the
boundary faces. Full kernel rotation symmetry is unnecessary by
the actual phase-averaging theorem.

The [integer certificate](witness.json) has **125 nonnegative
degree-five boundary coefficients** (112 positive, 13 zero), one
negative interior coefficient, and strictly negative target dot.
The negative interior term is permitted by the affine-response proof;
the certificate does not claim all polynomial coefficients are
nonnegative. This is a second profile, separate from the
[fully Lean-certified first profile](../partial_rotation_polynomial_separator/REPORT.md).

Search: **Z3 5.4.1.0 QF_LRA**, exact rationals, five variables,
34 assertions, multiplier degree one, run
**2026-11-16 05:36:52.358148–05:36:52.420027 UTC**. The
[standalone checker](../../../code/5columns/partial_rotation_boundary_reduction/check.py)
uses a separate 625-term integer expansion and raw quotient convention
checks. It passed **05:41:17.228402–05:41:17.231931 UTC**, with
Python 3.14.8 unbounded integer/Fraction arithmetic, zero solver
variables/assertions and no interval approximation.
[Metadata](exact_check.json) pins witness SHA256
`3daea3f845d7553ba490036675da484d2479b3561161d42d801f2e6699ce1b0c`
and checker SHA256
`a336c854311a9a6a43b7ec6539ffbd8cd0fc4afe0686b5471d89d6ba26c4ad2f`.

```sh
python code/5columns/partial_rotation_boundary_reduction/check.py
```

The boundary model received independent analytic audits before this
prototype query. Independent packet audits are separate records.
No general four-cycle exclusion or low-column convergence is inferred.
Other finite
queries returned coefficient-family UNSAT or timed out UNKNOWN, which
give no algorithm conclusion. The raw trace stays under `.work` and
no solver proof object is stored. No external result is used.

A separate [additive strictification](STRICTIFICATION.md) now has all
125 retained boundary coefficients strictly positive, with a strictly
negative target and the interior coefficient still negative. Its
[strict packet](strict_witness.json) and
[independent sparse-convolution replay](strict_exact_check.json) leave
the original witness/checker hashes unchanged. Root and Agents2/4
replayed the construction; the generic affine/robustness bridge remains
analytically audited, with its specialized Lean binding pending.

The [explicit box proof](../../../proofs/5columns/boundary_profile_13_12_0_9/EXPLICIT_BOX.md)
excludes simultaneous relative changes of **2^-17=1/131072** in each
moving q coordinate and the common moving-column mass a near1/6,
with q4=1 and c=(a,a,a,a,1-4a). It covers every positive row count
and the corresponding six-column fixed-pair profiles. The
[box certificate](box_certificate.json) has 125 positive retained
coefficient lower bounds and a negative target-numerator upper bound;
the full-support coefficient is explicitly unconstrained.

Root generated the box **2026-11-16 05:53:04.915618–05:53:05.644157 UTC**
using Python3.14.8 exact rational interval endpoints, no rounding or
solver (variables/assertions0/0). Agent4's independent implementation
matched all126 coefficient endpoints, parameter bounds and the target
at **05:54:26.392798–05:54:26.427974 UTC**, importing no production
helper. Agent2 separately audited and replayed the code/packet.
[Metadata](box_exact_check.json) pins certificate SHA256
`95bb785fa3f32f9498f2063a1417f78315702c59e565ed17b4f39f3645635bbc`
and checker SHA256
`6f43bb1d68ad96d924ab6d2cbfb0564979ca64f53142acee87360cac315d030f`.
This is a box in the prescribed profile/marginal family. It asserts
no general matrix-convergence neighborhood and remains pending Lean.

```sh
python code/5columns/partial_rotation_boundary_reduction/check_box.py
```
