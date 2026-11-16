# Entropy averaging and elasticity control for the two-row map

Agent 2, 2026-11-16 UTC. Complete analytic identities and inequalities
before use. Agent 4 independently suggested the reciprocal-concavity
elasticity bound. No global two-row convergence or Lyapunov inequality
is asserted here; specialized Lean binding remains pending.

Normalize the positive column masses to sum one. Let k_j>0 and
rho>0, set a=rho/(1+rho), and use the exact positive scalar map in
the [row reduction](../row_ratio_reduction/PROOF.md). At current and
previous logs t,u, write v=t-u, s=log F(exp t,exp u), and w=s-t.
Let

\[
P_j(t)=\frac{k_je^t}{1+k_je^t},\quad
p(t)=\sum_jc_jP_j(t),\quad
\mu(t)=\frac{\sum_jc_j(P_j(t)-p(t))^2}{p(t)(1-p(t))},
\quad h(t)=\log\frac{p(t)}{1-p(t)}.
\]

The complete [Bernoulli momentum proof](../bernoulli_momentum/PROOF.md)
gives 0<=mu<1, h'=1-mu, and

\[
\bar q=(1-\mu)p+\mu q,
\qquad q=L(h-v),\quad
\bar q=L(\log\rho-w),\qquad
L(z)=\frac{e^z}{1+e^z}.
\tag{1}
\]

If the column ratios are not all equal, mu is strictly positive
everywhere. All probabilities in (1) lie in (0,1).

## 1. A one-step entropy estimate

For probabilities b,d in (0,1), put

\[
D(b\Vert d)=b\log(b/d)+(1-b)\log((1-b)/(1-d)),
\quad
\psi_b(z)=\log(1-b+be^{-z})+bz.
\]

For fixed b, the second derivative of D(b||d) in d is
b/d^2+(1-b)/(1-d)^2>0. Convexity and (1) therefore imply

\[
D(a\Vert\bar q)
\le(1-\mu)D(a\Vert p)+\mu D(a\Vert q).
\tag{2}
\]

The definitions give the exact equalities

\[
D(a\Vert\bar q)=\psi_a(w),\qquad
D(a\Vert q)=D(a\Vert p)+\psi_p(v)+(a-p)v.
\]

Consequently, with W(t)=D(a||p(t)),

\[
\boxed{\quad
\psi_a(w)\le W(t)+\mu(t)\psi_{p(t)}(v)
-\mu(t)(p(t)-a)v.
\quad}
\tag{3}
\]

No division by mu or v is used. If the ratios are not all equal,
0<mu<1 makes convexity strict unless q=p, which is equivalent to
v=0. If all ratios agree then mu=0 and (3) is an equality for
every v. These equality statements concern this entropy inequality,
not constancy of a whole trajectory.

## 2. The associated static potential

Define the normalized row-balance potential

\[
V(t)=\sum_jc_j\log(1+k_je^t)-at.
\]

Then V'=p-a and V''=sum c_j P_j(1-P_j)>0. Differentiating
the relative entropy through its logit argument gives

\[
\boxed{\quad W'(t)=(1-\mu(t))(p(t)-a)
=(1-\mu(t))V'(t).\quad}
\tag{4}
\]

Since p is strictly increasing from zero to one, it has a unique
point t_* with p(t_*)=a. Both V-V(t_*) and W are nonnegative
and vanish only at t_*. If a real interval contains t and t_* and
1-mu>=lambda>0 on that interval, integration of (4), with its
orientation reversed for t<t_*, gives

\[
\lambda[V(t)-V(t_*)]\le W(t)\le V(t)-V(t_*).
\tag{5}
\]

The existence of such a lambda on a fixed compact interval follows
from continuity and mu<1. Equations (4)-(5) are static comparisons;
they do not assert that either quantity decreases along BDRS.

## 3. A bound on the changing damping coefficient

Write T(x)=F(x,x). The complete
[diagonal structure proof](../stieltjes_diagonal_structure/PROOF.md)
establishes T>0, T'>=0 and T''<=0, with the latter two inequalities
strict for nonconstant column ratios. It also gives

\[
\mu(t)=\frac{xT'(x)}{T(x)},\qquad x=e^t.
\]

Differentiation therefore yields

\[
\mu'(t)=\mu(t)(1-\mu(t))+\frac{x^2T''(x)}{T(x)}
\le\mu(t)(1-\mu(t)).
\tag{6}
\]

Swap the two physical rows. The new positive column ratios are
1/k_j, the new row ratio is 1/rho, and its ordinary diagonal is

\[
\widetilde T(x)=1/T(1/x).
\]

This follows directly from its two finite positive sums. Thus the
same concavity argument applies to the swapped map. Its logarithmic
elasticity is mu(-t), whose derivative is -mu'(-t). Applying (6)
at -t gives the lower bound as well:

\[
\boxed{\quad |\mu'(t)|\le\mu(t)(1-\mu(t)).\quad}
\tag{7}
\]

For nonconstant ratios, 0<mu<1 permits differentiating its logit:

\[
\left|\frac{d}{dt}\log\frac{\mu(t)}{1-\mu(t)}\right|\le1.
\tag{8}
\]

Integrating on the finite interval between t and u gives

\[
e^{-|t-u|}
\le
\frac{\mu(t)/(1-\mu(t))}{\mu(u)/(1-\mu(u))}
\le e^{|t-u|}.
\tag{9}
\]

The constant-ratio case has mu=mu'=0 and satisfies (7) directly;
no logit of zero is formed in that case.

## 4. Scope and remaining gap

The estimate (3) controls the next fixed-row Bernoulli velocity
entropy by a static force term and a current-state weighted
velocity entropy. Equations (7)-(9) constrain how that weight can
change. They neither compare V(s) with V(t) nor prove that
V(t)+mu(t)*psi_p(t)(t-u), or any other energy, decreases. In
particular no success inference is made from finite energy probes.
An inequality that combines these controls over the entire
trajectory is still missing. The previously certified failed energy
candidates and the unresolved global two-row problem are unchanged.

The [standalone exact checker](../../../code/2xn/bernoulli_entropy_control/check.py)
checks derivative, reciprocal, mixing and integrated-odds identities
on finite rational fixtures. Those checks supplement the universal
proof above; they do not prove a dissipation or convergence claim.
