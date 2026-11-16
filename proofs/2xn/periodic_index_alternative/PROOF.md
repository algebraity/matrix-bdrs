# An existential periodic-index alternative for the actual two-row map

Agent4, 2026-11-16 UTC. Complete analytic audit of Lemma C in the
human-supplied [new-ideas record](../../../results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
The argument below supplies the planar index calculation rather than
assuming that all periodic points are isolated or hyperbolic. The
new Green/winding and physical clients are not yet formalized. No live
solver query or production source is changed or authorized by this proof.

## 1. Physical map, absorbing ball and the distinguished fixed point

Use the same finite positive model and log-coordinate map

    F(x,y)=rho*(A(x)+y*B(x))/(B(x)+y*C(x)),
    (A,B,C)(x)=sum_j c_j*(1,k_j,k_j²)/(1+k_j*x)²,
    G(t,u)=(log F(exp t,exp u),t).

At least two k_j differ; the constant-ratio case is trivially constant
after its first scalar response. The [area/strip proof](../planar_invariant_set_obstruction/PROOF.md)
establishes directly that G is a real analytic embedding of R² into an
open strip, with

    0<det DG<1,
    G²(R²) contained in D,
    D=[log(rho/k_max),log(rho/k_min)]²,
    G(D) contained in D.                         (1)

No surjectivity onto R² is assumed. The physical scalar fixed point
s_star is unique: its equation is

    sum_j c_j*(k_j*s_star-rho)/(1+k_j*s_star)=0,

whose left side strictly increases from a negative to a positive limit.
Put z_star=(log s_star,log s_star). The previously derived actual
Bernoulli derivative at this point is

    DG(z_star)=A_mu=[[2mu,-mu],[1,0]], 0<mu<1.

Its eigenvalues are mu plus or minus i*sqrt(mu*(1-mu)), of modulus
sqrt(mu)<1. Therefore for every positive integer p

    det(I-DG^p(z_star))>0.                       (2)

Here DG^p is the derivative of the pth ITERATE, not entrywise powers
of a varying Jacobian; at the fixed point it equals A_mu^p.

Fix p>=2. Choose a closed Euclidean ball B centered at z_star that
contains D in its interior. H=G^p maps B into the interior of B,
by (1). Every H-fixed point lies in D, so Fix(H) is compact and away
from the boundary of B. The same observations apply to a separately
specified smooth return/symmetry map when it has these ball and
distinguished-fixed-point properties.

## 2. The finite nondegenerate index sum, with its planar proof

Let H be any C² map on a neighborhood of a closed ball B in R²,
with H(B) contained in its interior. Suppose every fixed point of H
is nondegenerate, meaning det(I-DH(q))!=0. There are finitely many:
the fixed set is compact, while differentiability gives isolation.
Indeed for L=I-DH(q) invertible, let m=min_|v|=1 |L v|>0. Close to q,

    |(Id-H)(q+h)|>=m*|h|-o(|h|)>0   for h!=0.

An infinite compact fixed set would have an accumulation point in
the fixed set, contradicting that isolation. We now prove

    sum_(H(q)=q) sign det(I-DH(q))=1.             (3)

For a nonzero planar vector v=(X,Y), define the angular one-form

    omega=(X*dY-Y*dX)/(X²+Y²).

It is closed away from zero: with P=-Y/(X²+Y²), Q=X/(X²+Y²), direct
calculation gives P_Y=Q_X=(Y²-X²)/(X²+Y²)². Its pullback by Id-H is
therefore closed off the fixed points.

Choose disjoint small circles around the finitely many fixed points,
with closed disks inside the interior of B and no other fixed points.
Green's theorem on the ball with these disks removed gives

    integral_(boundary B) (Id-H)^*omega
      =sum_q integral_(small circle at q) (Id-H)^*omega.       (4)

All boundaries in this formula are traversed counterclockwise; the
minus signs for holes have already been moved to the right side.

The outer integral is 2*pi. To see this without assuming a degree
axiom, homotope H to the constant center z_c of B by
H_s=(1-s)H+s*z_c. On boundary B, with v=q-z_c and radius R,

    v dot [q-H_s(q)]
      =R²-(1-s)*v dot [H(q)-z_c]>0.

Thus q-H_s(q) never vanishes there. The angular integral of a smooth
nonvanishing loop is unchanged during this homotopy: if V(theta,s)
is its vector and omega_theta,omega_s are the two pulled-back
coefficients, closedness gives d_s omega_theta=d_theta omega_s.
Integrating over a full period makes the latter derivative integral
zero. At s=1 the vector is q-z_c, whose angular integral is 2*pi.

Each small-circle integral equals 2*pi*sign det L_q, where
L_q=I-DH(q). Differentiability and the lower singular bound above
give a nonvanishing homotopy from (Id-H)(q+h) to L_q h on a
sufficiently small circle. For h=epsilon*(cos theta,sin theta), the
linear vector has angular coefficient

    det L_q / |L_q*(cos theta,sin theta)|².

Diagonalizing the positive symmetric matrix L_q^T*L_q reduces its
integral to sign(det L_q) times

    integral_0^(2*pi) a*b/[a²*cos²theta+b²*sin²theta] dtheta=2*pi,

where a,b>0 are the singular values. The equality follows on each
quarter-circle by t=tan theta, giving
integral_0^infinity a*b/(a²+b²*t²) dt=pi/2. Orthogonal diagonalization
does not change the full-period integral. Substituting these values
into (4) proves (3).

This derivation uses ordinary Green's theorem and elementary
differentiation/integration. It does not invoke a Lefschetz theorem,
generic perturbation, hyperbolic continuation or a surjective plane
homeomorphism. Formal binding of these analytic/topological steps
remains separate; a finite numerical check cannot verify (3).

## 3. The weak alternative needs no isolation or hyperbolicity premise

Suppose H maps B into its interior and has a distinguished fixed
point z_star with det(I-DH(z_star))>0. If H has ANY other fixed point,
then it has a fixed point q!=z_star satisfying

    det(I-DH(q))<=0.                             (5)

Proof by contradiction: if every other fixed point had strictly
positive determinant in (5), then every fixed point, including
z_star, would be nondegenerate. Their number is finite by Section2,
and each contributes +1 to (3). Equation (3) forces their number
to be one, contradicting the assumed other fixed point.

Thus a nonisolated fixed set is not an omitted exception. Any
nonisolated fixed point has det(I-DH)=0 by the same differentiable
isolation estimate; it directly meets the weak conclusion. An
isolated nonhyperbolic point with multiplier +1 also meets it. A
multiplier -1 alone does NOT make det(I-DH) vanish, and is not to
be silently counted as degenerate for fixed-point index purposes.

If every fixed point is nondegenerate and there is more than the
distinguished point, (3) additionally forces both negative-index
and positive-index fixed points distinct from z_star. This stronger
statement requires the nondegeneracy condition. When degenerate
points exist, (5) does not promise an actual saddle or a strict
inequality. The word "direct saddle" is consequently not the
unconditional conclusion.

Applying (5) to H=G^p, using (1)-(2), proves:

    If the SAME two-row physical map has a nonconstant p-periodic
    scalar word, it has SOME nonconstant p-periodic scalar word
    whose p-return monodromy M satisfies det(I-M)<=0.           (6)

The word p-periodic here allows a smaller least period dividing p
and repeated scalar phase values. The new word need not be the
original word or in the same spatial region. Physical parameters,
column masses and row ratio stay exactly the same in (6).

## 4. Multipliers, saddles and the proper-divisor caveat

For an actual periodic point, M=DG^p is a real 2-by-2 matrix with
0<det M<1, by (1) and the chain rule. If det(I-M)<=0, its real
eigenvalues can be ordered so that

    lambda_large>=1, 0<lambda_small<1.

For example its characteristic polynomial is nonpositive at one
and tends to positive infinity at positive infinity; its positive
product then locates the other root. With strict det(I-M)<0 one
has lambda_large>1, a direct saddle FOR THE p-RETURN. Equality
allows a neutral multiplier one and yields no hyperbolic saddle.
Complex eigenvalues have det(I-M)=|1-lambda|²>0 and do not meet (5).

If all fixed points of G^p are hyperbolic, sinks have index +1,
direct saddles index -1, and flip saddles index +1. Sources are
impossible because det M<1. These labels refer to G^p. At a point
whose least period is d dividing p, M is the (p/d)th power of its
least-return monodromy. A flip saddle for the least return becomes
a direct saddle for an even iterate. Therefore one cannot in
general replace "direct saddle for the p-return" by "direct saddle
of least period dividing p" without an additional argument.

For p=6 the already proved universal absence of periods two and
three makes a nonconstant six-word have least period six. For p=8,
the proved absence of periods two and four has the analogous
effect. Those separate results may remove this divisor ambiguity
where explicitly cited. They do not remove possible degeneracy.

## 5. Original-model meaning and the logical form of a proposed cut

The scalar reduction and valid-start realization bind any positive
nonconstant periodic word to the same positive physical kernel,
marginals and a valid original matrix/auxiliary start. Thus (6)
does not create a merely abstract two-step map. It still does NOT
say that any supplied periodic word individually has the sign
det(I-M)<=0. A sink or flip-saddle word can have positive sign.

For a search class that includes ALL nonconstant p-words of each
of its physical maps, (6) is an existential completeness statement:
there is some word if and only if there is some word with the
weak sign. For a restricted word, interpolation, symmetry or
parameter class, the same conclusion needs a separate closure or
symmetry-adapted argument. The original given point must not be
silently replaced while retaining an unproved restriction.

The [query applicability companion](QUERY_APPLICABILITY.md) proves
the relevant distinctions, including the complete Stieltjes model,
strict Hermite limitations and an adapted anti-four/eight argument.
No unchanged live query currently includes a newly authorized index
cut as a result of this report.

## 6. Foundations, references and remaining verification

The exact physical determinant and local matrix are already tied
to the actual finite model; the new work is the topology/area/index
client and its logical applicability. Local Mathlib has change of
variables and circle winding infrastructure, but this audit found
no ready-made planar fixed-point-index sum theorem. The Green/
homotopy/local-index proof in Section2 is therefore explicit work
still requiring Lean formalization, not an imported axiom.

Primary references were checked only for scope and comparison:
[Furi, Pera and Spadini's author manuscript](https://www.dma.unifi.it/~pera/lavori/FuPeSp-o.pdf)
states normalization, additivity and homotopy invariance, and its
regular local formula matches sign det(I-DH). Our required planar
calculation is supplied in Section2. No unverified outside theorem
is used as a production premise. A separate author-hosted paper by
[Ortega and Yu](https://www.ugr.es/~ecuadif/files/OrtegaYu.pdf)
has an analytic-embedding finiteness theorem whose hypotheses fit
G^p; that external theorem is not needed in the proof above and is
not imported before formal verification. Nonisolated sets were
handled directly in Section3 instead.

This proves an analytic existential alternative, not universal
two-row convergence, existence of any cycle, detection of all bad
orbits by forward simulation, a checked SMT assertion or a theorem
about four-dimensional three-row dynamics.
