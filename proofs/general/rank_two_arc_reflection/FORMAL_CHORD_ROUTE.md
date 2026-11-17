# Complete formal route for every positive matrix of rank at most two

Agent3, 2026-11-16 UTC. This is the full before-implementation route for
the [rank-two chord theorem](CHORD_GLOBAL_CONVERGENCE.md), including the
[exact mixed-row binding](CHORD_BINDING_ROUTE.md). The final theorem will
quantify over the original positive matrix and its ordinary
`Matrix.rank ≤ 2`; it will not assume a supplied factorization or a
convergent scalar history. All eighty-five files in the completed
[two-row closure](../../../results/2xn/global_arc_reflection/CHORD_LEAN_SOURCE_MANIFEST.json)
remain byte unchanged.

## 1. Exact final statement and the degenerate branch

For arbitrary finite nonempty row and column types I,J, let
K : Matrix I J Real, r : I -> Real, and c,v : J -> Real. Assume

    K_ij>0, r_i>0, c_j>0, v_j>0,
    sum_i r_i = sum_j c_j, and Matrix.rank K <= 2.

The final conclusion is existence of positive a_i,b_j such that the
matrix component of the SAME original iteration

    (bdrsStep r c)^[n] (K,v)

converges to a_i K_ij b_j, whose row sums are the original r and whose
column sums are the original c. The common marginal total need not be
one. No rate, balance, contrast, periodicity, support-count, basin,
velocity, energy-budget, or separate scalar-limit premise is present.

Choose an actual column j0. If all normalized rows
N_ij=K_ij/K_i,j0 are equal, then K_ij=s_i d_j with s_i=K_i,j0>0
and d_j=N_i0,j>0. The positive rank-one result can be reused from
`GroupedColumns.rankOne_bdrs_converges` (or its short normalized-column
proof copied under a new name). Its unconditional same-input conclusion
already includes a single row, a single column and arbitrary equal
positive totals. This branch is selected by equality of normalized
rows; no unproved characterization of nonnegative rank is used.

## 2. Derive attained positive endpoint factors from Matrix.rank <= 2

In the other branch choose an actual column j1 for which
t_i=N_i,j1 is nonconstant. Choose actual indices p,q attaining the
finite minimum and maximum of t. Thus

    0<t_p<t_q, and t_p<=t_i<=t_q for every i.

The normalized matrix N is the left diagonal multiple
diag(1/K_i,j0) K, so its ordinary rank is at most two. Every actual
three-by-three submatrix has determinant zero: `rank_submatrix_le`+bounds its rank by two, whereas `rank_of_det_ne_zero` would make its
rank three. The submatrix maps may repeat rows or columns, so this
argument also covers small shapes without a cardinality assumption.
Apply it to rows p,q,i and columns j0,j1,j. Since N_i,j0=1,
the explicit determinant expansion gives

    (t_q-t_p)*(N_ij-N_pj)=(t_i-t_p)*(N_qj-N_pj).

Set theta_i=(t_i-t_p)/(t_q-t_p), s_i=K_i,j0, and

    d_j=N_pj, k_j=N_qj/N_pj,
    A_i=s_i*(1-theta_i), B_i=s_i*theta_i.

All d,k are positive; A,B are nonnegative; A_i+B_i=s_i>0; and

    K_ij=d_j*(A_i+B_i*k_j).

The indices p,q are attained pure-A and pure-B rows, respectively.
Also k_j0=1 and k_j1=t_q/t_p>1, so k is genuinely nonconstant.
This proves the required positive two-generator factorization from
the original rank bound, using only three-by-three determinants,
finite extrema and positive divisions. No positive factorization is
left as a hypothesis of the final theorem.

Choose actual column indices attaining l=min k_j and b=max k_j, put
Delta=b-l>0, and beta_j=(k_j-l)/Delta. Normalize ONLY the column
weights for the geometric model, cp_j=c_j/C with C=sum_j c_j>0.
This constructs the already verified `GlobalArc.Model J` with positive
weights of mass one and attained beta=0,1. The original r,c and K
remain unchanged in every original-step statement.

## 3. The same finite mixed-row response and its uniform derivative bound

For m>0 define the actual finite sums

    U(m)=sum_i r_i*A_i/(A_i+B_i*m),
    V(m)=sum_i r_i*B_i/(A_i+B_i*m), Phi(m)=V(m)/U(m).

All row denominators are positive. The attained pure rows imply U,V>0.
For z in (0,1), m=l+Delta*z, define

    a_i=A_i+l*B_i>0, lambda_i=Delta*B_i/a_i,
    L=Delta/l, H(z)=sum_i r_i/(1+lambda_i*z),
    J(z)=sum_i r_i*(1+lambda_i)/(1+lambda_i*z),
    response(z)=log(J(z)/H(z)).

Here 0<=lambda_i<=L, with actual positive-mass rows attaining 0,L.
Finite cancellation proves H=U+lV, J=U+bV, hence

    response(z)=log[(1+b*Phi(m))/(1+l*Phi(m))].

Use the positive probabilities

    alpha_i=r_i/[(1+lambda_i*z)*H],
    gamma_i=r_i*(1+lambda_i)/[(1+lambda_i*z)*J],
    u_i=lambda_i/(1+lambda_i*z).

Both have mass one even when sum r is not one. Differentiate the
literal finite sums and logarithms to obtain

    response'(z)=-(E_gamma u-E_alpha u),
    chi(z)=z*(1-z)*(E_gamma u-E_alpha u).

The finite pair covariance expansion is nonnegative and has a strictly
positive term from the two pure rows, so chi>0. Since
0<=u_i<=L/(1+L*z), expectation bounds and positive denominator
cross-multiplication give

    chi(z)<=z*(1-z)*L/(1+L*z)
          <=z*L/(1+L*z)<=L/(1+L)=Delta/b=:kappa<1.

Also 0<response(z)<log(b/l), directly from Phi(m)>0. This supplies a
new reusable response interface with an actual differentiable response,
positive chi bounded by kappa<1, and a positive bounded output. Such an
interface is an INTERMEDIATE theorem parameter only: the final physical
constructor discharges every field by these original finite row sums.
The old pure-two-row `RowParameters` response is not substituted for
Phi and no same-map identity is assumed.

## 4. Generic diagonal geometry from that response

For the SAME column model P, define

    S(w)=response(P.meanW(w)), D(q)=h(S(h_inverse(q))).

The already proved mean-odds derivative is positive and at most one.
Thus S'(w)=chi(meanW(w))*meanOddsSlope(w) lies in (0,kappa].
Consequently w-S(w) is strictly increasing, with derivative at least
1-kappa, and S is bounded in (0,log(b/l)). IVT gives its unique fixed
point w_star, with the strict restoring signs. Conjugation by the
already derived onto-real arc h gives an increasing differentiable D,
one restoring fixed point q_star, and open order-connected actual
range Jarc=range D. Define its inverse with the frozen
`MonotoneRangeInverse` construction, only using inverse identities and
continuity ON Jarc.

The actual derivative is

    D'(q)=chi(meanW(w))*speed(w)*speed(S(w))
                   /[p(w)*(1-p(w))], w=h_inverse(q).

Multiplication by the SAME actual tangent correlation cancels both arc
speeds. The existing finite covariance bound supplies, globally,

    0<D'(q), D'(q)*Kcurve(q,D(q))<=chi(meanW(w))<=kappa<1.

This is a coupled derivative bound, not an assumption that D contracts
in arc length. The unchanged actual matching reflection E satisfies
E(q,q)=q, -1<=partial_r E<0, finite attenuation theta in [0,1], and
-partial_r E(q,r)<=Kcurve(E(q,r),r). These depend only on P and are
reused literally, including the finite-measure TP2 theorem.

## 5. Reusable chord work and compact convergence, preserving old sources

Create NEW generic response/diagonal/chord modules under
`lean/general/rank_two_arc_reflection`. They reuse the frozen actual
curve, finite chord calculus, reflection and TP2 lemmas, and generalize
the response-dependent portions of the completed two-row proof without
editing any old file. An explicit semantic comparison will record the
replacement of pure RowParameters by the derived mixed response.

On the true range Jarc define

    g(s)=Proj(s,D_inverse(s);s), V(q)=integral_qstar^q g(s) ds,
    Energy(q,r)=V(q)+sum_j cp_j*(X_j(q)-X_j(r))^2/2.

The force is the NEW matching projected-chord force, not the older
inverse displacement. Kernel positivity gives the restoring sign and
positive potential. The exact endpoint derivative of Energy(s,q) is
Proj(q,D_inverse(s);s).

For U=E(q,r), s=D(U), the TP2 argument transports BOTH derivative
bounds and gives, in either ordered orientation,

    D'(U)*(-partial_r E(q,r))*Kcurve(z,s)<=kappa*Kcurve(z,r).

Integrating and comparing chord lengths gives strict nonturn speed
loss. The identical inverse-order argument pays every turn and rest.
Finite speed integration from zero or the IVT threshold s=q proves
strict Energy(D(E(q,r)),q)<Energy(q,r) at EVERY nonfixed pair with
current q in Jarc. The negative-velocity argument reverses both
coordinate orders, with no physical reciprocal-symmetry assumption.

Energy and the pair map are continuous on the Jarc-by-Jarc SUBTYPE.
The frozen generic strict-compact-descent theorem then implies whole
pair-history convergence on any derived compact tail. No global
continuity of a zero-safe inverse outside its range is asserted; no
chosen trajectory, period bound or aperiodicity premise is required.

## 6. Derive the mixed physical absorber and scalar limit

The exact physical scalar transition is

    F(x,y)=Phi[(sum_j c_j*k_j*(1+k_j*y)/(1+k_j*x)^2)
                       /(sum_j c_j*(1+k_j*y)/(1+k_j*x)^2)].

The positive finite mean is strictly between l and b. The decreasing
Phi gives the actual positive closed output interval
I=[Phi(b),Phi(l)]. Continuity on I-by-I gives a compact image I0
contained in its open interior. In particular I is nonempty, and the
two-step image compactness is DERIVED from the actual finite physical
map, rather than assumed for the scalar history.

The physical chart is w(x)=log[(1+b*x)/(1+l*x)], followed by q=h(w).
Common positive profile and mass factors cancel exactly; the actual
mean-match identity proves

    physicalArc(F(x,y))=D(E(physicalArc(x),physicalArc(y))).

After the explicit four-scalar-step prefix, every arc pair lies in the
compact image of I-by-I, contained in Jarc-by-Jarc. Apply Section 5 to
the entire history. Define the positive fixed raw scalar by

    x_star=Phi(l+Delta*P.meanW(w_star)).

The response fixed equation identifies its physical arc with q_star.
The chart inverse t/(Delta-l*t) is continuous at this positive fixed
point, so every positive actual mixed scalar history converges to
x_star. This proof derives its limit and all domain/prefix statements;
there is no separate scalar-convergence or budget hypothesis.

## 7. Exact original cumulative history, positive gauge and final R1

Use the frozen `original_has_recurrence` for the SAME original (K,v):
Q0=1/v, Q1=1, Q_(n+2)=S_K(Q_(n+1)^2/Q_n), with all Q positive and
seed K Q=(K,v). Let Khat_ij=A_i+B_i*k_j. The exact column gauge is

    S_K(z)_j=S_Khat(d*z)_j/d_j.

For every positive w, let W=sum_j w_j and m=sum_j k_j*w_j/W. Direct
finite cancellation, retaining its common scale, proves

    S_Khat(w)_j=(W/U(m))*c_j/(1+k_j*Phi(m)).

Define x_n=Phi(mean_k(d*extrap(Q,n))). Then all x_n>0 and

    Q_(n+2),j=s_n*c_j/[d_j*(1+k_j*x_n)], s_n>0.

The next extrapolated input contains the positive common factor
s_(n+1)^2/s_n, which cancels from the mean. Thus the LITERAL SAME
x_n satisfies the recurrence of Section 6, after the two actual
profile outputs. Neither x_n nor Phi is identified with a ratio of
two chosen physical rows in the mixed-row case.

From x_n->x_star obtain convergence of normalized original Q_(n+2)
to the normalized positive profile

    u_j=[c_j/(d_j*(1+k_j*x_star))]
                          /[c_j0/(d_j0*(1+k_j0*x_star))].

Remove the finite prefix and apply the already kernel-checked
`ProjectiveReduction.R1_original` directly to ORIGINAL K,r,c,Q.
The equality of original marginal totals forces its projective
multiplier to one and supplies both original prescribed marginals.
Its `scaledOutput` is a positive diagonal row/column scaling of the
SAME K. This avoids needing a second fixed-profile normalization
theorem U(m_star)=W in the formal completion; that identity remains
consistent with, and is implied by, the reviewed analytic calculation.
The original auxiliary start is exactly v throughout.

## 8. Verification and limits of the planned claim

Each new result receives a source/semantic audit, exact dependency
closure and byte manifest, canonical isolated rebuild and axiom lists.
The new final scope must include the attained factorization theorem
from Section 2 as a dependency and the original unconditional top from
Section 7. A supplied-factor convergence theorem is only an intermediate.

All current eighty-five frozen pins, existing two-row/balanced/aligned
packages, solver inputs and runtime records remain unchanged. The
existing six-file mixed-row finite binder checks algebra/gauges only;
it is not substituted for any universal Lean proof. No new solver,
search, numerical calibration or README edit is part of this task.

The intended new final result covers every positive finite matrix of
ordinary rank at most two, including its low-rank portions in 3xn and
mx3. It does not prove convergence for ordinary rank at least three,
give a uniform global rate, or assert convergence of the literal
auxiliary/cumulative scaling representatives.
