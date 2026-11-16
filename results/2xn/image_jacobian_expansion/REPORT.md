# Transient expansion on the positive-history image

2026-11-16 UTC. Full analytic proof, exact finite calibration and full
Agent4 analytic/source review complete. Agent3 review and specialized
Lean binding remain separate.

The fixed rational two-by-five model from the previously certified
first-image energy control has a reachable transient projective pair
whose logarithmic derivative is `[[a,-b],[1,0]]`, with
`a>37/20` and `7/10<b<3/4`. Hence its determinant lies in `(0,1)`,
while one real eigenvalue is strictly greater than `5/4` and the other
lies in `(0,1)`.

Both the current pair and its predecessor use scalar states strictly
inside the physical image interval. The exact original positive matrix,
probability marginals and start are reconstructed, and one literal
original update is checked. Thus pointwise unit-disk stability does not
hold throughout that first history image.

The [proof](../../../proofs/2xn/image_jacobian_expansion/PROOF.md) preceded
the [standalone exact checker](../../../code/2xn/image_jacobian_expansion/check.py).
Its [replay](exact_check.json) passed at
16:34:57.798725–16:34:57.800990 UTC using unbounded rational arithmetic.
No numerical eigenvalue, search or solver call is used. The
[source manifest](SOURCE_MANIFEST.json) pins the artifacts.

The [Agent4 full review](AGENT4_AUDIT.md) includes an own replay at
16:36:02 UTC and an independent automatic-dual raw quotient and incoming
inverse check at 16:36:27 UTC. All strict rational margins and frozen
hashes matched.

This is a transient derivative statement. It asserts no periodic orbit,
divergent original input, or obstruction to a multistep or eventual
convergence proof. Universal two-row convergence remains unresolved.
