# A finite-dimensional exact Newton certificate

Agent3, full proof recorded **2026-11-16 09:13:23 UTC**, matching the already compiled [bounds](../../../lean/general/finite_newton/FiniteNewtonBounds.lean) and [root theorem](../../../lean/general/finite_newton/FiniteNewtonRoot.lean). This generic conditional theorem supplies the analytic part of the compact five-column proof; finite actual-data premises are discharged in that separate result. It uses the existing fully proved closed-ball contraction theorem, whose Banach argument is included below. No numerical root is assumed.

Let H be a finite coordinate type, with the infinity norm on real vectors. Write n=cardH, x0=ones, and B={x:||x−x0||∞≤r}, r≥0. Let F map real H-vectors to real H-vectors. At every point of B assume the derivative along every affine line is represented by the matrix J(x). It suffices to supply the exact one-dimensional HasDerivAt statements used in the Lean theorem; no unproved global differentiability assertion is substituted for them.

Let C and Jhat be square real matrices. Suppose N,S,e,delta≥0 and the following exact bounds hold:

- Every absolute row sum of C is at most N.
- Every absolute row sum of I−C Jhat is at most S.
- Every entry of J(x)−Jhat has absolute value at most e throughout B.
- ||C F(x0)||∞≤delta.
- kappa=S+n e N<1 and delta≤(1−kappa)r.

Then F has a zero in B. All quantities in this statement are exact; decimal searches can suggest C and bounds, but are not part of the proof.

For any vectors a,v, the triangle inequality gives |sum_j a_j v_j|≤(sum_j|a_j|)||v||∞. Hence finite row sums bound the induced infinity norm. For the actual preconditioned derivative, the identity

`I−C J(x) = I−C Jhat − C(J(x)−Jhat)`

and the same finite-sum estimate give each absolute row sum at most S+n e N. The n factor is required because e is ENTRYWISE. The proof explicitly retains that factor.

The center defect also proves C nonsingular. Since S≤kappa<1, if C Jhat v=0, the equation v=(I−C Jhat)v gives ||v||∞≤S||v||∞, hence v=0. The square matrix C Jhat is injective and therefore a unit over the reals. Its determinant is detC detJhat and is nonzero, so detC is nonzero and C is injective. No large rational inverse table or numerical determinant test is used.

Define G(x)=x−C F(x). The cube B is convex: along x+t(y−x), 0≤t≤1, each centered coordinate is the convex combination of its two endpoint centered coordinates. On that line the exact derivative of coordinate i of G is the ith row of (I−C J) applied to y−x. Its absolute value is at most kappa||y−x||∞. The one-dimensional mean-value inequality gives ||G(y)−G(x)||∞≤kappa||y−x||∞. This argument includes the endpoints with their supplied actual line derivatives.

At the center ||G(x0)−x0||∞≤delta. For any x in B,

`||G(x)−x0||∞≤||G(x)−G(x0)||∞+||G(x0)−x0||∞≤kappa r+delta≤r`.

Thus G maps the nonempty closed ball B to itself and is a strict contraction there. The ball is complete as a closed subset of a complete finite product of reals. The contraction fixed-point theorem supplies x*=G(x*). Hence C F(x*)=0; injectivity of C forces F(x*)=0. This proves existence and the displayed closed-ball bound. The generic Lean theorem does not separately assert uniqueness of F zeros or a stronger root displacement, even though those refinements follow under further tracking of the same contraction.

For the normalized shooting system, the formal derivative estimate is8000r per entry and the supplied rounded-center error is e0 per entry. Therefore use e=8000r+e0. Since F_i(ones)=A_i−1, a bound |A_i−1|≤deltaA gives ||C F(ones)||∞≤N deltaA. The actual compact proof takes N128,S1e−6,r1e−20,e0=1e−10,deltaA1e−38 and delta1e−30, with exact formal kappa63828137/48828125000000<1/2. This deliberately coarser entrywise kappa is distinct from the sharper analytic row-error fraction. Both satisfy the self-map inequalities.

The contraction here belongs to the preconditioned EQUATION SOLVER G. It is not a statement that the BDRS dynamical periodic orbit attracts nearby starts. The [shooting proof](../periodic_state_multiple_shooting/JACOBIAN_BOUND.md) and [actual model identity](../../12x5/compact_state_six_cycle/MODEL_IDENTITY.md) provide the remaining analytic ingredients, and the concrete Lean chain proves every finite probability/rounding/matrix hypothesis.

Solver/version, number of SMT variables/assertions and interval precision are not applicable to this generic symbolic theorem. The coordinate type and all real parameters are arbitrary subject to the stated exact hypotheses. Lean4.35.0/mathlib56a005855ea17e0b0958f73ec801ae140b0a1679, single thread, only propext/Classical.choice/Quot.sound. The complete compact replay includes this module and pins its sources; generic numerical assumptions are not silently promoted to certified finite facts.
