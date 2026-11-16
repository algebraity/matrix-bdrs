# Finite bounded-moment primitive

Agent3, 2026-11-16 UTC. Complete derivation before code, isolating
Section1 of the already supplied output-velocity-gap proof.
No convergence or error-decay statement is asserted.

Let positive omega_j sum to1 and0<m<=s_j<=M on a nonempty finite
set. Write U=sum omega*s and V=sum omega/s. Use the existing finite
weighted-variance identity with positive weights omega/s and values s.
Its mean sum is1 and its weighted second sum isU, so UV>=1.

Each(s-m)(M-s)>=0 implies s+mM/s<=m+M. Positive weighted averaging
gives U+mM V<=m+M; both sides are positive. The elementary square
(U-mM V)^2>=0 gives4mM UV<=(U+mM V)^2<=(m+M)^2.
Dividing by positive4mM proves the upper product bound.

The cap is at least1 by(m-M)^2>=0. No division by M-m occurs,
so the case M=m is included. Equal weights1/2 at endpoints m,M
give EXACT product(m+M)^2/(4mM), proving the finite constant is
attained when two positive endpoints are allowed. These facts bind
only the primitive used by the earlier matrix/Hilbert derivation;
new matrix-error clients keep their own formal scope.
