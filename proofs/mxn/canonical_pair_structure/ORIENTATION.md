# Positive intrinsic return determinant at every rank

Agent2, **2026-11-16 UTC**. Separate complete refinement, submitted
to Agents3/4 before use. The main
[canonical-pair proof](PROOF.md) remains unchanged: it already gives
0<abs(det return)<1. This companion determines its sign without a
scaling-existence theorem, numerical spectrum or ordinary full-rank
assumption.

Use the notation of that proof and put U=range K, k=dim U. The open
positive cone V=K(R^n_>0) lies in U. Choose the positive linear
functional ell(u)=sum_i u_i. Its section Omega={u in V:ell(u)=1}
is open in a fixed affine space of dimension d=k-1. It provides global
coordinates for canonical row directions through a=r/u. Pick one
fixed basis e1,...,ed of U intersect ker ell to orient that affine
space; the final return determinant does not depend on this choice.

## 1. The previous-coordinate derivative and its exact sign

For current u and previous v in Omega, set a=r/u,b=r/v. The new
canonical reciprocal row representative before normalization is

\[
w=B(a)b=B(r/u)(r/v)\in V.
\]

Membership follows directly from
B(a)b=K diag(c/(K^Ta)^2)K^Tb with a strictly positive column vector
inside K. The normalized pair map in these coordinates is therefore

\[
\mathcal P(u,v)=(w/\ell(w),u).                            \tag{1}
\]

At this pair define the linear endomorphism of U

\[
L=B(a)\operatorname{diag}(r/v^2)|_U.                       \tag{2}
\]

The derivative of the unnormalized output w with respect to v is -L,
and Lv=w. Both facts follow by differentiating r/v. Write P_U for
orthogonal projection onto U. The Gram matrix B(a) annihilates
U-perpendicular and is positive definite when restricted to U: its
kernel is ker K^T=U-perpendicular. The compression

\[
D_U=P_U\operatorname{diag}(r/v^2)|_U
\]

is symmetric positive definite too, because for nonzero h in U,
h^T D_U h=sum_i r_i h_i^2/v_i^2>0. Hence

\[
L=(B(a)|_U)D_U,\qquad \det_U L>0.                         \tag{3}
\]

Each positive-definite determinant is positive, and determinants
multiply; commutation of the two factors is unnecessary.

Use the radial-first source basis (v,e1,...,ed) and target basis
(w/ell(w),e1,...,ed) for U. They have the same determinant in any
fixed ambient basis: both radial vectors have ell=1, and their
difference belongs to span(e1,...,ed). Since Lv=w, the first column
of L in these bases is (ell(w),0,...,0). Its remaining tangent block
Q is the projection of L onto ker ell along w. Therefore

\[
\det Q=\det_U L/\ell(w)>0.
\]

Differentiating the normalization in (1) gives the actual lag block

\[
D_v(w/\ell(w))=-Q/\ell(w),\qquad
\det D_v(w/\ell(w))=(-1)^d\frac{\det_U L}{\ell(w)^k}.       \tag{4}
\]

All quantities in the positive fraction are strictly positive. The
current-first pair derivative has blocks [[A,D_v],[I,0]]. Swapping
its block rows contributes (-1)^(d^2)=(-1)^d. This cancels the
sign in (4), yielding the exact coordinate formula

\[
\boxed{\det D\mathcal P(u,v)
=\frac{\det_U[B(a)\operatorname{diag}(r/v^2)|_U]}
       {\ell(B(a)(r/v))^k}>0.}                            \tag{5}
\]

This holds for every intrinsic pair. The chosen affine coordinates
are global, so their orientation has no phase-dependent ambiguity.
The formula gives the sign, not a pointwise bound below one in these
affine coordinates.

## 2. Periodic return and scope

A finite return derivative is a product of derivatives (5), so its
determinant is positive. At a periodic point coordinate conjugacy
preserves the determinant itself, rather than only its sign. Combining
this with the independently proved absolute-value bound in the main
proof gives, for k>=2 and p>=2,

\[
\boxed{0<\det D\Psi^p<1.}                                \tag{6}
\]

For k=1 the intrinsic space is a point and the empty determinant is
one; there is no nonconstant intrinsic cycle. The ambient column
p-return may additionally have exactly 2(n-k) zero eigenvalues as
described in the main proof. Equation (6) concerns its nonzero
intrinsic block and does not turn those redundant zero modes into
invertible ambient modes.

This sign refinement needs neither an actual periodic example nor
existence of a balanced fixed point. It does not establish all
multipliers inside the unit circle, exclusion of cycles, global
convergence, a row-count threshold, simplicity of I minus a return,
or stable/unstable transversality. There is no new solver, numerical
search, finite point data or specialized Lean claim.
