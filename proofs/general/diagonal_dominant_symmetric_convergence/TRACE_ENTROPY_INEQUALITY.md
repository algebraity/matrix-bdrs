# A strict trace-versus-entropy inequality for every finite J+bI

Coordinator and Agent2, 2026-11-17 UTC. Complete finite mathematical
derivation BEFORE specialized implementation, evaluation or use.
Agent2 reduced the actual symmetric delayed trace to the two-vector
inequality below. The coordinator supplied a square-root response
comparison; Agent2 sharpened its derivative estimate to the present
dimension-independent bound. The proof is given in full here.

Fix an integer n>=2 and a real b>=0. Let p,z be ANY strictly positive
probability vectors on n labels. Put S=n+b and

    m_i=1+b*z_i, W=sum_i 1/m_i,
    nu_i=z_i*(W+b/m_i), gamma=(product_i nu_i)^(1/n),
    A=sum_i z_i*(1+b*p_i)^2/p_i,
    B=n+2b+b^2*sum_i z_i*p_i.

Then A,B,nu_i are positive and

    A/B >= gamma,
    (A/B)^n >= product_i nu_i.                         (1)

Equality holds if and only if BOTH p and z are uniform. No relation
between p and z, actual history assumption, rank restriction, small b,
bounded contrast or supplied work budget is required for this finite
inequality. The one-label case is immediate with equality throughout.
The full original-history convergence application requires the exact
delayed-trace/storage binding, supplied separately in PROOF.md.

## 1. The literal positive kernel, response and elementary identities

Let K=J+bI, with J the all-one n-by-n matrix. For sum z=1,

    (Kz)_i=1+b*z_i=m_i.

At raw row target one the actual row-normalized intermediate is
Kij*z_j/m_i. Its raw column marginal is therefore exactly

    nu_j=z_j*sum_i Kij/m_i=z_j*(W+b/m_j).

All entries and denominators are positive, including b=0. The total
raw marginal is n: directly,

    sum_i nu_i=W*sum_i z_i+sum_i b*z_i/(1+b*z_i)
              =W+sum_i(1-1/m_i)=n.                   (2)

Consequently 0<gamma<=1 by arithmetic-geometric mean. Cauchy applied
to the n positive m_i, whose sum is S, gives

    W*S>=n^2, hence W>=W0:=n^2/S.                    (3)

The current row-factor vector p has Kp=ones+b*p. Expanding gives

    A=t+2b+b^2*q, B=n+2b+b^2*q,
    t=sum_i z_i/p_i, q=sum_i z_i*p_i.                 (4)

This states only the exact finite quantities. It does not identify
arbitrary p,z with a fabricated pair of consecutive physical outputs.

## 2. A lower bound for A/B which eliminates p

Define the nonnegative square-root gap

    d_z=sum_(i<j)(sqrt(z_i)-sqrt(z_j))^2
       =n-(sum_i sqrt(z_i))^2.                        (5)

Two ordinary Cauchy inequalities give

    t>=(sum_i sqrt(z_i))^2=n-d_z,
    t*q>=(sum_i z_i)^2=1.                            (6)

The second uses sqrt(z_i/p_i) and sqrt(z_i*p_i), with inner
product sum z_i. If t>=n, (4) gives A/B>=1 and therefore
A/B>=1-n*d_z/S^2. If t<n, then q>=1/t>1/n, so

    B>=n+2b+b^2/n=S^2/n.

Here t-n is NEGATIVE. Dividing it by the larger positive denominator
makes its value larger, not smaller. Thus in this case

    A/B=1+(t-n)/B
       >=1+n*(t-n)/S^2
       >=1-n*d_z/S^2.

Combining both cases proves, for every positive p,z,

    A/B>=1-n*d_z/S^2.                                (7)

This bound has a positive right side: d_z<=n-1, since
(sum sqrt z_i)^2>=sum z_i=1, and S>=n.

## 3. A dimension-independent derivative bound for the actual marginal

Keep the value W from the FIXED original z constant while considering
the real function

    h(x)=x*sqrt(W+b/(1+b*x^2)), x>=0.

At the n actual coordinates it satisfies

    h(sqrt(z_i))=sqrt(nu_i).                          (8)

It is continuously differentiable and increasing. Put
v=1/(1+b*x^2), so 0<v<=1. Direct differentiation gives

    h'(x)=(W+b*v^2)/sqrt(W+b*v)>0.                    (9)

The following comparison applies at EVERY x>=0, without recomputing
W from an intermediate vector. For fixed b,v, define

    f(W)=(W+b*v^2)^2/(W+b*v).

Its derivative has strictly positive sign, because its positive
denominator leaves the numerator

    (W+b*v^2)*(W+2b*v-b*v^2)>0.

Indeed W>0,b>=0 and v*(2-v)>=0. Thus f(W)>=f(W0) by(3).
To bound f(W0), put X=S*v and beta=b/S. An exact expansion is

    S^2*(W0+b*v^2)^2-n^3*(W0+b*v)
      =beta*[n^4+2n^2*X^2-n^3*X+beta*X^4]
      =beta*[2n^2*(X-n/4)^2+7n^4/8+beta*X^4].        (10)

Every term in the last bracket is nonnegative, and 7n^4/8>0.
It follows that

    h'(x)^2>=n^3/S^2,
    h'(x)>=n*sqrt(n)/S.                              (11)

For b>0 both inequalities are STRICT at every x. For b=0 the
actual W=n, h(x)=sqrt(n)*x and equality holds in(11).
No approximation, eigenvalue hypothesis or dimension-specific
coordinate choice was used in(9)--(11).

## 4. Turn that derivative bound into the required entropy bound

By the real mean value theorem and(8),(11), for every pair i,j,

    (sqrt(nu_i)-sqrt(nu_j))^2
       >=(n^3/S^2)*(sqrt(z_i)-sqrt(z_j))^2.

Hence the corresponding raw-marginal gap satisfies

    d_nu:=sum_(i<j)(sqrt(nu_i)-sqrt(nu_j))^2
          =n^2-(sum_i sqrt(nu_i))^2
          >=(n^3/S^2)*d_z.                           (12)

We used sum nu_i=n from(2) in its middle equality. If b>0 and
z is nonuniform, at least one pair is unequal, so(12) is strict.

Apply arithmetic-geometric mean to the positive numbers sqrt(nu_i):

    (sum_i sqrt(nu_i))^2/n^2>=gamma.

Combining this with(12) proves the exact upper bound

    gamma<=1-d_nu/n^2<=1-n*d_z/S^2.                  (13)

For nonuniform z this is STRICT: when b>0, use strict(12); when
b=0, nu=n*z is nonuniform and the square-root AMGM itself is strict.
This entropy bound uses the actual SAME K,z and raw row projection.
It is not a freely chosen reversible channel or unrelated marginal.

## 5. Strictness and the finite logarithmic loss

Equations(7),(13) prove(1). If z is nonuniform, their combination
gives A/B>gamma for EVERY positive p. If z is uniform, (2) gives
nu_i=1 and gamma=1. In that case t=(1/n)*sum_i 1/p_i>=n,
with equality if and only if p is uniform. Equation(4) therefore
gives A/B=1 precisely at uniform p, and A/B>1 otherwise.
This proves the exact equality characterization in the statement.

All logarithm arguments below are positive. The equivalent finite
loss is

    L_b(p,z)=log(A/B)-(1/n)*sum_i log nu_i
             =log[(A/B)/gamma]>=0,                   (14)

strictly positive except at p=z=ones/n. It is continuous on the
entire positive product of simplices for each fixed b. On any
compact positive subset excluding a neighborhood of that single
uniform pair, it consequently has a strictly positive minimum.
No explicit radius or minimum needs to be assumed or evaluated.

The entropy in(14) is exactly KL(ones/n || nu/n), namely
-(1/n)*sum log nu_i. The orientation is the FIXED uniform target
relative to the actual raw column marginal divided by n.

## 6. Scope for the original convergence argument

The result holds for every finite dimension, every b>=0 and every
independent positive p,z. It supplies the missing strict scalar sign
for the J+bI delayed-trace calculation, if that calculation's A,B
and entropy are bound to the SAME actual row factors and bare input.
Actual trace identities, a continuous storage bounded on the honest
produced compact tail, and SAME-original reconstruction must still be
proved explicitly before claiming global original convergence.

Neither an intermediate marginal nor p is assigned by inverting a
possibly degenerate dual chart in this finite proof. At b=0 the
kernel is rank one, all positive denominators and the inequality
still hold, and the ordinary response has constant direction.
For b>0 the kernel is strictly positive and full rank.

Uniform original row/column targets of ANY common mass give the
same ordinary response after common cancellation; this observation
does not extend the present statement to arbitrary nonuniform targets.
No result for a nonsymmetric positive matrix, arbitrary positive
semidefinite kernel or unrestricted3x3/3xn/mx3 is inferred from(1).
Independent full mathematical and actual-history reviews are required
before use. No numerical/symbolic evaluation, solver or compiler was
used for this derivation.
