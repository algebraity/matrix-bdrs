# Exact projective row work and transport of the two reversible measures

Agent4, 2026-11-16 UTC. Complete before-use finite-dimensional
companion to the [two-metric derivation](PROOF.md), directed toward
three rows or three columns. It gives an exact nonlinear work law
and the remaining global inequality, not a proof of that inequality.
No period series, solver condition or general-shape reduction is added.

## 1. Two convex barriers of the same physical kernel

Fix a strictly positive finite nonempty m-by-n matrix K and strictly
positive marginals r,c with the SAME total R>0. For a>0 define

    La=K^T a,
    Phi(a)=-sum_j c_j log La_j,
    psi(a)=-sum_i r_i log a_i,
    U(a)=psi(a)-Phi(a).

Both barriers are smooth and convex on the positive cone. Their
gradients and Hessians are

    grad Phi(a)=-K(c/La),
    B(a)=Hess Phi(a)=K diag(c/La^2) K^T,
    grad psi(a)=-r/a,
    Hess psi(a)=diag(r/a^2).                       (1)

B is positive semidefinite and strictly positive entrywise; its
kernel is ker K^T. The second Hessian is positive definite. The
identity B(a)a=K(c/La) gives grad Phi(a)=-B(a)a.
Equal totals imply U(lambda a)=U(a) for every lambda>0.

For any differentiable convex F put

    D_F(v,u)=F(v)-F(u)-grad F(u) dot(v-u).

Writing ell(q)=q-1-log q>=0, the two divergences needed below are

    D_psi(a,h)=sum_i r_i ell(a_i/h_i),
    D_Phi(h,a)=sum_j c_j ell((K^T h)_j/La_j).       (2)

They are nonnegative. D_psi(a,h)=0 forces a=h; D_Phi need not
separate different vectors when K has a nontrivial left nullspace.
No positive definiteness of B is assumed.

## 2. The actual row update is a gradient Taylor extrapolation

For an arbitrary positive current a and previous b put

    h=H(a,b)=r/[B(a)b].

This is exactly the accepted physical row recurrence. It gives

    grad psi(h)=-B(a)b
       =grad Phi(a)+B(a)(a-b).                    (3)

Thus the extrapolation is of the gradient of the SAME Phi and
uses its actual Hessian at a. It is not an ordinary BDRS update
for K^T or a changed reference kernel.

An exact Bregman expansion now gives

    U(h)-U(a)
      =(a-b)^T B(a)(h-a)
                     -D_psi(a,h)-D_Phi(h,a).      (4)

To verify this, write the U difference as

    grad U(a) dot(h-a)+D_psi(h,a)-D_Phi(h,a).

Equation(3) implies
grad U(a)=grad psi(a)-grad psi(h)+B(a)(a-b).
The first two terms paired with h-a are
-D_psi(h,a)-D_psi(a,h). Cancelling D_psi(h,a) proves(4).

Equivalently, the exact cross-work in(4) is the finite sum

    sum_j c_j [(La_j-Lb_j)((K^T h)_j-La_j)/La_j^2].

Its sign is not asserted. Convexity of each barrier does not by
itself pay this inertial cross-work.

## 3. Fix the scalar gauge before summing dissipation

Literal row factors can change by harmless common scalar factors
even when the actual matrix is fixed. It would therefore be wrong
to demand a finite sum of an arbitrarily gauged D_psi(a,h).
There is a canonical per-step gauge that removes this problem.

For any representatives a,b>0 let

    S=a^T B(a)b>0,
    b_hat=(R/S)b,
    h_hat=H(a,b_hat)=(S/R)H(a,b).                 (5)

The new h_hat has the SAME next direction as h, and exactly

    sum_i r_i a_i/h_hat_i=R.                     (6)

For fixed a,h the divergence under an output rescaling is

    D_psi(a,lambda h)
      =S_h/lambda-R+R log lambda
                              -sum_i r_i log(a_i/h_i),
    S_h=sum_i r_i a_i/h_i.

Its derivative has the sign of R lambda-S_h, so its unique minimum
occurs at lambda=S_h/R. This proves the explicit projective
dissipation formula

    Dbar_psi([a],[h])
      =min_(lambda>0)D_psi(a,lambda h)
      =R log(S_h/R)-sum_i r_i log(a_i/h_i)>=0.    (7)

The last inequality is weighted logarithmic Jensen, or follows
from(2) at the minimizer. Equality holds exactly when a and h
have the same direction. Since S_h=a^T B(a)b for h=H(a,b),
equation(5) is precisely this minimizing output normalization.

Define the following quantities for the projective pair:

    W([a],[b])=(a-b_hat)^T B(a)(h_hat-a),
    D([a],[b])=Dbar_psi([a],[h_hat])+D_Phi(h_hat,a).

They are well-defined on the TWO input directions. Indeed if
a is multiplied by s and b by t, S is multiplied by t/s,
b_hat is multiplied by s, h_hat by s and B(a) by s^-2.
Both W and both divergences are unchanged. Applying(4) to
a,b_hat,h_hat gives the exact projective law

    U([h_hat])-U([a])=W([a],[b])-D([a],[b]),
    D>=Dbar_psi([a],[h_hat])>=0.                 (8)

This is a per-step projective normalization. It does not assert
that independently normalized representatives obey the ungauged
vector recurrence at every time. Directions and the actual output
matrices are unchanged, and(8) is independent of that choice.

There is an additional exact positive-column constraint in this
same normalization. Put p_j=Lb_hat_j/La_j and
q_j=(K^T h_hat)_j/La_j. Equations(5)-(6) and the update give

    sum_j c_j p_j=R,
    sum_j c_j p_j q_j=h_hat^T B(a)b_hat=R,
    W=sum_j c_j(q_j-1).                          (8a)

The last formula expands (1-p_j)(q_j-1) and uses the first two
equalities. Weighted logarithmic Jensen therefore also yields

    sum_j c_j p_j log q_j<=0,
    U([h_hat])-U([a])
       <=sum_j c_j(1-p_j)log q_j-Dbar_psi.       (8b)

For the second inequality use the exact equality
U(h_hat)-U(a)=sum_j c_j log q_j-Dbar_psi from(2),(6).
The signed column correlation in(8b) still has no universal
nonpositive sign; the positive weights alone do not remove it.

## 4. The reversible measures have an actual transport constraint

For an exact positive ungauged row history a_n, use

    d_n=B(a_n)a_(n-1)=r/a_(n+1).

The two unnormalized reversible measures in the preceding proof
are therefore

    piM_n=a_n*d_n=r*a_n/a_(n+1),
    piN_n=a_(n-1)*d_n=r*a_(n-1)/a_(n+1).

Consequently they satisfy the exact componentwise cocycle

    piN_n=piM_(n-1)*piM_n/r.                    (9)

Products and division here are componentwise. In particular the
products over n=l,...,N telescope as

    product_n(piM_n/r)=a_l/a_(N+1),
    product_n(piN_n/r)
                    =a_(l-1)*a_l/[a_N*a_(N+1)].

For arbitrary representatives of the actual DIRECTIONS these raw
identities may acquire common positive factors. If nuM and nuN
are the probability-normalized reversible measures, the exact
gauge-independent consequence is always

    nuN_n,i=[nuM_(n-1),i*nuM_n,i/r_i]
                  /sum_l[nuM_(n-1),l*nuM_n,l/r_l]. (10)

Thus the two metrics along an actual orbit are not independent
arbitrary reversible metrics. Equation(10) still supplies no
contraction of their product norms; their normalizing constants
and the actual vector evolution must be accounted for.

There is also an exact raw differential identity. With

    Dcur=K diag(c*Lb/La^3)K^T,

the actual positive output barrier metric satisfies

    Hess psi(h)*D_a H=2 Dcur,
    Hess psi(h)*D_b H=-B(a).                     (11)

This follows from D_a H=2 diag(r/d^2)Dcur,
D_b H=-diag(r/d^2)B and h=r/d. The right sides are symmetric
with the displayed signs. This does not identify input and
output Hessian metrics or make the full pair map self-adjoint.

## 5. A precise global budget would imply convergence

The log-coordinate potential U(exp t) is strictly convex on row
directions. Its Hessian quadratic form is

    sum_j c_j Var_(p^j(t))(v_i),
    p_i^j(t)=K_ij exp(t_i)/sum_l K_lj exp(t_l).

Every p_i^j is positive, so the expression is zero exactly for
constant v. On the hyperplane sum_i r_i t_i=0 it is positive
definite. That potential is also proper on this hyperplane: with
kappa=min_ij K_ij>0 and M=max_i t_i,

    U(exp t)>=R M+R log kappa,
    R M=sum_i r_i(M-t_i)>=r_min osc(t).

Thus it has a unique minimizing direction. Its critical equation
a_i*(K(c/La))_i=r_i is precisely positive matrix balancing, and
the balanced input matrix has both prescribed marginals.

For any actual row history after the accepted finite original
prefix, apply(8) to its directions. A sufficient global work
inequality would be finite A>=0 and epsilon>0, independent of N,
such that

    sum_(n=l)^N W_n<=A+(1-epsilon)sum_(n=l)^N D_n. (12)

If(12) held, summing(8) and using the lower bound U>=U_min would
give a uniform bound on epsilon sum D_n, hence
sum Dbar_psi([a_n],[a_(n+1)])<infinity.

The actual anchored row directions lie in the fixed compact
absorbing box proved in the [row basin companion](ROW_BASIN_AND_COVER.md).
On that box Dbar_psi is continuous and vanishes only on the
diagonal of equal directions. Compactness therefore makes the
successive projective distances tend to zero. At any subsequential
direction limit a, both input directions tend to a; continuity of
the actual pair map then makes H(a,a) proportional to a. Summing
the critical equation with equal totals makes its proportionality
constant one. The uniqueness just proved forces a to be the single
balanced direction. Compactness then gives convergence of the
whole row-direction history.

Finally the accepted actual canonical formula

    X_n=diag(a_n)K diag(c/(K^T a_n))

transfers that direction limit to convergence of the SAME original
matrix with positive factors and both prescribed marginals. No
literal auxiliary scalar convergence is inferred or needed.
This implication covers aperiodic histories as well as all periods.
The work inequality(12) is UNPROVED here.

## 6. Small-shape scope and the remaining mathematical task

For at most three actual rows or three columns, the canonical row
rank k is at most three and the intrinsic pair dimension is at most
four. Equations(8)-(12) continue to include rank deficiency: the
Phi divergence can lose coercivity, while the projective psi
divergence still separates distinct directions. The original
finite prefix and the actual canonical manifold are retained.

The exact transport constraint(10), the symmetric forms(11), and
the fixed projective work law(8) are direct structures to use in
a small-shape proof. None proves(12), global convergence, basin
entry or a successful four-dimensional cover. In larger shapes
actual positive cycles already exist, so a universal all-shape
work inequality cannot be presumed from these identities.
Any use of dimension at most four must supply a further argument;
it is not a planar Poincare--Bendixson theorem.

No periodic exclusion, new solver condition, numerical energy
claim, change of a frozen source or production process follows
from this companion. Independent implementation controls and any
specialized Lean clients are separate gates.
