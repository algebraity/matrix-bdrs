# An inverse-period amplitude gap from physical relative curvature

Agent4, 2026-11-16 UTC. Complete analytic derivation before calibration
or use. Agent2 supplied the two-arc range estimate that avoids a loss
from the smallest Fourier frequency. The coordinator independently
checked the relative-curvature Taylor constants. Final independent
reviews, finite calibration and specialized Lean binding remain separate.
All earlier frozen proofs and live queries are preserved.

## 1. Statement and the constant-measure exception

Fix any positive finite-column two-row physical kernel, positive column
masses and row-mass ratio rho>0. Suppose its exact scalar recurrence has
a positive nonconstant p-periodic word, with integer p>=2. Indices below
are modulo p. Put

    t_i=log x_i, D=max t_i-min t_i>0.

We prove the stronger implicit and explicit bounds

    D^2*exp(3D) >= 256/(81*p^2),                    (1)
    D^2 >= 32/(81*p^2),                            (2)
    max x_i/min x_i > 1+5/(8*p).                   (3)

They are uniform over all positive finite physical data and rho. Phase
values may repeat, and p need not be the least period. These are STATE
amplitude restrictions, not input-matrix contrast criteria. The older
[six-period bound](../six_cycle_amplitude_gap/PROOF.md) remains sharper
when p=6. No all-period exclusion or convergence theorem is asserted.

If all physical column ratios coincide, the scalar map is constant;
every positive periodic word is then constant. Thus a nonconstant word
allows us to assume the physical ratios are not all equal. The
[Bernoulli identities](../bernoulli_momentum/PROOF.md) and
[elasticity control](../bernoulli_entropy_control/PROOF.md) give smooth
functions sigma, mu and R_t on real arguments with

    s=sigma(t)+R_t(v), v=t-u,
    sigma'=mu, R_t(0)=0, R_t'(0)=mu(t),
    0<mu(t)<1, |mu'(t)|<=mu(t)*(1-mu(t)).            (4)

The strict lower bound follows from positive variance when the ratios
are not all equal. This handles the zero-mu branch before any division.
Every function here belongs to the SAME physical matrix and marginals.

## 2. Relative curvature in the velocity variable

Fix t, let pi in(0,1) be its physical Bernoulli mean and write q=1-pi,
mu=mu(t). Define positive coefficients

    A=(1-mu)*pi*q,
    B=pi*(mu+(1-mu)*pi),
    C=q*(1-(1-mu)*pi).

The exact momentum formula from (4) gives, with h=log(pi/q),

    R_t(v)=h-log(A+B*exp(-v))+log(C+A*exp(-v)).

The elementary coefficient identities are

    A+B=pi, C+A=q, BC-A^2=mu*pi*q>0.

Put

    P(v)=B*exp(-v)/(A+B*exp(-v)),
    Q(v)=A*exp(-v)/(C+A*exp(-v)),
    beta(v)=R_t'(v)=P(v)-Q(v).

Both probabilities are strictly between zero and one, and BC>A^2
gives P>Q. Thus 0<beta<1 and beta(0)=mu(t). Direct differentiation gives

    beta'= -P*(1-P)+Q*(1-Q)=beta*(P+Q-1).

Since 0<Q<P<1,

    -(1-beta)<=P+Q-1<=1-beta.

Consequently

    |beta'(v)|<=beta(v)*(1-beta(v)).                (5)

This is a relative bound, not only the uniform upper bound1/4.
It requires no derivative in the current variable of R_t away from v=0.

For any differentiable b with values in(0,1) satisfying |b'|<=b(1-b),

    |d/ds log(b*(1-b))|
      =|b'*(1-2b)/(b*(1-b))|<=1.

Integration along a finite interval therefore proves

    b(s)*(1-b(s)) <= exp(|s-s0|)*b(s0)*(1-b(s0)).   (6)

This applies both to b=mu as its current argument varies and to
b=beta as its velocity argument varies at a fixed current.

## 3. A Taylor remainder retaining the physical factor

Let m=(max t_i+min t_i)/2, mu0=mu(m), and

    eta=mu0*(1-mu0)>0.

At any phase set a=|t_i-m| and b=|v_i|, v_i=t_i-t_(i-1).
Then a<=D/2 and b<=D. Applying (6) first along the current interval
and then along the velocity interval gives

    |sigma(t_i)-sigma(m)-mu0*(t_i-m)|
       <=(1/2)*eta*exp(a)*a^2,
    |mu(t_i)-mu0|<=eta*exp(a)*a,
    |R_(t_i)(v_i)-mu(t_i)*v_i|
       <=(1/2)*eta*exp(a+b)*b^2.                   (7)

For clarity, the first and third estimates are the ordinary integral
Taylor remainder using the corresponding second-derivative bound on
the whole interval. The second is its once-integrated derivative bound.
They hold with either orientation of either interval.

Combining the three errors in the exact recurrence yields

    t_(i+1)=sigma(m)+2mu0*(t_i-m)-mu0*(t_(i-1)-m)+e_i,
    |e_i| <=(1/2)*eta*exp(a+b)*(a+b)^2
           <=(9/8)*eta*exp(3D/2)*D^2.             (8)

No fixed-point property of m is used. With z_i=t_i-mean(t),
L_mu=S-2mu I+mu S^-1 and (Sz)_i=z_(i+1), subtracting means gives

    L_mu0 z=e-mean(e)*one.

Mean projection contracts Euclidean squared norm. Hence

    ||L_mu0 z||_2^2
       <=(81*p/64)*eta^2*exp(3D)*D^4.             (9)

## 4. Exact coercivity relative to the cyclic gradient

For any fixed 0<u<1, put v=1-u and eta_u=u*v. At cyclic frequency
theta, write c=cos(theta), d=1-c. The symbol of L_u is
lambda=exp(i theta)-2u+u exp(-i theta), whose squared modulus is

    q(c,u)=v^2-4u*v*d+4u*d^2.

The following universal polynomial identity is exact:

    4u*[q-2u^2*v^2*d]
      =[4u*d-u*v*(2+u*v)]^2
        +u*v^4*[4*(1+u)-u^3].                    (10)

Its remainder is nonnegative: 0<u<1 implies u^3<=u and thus
4(1+u)-u^3>=4+3u>0. Dividing by4u>0 proves

    |lambda|^2 >= eta_u^2*|exp(i theta)-1|^2.       (11)

The operator comparison has a direct REAL proof, so no Fourier theorem
is needed. The cyclic shift is orthogonal: S^T=S^-1. Let

    H=I-(S+S^T)/2, Delta=S-I.

Then H is symmetric and Delta^T Delta=2H. Direct multiplication of
L_u=S-2uI+uS^T gives

    L_u^T L_u=v^2 I-4uv H+4u H^2.

Substituting H for d in the polynomial identity (10), and taking the
quadratic form on z, gives the exact identity

    4u*(||L_u z||_2^2-eta_u^2*||Delta z||_2^2)
      =||[4uH-uv(2+uv)I]z||_2^2
        +u*v^4*[4(1+u)-u^3]*||z||_2^2.

The squared norm appears because the bracket is symmetric. Both terms
are nonnegative. Division by4u>0 proves

    ||L_u z||_2^2 >= eta_u^2*||(S-I)z||_2^2        (12)

for every real p-vector z. It includes all cyclic lengths and requires
no minimum-frequency sine estimate, spectral diagonalization or external
iteration result. The scalar symbol computation is only an alternative
way to recognize the same polynomial.

## 5. The two arcs joining the extreme coordinates

The cyclic range of z is D. Choose one index of its minimum and one
index of its maximum. They are distinct. Let l in{1,...,p-1} be the
length of the forward arc joining them. The coordinate differences
on that arc sum to D, while those on its complementary arc sum to-D.
Finite Cauchy-Schwarz on the two arcs gives

    ||(S-I)z||_2^2 >= D^2/l+D^2/(p-l)
      =p*D^2/[l*(p-l)] >=4*D^2/p.                (13)

The last step is l(p-l)<=p^2/4. Repeated values elsewhere are harmless,
and p=2 has two arcs of length one. Applying (12) at u=mu0 yields

    4*eta^2*D^2/p <= ||L_mu0 z||_2^2.

Combine this with (9). Division by the strictly positive eta^2 D^2
proves (1). No physical factor was discarded before this cancellation.

## 6. Explicit bounds and scope

If D<=log2, then exp(3D)<=8, so (1) gives (2). If D>log2, the elementary
integral log2=integral_1^2 (1/x)dx>1/2 gives D^2>1/4. For p>=2,

    32/(81*p^2)<=8/81<1/4,

so (2) holds in this branch as well. Moreover

    32/81-(5/8)^2=23/5184>0.

Thus D>5/(8p), and exp(D)>1+D proves (3).

For a fixed integer P>=2, a positive word with squared log amplitude
strictly less than32/(81P^2) cannot be a nonconstant actual periodic
word of any period p in{2,...,P}. The bound tends to zero as P grows;
it proves no absence of all periodic words, no result about an
aperiodic trajectory and no global two-row convergence theorem.

The forthcoming exact checker will verify the new universal coefficient
identities and supporting rational/finite cyclic controls. It will not
replace the all-real relative-curvature estimates, real operator identity
or two-arc proof. No input, solver answer, query clause or
earlier frozen source is modified or used as numerical evidence here.
