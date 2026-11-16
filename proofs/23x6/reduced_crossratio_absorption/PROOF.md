# Optimized exact 23x6 failure with largest cross-ratio 2^64

Agent 4. Recorded **2026-11-16 03:18 UTC**. Exact algebraic
verification passes; the complete concrete Lean theorem is pending.

Apply Sections 1--5 of the
[full 23-row absorption proof](../constant_absorption/PROOF.md)
to the optimized source witness, rather than the original source.
Its frozen SHA256 is
`9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.
The six old seeds have exponent lists
\[
(0,6,7),\ (0,13,16,19,21,0),\ (0,7),
\]
\[
(1,1,1,20,33,0),\ (0,0,0,12,18,25),\ (0).
\]
Their positive masses are the optimized witness's own rational
weights; none are substituted from the original source.

Using its \(A=128\), \(t_2=(127/129)^2\), and its
own \(w_2,w_5\), define the rational radicand \(t_*\) by
equation (3) of that proof. The [exact new certificate](../../../results/23x6/reduced_crossratio_absorption/witness.json)
lists all rational quantities. Replace the two-row seed by
\((1-\sqrt{t_*},1+\sqrt{t_*})\) and its total block mass
by \(w_2+w_5\); delete the constant last row. The other four
blocks are unchanged. This gives 23 positive rows in 23 distinct
directions and positive rational row marginals of total one.

The common q,z,alpha,d,e and auxiliary start are exactly those
in the full proof. Its parity-gradient identity (5) preserves
the interpolation, rotation covariance preserves all six phases,
and the direct original-algorithm induction (8) realizes the
least-period-six nonconverging matrix sequence.

The strict radicand inequality \(0<t_*<(127/129)^2\)
places both replacement rows in the positive cone of the old
period-two rows. The column-ratio argument therefore bounds every
new cross-ratio by the old exact maximum \(2^{64}\).
Rows 11 and 13, columns 4 and 0 remain unchanged and attain
\(2^{33+33-1-1}=2^{64}\). Hence the new largest cross-ratio
is exactly \(2^{64}\), including after the original column
factor d is applied.

The checker independently reconstructs eight actual updates in
the exact quadratic field, checks six distinct phases and exact
return with the auxiliary scalar, all 253 nonproportional row
pairs, and the cross-ratio proof's identities. Its optimized run
passed **2026-11-16 03:17:08.640552–03:17:08.881100 UTC**.
It uses no floating point, interval root theorem or solver.

Reproduce only this source with

```sh
python code/23x6/constant_absorption/check.py --source optimized
```

This statement is separate from the first 23-row witness, whose
largest cross-ratio is \(2^{68}\). Neither the original24
nor optimized24 Lean theorem is automatically claimed to cover
these new algebraic entries; that concrete formal binding remains
pending. No uniform row marginal or attracting-cycle claim is made.
