# Agent4 independent exact boundary-box audit

Arithmetic and source audit: **PASS**, recorded
**2026-11-16 05:55 UTC**. The claimed box has relative halfwidth
**2^-17=1/131072** in the first four coordinates of
q=(8192,4096,1,512,1), keeping q4=1, and in the common moving
marginal a=1/6, with c=(a,a,a,a,1−4a). It is a prescribed rotating
profile box, covering all positive row counts and kernels through the
audited affine-boundary/phase-mixture proof. Specialized Lean pending.

My [independent interval auditor](../../../code/5columns/partial_rotation_boundary_reduction/audit_box.py)
uses tuples of exact Fraction endpoints and imports no production
helper or search code. It regenerated **every endpoint of all126
degree-five coefficient intervals**, including the unconstrained
interior coefficient, and matched every q/c interval and the target
numerator exactly. All125 retained coefficient lower bounds are
positive and the target upper bound is negative. The
[saved replay](AGENT4_BOX_REPLAY.json) passed at
**05:54:46.260020–05:54:46.281697 UTC**. An initial identical arithmetic
replay passed at05:54:26 UTC before I added explicit source/hash guards.
The production checker also passed at05:54:26.437041–.522361 UTC.

Certificate SHA256:
`95bb785fa3f32f9498f2063a1417f78315702c59e565ed17b4f39f3645635bbc`.
Production checker SHA256:
`6f43bb1d68ad96d924ab6d2cbfb0564979ca64f53142acee87360cac315d030f`.
Frozen interval helper SHA256:
`077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2`.
Independent auditor SHA256:
`1cc66077715137979efa2dbd776d1a910960a8faada12406813b22110ae691d7`.
The strict separator remains the frozen ccd9994b packet.

The production source's exact scalar cancellation is valid: for each
four-column choice the same denominator product term multiplies the
sum of the four selected separator entries. That signed scalar is
computed exactly before interval multiplication. All positive z
products, sign-dependent scalar bounds and sums enclose their exact
values. Repeated uses of q, z or the common marginal do not assume
independence of the parameters; ignoring these correlations enlarges
the resulting enclosure. The interval for c4=1−4a is exactly the
affine image of the a interval and is positive throughout the box.
The target numerator upper bound is negative while alpha has a
positive lower bound, so the normalized target dot is negative.

Only retained boundary coefficients are required positive. The
full-support term is recorded and explicitly unconstrained. The
boundary theorem supplies positive seeds by exact convex decomposition;
whole-polynomial coefficient positivity is unnecessary. Coarser-radius
failures give no exclusion or feasibility conclusion.

Arithmetic: unbounded Fraction endpoints, no rounding; solver none,
variables/assertions0/0. This record audits the source and exact
certificate. The complete
[explicit-box exposition](../../../proofs/5columns/boundary_profile_13_12_0_9/EXPLICIT_BOX.md)
was independently read at **2026-11-16 06:05 UTC** and passes in full.
In particular its normalization, boundary-to-interior transfer,
arbitrary-kernel phase averaging and six-column merge with any positive
fixed masses summing to1−4a are correct. That full-text review is
separate from the endpoint replay above. No external theorem is used.
