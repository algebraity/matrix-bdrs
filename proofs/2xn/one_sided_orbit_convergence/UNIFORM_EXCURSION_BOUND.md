# A fixed-data finite horizon for excursions outside the local basin

Agent2, 2026-11-16 UTC. Complete before-use companion to the
[one-sided convergence proof](PROOF.md). It is a conditional quantitative
statement using a local attracting square, not a global convergence
theorem or a new interval computation. All older frozen files remain
unchanged.

## 1. Precise local and global data

Use the same nonconstant finite positive two-row physical map G in log
coordinates. Its scalar recurrence is
`t_(n+1)=G(t_n,t_(n-1))`, with unique fixed point t_star and diagonal
sigma. The absorbing interval is `[L,U]`, width W=U-L>0. Choose
`mu_bar<1` such that `sigma'(t)<=mu_bar` on `[L,U]`, as in the
[explicit rational bounds](../threshold_jump_energy/PROOF.md).

Assume delta>0 is chosen so that EVERY positive scalar pair with

\[
 |t-t_{star}|\le\delta,\qquad |u-t_{star}|\le\delta
 \tag{1}
\]

converges to the fixed pair under the SAME physical map. This is a
local-basin hypothesis, not a hypothesis that arbitrary pairs converge.
Such a closed square can be placed inside any open local attracting
basin. The actual fixed Jacobian has eigenvalues of modulus
`sqrt(mu(t_star))<1`; the existing local-stability work supplies the
separate local premise. A certified concrete delta may be used, but
none is numerically computed here.

Put

\[
 h=(1-\overline\mu)\delta>0,\qquad
 N=\lceil W/h\rceil,\qquad B=2N+6.
 \tag{2}
\]

Every nonconvergent orbit avoids (1) at every time. We work on its
absorbed tail, so each current and previous state lies in `[L,U]`.

## 2. Exact outward and inward estimates

The physical negative lag derivative satisfies
`0<-partial_u G(t,u)<1`. This follows directly from the positive
moment formula and its strict finite variance, with the constant-ratio
case already excluded. Let w_n=t_n-t_(n-1). The mean-value identity
in the lag, or its integral version, gives

\[
 w_{n+1}=-f(t_n)+\beta_n w_n,
 \quad f(t)=t-\sigma(t),\quad0\le\beta_n\le1.
 \tag{3}
\]

At zero velocity choose beta_n=mu(t_n); the identity still holds.
The derivative bound on sigma gives

\[
 t\ge t_{star}+\delta\Longrightarrow f(t)\ge h.
 \tag{4}
\]

Therefore, above that level, an outward positive velocity loses at
least h in one step:

\[
 w_n>0\Longrightarrow w_{n+1}\le w_n-h.
 \tag{5}
\]

For an inward velocity w_n<=0 while t_n>t_star, the one-sided proof
gives `t_(n+1)<=sigma(t_n)<t_n`. If also
`t_n>=t_star+delta`, this improves to

\[
 t_{n+1}\le t_n-h.
 \tag{6}
\]

All actual absorbed velocities have absolute value at most W.
Equations (5)-(6) are estimates along the actual orbit, not a claim
that arbitrary time-varying inertial coefficients are stable.

## 3. Uniform length of each strict one-sided block

Consider a maximal block `[a,b]` of strictly positive states relative
to t_star, within the absorbed nonconvergent tail. The block is finite
by the one-sided theorem. Its velocities are positive up to at most
one zero velocity, then strictly negative until exit. We count those
three kinds separately.

If n>=a+1 is an outward index, both t_(n-1) and t_n are above t_star,
with t_(n-1)<t_n. The inequality `t_n<=t_star+delta` would put both
states in (1), contradicting nonconvergence. Thus every outward index
except possibly a has `t_n>t_star+delta`. Along those consecutive
outward indices (5) decreases the positive velocity by at least h.
Its initial value is at most W. There can be at most N+1 such indices,
plus the possible exceptional first index a, for a bound N+2.

There is at most one zero-velocity index: away from the fixed point
the next velocity is strictly inward.

If an inward index n<b had `t_n<=t_star+delta`, its next state would
still be in this positive block and strictly smaller. Both t_n and
t_(n+1) would then satisfy (1), again a contradiction. Hence every
inward index except possibly the last positive state has
`t_n>t_star+delta`. At each such consecutive index (6) lowers the
state by at least h. Their total decrease is at most W, since both
ends are absorbed states. There are at most N such indices, plus
the possible final small state, for a bound N+1.

The block length is consequently at most
`(N+2)+1+(N+1)=2N+4`, and in particular at most the safe bound B in
(2). Reflection about t_star applies the identical argument to every
strict negative block: the reflected diagonal has the same derivative
upper bound and the reflected local square has the same property.
The reflection here is an order argument; it does not assume the
original physical measure is reciprocal-symmetric.

For a nonfixed physical history, visits to t_star are isolated and
connect opposite strict sides, by strict previous-antitonicity. There
is therefore at most one root state between consecutive positive and
negative blocks. Successive entries into the positive side have gaps
at most `2B+2`. The same is true for entries into the negative side.
This is a fixed-data quantitative refinement of infinite crossing.

## 4. Scope and the remaining return-map problem

The statement is useful even without assuming an entire orbit is
nonconvergent: an absorbed orbit segment avoiding the local square
cannot stay on one strict side for more than B states. It either
crosses, visits the fixed axis, or enters the certified local basin
within this finite horizon.

Thus a future rigorous cell/return analysis for a FIXED physical model
may separate a known local basin from alternating excursions whose
one-sided lengths have the explicit finite bound (2). Computing a
small effective delta, enclosing all return branches and proving
their eventual entry into that basin are separate tasks. No such
cover, return contraction or total energy budget is established here.

In particular B does not bound the least period of an arbitrary cycle:
a cycle might contain several upper/lower excursions. The constants
depend on the fixed model and local basin; no uniform bound over all
positive matrices is claimed. There is no new solver cut, certificate,
numerical experiment or universal two-row convergence result.
