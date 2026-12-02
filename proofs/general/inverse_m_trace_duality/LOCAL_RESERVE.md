# A strict local reserve for the unweakened quarter-entropy trace target

Agent2, 2026-11-17 UTC. Complete finite derivation BEFORE use.
This concerns the SAME enlarged-prior trace comparison as39f3a078
andc00dadeb. It proves its strict local sign, independently of the
older Minkowski sufficient inequality. The local radius is not claimed
uniform over kernels or at reducible boundaries. No solver, coefficient
evaluation, orbit, compiler, new terminal or global claim is introduced.
All independent full mathematical gates are required before adoption.

## 1. Precise finite functions and the smooth unique minimizing prior

Let N>=3 and let P be a strictly positive symmetric stochastic
N-by-N matrix. For the moment no sign of its nonconstant eigenvalues
is needed. Put e=ones/N and E={h:sum h=0}. For positive probabilities
z,p retain exactly

    A_z(p)=sum_i z_i*(Pp)_i^2/p_i,
    B_z(p)=(P^2z) dot p,
    lambda(z)=min_(p>0,sum p=1) A_z(p)/B_z(p),
    w=Pz, rho=z*P(1/w), sum rho=N,
    F(z)=log lambda(z)-(1/4)*sum_i log rho_i.       (1)

All divisions and logarithms refer to the SAME positive P,z,p.
In particular p is an enlarged comparison domain, not declared an
arbitrarily produced physical prior. Its actual produced subset is
covered whenever the finite all-p bound follows.

Here are the required existence and smoothness details. Write v=P^2z>0.
By homogeneity minimize A on v dot p=1 instead. The nonnegative closure
of that slice is compact. Its positive vectors have sum p bounded below,
so positivity of P gives a positive lower bound for every (Pp)_i.
Approaching any boundary coordinate p_i=0 then forces its positive
z_i*(Pp)_i^2/p_i to infinity. Thus the minimum is attained in the interior.

For C_p=diag(Pp/p)-P, direct differentiation gives

    D^2 A_z(p)[h,h]=2*sum_i(z_i/p_i)*(C_p h)_i^2.  (2)

The symmetric matrix diag(p)*C_p*diag(p) is the complete connected
graph Laplacian with edge weights p_i*Pij*p_j>0. Its kernel consists
of constant vectors, so ker C_p=span(p). No nonzero tangent to
v dot p=1 is proportional to p. Therefore (2) is positive on that
tangent. Integration along positive line segments proves uniqueness
on the slice, and hence uniqueness of its probability normalization.

Set f(p,z)=A_z(p)/B_z(p). At the probability minimizer grad_p f is
proportional to ones. Degree-zero homogeneity gives p dot grad_p f=0,
so the whole gradient vanishes. There

    D^2_pp f=D^2_pp A_z/B_z,

which is positive on E, since ker C_p=span(p) intersects E only at0.
The implicit function theorem on the constrained stationary equations
therefore gives a smooth minimizing p(z) near every positive z.
The local branches agree by uniqueness. No convexity of the quotient
itself, inverse of P or physical output map is asserted.

At z=e, B_e(p)=1/N. Cauchy gives

    A_e(p)=(1/N)*sum_i(Pp)_i^2/p_i>=1/N.

Equality requires Pp=p. Positivity and stochasticity imply that the
only probability fixed vector is e: apply the strict weighted-average
maximum principle to a nonconstant p. Thus p(e)=e and lambda(e)=1.

## 2. Exact second-order minimizer and trace expansion

Put C=I-P. It preserves E, is symmetric and invertible on E, because
the eigenvalue1 of a strictly positive stochastic matrix is simple.
For fixed d,h in E, use z=e+t*d and p=e+t*h for small real t.
Ordinary Taylor division in each positive coordinate gives

    (Pp)_i^2/p_i
       =1/N+t*(2Ph-h)_i+N*t^2*(Ch)_i^2+O(t^3).

After summing with z and using sum d=sum h=0, one obtains

    A_z(p)=1/N+t^2*[||Ch||^2+d dot(2P-I)h]+O(t^3),
    B_z(p)=1/N+t^2*d dot P^2h,
    f(p,z)=1+N*t^2*[||Ch||^2-d dot C^2h]+O(t^3). (3)

The displayed quadratic is

    N*[||C(h-d/2)||^2-||Cd||^2/4].              (4)

To justify its use at the true optimum, smoothness supplies
p(e+t*d)=e+t*h_d+O(t^2). At (e,e), the first derivatives of f
in both variables vanish. Differentiating its constrained p-stationary
equation, or equivalently the quadratic in (3), gives

    2N*C^2*h_d-N*C^2*d=0 on E.

Invertibility of C on E proves h_d=d/2. Higher-order displacement
of p does not alter (3), since the first p derivative vanishes at
(e,e). Consequently the actual minimizing prior and ratio satisfy

    p(e+t*d)=e+(t/2)*d+O(t^2),
    lambda(e+t*d)=1-(N*t^2/4)*||Cd||^2+O(t^3),
    log lambda(e+t*d)=-(N*t^2/4)*||Cd||^2+O(t^3). (5)

The half-displacement is independent of the entries or eigenvectors
of P. It is a derivative of this unique comparison optimum, not a
freely chosen old physical state or an actual time evolution.

## 3. The SAME actual marginal expansion and strict local quarter sign

At the same z=e+t*d, direct coordinate expansion gives

    w=e+t*Pd,
    P(1/w)=N*ones-N^2*t*P^2d+O(t^2),
    rho=ones+N*t*(I-P^2)d+O(t^2).

The exact identity sum rho=N holds for every t. It cancels the
entire linear term in sum log rho, including the sum of the
second-order coefficients of rho. Hence

    sum_i log rho_i
       =-(N^2*t^2/2)*||(I-P^2)d||^2+O(t^3).    (6)

Combining (5),(6) proves the precise quadratic expansion

    F(e+t*d)
      =(N*t^2/8)*[N*||(I+P)Cd||^2-2*||Cd||^2]+O(t^3). (7)

Now assume P is positive semidefinite as a SYMMETRIC matrix. Its
nonconstant eigenvalues are in[0,1). Since P commutes with C,

    ||(I+P)Cd||>=||Cd||,
    N*||(I+P)Cd||^2-2*||Cd||^2>=(N-2)*||Cd||^2.

Let sigma>0 be the smallest singular value of C on E, equivalently
1 minus the largest nonconstant eigenvalue of P. Then the homogeneous
quadratic in (7) is bounded below by

    [N*(N-2)*sigma^2/8]*||d||^2.                 (8)

All functions are smooth on a neighborhood of e. Finite-dimensional
Taylor's theorem therefore makes the cubic remainder uniform over
unit directions d in E. Choose a sufficiently small fixed radius
delta(P)>0 inside the positive simplex so that its remainder is at
most half the positive bound (8). For EVERY positive probability z
with ||z-e||<delta(P), this yields the finite conclusion

    log lambda(z)-(1/4)*sum log rho_i
       >=[N*(N-2)*sigma^2/16]*||z-e||^2.         (9)

Thus the unweakened enlarged-prior quarter-product target holds
locally for EVERY such fixed P, strictly unless z=e. At z=e it
holds with equality only at the minimizing p=e. For arbitrary p,
its ratio is at least lambda(z), so (9) supplies its all-p bound too.

## 4. Exact inverse-M and actual three-column scope

Every strictly positive symmetric stochastic inverse-M matrix is
included in (9). Indeed L=P^-1-I has zero row sums and nonpositive
off-diagonals, so it is a graph Laplacian and I+L is positive definite.
Therefore P is positive definite. In particular all strict clocks

    P=I-diag(a)/k+a*a^T/k, a>0, sum a=1, k>max a,

are included. The finite result is LOCAL for PSD P; it does not
extend the missing global quarter-entropy sign to arbitrary PSD
kernels or prove that every inverse-M input satisfies it.

For exactly THREE columns, put K=-(1/3)*sum log rho>=0. At an
honest actual delayed-trace step the common raw scale cancels and
Gamma_current-Gamma_next=log(A/B)+K. Therefore (9) supplies, only
under its displayed local input condition,

    Gamma_current-Gamma_next
       >=K/4+[3*sigma^2/16]*||z-e||^2.           (10)

This uses the SAME P,z,rho and old prior in both traces. No local
entry, future-velocity premise or new terminal is claimed discharged.
The positive reserve is a finite local statement, not a global work
sum, original all-start convergence theorem or new solver query.

The comparison minimizer need not remain unique at reducible limits.
For example a binary averaging block plus a singleton has an extra
fixed direction; the compactness and implicit-function argument on E
then fails. Consequently neither p(z)'s expansion nor delta(P) is
claimed uniform as such a boundary is approached. This explains why
a strict fixed-positive-kernel local reserve does not settle the
reviewed binary-boundary interaction or the global scalar maximum.
All prior sources remain unchanged. No mathematical execution,
kernel coefficient evaluation or parameter-radius campaign is used.
