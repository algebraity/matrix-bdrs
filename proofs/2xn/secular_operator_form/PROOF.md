# The actual scalar map and a rank-one secular operator

Agent2, 2026-11-16 UTC. Complete structural proof before use.
Agent4 independently identified the rank-one fixed-point operator;
the coordinator proposed the generalized-Rayleigh formulation.
No outside iteration theorem is used. Independent reviews and
specialized Lean binding remain separate. This is not a global
convergence theorem or an unproved energy-decrease assertion.

## 1. One positive operator and the actual lag metric

Use positive physical reciprocal poles s_j=1/k_j, masses c_j,
total R=sum c_j, and rho>0. Work on the finite real space with
positive inner product

\[
\langle u,v\rangle_\mu=\sum_j\mu_j u_jv_j,
\qquad \mu_j=c_js_j>0.
\]

Let A multiply coordinate j by s_j, let one denote the constant
vector, and put e_x=(A+xI)^-1 one for x>0. All these resolvents
commute. Direct cancellation in the actual scalar formula gives

\[
F(x,y)=\rho\,
\frac{\langle e_x,(A+yI)e_x\rangle_\mu}
     {\langle e_x,(I+yA^{-1})e_x\rangle_\mu}.
\tag{1}
\]

The positive denominator makes F/\rho the generalized Rayleigh
quotient of A in the positive metric W_y=I+yA^-1. Equivalently
the exact actual next state z=F(x,y) satisfies

\[
\langle W_y e_x,(zI-\rho A)e_x\rangle_\mu=0.
\tag{2}
\]

The vector is reset from the SAME one at each shift x; the lag
y changes the metric. Neither e_y nor a previous eigenvector is
used as the new right-hand side. Thus (1) is not ordinary inverse
iteration or ordinary Rayleigh-quotient iteration.

## 2. The diagonal's exact secular equation

Define

\[
H(x)=\langle\mathbf1,e_x\rangle_\mu
=\sum_j\frac{c_js_j}{s_j+x},\quad
Q(x)=\sum_j\frac{c_j}{s_j+x},\quad
J(x)=\|e_x\|_\mu^2=\sum_j\frac{c_js_j}{(s_j+x)^2}.
\]

Then H+xQ=R, H'=-J<0, H(0)=R and H tends to zero at infinity.
The ordinary diagonal T(x)=F(x,x) is rho*H(x)/Q(x). Therefore
its unique fixed point x_star>0 is the unique root of

\[
g(x)=1-\alpha H(x),\qquad
\alpha=(1+\rho)/R,\quad g'(x)=\alpha J(x)>0.
\tag{3}
\]

Indeed the fixed-point equation xQ=rho H is exactly
(1+rho)H=R. The endpoint values of H prove existence and
uniqueness by continuity. This uses a strictly positive operator
and a finite positive measure, including repeated poles.

## 3. The fixed point is a unique negative eigenvalue

Define the rank-one self-adjoint operator

\[
C=A-\alpha\,|\mathbf1\rangle\langle\mathbf1|_\mu,
\quad
C u=A u-\alpha\mathbf1\langle\mathbf1,u\rangle_\mu.
\tag{4}
\]

It need not have a symmetric matrix in unweighted coordinates,
but it is self-adjoint in the positive inner product above. The
positive congruence by A^-1/2 gives

\[
A^{-1/2}CA^{-1/2}=I-\alpha|b\rangle\langle b|_\mu,
\quad b=A^{-1/2}\mathbf1,\quad \|b\|_\mu^2=R.
\]

This last form has eigenvalue -rho along b and eigenvalue one
on its orthogonal complement. An invertible congruence preserves
the numbers of positive, zero and negative directions of a
quadratic form, by the same invertible coordinate change on its
maximal definite subspaces. Thus C has exactly one negative
eigenvalue and no zero eigenvalue. The number -rho just computed
belongs to the CONGRUENT form, not generally to C itself.

Since (A+xI)e_x=one,

\[
(C+xI)e_x=g(x)\mathbf1.
\tag{5}
\]

At x_star, equation (5) gives C e_xstar=-x_star e_xstar.
Conversely, if C u=-xi*u for xi>0, then
(A+xi I)u=alpha*one*<one,u>_mu. The final inner product cannot
vanish, since A+xi I is invertible. Hence u is proportional to
e_xi, and substitution forces g(xi)=0. Therefore the unique
negative eigenvalue is EXACTLY -x_star and its eigenspace is the
one-dimensional span of e_xstar.

For x>0 with x!=x_star, C+xI is invertible and (5) gives the
exact shifted inverse identity

\[
(C+xI)^{-1}\mathbf1=e_x/g(x).
\tag{6}
\]

The original BDRS update does not become that inverse iteration:
its current vector remains e_x and its lag metric remains W_y.

## 4. An exact static positive error form, and its limitation

The self-adjoint operator L=C+x_star I is positive semidefinite
with kernel span(e_xstar). Consequently

\[
\mathcal E(x)=\langle e_x,L e_x\rangle_\mu
=H(x)g(x)+(x_\star-x)J(x)\ge0.
\tag{7}
\]

The equality follows by multiplying (5) by e_x. If at least two
distinct poles carry positive masses, E(x)=0 holds exactly when
x=x_star: equality of the quadratic form makes e_x proportional
to e_xstar, and comparing two distinct positive poles forces the
proportionality factor to one and then x=x_star. The resolvent
identity also gives

\[
\mathcal E(x)=(x-x_\star)^2
\langle (A+xI)^{-1}e_{x_\star},
 L(A+xI)^{-1}e_{x_\star}\rangle_\mu.
\tag{8}
\]

This is a static error identity, NOT a Lyapunov theorem. In fact
it cannot by itself decrease at every actual step. At current
x=x_star and previous y!=x_star, strict lag antitonicity makes
F(x_star,y)!=x_star whenever the poles are nonconstant. Thus the
current static error is zero and the next one is positive. Any
operator energy would have to account for the earlier state or
give an actual multistep/trapping argument. No such argument is
established here. In the single-pole case this error form vanishes
on the whole one-dimensional curve; that constant-map case is
already known to converge separately.

## 5. Exact finite calibration and scope

The [standalone checker](../../../code/2xn/secular_operator_form/check.py)
uses rational pole data and chosen rational fixed points to check
the weighted self-adjoint matrix, secular residual, exact root,
error formula and generalized-Rayleigh identity. It also checks
the reset-vector quotient on the previously certified two-row
energy-obstruction data; those are finite algebra checks, not new
energy probes. There is no numerical eigensolver or imported
secular-iteration convergence theorem.

This supplies a common positive-operator and rank-one root framework
for the actual recurrence. All operators inside (1) commute, but C
is a rank-one perturbation and need not commute with A. Commutativity
alone therefore supplies no cancellation of the lag-metric quotient.
No solver, query, original counterexample or global convergence
conclusion is asserted, and no earlier artifact was changed.
