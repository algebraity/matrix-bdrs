# Agent 2 new boundary-box source and replay audit

Exact source/packet audit and replay: **PASS**, recorded
**2026-11-16 05:54 UTC**. Updated **06:03 UTC**: I read the complete
specific EXPLICIT_BOX.md. Its normalization, coefficient expansion,
boundary-to-positive-seed inference, generic phase averaging and
arbitrary positive fixed-mass six-column merge all pass. The exact
analytic/formal scope is stated correctly.

I read the complete new checker and its frozen imported interval
helper. Exact replay passed **05:54:06.110742--05:54:06.195849 UTC**,
Python3.14.8 with unbounded Fraction endpoints. No solver or floating
point was used. All recorded intervals and parameter bounds matched
the frozen box certificate exactly.

- Certificate SHA-256:
  `95bb785fa3f32f9498f2063a1417f78315702c59e565ed17b4f39f3645635bbc`.
- Checker SHA-256:
  `6f43bb1d68ad96d924ab6d2cbfb0564979ca64f53142acee87360cac315d030f`.
- Frozen interval-helper SHA-256:
  `077846aa550e6d1bff9c8d5b49169c470cd82d07500ef89dfbb1e15f252a2cc2`.
- Strict-vector SHA-256:
  `ccd9994b75da714f4472ba7a0c7f97ca6ecf25c1de41d69bb9e6628f70e30fd6`.

The relative halfwidth is2^-17=1/131072 in each moving q coordinate
and the common moving marginal a. The fixed direction is1 and its
marginal is1-4a. Every denominator remains positive. The exact
625-choice numerator expansion and one seed-sum multiplication give
all126 quintic coefficient intervals. Precisely125 boundary intervals
are retained and all their lower endpoints are positive. The single
full-support interval is recorded without a sign requirement.
The target numerator upper endpoint is strictly negative and alpha
is positive, so its normalized target sign follows.

Treating repeated q/a occurrences independently only widens the
interval enclosure. Combining the signed integer feature weights
before multiplying an interval is an exact grouping. The old
center computation matches the separate strict convolution packet.

The inference for all strictly positive seeds uses the separately
audited affine boundary theorem, rather than coefficient positivity
of the whole polynomial. Generic phase averaging/symmetrization
applies to these new q values analytically and removes any initial
kernel covariance premise. The old fixed-profile Lean data are
not used as a new literal interface.

Scope: all positive kernels/row counts within the displayed rotating
profile/invariant-marginal box, with the analytic six-column fixed-pair
merge. Full boundary/box Lean coverage is pending. No arbitrary
four-cycle or actual-matrix convergence assertion follows.
