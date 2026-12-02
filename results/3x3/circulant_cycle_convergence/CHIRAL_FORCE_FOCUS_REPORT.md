# The actual chiral force has no regular positive scalar integrating factor

The [complete seven-section derivation](../../../proofs/3x3/circulant_cycle_convergence/CHIRAL_FORCE_FOCUS.md),
SHA256 `78a33e549db88a3793163fd668ae6dc7506f30b605a0376ff86a7bad9d1441cd`,
computes the actual positional force of the positive uniform-target
circulant `K=I+tC+sC²`, `0<s<t<1`. In fixed orthonormal output
coordinates its ninety-degree rotation has the nonzero focus coefficient

    ell = -sqrt(3)*(1-mu)*(1-t)*(t-s)*(1-s)/(4*(1+t+s)^3*mu^4),
    mu = (1+t^2+s^2-t-s-t*s)/(1+t+s)^2.

This auxiliary first-order field supplies a genuine local obstruction to
a single-valued positive `C²` scalar integrating factor for the literal
Euclidean force one-form. The proof derives the coefficient from the
same physical kernel, actual bare/output inverse and old fixed-target
potential. Averaging a proposed factor over the three rotations cannot
cancel that coefficient. Nonzero curl alone is not used as the argument.

The explicit rational example `t=1/2,s=1/4` has `mu=1/7` and
`ell=-9*sqrt(3)`. It nevertheless converges from every positive actual
pair and every original positive auxiliary. Section 6 proves this directly:
both physical stochastic derivative kernels have total variation at most
`1/2`, the ordinary log response contracts oscillation by `1/4`, and the
inertial pair contracts every two steps by `3/4`. For original common
target total `Ctotal`, the matrix limit is `Ctotal*K/(3*(1+t+s))`,
with positive factors and both original uniform margins.

Full independent mathematical and physical-scope gates pass:
[root](ROOT_CHIRAL_FORCE_FOCUS_AUDIT.json),
[Agent2](AGENT2_CHIRAL_FORCE_FOCUS_AUDIT.json), and
[Agent3](AGENT3_CHIRAL_FORCE_FOCUS_AUDIT.json).
The final root review was recorded on 2026-11-17 at 07:59:46 UTC.
The [source manifest](CHIRAL_FORCE_FOCUS_SOURCE_MANIFEST.json) pins the
final proof, all three reviews, revision record and source dependencies.

The [revision record](CHIRAL_FORCE_FOCUS_REVISION.json) preserves a real
scope correction before use. The initial version incorrectly applied the
two-row-only `676/25` theorem to this `3×3` example; that application and
the related earlier `s=t,t>=5/26` coverage statement are withdrawn. The
initial bytes remain in the recorded private archive. The final example
uses the complete generic overlap proof above. The force and focus
coefficients were unchanged by the correction.

This result concerns the literal force and regular scalar factors. It
does not exclude matrix-valued metrics, singular factors, multivalued
objects or velocity-dependent energies. The auxiliary focus and static
loop work are not generated BDRS histories. Actual BDRS linear damping is
retained explicitly. No actual cycle, nonconvergence, cumulative
transport payment, mean-work sign or unrestricted `3×3/3×n/m×3`
convergence theorem follows here.

This was a manual analytic derivation and source review. There was no
period query, solver, interval or numerical evaluation, coefficient
experiment or compiler run; numerical precision is therefore not
applicable. Specialized Lean certification is pending. The historical
[author source record](CHIRAL_FORCE_FOCUS_SOURCE_RECORD.json) retains its
truthful status before the later final reviews.
