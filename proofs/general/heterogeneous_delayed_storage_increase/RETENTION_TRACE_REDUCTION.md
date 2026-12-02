# Exact next target for arbitrary matching margins of J+diag(beta)

Agent2, 2026-11-17 UTC. Scratch mathematical derivation BEFORE use.
The raw algebra and nonnegative storage below are proved. The final
finite entropy inequality is OPEN and is not an asserted convergence
result. No specialized computation or code is proposed here.

## 1. The general positive diagonal enhancement reduces to this chart

Let K=J+diag(beta_i), beta_i>0, on a finite nonempty label set. Let
r_i>0,sum r_i=1 be ANY prescribed matching row/column probability
target. The positive function

    F(v)=(1/2)*v^T*K*v-sum_i r_i*log v_i

is strictly convex on v>0: K is positive definite and its barrier
has positive diagonal Hessian. It tends to infinity at its boundary
or at infinity. Indeed the positive quadratic lower bound controls
all large coordinates, while bounded remaining coordinates cannot
cancel -r_i log v_i as a coordinate vanishes. Thus positive compact
sublevels give a unique positive minimizer v, with

    v_i*(K*v)_i=r_i.

Put U=sum v_i, a_i=v_i/U, sigma_i=beta_i*a_i, and

    T=1+E_a sigma, E_a f=sum_i a_i*f_i.

Then r_i=U^2*a_i*(1+sigma_i), and summing gives U^2*T=1. Therefore
the SAME target is

    pi_i=a_i*(1+sigma_i)/T=r_i.

The positively column-gauged matrix

    H=K*diag(v)/U, H_ij=a_j+sigma_i*1_(i=j),

has fixed positive column ones at BOTH targets pi. All-pair
convergence for H would transfer exactly to the original K by the
usual positive gauge conjugacy, preserving the original auxiliary
and BOTH margins. There is no hypothesis on the new sigma beyond
positivity. Constant sigma is the already closed weighted theorem;
arbitrary sigma is the present open target.

## 2. Literal transpose, ordinary response and fixed-target ratio

For x>0 write Z=E_a x, m_i=Z+sigma_i*x_i. The ACTUAL row factor at
target pi is

    pi_i/m_i=(a_i/T)*w_i, w_i=(1+sigma_i)/m_i.

Let V=E_a w. Then the literal transposed column denominator is

    D_j=(a_j/T)*(V+sigma_j*w_j),
    S_H(x)_j=(1+sigma_j)/(V+sigma_j*w_j).

Thus S_H(ones)=ones. For normalized z=x/Z, E_a z=1, define

    V_z=E_a[(1+sigma)/(1+sigma*z)],
    rho_i=z_i*[V_z/(1+sigma_i)+sigma_i/(1+sigma_i*z_i)].

The actual probability column marginal is mu_i=pi_i*rho_i,
E_pi rho=1, S_H(x)=x/rho, and
KL(pi||mu)=-E_pi log rho. These are SAME-current-input identities.

## 3. A nonnegative canonical weighted delayed storage

For an actual positive pair history Q_(n+1)=S_H(Q_n^2/Q_(n-1)), put
x_n=Q_n^2/Q_(n-1), and for honest n>=2 define

    w_n,i=(1+sigma_i)/(H*x_(n-1))_i,
    V_n=E_a w_n, p_n=w_n/V_n, E_a p_n=1.

The actual row factor is (a_i/T)*w_n,i, and the actual column is

    Q_n,i=(1+sigma_i)/[V_n*(1+sigma_i*p_n,i)].

Let R_n=Q_n/Q_(n-1). The literal trace and storage are

    A_n=E_pi[1/(w_n*Q_(n-1))]
       =(1/T)*E_a[(H*x_(n-1))/Q_(n-1)],
    Gamma_n=log A_n-E_pi log R_n.

Exactly,

    A_n=E_pi[R_n*(1+sigma*p_n)/((1+sigma)*p_n)].

Weighted AMGM bounds Gamma below by E_pi f_i(p_n,i), where

    f_i(t)=log[(1+sigma_i*t)/(t*(1+sigma_i))].

Each f_i is strictly convex, f_i(1)=0, and
f_i'(1)=-1/(1+sigma_i). Since pi_i/(1+sigma_i)=a_i/T,
the supporting-line inequality gives

    E_pi f_i(p_i)>=-(1/T)*E_a(p-1)=0.

Therefore Gamma_n>=0 without a supplied energy premise. Equality
requires p_n=ones and then all R_n equal: the projective fixed pair.

## 4. The exact finite entropy inequality that would close this target

At one actual step put V=V_n, Z=E_a x_n, p=w_n/V and z=x_n/Z.
Both p,z satisfy E_a=1. Direct raw expansion gives

    A_n=(V*Z/T)*A,
    A=E_a[z*(1+sigma*p)^2/((1+sigma)*p)],
    A_(n+1)=(V*Z/T)*B,
    B=E_a[(1+sigma*z)*(1+sigma*p)/(1+sigma)].

The IDENTICAL positive factor VZ/T cancels. Actual R_(n+1)/R_n=1/rho
therefore gives the FULL exact drift

    Gamma_(n+1)-Gamma_n=log(B/A)+E_pi log rho.

Consequently the precise finite target is

    A/B >= exp(E_pi log rho),                       (OPEN)

ideally strictly unless p=z=ones, for independent positive p,z with
E_a p=E_a z=1. No sign of this finite inequality is assumed here.

The difference of its rational traces simplifies exactly. Using
E_a(z-p)=0,

    A-B=E_a[(z/p-1+sigma*(z-p))/(1+sigma)]
       =E_a[(1-p)*(z-p)/(p*(1+sigma))].

For every scalar z,p>0,

    (1-p)*(z-p)/p=p+z/p-z-1>=-(sqrt z-1)^2,

by p+z/p>=2sqrt z. Thus a useful UNCONDITIONAL lower bound is

    A-B>=-E_a[(sqrt z-1)^2/(1+sigma)].

At z=ones the difference is the nonnegative square
E_a[(1-p)^2/(p*(1+sigma))]. The missing work is the global entropy
comparison for nonuniform z; this source does not replace it by a
local, asymptotic or independently selected-marginal assertion.

## 5. Scope and the precise obstacle to the constant-clock proof

In the closed constant-sigma theorem all coordinates use ONE scalar
square-root response with fixed common V. Here instead

    sqrt rho_i=h_i(sqrt z_i),
    h_i(x)=x*sqrt[V_z/(1+sigma_i)+sigma_i/(1+sigma_i*x^2)].

The functions h_i vary across coordinates. A lower bound on each
h_i' cannot by itself compare cross-coordinate differences: even
h_i(1) changes with i when V_z is not1. Likewise V_z need not be
at least1 when sigma varies. No constant-clock Jensen or MVT step
has therefore been silently reused.

All finite original and current quantities are positive. If the OPEN
finite inequality were proved with the stated strictness, fixed
coefficient positive-kernel output bounds and the same canonical
compact-tail argument would give all-pair convergence and hence
the arbitrary matching-target diagonal-enhancement theorem. That
global conclusion is NOT established by the present reduction.
Published weighted/uniform packets remain unchanged; no code,
numerical evaluation, interval/control, solver or compiler was used.
