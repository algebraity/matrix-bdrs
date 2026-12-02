# A quantitative conditional-information reserve in the actual log-mean secant

Coordinator, 2026-11-17 UTC. Complete finite derivation before any
implementation or use. This strengthens the already derived physical
log-mean secant. It proves no cumulative transport bound or new
convergence family. All quantities concern the SAME positive kernel
and the SAME two actual row projections; no independent channel is
substituted. No numerical evaluation is involved.

## 1. Actual finite-pair definitions

Let K be strictly positive on finite nonempty row/column sets and let
r be a strictly positive row probability vector. For log-column inputs
a,b define the literal row projections and their column marginals:

    alpha_ij = r_i Kij exp(a_j)/m_i(a),
    beta_ij  = r_i Kij exp(b_j)/m_i(b),
    m_i(a) = sum_j Kij exp(a_j),
    p_j = sum_i alpha_ij, q_j = sum_i beta_ij.

Both joints have row marginal r; p,q are positive probabilities.
Write LM(s,t)=integral_0^1 s^u t^(1-u) du for positive scalars,
including LM(s,s)=s. Put

    ell_ij=LM(alpha_ij,beta_ij), ell_i=sum_j ell_ij,
    l_j=sum_i ell_ij, rho_j=LM(p_j,q_j), R=diag(rho).

The actual conditional row probabilities at column j are

    U^j_i=alpha_ij/p_j, V^j_i=beta_ij/q_j.

They are positive probability vectors. Let

    H_j^2=sum_i (sqrt(U^j_i)-sqrt(V^j_i))^2,
    J_j=sum_i (U^j_i-V^j_i)*log(U^j_i/V^j_i).

Thus J_j is the sum of both oriented conditional KL divergences;
H_j^2 uses the convention without the factor one half.

## 2. Explicit lower and upper bounds on the merging defect

Define d_j=rho_j-l_j. Direct substitution in the log-mean integral
gives the EXACT identity

    d_j=integral_0^1 p_j^u q_j^(1-u)
               *[1-sum_i (U^j_i)^u (V^j_i)^(1-u)] du.    (1)

The bracket is nonnegative by weighted AM--GM and unit masses.
For ANY positive probabilities U,V and 0<=u<=1, in fact

    min(u,1-u)*H^2(U,V)
       <=1-sum_i U_i^u V_i^(1-u)
       <=u*(1-u)*J(U,V).                                  (2)

Here are finite proofs of both sides. For u<=1/2 and positive s,t,
concavity of z^(2u), or weighted AM--GM with weights 2u,1-2u,
gives

    s^u t^(1-u) <= 2u sqrt(s*t)+(1-2u)*t.

Subtracting from u*s+(1-u)*t leaves at least
u*(sqrt(s)-sqrt(t))^2. Summing and using both unit totals gives
the lower bound. For u>=1/2 exchange s,t and u,1-u.

For the upper bound set f(v)=s^v t^(1-v). The interpolation
remainder has the exact elementary Green-kernel representation

    u*s+(1-u)*t-f(u)=integral_0^1 G_u(v)*f''(v) dv,
    G_u(v)=(1-u)*v if v<=u, and u*(1-v) if v>=u.

To verify it, integrate by parts separately at u; the endpoint
terms are precisely the displayed interpolation remainder.
Now 0<=G_u(v)<=u*(1-u), f''(v)>=0, and

    integral_0^1 f''(v) dv
       =f'(1)-f'(0)=(s-t)*log(s/t).

Summing this scalar bound proves the upper side of (2), including
u=0,1. No differentiability at zero probabilities is needed.

Set

    I_j=integral_0^1 min(u,1-u)*p_j^u q_j^(1-u) du,
    W_j=integral_0^1 u*(1-u)*p_j^u q_j^(1-u) du.

Then (1)--(2) prove

    I_j*H_j^2 <= d_j <= W_j*J_j <= (rho_j/4)*J_j.          (3)

All I_j are strictly positive. They have a simple exact form:

    I_j=(sqrt(p_j)-sqrt(q_j))^2/[log(p_j)-log(q_j)]^2
             if p_j!=q_j,
    I_j=p_j/4 if p_j=q_j.                                 (4)

Indeed, writing L=log(p_j/q_j), integration of u*exp(uL) on
[0,1/2] and (1-u)*exp(uL) on [1/2,1] gives
q_j*(exp(L/2)-1)^2/L^2. At L=0 the integral of min(u,1-u)
is 1/4. Equivalently I_j=LM(sqrt(p_j),sqrt(q_j))^2/4.
In particular

    I_j/rho_j=tanh(L/4)/L, with value 1/4 at L=0.          (5)

The elementary form (4), rather than any evaluated threshold, is
the quantity used below.

## 3. Retain the reserve in the SAME reversible channel

For completeness derive the full physical secant rather than
assuming it. Let delta=a-b and k_i=log(m_i(a)/m_i(b)). The
log-mean identity s-t=LM(s,t)*log(s/t) gives

    alpha_ij-beta_ij=ell_ij*(delta_j-k_i).

Equal row masses imply k_i=sum_j ell_ij*delta_j/ell_i.
Summing over rows consequently gives p-q=B*delta, where

    B=diag(l)-sum_i ell_i_vector*ell_i_vector^T/ell_i.

It is a positive semidefinite weighted-variance Laplacian and
B*ones=0. Define the SAME raw ordinary-map secant channel

    D=I-R^-1*B.

Then

    R*D=diag(d)+sum_i ell_i_vector*ell_i_vector^T/ell_i.   (6)

Every summand on the right is positive semidefinite and all d_j>=0.
Thus D is self-adjoint and positive semidefinite in the R inner
product; I-D is positive semidefinite because B>=0. It is row
stochastic since B*ones=0, and rho is stationary by symmetry.
In particular it preserves the rho mean and 0<=D<=I.

Equation (6), with (3), retains a quantitative part of its positive
quadratic form for EVERY vector f:

    <f,Df>_rho >= sum_j d_j*f_j^2
                  >= sum_j I_j*H_j^2*f_j^2.               (7)

This diagonal reserve is in addition to the explicit positive
Gram term in (6). It is not a new freely chosen metric.

Now put h=(I-D)*delta=log(p/q). The last equality holds because
R*log(p/q)=p-q=B*delta. In particular h has rho mean zero.
Writing Var_rho(f)=sum_j rho_j*(f_j-mean_rho(f))^2, one has

    Var_rho(delta)-Var_rho(D*delta)-Var_rho(h)
         =2*<delta,D*(I-D)*delta>_rho
         >=2*<h,D*h>_rho
         >=2*sum_j I_j*H_j^2*h_j^2.                       (8)

The identity follows by expansion, using preservation of the rho
mean. For the first inequality, simultaneously diagonalize the
self-adjoint D in the R inner product. At an eigenvalue lambda in
[0,1], lambda*(1-lambda) >= lambda*(1-lambda)^2. Apply this to
delta; the right side is exactly <h,Dh>. The last inequality is (7).

Thus the usual finite-pair firm inequality has the explicit extra
nonnegative conditional-information reserve shown in (8).

## 4. Actual trajectory binding and the remaining open question

For any fixed positive column target c the ordinary raw log map is

    Traw(a)=a-log(p(a)/c).

Consequently Traw(a)-Traw(b)=delta-log(p/q)=D*delta.
Any mean-zero projective log convention applies a constant-removing
projection to this equality, without changing rho variances.

In an actual BDRS history let x_n be its mean-zero cumulative
log-column outputs and v_n=x_n-x_(n-1). Consecutive bare inputs
a=2x_n-x_(n-1), b=2x_(n-1)-x_(n-2) have

    delta=2v_n-v_(n-1), P*D*delta=v_(n+1).

The actual force change is P*h, with the raw representative h=log(p/q)
already of rho mean zero. Therefore (8) proves the SAME-history bound

    Var_rho(v_(n+1))+Var_rho(h)
          +2*sum_j I_j*H_j^2*h_j^2
              <=Var_rho(2v_n-v_(n-1)).                    (9)

All posteriors, rho, I and H in (9) belong to precisely these two
bare inputs. If K has full column rank and delta is nonconstant,
then EVERY H_j^2>0: equality of U^j,V^j at even one column would
force m_i(a)/m_i(b) constant in i, hence K exp(a) proportional to
K exp(b), and full column rank would force delta constant. Rank
deficiency is allowed in (1)--(9), without that strictness claim.

The metric rho and the conditional posteriors still change from one
time pair to the next. Neither their transport nor the full mirror
work C_n is paid by (9) as written. In particular summing (9) does
not telescope its changing metrics or its extrapolated right side.
The new proved fact is the explicit physical reserve (3),(7)--(9),
which a future valid cumulative argument must retain rather than
discard. This works in every finite shape and alone is not a
three-column convergence theorem. No solver, compiler, experiment,
source change to a frozen package, or README edit is introduced.
