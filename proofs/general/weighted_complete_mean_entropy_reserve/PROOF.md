# A whole-history entropy reserve for the positive complete-mean family

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use.
This strengthens the already closed weighted diagonal-dominant result
with an explicit share of its SAME actual entropy at EVERY step.
It also proves a whole-history finite-KL and square-force budget.
It changes no source or formal scope in that completed package.
All independent full mathematical gates are required before adoption.
No solver, coefficient, orbit, compiler or numerical evaluation is used.

## 1. A finite weighted arithmetic-geometric refinement

Let c be a strictly positive probability vector on a finite set with
N>=2 labels, and put alpha=min_i c_i. Thus 0<alpha<=1/2<1.
For every positive vector y we prove

    (E_c y)^2
       >=alpha*E_c(y^2)+(1-alpha)*exp(2*E_c log y).  (1)

Expand the difference on the left:

    (E_c y)^2-alpha*E_c(y^2)
      =sum_i c_i*(c_i-alpha)*y_i^2
                  +2*sum_(i<j)c_i*c_j*y_i*y_j.     (2)

Every coefficient is nonnegative, and their sum is 1-alpha.
Omit zero-coefficient terms and divide the remaining coefficients
by 1-alpha. They are strictly positive probability weights.
Weighted AMGM applied to the monomials y_i^2 and y_i*y_j gives

    [(E_c y)^2-alpha*E_c(y^2)]/(1-alpha)
       >=product_i y_i^(2*c_i).

Indeed the total exponent of y_i in that weighted geometric mean is

    [2*c_i*(c_i-alpha)+2*sum_(j!=i)c_i*c_j]/(1-alpha)
       =2*c_i.

This proves (1) for arbitrary positive REAL weights, without label
replication or a limiting rational argument. All logarithms are of
positive numbers; zero coefficients do not introduce zero powers
inside the weighted AMGM application.

For any positive rho with E_c rho=1 set

    G=exp(E_c log rho)<=1,
    delta_rho=1-(E_c sqrt rho)^2>=0.

Applying (1) to y=sqrt rho yields the exact refinement

    delta_rho<=(1-alpha)*(1-G),
    1-delta_rho>=alpha+(1-alpha)*G>=G^(1-alpha).  (3)

The final inequality is weighted AMGM of the TWO positive numbers
1,G with weights alpha,1-alpha. In one label rho=1 identically;
that trivial case will be handled separately below.

## 2. The same weighted kernel and full finite trace comparison

Keep the literal positive kernel and matching original margins

    H_ij=c_j+b*1_(i=j), b>=0, original r=original c=C*c,
    C>0, S=1+b.

For arbitrary positive comparison vectors p,z with E_c p=E_c z=1,
the fully closed source
`proofs/general/weighted_diagonal_dominant_convergence/PROOF.md`
Section2 defines EXACTLY

    m_i=1+b*z_i, V=E_c(1/m),
    rho_i=z_i*(V+b/m_i), E_c rho=1,
    A=E_c[z*(1+b*p)^2/p],
    B=1+2b+b^2*E_c(z*p),
    delta_z=1-(E_c sqrt z)^2.

That source proves, on the ENTIRE positive comparison domain,

    A/B>=1-delta_z/S^2,
    delta_rho>=delta_z/S^2.                         (4)

The second inequality is its fixed-V real mean-value comparison:
h(x)=x*sqrt(V+b/(1+b*x^2)) has h'>=1/S. No V is recomputed on
an intermediate vector. The first uses the exact split t=E_c(z/p)
above or below1 and the common denominator B; its sign is retained.
These fully proved comparisons include b=0 and all positive p,z.

Combining (3),(4) gives the stronger FINITE bound

    A/B>=1-delta_z/S^2>=1-delta_rho
       >=alpha+(1-alpha)*G>=G^(1-alpha).            (5)

The inequality directions in the middle are essential: delta_rho
is at least the input lower bound, but is at most the entropy gap
in (3). Every term uses the SAME actual rho of H,z and the SAME
fixed c. No endpoint component entropy or evolving target replaces it.

Consequently the same finite trace loss satisfies

    log(A/B)-E_c log rho>=alpha*K,
    K=-E_c log rho=KL(c||c*rho)>=0.                (6)

For uniform c, alpha=1/N. In exactly three labels, the finite
bound is A/B>=(1+2G)/3>=G^(2/3), stronger than the proposed
quarter-product target G^(3/4). This pays the FULL positive
complete-mean kernel at every independent comparison p,z; it is
not restricted to a pair-equal input axis.

## 3. A literal whole-history finite-KL budget and its honest prefix

Use ANY positive cumulative starting pair Q0,Q1 and run the SAME map

    x_n=Q_n^2/Q_(n-1), Q_(n+1)=S_H(x_n), n>=1.

For n>=2 use the published canonical previous reciprocal row factor

    wtilde_n=1/(H*x_(n-1)), W_n=E_c wtilde_n,
    p_n=wtilde_n/W_n, z_n=x_n/(E_c x_n), R_n=Q_n/Q_(n-1),
    A_n=E_c[(H*x_(n-1))/Q_(n-1)],
    Gamma_n=log A_n-E_c log R_n.

The ORIGINAL weighted probability row factor is c*wtilde_n, not
wtilde_n alone. Sections3--4 of the published proof establish exactly

    Q_n=1/[W_n*(1+b*p_n)],
    A_n=W_n*(E_c x_n)*A(p_n,z_n),
    A_(n+1)=W_n*(E_c x_n)*B(p_n,z_n),
    R_(n+1)/R_n=1/rho_n,
    Gamma_n>=log S,
    Gamma_(n+1)-Gamma_n
       =log(B/A)+E_c log rho_n.                    (7)

Thus the identical positive raw scale W_n*(E_c x_n) is retained
in both traces and cancels legitimately. Here rho_n is the actual
intermediate marginal ratio at bare x_n; its probability marginal
is mu_n=c*rho_n. Both original margins C*c give the same profile
response, since their common total cancels exactly.

Combining (6),(7), at EVERY honest n>=2,

    Gamma_n-Gamma_(n+1)>=alpha*K_n,
    K_n=KL(c||mu_n)=-E_c log rho_n.

For every finite T>=2 this gives the actual duration-free budget

    alpha*sum_(n=2)^T K_n
       <=Gamma_2-Gamma_(T+1)<=Gamma_2-log S.        (8)

Monotone finite partial sums therefore prove sum_(n>=2) K_n<infinity
for EVERY positive cumulative pair. The first actual update n=1
has a finite positive marginal and hence finite K1. Adding that
single value gives finiteness of the ENTIRE original history's KL.
The uniform tail estimate below does not pretend K1 or Gamma2 is
bounded over arbitrary starting pairs.

There is also an exact raw-scale consequence, not a free gauge:

    E_c log R_(n+1)-E_c log R_n=K_n.

Thus this weighted mean log velocity is nondecreasing and has
finite total increase from n=2. No componentwise raw-velocity
limit or absolute summability of centered velocities is inferred.

## 4. A data-only tail allowance and finite squared actual forces

Put B0=1+b/alpha>=1. The published actual compactness proof gives
p_n,i>=1/B0 for n>=2 and every produced Q coordinate ratio in
[1/B0,B0]. Only AFTER two outputs, n>=3, it gives

    max_i R_n,i/min_i R_n,i<=B0^2,
    B0^-3<=z_n,i<=1/alpha,
    1<=1+b*z_n,i<=B0.                              (9)

The storage is invariant under a common scaling of R_n. Normalize
its minimum to1 ONLY to estimate that homogeneous finite expression.
Since A_n=E_c[R_n*(b+1/p_n)], (9) yields

    Gamma_n<=2*log B0+log(b+B0), n>=3.

Together with Gamma_n>=log S and (8) started at3, this proves

    sum_(n>=3) K_n
       <=[2*log B0+log((b+B0)/S)]/alpha.            (10)

This bound depends only on the fixed data. It is not a step-dependent
renormalization of the actual recurrence or a radius/parameter search.

For completeness it also pays squared actual centered log forces.
For n>=3, (9) bounds V in[1/B0,1], so the SAME rho satisfies

    L:=S/B0^4<=rho_n,i<=U:=S/alpha,
    0<L<=1<=U.

For t in[L,U], ordinary Taylor integration gives
t-1-log t>=(t-1)^2/(2U^2), while the mean-value theorem gives
|log t|<=|t-1|/L. Since E_c(rho_n-1)=0, it follows that

    K_n=E_c[rho_n-1-log rho_n]
       >=[alpha*L^2/(2U^2)]*||log rho_n||^2.

Let Pi denote Euclidean centering and v_n=Pi log R_n. The literal
recurrence in (7) has v_(n+1)-v_n=-Pi log rho_n. Therefore (10)
implies sum_(n>=3)||v_(n+1)-v_n||^2<infinity, with its explicit
constant obtained by multiplying (10) by 2U^2/(alpha*L^2).
The finitely many earlier terms are finite for each positive pair.

## 5. Exact original scope and the remaining mixed-clock obligation

The reserve holds for all finite positive weights, all b>=0 and
all positive starting pairs of the stated H. In one label rho=1,
every K and centered force is zero, so all finiteness conclusions
are immediate without using alpha<1. At b=0, B0=1 and the tail
allowance (10) is zero, consistently with the constant-direction
ordinary response after the honest produced prefix.

For the SAME original matrix scaling with ANY C>0, mu_n above is
the original intermediate column marginal divided by C. Thus K_n
is precisely KL(c||mu_n), or C*K_n for the corresponding equal-mass
unnormalized relative entropy. No original input, auxiliary or target
has been replaced. The existing arbitrary row/column gauge clients
retain this conclusion by their exact BOTH-seed conjugacy; their
intermediate probability couplings are identical after cancellation.

This is a new cumulative bound for an already globally convergent
family, not a claim of convergence for arbitrary three clocks. In
particular the entropy rho(P) in a positive partition mixture cannot
be replaced by this complete-mean kernel's entropy. Its mixed trace
and nonlinear marginal interaction remain unpaid. No signed general
logmean transport, actual component trajectory, specialized Lean,
new global family, solver result or frozen-source edit is claimed.
