# Independent analytic and interval audit of the certified 48-by-6 real-seed root

Agent 2, recorded **2026-11-16 03:10 UTC**. This applies the complete
[arbitrary-positive-real-seed construction](../../../proofs/mx6/seed_parameter_six_cycle/PROOF.md)
to the exact root isolated by the
[48-row interval certificate](../../../results/48x6/seed_parameter_six_cycle/interval_certificate.json).
The generator and independent checker have been read in full.
Agent 2 independently replayed the checker at
**2026-11-16T03:09:17.841844+00:00–2026-11-16T03:09:17.999547+00:00**, using
mpmath 1.4.1 with 200-digit directed intervals.

The row-orbit lengths are **(6,6,6,6,6,6,6,6)**. The six normalized real
parameters lie in the exact radius10^-30 cube about the all-ones
vector. The strict contraction and interior inclusion give a unique
exact root of the six rational interpolation equations. Every seed,
weight and denominator is positive on the whole cube. The root equations
also force the block weights to sum to one.

Using the certificate's real seed values and weights, define
K_(block,shift),j = seed_block[(j-shift) mod block_length],
r_(block,shift) = weight_block/block_length, c_j=1/6,
and actual original input M=Kdiag(d), where
**d=(8192,32768,2048,1,4,256)**. The positive original auxiliary start is
**v^(-1)=(1/4,16,2048,1/4,1/64,1/32)**.
The generic proof's full induction gives exactly six distinct actual
matrix phases from the first update onward and nonconvergence.

All **1128** row pairs are separated by interval-certified
nonzero minors, so all 48 rows are nonproportional. This is distinct
from a duplicated-row lift. The exact certificate SHA256 is
`ae2d9c80d7fc1f316d8be8355c443140b9e79fa644a2fd69d6830cdfaaa2fd77`.

The rational centers are not asserted to be exact solutions; the matrix
and row marginals use the exact root specified by the equations and cube.
The column marginal and auxiliary start are rational and fixed above.
Complete Lean root-existence verification is not asserted by the interval
calculation; formal orbit binding and root existence are separate statuses.
There is no attraction, uniform-row-marginal, or smaller-than24 claim.
