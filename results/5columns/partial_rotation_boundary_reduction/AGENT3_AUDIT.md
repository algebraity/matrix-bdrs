# Boundary-face reduction semantic audit

Agent3, recorded **2026-11-16 05:34:00 UTC**. Shape: arbitrary positive
m×5 kernels; prescribed four-phase permutation profile with four moving
coordinates and one fixed coordinate. Parameter region: arbitrary positive
z0,z1,z2,z3 with z4=1, arbitrary compatible profile/positive invariant
marginal. Period4. Solver/version, variables, assertions and interval
precision: N/A; this is an exact analytic audit. Specialized Lean remains
pending. No SAT, UNSAT or universal convergence claim is introduced.

The full [analytic proof](../../../proofs/5columns/partial_rotation_boundary_reduction/PROOF.md)
was read independently. Set S=sum of the four moving z coordinates,
b=a+f/S, and tmax=S min(b). Every original a coordinate is positive,
so 0<f<tmax. The path a(t)=b−t/S, f(t)=t is nonnegative and nonzero
on the closed segment, and every L_i is exactly constant there.
Its response is affine, with moving slope −R z_j/S and fixed slope R,
R=(sum_i 1/L_i)/4. Thus the positive seed response is a strict convex
combination of the f=0 endpoint with all moving coordinates positive,
and a moving-zero endpoint. All denominators remain positive, including
at endpoints with several zero moving entries.

Rotating the moving seed merely reindexes the four response summands;
it leaves each external-coordinate response unchanged. Hence checking
the two faces f=0 and a0=0 covers every boundary endpoint needed by the
decomposition. Nonnegative coefficients on monomials omitting any
variable imply nonnegativity on those faces. Full-support monomials
vanish there and require no sign restriction for this implication.
The C4 feature coefficient invariance and the exact degree4–7 retained
orbit counts20/33/54/81 follow from the stated fixed-point count.

With a strictly negative target, nonnegative row responses exclude
the actual positive row mixture. With target zero, those inequalities
alone are insufficient. One positive coefficient on the f=0 restriction,
whose other coefficients are nonnegative, makes the first endpoint
strictly positive and therefore every original positive seed response
strictly positive. A nonzero separator vector alone does not supply this.

The earlier full coefficient certificates are unchanged. Until the
boundary decomposition is formalized, a certificate that drops the
full-support conditions has this audited analytic bridge rather than a
complete Lean proof. The ongoing full five-column phase-averaging bridge
is in [OrbitModel5](../../../lean/5columns/partial_rotation_polynomial_separator/OrbitModel5.lean).
