# Area obstruction for the actual two-row planar map

Agent4, 2026-11-16 UTC. Full audit and corrected implementation of
Lemma B in the human-supplied [new-ideas record](../../../results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md).
This proof is analytic; the new topological/measure clients have not
been formalized. No production cut, solver claim or global convergence
conclusion is authorized by this document.

## 1. Actual physical map and its open image

For finite positive k_j,c_j,rho, define

    (A,B,C)(x)=sum_j c_j*(1,k_j,k_j²)/(1+k_j*x)²,
    F(x,y)=rho*(A(x)+y*B(x))/(B(x)+y*C(x)),
    f(t,u)=log F(exp t,exp u), G(t,u)=(f(t,u),t).

Mass normalization cancels from F. If all k_j coincide, F is constant;
that trivial case has no nonconstant scalar dynamics and is excluded
below. Otherwise A*C>B² at every x>0, by the strict finite weighted
variance identity. Direct differentiation gives

    det DG(t,u)=-f_u(t,u)
      =y*(A*C-B²)/[(A+y*B)*(B+y*C)] =: b(t,u),
    0<b(t,u)<1,                 x=exp t, y=exp u. (1)

The strict upper bound uses

    (A+y*B)*(B+y*C)-y*(A*C-B²)
       =A*B+2*y*B²+y²*B*C>0.

G is real analytic on the WHOLE plane and injective: its second
coordinate identifies t, and f(t,u) strictly decreases in u. It is
not asserted to map onto the plane. Its exact image is the open strip

    U={ (s,t): log[rho*B(exp t)/C(exp t)]<s
                         <log[rho*A(exp t)/B(exp t)] }.

For (s,t) in U, put x=exp t,z=exp s and

    y=(rho*A(x)-z*B(x))/(z*C(x)-rho*B(x))>0.

Then G^{-1}(s,t)=(t,log y). Both numerator and denominator are positive
by the strip inequalities, and substitution proves both inverse
identities. Thus G is a smooth diffeomorphism onto this open image.
Openness here is explicit and does not presume surjectivity onto R².

## 2. A bounded complement component maps to a whole component

Let K be any compact set satisfying G(K)=K. Let V be a nonempty
bounded connected component of R²\K. This component is open, and
its boundary is contained in K. To see the latter, a boundary point
outside K has a connected open ball disjoint from K; intersection with
V places that ball in the same component, contradicting boundaryhood.

G(V) is connected, open and bounded. It is disjoint from K: if G(v)
were in K=G(K), injectivity would give v in K. Moreover

    boundary(G(V)) is contained in G(boundary V), hence in K. (2)

Indeed a boundary point w is a limit of G(v_n), v_n in V. Compactness
of closure V gives a subsequence v_n->v in closure V and w=G(v).
If v were in V, openness of G(V) would contradict its being a boundary
point. Thus v is in boundary V. This proves (2) without any regularity
or finite-component assumption on the compact set K.

Inside the connected component W of R²\K containing G(V), the set
G(V) is both open and closed: (2) supplies relative closedness. It is
nonempty, so G(V)=W. In particular W is a bounded whole complement
component. This conclusion does not use an inverse defined outside
the open image of G.

## 3. A compact invariant set cannot surround an excluded fixed point

Let z be a fixed point of G, with z not in K. If z lay in a bounded
component V of R²\K, Section2 would give G(V) equal to the whole
component containing G(z)=z. That component is V itself, so G(V)=V.

On the compact closure of V, the continuous determinant in (1) has
a maximum q<1. Change of variables for the injective smooth map gives

    area(G(V))=integral_V det DG <=q*area(V)<area(V).

The final strict inequality holds because V is nonempty, bounded and
open, hence has positive finite Lebesgue area. This contradicts
G(V)=V. Thus every fixed point excluded from a compact invariant K
lies in its unbounded complement component. The proof covers compact
sets with arbitrary holes and boundaries, not only Jordan curves.

There is also no invariant Jordan curve C, whether or not it encloses
the particular fixed point. The bounded complementary Jordan domain
V is the UNIQUE bounded component of R²\C. Section2 therefore forces
G(V)=V, yielding the same area contradiction. Smoothness or zero area
of C is unnecessary; change of variables is applied to the open
interior. This use of the Jordan separation theorem is an explicit
topological dependency of the analytic corollary.

## 4. The compact global attracting set has zero area

Write k_min<k_max for the extremal ratios and put

    I=(log rho-log k_max, log rho-log k_min),
    D=closure(I) times closure(I).

At every positive input, the reciprocal of F/rho is a strictly
positive weighted mean of the k_j. Hence f(t,u) is in I for all
real t,u. It follows that G(D) is contained in D and G²(R²) is
contained in the interior of D. Every orbit enters D in two steps.

Set D_n=G^n(D). These are nested nonempty compact sets. On D the
continuous determinant has a uniform bound q<1. Injectivity and
change of variables imply

    area(D_n)<=q^n*area(D).

Consequently K_infinity=intersection_n D_n is compact, nonempty and
has zero area. It is invariant in BOTH directions in the sense
G(K_infinity)=K_infinity. Inclusion in one direction is immediate.
For the reverse, w in every D_(n+1)=G(D_n) has a unique G-preimage
v in D, and that same v belongs to every D_n by injectivity.

The nested compact sets approach K_infinity in distance. Otherwise
points v_n in D_n staying at least epsilon from K_infinity have a
convergent subsequence in D; its limit belongs to each D_m and gives
a contradiction. Since each orbit eventually lies in every D_n,
K_infinity attracts every initial point. Zero area does not say that
it is a single point or that every orbit converges.

## 5. Omega-limit sets and the precise limits of this obstruction

Every forward orbit has a nonempty compact omega-limit set Omega in
D, and continuity plus a predecessor-subsequence argument gives
G(Omega)=Omega. The actual fixed point has a local attracting basin,
as established independently by the existing two-row local stability
results. Therefore if a nonconvergent orbit had that fixed point in
Omega, a sufficiently close iterate would enter its attracting basin,
a contradiction. Its Omega is disjoint from the fixed point.

Section3 then says this Omega does not separate the fixed point from
infinity. It does NOT prove convergence. A finite set of periodic
points can visit four quadrants in cyclic temporal order while its
complement stays connected; crossing a line repeatedly is not the
same as topological separation by the limit set. Accordingly no
unproved assertion that every nonconvergent Omega encloses the fixed
point is used here. The one-sided/infinite-crossing argument is being
audited separately and supplies no missing separation theorem by itself.

The valid quasiperiodic exclusion is motion supported on an invariant
Jordan curve. This proof does not rule out every aperiodic compact
invariant set or every possible use of the word quasiperiodic. No
periodic-orbit exclusion follows just from area contraction.

## 6. Verification dependencies and use boundary

The explicit strip inverse and determinant identities need only finite
positive sums and elementary differentiation; they match previously
audited physical row-ratio and positive-pair-image formulas. The area
step uses change of variables for an injective differentiable map on a
measurable set. The local installed Mathlib has that statement as
`MeasureTheory.lintegral_abs_det_fderiv_eq_addHaar_image` in
`Mathlib/MeasureTheory/Function/Jacobian.lean`. A shape-specific Lean
client remains to be written; finding an existing API is not a
completed formalization.

The complement-component arguments are proved in Sections2-3; the
Jordan corollary additionally uses Jordan separation. These topology
and measure bindings are pending. This report therefore corrects and
supports the analytic part of proposed Lemma B, while authorizing no
new production solver assertion. It does not use any outside theorem
to infer global convergence of the actual algorithm.
