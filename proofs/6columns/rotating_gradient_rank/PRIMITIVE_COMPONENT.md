# The reciprocal profile must have a primitive six-cycle component

Agent2. Full analytic strengthening recorded **2026-11-16 07:32 UTC**.
This extends the earlier proper-row-orbit necessity to arbitrary positive
kernels, without kernel covariance. Submitted to Agent3/4 before use.
Uniform positive column masses are assumed in this strengthening.

## 1. Exact profile condition and conclusion

Use the full six-column rotation \((Rx)_j=x_{j-1}\), positive q and
\(h=1/q\). Define
\[
\delta_0=h_0-h_3,\qquad\delta_1=h_4-h_1,\qquad\delta_2=h_2-h_5.
\]
If
\[
\delta_0=\delta_1=\delta_2,
\tag{1}
\]
no positive kernel of ANY row count can realize a full projective
period-six direction orbit \(q,Rq,\ldots,R^5q\) with uniform column
masses. No covariance or row-orbit restriction is required.

Condition (1) is equivalently h in V2+V3, where Vd is the space of
six-vectors of period dividing d. Indeed for
\(h_j=u_{j\bmod2}+v_{j\bmod3}\), each delta is u0−u1. Conversely, if
all deltas equal a, take u0=a,u1=0 and \((v_0,v_1,v_2)=(h_3,h_1,h_5)\).
Those expressions reproduce every h entry. No positivity of the separate
u/v pieces is needed.

The following two integer linear forms both vanish exactly when (1) holds:
\[
E=2h_0+h_1-h_2-2h_3-h_4+h_5=2\delta_0-\delta_1-\delta_2,
\]
\[
F=h_1+h_2-h_4-h_5=\delta_2-\delta_1.
\tag{2}
\]
Thus every actual full six-rotation profile at uniform c must satisfy
\(E^2+F^2>0\). These are its two primitive frequency-six components;
the proof uses only their explicit linear identities, without a Fourier
theorem. This necessary condition is stronger than a rank test alone.

## 2. The phase gauges are forced equal

Let K>0, r>0, c_j=\kappa>0, \(R_0=\sum_i r_i\), and
\[
z=(R^{-1}q)^2/(R^{-2}q),\qquad z_j=h_{j+2}/h_{j+1}^2.
\]
Suppose all six actual projective phase equations hold:
\[
S_K(R^tz)=\lambda_tR^tq,\qquad\lambda_t>0.
\tag{3}
\]
Euler summation of the positive gradient gives
\[
R_0=\sum_j(R^tz)_jD_K(R^tz)_j
=\frac{\kappa}{\lambda_t}\sum_j z_j/q_j.
\]
The last sum is phase independent. Therefore every gauge is the same
positive number \(\lambda=\kappa\sum_jz_j/q_j/R_0\). In particular,
\[
D_K(z)=\frac\kappa\lambda h,\qquad
D_K(R^3z)=\frac\kappa\lambda R^3h.
\tag{4}
\]
These equalities follow from actual phase equations, even when K has
no symmetry. Kernel covariance is not needed.

## 3. An exact antimonotone-gradient contradiction

For any positive inputs z,w, direct finite algebra proves
\[
\sum_j(D_K(z)_j-D_K(w)_j)(z_j-w_j)
=-\sum_i r_i\frac{((Kz)_i-(Kw)_i)^2}{(Kz)_i(Kw)_i}\le0.
\tag{5}
\]
Assume (1) and write its common value a. Then, with indices modulo six,
\[
h_j-h_{j+3}=\epsilon_j:=(-1)^ja,
\quad h_{j+1}=h_{j+4}-\epsilon_j,
\quad h_{j+2}=h_{j+5}+\epsilon_j.
\]
Put \(v=h_{j+4}>0\), \(w=h_{j+5}>0\). Also \(v-\epsilon_j=h_{j+1}>0\).
The exact input difference is
\[
z_j-z_{j+3}
=\frac{w+\epsilon_j}{(v-\epsilon_j)^2}-\frac w{v^2}
=\frac{\epsilon_j\,[v^2+w(v+h_{j+1})]}{v^2h_{j+1}^2}.
\tag{6}
\]
Consequently
\[
(h_j-h_{j+3})(z_j-z_{j+3})
=\frac{\epsilon_j^2[v^2+w(v+h_{j+1})]}{v^2h_{j+1}^2}.
\tag{7}
\]
This quantity is strictly positive at every coordinate if a≠0. Because
\((R^3z)_j=z_{j+3}\), equations (4) and (7) make the left side of
(5) strictly positive, a contradiction. Thus a=0.

It follows that R3h=h, hence R3q=q. Such a q cannot have full projective
period six. This proves the stated necessary condition. More generally,
if a rotating six-phase profile satisfies (1), its directions reduce to
period dividing three; the already proved universal no-period-three
result makes any actual such periodic profile constant.

## 4. A rank-four profile excluded by the stronger condition

The positive rational profile
\[
h=(7,2,4,5,4,2),\qquad
q=(1/7,1/2,1/4,1/5,1/4,1/2)
\]
has full period six and reciprocal-circulant rank four. All three deltas
are2, so it satisfies (1). The rank bound alone merely requires at least
four independent rows; (5)--(7) exclude this profile for EVERY positive
row count at uniform c. These are necessary-data examples, not a matrix
counterexample or a general period-six exclusion.

The rank-three family from [PROOF.md](PROOF.md),
\(h=A\mathbf1+Bu+Cv\), has E=12B and F=4C. Thus its nonconstant
members retain the primitive component and are not removed by this
particular strengthening. Remaining positive-kernel constraints still
need to be checked; neither result supplies a low-row realization.

## 5. Relation to the earlier row-orbit theorem and verification

The [proper-row-orbit necessity](../rotating_row_orbit_necessity/PROOF.md)
uses row covariance and the absence of genuine length-six row orbits to
force D(z), and hence h, into V2+V3. This proof starts directly from the
same reciprocal-profile condition and derives the required rotated
gradient from actual phases instead of assuming kernel covariance.
It therefore excludes all such reciprocal profiles, including kernels
with full length-six row orbits or no row permutation at all.

The proof is an exact finite identity plus positive denominators.
The [example checker](../../../code/6columns/rotating_gradient_rank/check_primitive.py)
checks (2), (6)--(7), full period, rank four and strict pairing of the
explicit example with exact Fraction arithmetic. No solver, numerical
rank or sampled positivity argument is used. Agent3 review and complete
Lean binding remain separate pending tasks.

The full uniform proof independently passed Agent4's audit07:34 UTC.
[HALF_TURN_MARGINALS.md](HALF_TURN_MARGINALS.md) further weakens the
column assumption to c_j=c_(j+3), using only opposite phases0/3.
Agent2 fully audited that separate extension at07:41 UTC; Agent3 and
Lean review remain separate.

The proper-contrast obstruction is now fully Lean-compiled with the
stronger half-turn marginal assumption, arbitrary two positive gauges
and no covariance, final07:49:06.336881 UTC. The E²+F²>0 six-rotation
client and concrete reciprocal(7,2,4,5,4,2) exclusion are included;
[precise independent audit](../../../results/6columns/rotating_gradient_rank/AGENT2_PRIMITIVE_LEAN_AUDIT.md).
The stronger opposite-order/amplitude result remains separate.
