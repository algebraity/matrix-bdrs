# Complete generic cyclic-quartic separator implication

Agent3. Work started **2026-11-16 06:17:18 UTC**. Final generic top compiled **06:29:42.489607 UTC**;
recorded **06:31:48.887736 UTC**. Shapes: arbitrary positive finite m×5.
Period4. Parameters: arbitrary positive input vector Z, positive next
direction q, positive row masses and positive column masses invariant
under rotation of the first four coordinates. Phase gauges are arbitrary
positive reals. Solver/version, variables/assertions and interval
precision:N/A; exact algebra. Lean4.35.0, commit
eb6cafb7290e8bd5f2937522d8d804f58f02bafc; mathlib
56a005855ea17e0b0958f73ec801ae140b0a1679; one thread per module.

All six new generic modules compile. Final dependencies are only
propext, Classical.choice and Quot.sound. This completes the generic
sufficient coefficient criterion, including its actual matrix-phase
interface. Literal profile and parametric-tail applications have their
own finite arithmetic obligations and are separately reported.

## Formal criterion

[CyclicSeparator](../../../lean/5columns/cyclic_quartic_center_reduction/CyclicSeparator.lean)
proves no_actual_phase_of_coefficients. For the actual C4 row numerator
P_Y,Z, compute its20 cyclic orbit coefficients using the explicit
coefficients function. If all19 noncentral coefficients are nonnegative,
the uniform moving value P(1,1,1,1,0) is nonnegative, and the separator
dot with the normalized actual target is negative, no positive kernel
with any finite positive row count can satisfy the four actual equations
S_K(phase(Z,t))=lam(t) phase(q,t).

The companion weak-target theorem permits target dot≤0 when the uniform
moving value is strictly positive. Neither theorem assumes covariance
of K, a positive row-mixture representation, probability normalization
of r, equal marginal totals or initialization reachability. These are
sufficient separation criteria; failure to find such a separator does
not prove that an actual positive kernel exists or converges.

## Exact inequality and polynomial representation

[FourTermAMGM](../../../lean/5columns/cyclic_quartic_center_reduction/FourTermAMGM.lean)
proves the displayed elementary fourth-power SOS identity by ring and
deduces the four-term arithmetic-geometric inequality by factoring a
difference of fourth powers. No AM-GM theorem, root or logarithm is assumed.

[QuarticOrbitBasis](../../../lean/5columns/cyclic_quartic_center_reduction/QuarticOrbitBasis.lean)
defines the20 explicit degree-four orbit sums, using four rotations
divided by the exact multiplicity1/2/4. The first ten have fixed-variable
exponent zero. Their four monomial values have product equal to the
fourth power of the moving product, verified for each representative
by ring. The central index9 is exactly the moving product. The remaining
ten terms are nonnegative on nonnegative seeds and vanish at the uniform
moving/fixed-zero seed.

It follows that eval(v,s)≥eval(v,uniform) product_moving(s), with no sign
condition on v9. That coefficient is kept at equality; inequalities are
multiplied only by the other nonnegative coefficients. Nonnegative and
strictly positive consequences are both proved, including boundary seeds.

The formal polynomial API uses this explicit20-orbit basis. It does not
postulate an abstract polynomial representation. In the actual application,
[QuarticCoefficientFormula](../../../lean/5columns/cyclic_quartic_center_reduction/QuarticCoefficientFormula.lean)
proves the exact identity P_Y,Z(s)=eval(coefficients(Y,Z),s) for **arbitrary
real Y,Z,s**. Its148 condensed coefficient terms come from the625 possible
selections in four five-term row forms; Lean ring verifies the entire
identity independently of the emitter. Thus the actual numerator is
fully covered, without an unproved symmetry or completeness premise.
The same module checks its uniform value4(sum_moving Z)^3(sum_moving YZ).

## Actual positive-Z phase interface

[OrbitResponse5](../../../lean/5columns/cyclic_quartic_center_reduction/OrbitResponse5.lean)
defines B_j=(Zj/4) sum_t s_(j-t)/L_t and proves
4(Y dot B) product_t L_t=P_Y,Z(s), with positive actual row denominators.
It proves the corresponding nonnegative/positive separator consequences.

[C4RowMixture](../../../lean/5columns/cyclic_quartic_center_reduction/C4RowMixture.lean)
defines alpha=sum_j cj Zj/qj and target_j=cj Zj/(alpha qj). A finite
column-permutation reindexing proves the phase normalizer is independent
of phase. The already formal Euler normalized_gradient_target identity
then derives the exact target from all four actual Sinkhorn equations,
with every phase gauge and the total row mass canceled. Finite row/time
sum interchange yields target=sum_i (ri/sum r) B(K_i). This constructs
the required positive mixture from the original kernel; no kernel
covariance premise appears. A separate scaling theorem transports
actual inputs Z=a z with a>0 to the same normalized model.

The direction convention enumerates inverse rotations of the four moving
coordinates, fixing the fifth. The parametric application separately
checks phaseInput(t)=phaseQ(t+1)^2/phaseQ(t+2), so its equations are exactly
the original cyclic recurrence representatives.

## Replay and limits

```sh
bash code/5columns/cyclic_quartic_center_reduction/check_lean.sh
```

The [18-file source manifest](../../../results/5columns/cyclic_quartic_center_reduction/LEAN_SOURCE_MANIFEST.json)
pins the14 local modules, drivers and two emitters. The six new modules
have passed compilation; independent clean source replay and source
semantic audits are separate events. Frozen earlier proofs are unchanged.

This generic theorem certifies the coefficient-cone implication. It does
not by itself certify the newer literal packets, the entire parametric
tail, boundary-face-only criteria, generic support/rank reductions or
neighborhoods in parameter or matrix space. None of those pending
applications is silently promoted by this result.
