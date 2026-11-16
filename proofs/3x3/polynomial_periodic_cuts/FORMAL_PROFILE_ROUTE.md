# Direct off-slice hybrid periodic-profile exclusion

Agent3, 2026-11-16 UTC. Complete derivation before implementing the new
formal client. The earlier full polynomial-cut proof remains unchanged.
This route proves its hybrid exclusion using the already formal normalized
state contraction directly, without requiring a new matrix-scaling API.

Fix arbitrary finite positive K/r/c with equal total and valid finite
hybrid certificates whose rate is less than1/3. The frozen normalized
logarithmic map contracts on its established closed convex input box,
contains every normalized image and every extrapolation of two images,
and is zero at the anchor. The existing normalized inertial theorem
therefore applies to EVERY positive raw recurrence Q with
S_K(extrap Q n)=Q(n+2). Its first two values need not be ones or belong
to a canonical image. After two outputs its normalized log directions
belong to the image box, so the same proof gives convergence to a
positive fixed direction. R1_original then proves actual matrix
convergence from seed(K,Q)=(Kdiag(Q1),Q1/Q0), including both marginals.
This is the exact existing proof with arbitrary Q hypotheses exposed;
no fixed-original-input initialization assumption is retained.

Now suppose positive representatives x_n and gauges lambda_n satisfy
S_K(extrap x n)=lambda_n*x_(n+2), with positive projective period p
and two unequal normalized direction values. The frozen projective
ray-lifting theorem constructs the positive exact raw recurrence Q
from x0,x1 and proves normalize Qn=normalize xn for every n.
Its initial seed equals seed(K,x) exactly, since Q0=x0 and Q1=x1.
The previous paragraph gives actual convergence at that same seed.
The frozen projective_periodic_realization theorem gives actual
nonconvergence at that same seed from periodicity and nonconstancy.
This contradiction excludes the profile. Hence every such nonconstant
periodic profile necessarily has hybrid rate at least1/3. Full phase
injectivity, a common gauge, rank, covariance, or a current-one slice
is unnecessary. Repeated individual current values are allowed.

Thus the original input Kdiag(x1) and start x1/x0 are explicitly
bound in the formal proof. The source criterion is applied to its
normalized dynamics, not misapplied as a literal-K-only original-start
theorem. Positive diagonal invariance gives a second correct analytic
route, as already explained in PROOF.md; this client need not formalize
that invariance separately. A later finite-phase/polynomial wrapper
must bind its own indexing and positive denominator elimination.

For the division-free cut, let chi,u,v>=0. The product
min(chi,u)*min(chi,v) equals the minimum of chi^2,chi*u,chi*v,u*v:
each is at least the product, and one equals it by the two minimizing
choices. Therefore its lower bound1/3 is equivalent to all four
products being at least1/3. For g>=1 and chi=(g-1)/(g+1), positive
denominator clearing gives exactly the four NONSTRICT inequalities
in PROOF.md. This algebra preserves the equality boundary. The new
client asserts no universal3x3 convergence, checked solver UNSAT or
new numerical witness.
