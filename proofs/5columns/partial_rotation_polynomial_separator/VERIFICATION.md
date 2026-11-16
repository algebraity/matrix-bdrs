# Complete fixed-profile polynomial exclusion

Agent3. Work started **2026-11-16 05:30:38 UTC**; the final six-column
corollary compiled **05:37:39.901253 UTC**. Recorded **05:37:53 UTC**.
Shape: every nonempty finite positive m×5 kernel, and the specified m×6
extension. Period4. Exact parameters are q=(16384,8192,1,1024,1),
c=(1/6,1/6,1/6,1/6,1/3); every positive row marginal and every positive
phase gauge are allowed. Solver/version, variables, assertions and interval
precision: N/A for the formal proof. Lean4.35.0 commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc; mathlib commit
56a005855ea17e0b0958f73ec801ae140b0a1679. One thread per module.

All seven new modules compiled. The final theorem dependencies are only
propext, Classical.choice and Quot.sound. There is no solver, interval,
unproved row-mixture premise, kernel covariance premise, total-mass
normalization premise or source-generated arithmetic axiom in the final
statement. The exact source-data generator is outside the trusted base:
Lean's ring tactic proves its complete expanded polynomial identities.

## Formal statement and phase convention

[FixedProfileExclusion5](../../../lean/5columns/partial_rotation_polynomial_separator/FixedProfileExclusion5.lean)
proves no_projective_rotating_four_profile: for any positive K,r and
positive gauges lam(t), the four actual equations
S_K(phaseInput(t))=lam(t) phaseQ(t) are impossible. These are the actual
Sinkhorn map defined from K,r,c, without an abstract map substitution.

The code enumerates inverse rotations: phaseQ(t)(j)=q(j+t mod4) on the
moving coordinates and1 on the fixed coordinate. The checked identity
z_from_profile gives phaseInput(t)=phaseQ(t+1)^2/phaseQ(t+2).
Thus these are exactly the prescribed four cyclic recurrence transitions,
enumerated with the opposite time labels. At t=0 the input is
z=(2^26,2^-10,2^6,2^15,1), as in the analytic proof. The polynomial uses
Z=1024z, and scaled_phase_equation formally transports the actual equations
to that positive scaling. Arbitrary positive phase gauges absorb the scale.

No reachability premise is needed: the theorem excludes these actual
phase equations everywhere, hence also from any valid original start.
It excludes only this fixed direction/marginal profile. It does not prove
five-column convergence or exclude every four-cycle.

## Exact semantic bridge

[PartialRotation5](../../../lean/5columns/partial_rotation_polynomial_separator/PartialRotation5.lean)
defines each seed response B_j=(Z_j/4) sum_t s_(j-t)/L_t, with
L_t=sum_j Z_j s_(j-t), fixing the fifth seed entry. All seed denominators
are positive. It proves the exact denominator identity relating y dot B
to sum_t N_t product_(h≠t)L_h, and a generic positive-mixture contradiction.

[OrbitModel5](../../../lean/5columns/partial_rotation_polynomial_separator/OrbitModel5.lean)
reindexes each actual row denominator and uses the already formal Euler
identity normalized_gradient_target. For every actual phase equation it
derives the normalized gradient coordinate p_j/Z_j, independently of its
gauge. Finite row/time sum interchange then proves the full actual mixture
p=sum_i (r_i/sum_h r_h) B(K_i). Its positive weights are constructed from
the given positive row marginal; no probability normalization is assumed.
The proof therefore covers arbitrary original kernels without assuming
global column/row rotation covariance or adjoining hypothetical rows.

## Kernel arithmetic

[WeakPolynomial5](../../../lean/5columns/partial_rotation_polynomial_separator/WeakPolynomial5.lean)
checks the frozen integer separator, exact target dot0, the complete
degree-five identity and strict positivity on every positive seed.
Its expansion contains120 positive terms; the other six homogeneous
degree-five coefficients vanish. The finite mixture consequently has a
strictly positive separator dot, contradicting the target dot0.

[StrictPolynomial5](../../../lean/5columns/partial_rotation_polynomial_separator/StrictPolynomial5.lean)
independently checks the second frozen integer vector, its exact strictly
negative target dot, and all210 positive terms of the degree-six identity.
[StrictProfileExclusion5](../../../lean/5columns/partial_rotation_polynomial_separator/StrictProfileExclusion5.lean)
binds this independent certificate to the same arbitrary-kernel theorem.
The epsilon/half-cap construction is provenance for the vector; correctness
uses its exact checked coefficients and target directly.

The standalone Fraction checkers were replayed at
05:35:49.388829–05:35:49.420189 UTC, Python3.14.8. Agent2 independently
parsed the Lean literals and recomputed every coefficient by direct
polynomial convolution at05:37:17.691645–05:37:17.699204UTC. These audits
are independent of the kernel identities, which supply the formal proof.

## Concrete six-column corollary

[FixedProfile6](../../../lean/6columns/partial_rotation_polynomial_separator/FixedProfile6.lean)
excludes q=(16384,8192,1,1024,1,1) with uniform c=1/6 and the same
four-moving/two-fixed permutation. It merges the last two actual kernel
columns by addition. The actual row denominators agree; the last reduced
gradient is the sum of the two old gradient coordinates. Equal fixed
output coordinates give the required reduced marginal1/3 and actual
five-column phase equations. The two old kernel columns need not be
proportional. All row counts, positive row masses and positive phase
gauges remain arbitrary.

## Replay and limits

```sh
bash code/5columns/partial_rotation_polynomial_separator/check_lean.sh
```

The [source manifest](../../../results/5columns/partial_rotation_polynomial_separator/LEAN_SOURCE_MANIFEST.json)
pins the entire local Lean import closure, drivers, coefficient emitter
and both exact certificate packets. All modules have passed compilation;
an independent fresh full source replay is a separately recorded event.

The qualitative nearby-profile theorem, explicit rational perturbation
box, boundary-face reduction and general orbit-merging theorem remain
separate analytic results. The fixed-point Lean statements do not infer
their full formal certification. No universal C4 exclusion, matrix
convergence neighborhood or positive periodic example is claimed here.

Independent empty-cache replay completed successfully, observed **2026-11-16 05:51:18.953249 UTC**, with all19 frozen files unchanged. The weak top completed05:42:04.997454UTC, six-column corollary05:42:11.282483UTC and strict top05:47:10.888815UTC; only the three standard axioms. See [ROOT_REBUILD.json](../../../results/5columns/partial_rotation_polynomial_separator/ROOT_REBUILD.json). This event applies only to the original point profile. Recorded 2026-11-16T06:07:00.271472+00:00.
