# A strict physical biased tropical six-cycle witness query

Agent2, 2026-11-16 UTC. Complete derivation before a query builder,
solver invocation or concrete witness. This is one constructive
sufficient-family query for the actual positive three-by-three
algorithm. No feasible orbit, solver answer or counterexample is
asserted here.

The physical limit and its strict C1 transfer are proved in
[the biased-limit note](../../general/biased_tropical_limit/PROOF.md)
and [its C1 companion](../../general/biased_tropical_limit/C1_STRICT_BRANCHES.md).
This note fixes the precise phase, branch, gauge, attraction and
original-start conventions for one QF_LRA witness request.

## 1. The same physical kernel, targets and anchored recurrence

All indices i,j,h lie in {0,1,2}; time t is taken modulo 6. For real
arrays a_ij,rho_i,gamma_j and L>0 define

    K_L,ij=exp(L*a_ij),
    r_L,i=exp(L*rho_i)/sum_i exp(L*rho_i),
    c_L,j=exp(L*gamma_j)/sum_j exp(L*gamma_j).

Both positive target totals are one. The exact ordinary column map is

    S_L(Q)=c_L/[K_L^T(r_L/(K_L Q))].                    (1)

Use one fixed last-coordinate gauge

    pi(z)=(z_0-z_2,z_1-z_2,0).

Identify its range with R^2 with the maximum norm, and set

    d_L(z)=pi[log S_L(exp(L*z))/L],
    M_i(z)=max_h(a_ih+z_h),
    D_infty,j(z)=gamma_j+min_i[M_i(z)-a_ij-rho_i],
    d_infty=pi D_infty.                                (2)

On input, z_2=0. Positive homogeneity makes these definitions
independent of an input common scalar. The actual projective pair map is

    F_L(x,y)=(d_L(2*x-y),x),
    F_infty(x,y)=(d_infty(2*x-y),x).                   (3)

Here x is current and y is previous. A proposed cyclic direction word
q_t=(q_t0,q_t1,0) must therefore satisfy

    z_t=2*q_t-q_(t-1),
    q_(t+1),j=D_infty,j(z_t)-D_infty,2(z_t), j=0,1.    (4)

The full output D_infty,2 is free. Neither D_infty,2=0 nor literal
periodicity of unnormalized cumulative factors is a valid extra
equation. The scalar removed in (4) must remain available.

## 2. Permissible gauges and a normalized strict margin

Multiplying any row of K_L by a positive constant cancels from (1).
Correspondingly, replacing a_ij by a_ij-b_i subtracts b_i from M_i
and changes neither M_i-a_ij nor any physical branch gap. We may set

    a_i2=0 for every i.                                (5)

For any c=(c_0,c_1,0), the column change a'_ij=a_ij+c_j obeys

    D_infty,a'(z-c)=D_infty,a(z)-c,
    S_(K_L diag exp(Lc))(Q)
        =diag exp(-Lc)*S_K_L(diag exp(Lc)*Q).           (6)

The first identity follows by canceling c inside each row maximum;
the second follows by substituting into (1). Thus replacing every
q_t by q_t-c preserves all strict branches and the projective
recurrence. Taking c=q_1 allows

    q_1=(0,0,0).                                      (7)

Equations (5),(7) are compatible: the row change can follow the column
change. No further first-row or first-column normalization is imposed.

Subtracting a common constant from all rho_i or from all gamma_j
changes D_infty by a common scalar only. We impose max rho=max gamma=0,
encoded by nonpositive coordinates and an attained zero in each list.
These normalizations retain unequal positive physical target masses.

All limiting formulas, recurrence equations and branch/separation gaps
are positively homogeneous in a,rho,gamma,q and their intermediate
values. Consequently any word with finitely many strictly positive
required gaps can be scaled so that their common lower bound is 1.
The query below uses that rational margin. It introduces no upper box.

## 3. Every selected branch is tied to the same physical data

Introduce real intermediate variables m_ti and d_tj. For each (t,i)
choose a Boolean selector H_tih, and for each (t,j) choose O_tji.
Require at least one selector in each of these groups. A selected
inner branch means exactly

    H_tih => m_ti=a_ih+z_th,
              a_ih+z_th >= a_ik+z_tk+1 for k!=h.       (8)

A selected outer branch means exactly

    O_tji => d_tj=gamma_j+m_ti-a_ij-rho_i,
              m_ti-a_ij-rho_i+1
                  <=m_tk-a_kj-rho_k for k!=i.         (9)

Two selectors in the same group cannot both hold, since their gap
inequalities would give 0>=2. Hence at-least-one already gives a unique
inner maximizer and a unique outer minimizer. Every m and d is the
actual value in (2); these are not free switching matrices. Complete
the cyclic recurrence with

    q_(t+1),0=d_t0-d_t2,
    q_(t+1),1=d_t1-d_t2.                              (10)

All expressions in (8)--(10) are affine in the unknowns. The variables
z_t are merely affine abbreviations, not products or extra unknowns.
Finite disjunctions and Boolean implications are the ordinary Boolean
structure of QF_LRA; no integer-valued selector variables are needed.

For a useful exact postcheck, define

    delta_tj=d_tj-z_tj-gamma_j.

If column j selects row i and row i selects h!=j, its positive row
gap gives delta_tj>-rho_i>=delta_th. Thus every nontrivial copying
edge j->h strictly decreases this same delta list. In particular a
directed two- or three-cycle of copying edges cannot be physical.
This is a consequence of (8),(9), not an assumed surrogate dynamics.

## 4. Least-period and genuine rank-three sufficient guards

For every 0<=s<t<6 require the direction-separation clause

    q_s0-q_t0>=1 OR q_t0-q_s0>=1 OR
    q_s1-q_t1>=1 OR q_t1-q_s1>=1.                    (11)

It gives six distinct directions, hence least period six for any
cyclic solution of (10). This is a sufficient restriction on the
witness request; a least-period pair orbit can in general have some
repeated current directions, so no completeness claim is made.

Also require the identity permutation to be uniquely dominant in the
limiting determinant, with the same normalized margin:

    sum_i a_ii >= sum_i a_i,tau(i)+1
       for every nonidentity permutation tau of {0,1,2}.              (12)

A unique dominant permutation can be made the identity by relabeling
rows; this does not change the dynamics. Row and column gauges add the
same number to every permutation sum, so they preserve (12). Uniqueness
itself is a deliberate sufficient-family restriction.

The finite physical determinant satisfies

    |det K_L| >= exp(L*sum_i a_ii)*(1-5*exp(-L)).        (13)

Indeed the identity term has coefficient +1, and each of the five
remaining terms has absolute ratio at most exp(-L). Hence K_L has
ordinary rank three whenever 5*exp(-L)<1. Strict positivity of its
entries holds for every L, independently of this rank estimate.

## 5. Two consecutive actual flat stages give a zero return

On a strict phase cell, let k_tj be the inner winner of the outer
row selected by output j. The full limiting derivative copies that
coordinate: P_t,jh=1 if h=k_tj and zero otherwise. In the anchored
two-coordinate chart its derivative B_t has rows

    e_(k_tj)-e_(k_t2), restricted to coordinates 0,1,
       for j=0,1.                                    (14)

Thus B_t is zero exactly when all three outputs copy the same input
coordinate. Impose this only at phases t=0 and t=1, by the finite
Boolean clause

    OR_h AND_(j=0,1,2) OR_i (O_tji AND H_tih).          (15)

The selectors remain subject to all physical branch constraints
(8),(9). Clause (15) does not insert an independently chosen zero
matrix into an otherwise infeasible word.

For the pair convention (3), its strict-cell derivative is the integer
four-by-four matrix

    J_t = [[2*B_t,-B_t],[I_2,0]].                      (16)

At a zero stage this equals N=[[0,0],[I_2,0]], and N^2=0. Base the return
at P_0=(q_0,q_5), immediately before phases 0 and 1. Then

    D(F_infty^6)(P_0)=J_5*...*J_0=0.                  (17)

There is a neighborhood of P_0 on which every phase has the same strict
selectors. The first flat stage sends its current direction exactly to
q_1; the second sends its current direction exactly to q_2. After two
steps the entire pair is therefore P_2=(q_2,q_1), independent of the
starting pair in that neighborhood. The limiting six-return is exactly
the constant P_0 there. In particular its early prefix deviations are
at most the starting radius, then zero; a large generic 6^k bound is
not used to justify preservation of those leading prefixes.

For comparison, an arbitrary strict branch word also has an integer
return matrix W. If its spectral radius is strictly below one, its
characteristic polynomial must be a pure power of t: after removing
zero roots, a nonempty set of roots would have absolute product below
one, whereas their product up to sign is a nonzero integer. The
characteristic-polynomial identity then gives W^4=0. Conversely
W^4=0 implies spectral radius zero. This is an exact nilpotence
postcheck, not a floating-point eigenvalue test. The present query
uses the stronger transparent condition W=0 from (15).

## 6. The complete one-query specification and its limited scope

After substituting (5),(7), the real unknowns are

    a_i0,a_i1: 6;
    rho_i,gamma_j: 6;
    q_t0,q_t1 for t!=1: 10;
    m_ti: 18;
    d_tj: 18.

There are 58 real unknowns and 108 Boolean selectors (54 H and 54 O).
The exact formula consists only of the following clauses:

1. rho_i<=0, gamma_j<=0, OR_i rho_i=0, OR_j gamma_j=0;
2. the 36 at-least-one branch groups and all implications (8),(9);
3. all 12 cyclic equations (10), with q_1=0 substituted;
4. all 15 separation clauses (11);
5. the five dominant-permutation inequalities (12);
6. the two physical flat-stage clauses (15).

This is QF_LRA over rational coefficients. It has no exponentials,
logarithms, unknown products, matrix powers or spectral constraints.
Derived expressions or alternative Boolean factoring can change a
builder's assertion count; the eventual actual AST and input must be
audited against these literal clauses before any check.

The formula is equivalent to a normalized, separated physical limiting
six-word with the two chosen flat stages and the leading determinant
guard. A rational SAT model must be replayed by exact rational
arithmetic against every branch equation, every gap and every cyclic
and guard clause, not merely its asserted Boolean choices. Reconstruct
each integer B_t,J_t and their return product as a separate exact
check. A checked model supplies the hypotheses of Sections 7--8.

An UNSAT result, even if independently certified, would only exclude
this constructive sufficient family. It would not exclude all strict
limiting six-cycles, finite-L cycles, other periods or aperiodic
nonconvergence. This is one positive-witness request, not a period
exclusion program. No objective or additional query is authorized by
this mathematical specification.

## 7. Finite-L continuation, with the itinerary proved first

Suppose an exact rational model of Section 6 is supplied. All its
strict gaps are at least one. Choose a small closed maximum-norm ball
B around P_0 whose limiting prefixes stay in the same cells, with
gaps uniformly at least 2*delta for some delta>0. This is possible by
continuity and the two-flat-prefix observation in Section 5.

The uniform global projective approximation in the biased-limit note
first proves that every actual finite-L prefix from B remains in
these strict cells for all sufficiently large L. This finite-prefix
step precedes composition of the strict C1 estimates. With
epsilon=exp(-L*delta), those estimates in the three-by-three case are

    ||d_L-d_infty||_infty<=4*epsilon/L,
    ||D d_L-D d_infty||_infty<=32*epsilon.              (18)

Actual and limiting pair derivatives have induced maximum norm at
most 6, and their difference has norm at most 96*epsilon. Expanding
the product difference over six factors yields

    ||D F_L^6-0||_infty
        <=6*6^5*96*epsilon.                            (19)

The actual return-value error is uniformly small as well. Hence, for
all sufficiently large L, F_L^6 sends B into the concentric ball of
half the radius and has Lipschitz constant at most 1/2 on B. Elementary
contraction iteration gives a unique fixed pair P_L in B, locally
attracting under the six-return, with P_L->P_0 as L grows. Its six
intermediate phases converge to the proposed limiting phases. Clause
(11) consequently makes them distinct for large L; its least period
is exactly six.

This is a continuation of the actual smooth positive finite-L map
(1), with the same a,rho,gamma as the model. It is not a perturbation of
an arbitrary selector word. The full prefix, separation and rank
constants, replacing that existential neighborhood choice, are proved
in the separate
[effective-threshold companion](../../general/biased_tropical_limit/EFFECTIVE_THRESHOLD.md).
For the normalized query here, substitute

    p=6, eta=eta_rank=1, delta=1/2,
    r=1/(24*6^6), A=4, B=96, S=(6^6-1)/5=9331.

Clause (11) gives its separation parameter at least one. The radius
also satisfies r<=1/[4*(6^6+1)], as required there. Thus the explicit
sufficient conditions, in addition to u=exp L>=2, are

    u^(1/2)>=16*S/r,
    u^(1/2)>=192*6*6^5,
    u>=10.                                           (20)

They give the actual return self-map and Lipschitz factor at most one
half, retain least period six, and make the physical rank three. This
is a substitution into that general proof, not a new numerical
calibration. No particular model or finite u is claimed here.

Rational physical data can be retained without assuming rational
coordinates of the continued cycle. Let N>=1 clear all denominators
of a,rho,gamma,q in the exact model and of delta=1/2. Along

    L=N*B_integer*log 2, B_integer a positive integer,  (21)

all entries exp(L*a_ij), exp(L*rho_i), exp(L*gamma_j), and
exp(L*q_tj) are rational powers of 2 with integer exponents. The
normalized r_L,c_L are positive rational vectors. Taking B_integer
sufficiently large meets all preceding continuation, separation and
rank requirements. A concrete finite choice still requires its exact
margin checks; the existence argument does not certify an arbitrarily
chosen finite contrast.

## 8. Original rational seed, scalar lift and matrix nonconvergence

The return base above is P_0=(q_0,q_5). To start at this exact rational
center, rather than at the unknown continued cycle point,
put Qcur=exp(L*q_0), Qprev=exp(L*q_5) and choose

    M_initial=K_L diag(Qcur),
    v_initial=Qcur/Qprev.                             (22)

The literal original cumulative vectors are 1/v_initial and 1.
Multiplication by Qcur, using the column conjugacy (6), converts them
to K_L-based previous Qprev and current Qcur. Hence the actual pair
starts exactly at P_0, inside the return ball. Conditions (20) prove
that its six-returns converge to P_L. Equation (21) makes every entry
in (22) and both prescribed marginals positive rational. The diagonal
column gauge preserves rank three and all six matrix limits.

There is also a valid start retaining K_L itself as the original
matrix, at the price of a separate finite-prefix entry check. In the
query gauge q_1=0, take

    M_initial=K_L, v_initial=exp(-L*q_0).              (23)

Now the original seeds are Q_0=exp(L*q_0), Q_1=1, so the anchored
pair is P_1=(q_1,q_0), not the return base P_0. Five limiting steps
send P_1 to P_0. Uniform finite-horizon convergence therefore sends
F_L^5(P_1) into B for sufficiently large L, after which the return
contraction applies. This is another rational basin start along (21).
The center thresholds (20) alone are not asserted to cover that
additional five-step entry; (22) already supplies the effective
original realization without any such extra obligation.

If an exactly periodic projective history from the first pair is
desired instead, let q_t^L be the continued six-cycle representatives
with last coordinate zero. Use

    M_initial=K_L diag exp(L*q_1^L),
    v_initial=exp(L*(q_1^L-q_0^L)).                    (24)

The column conjugacy (6) makes the K_L-based initial cumulative
directions q_0^L,q_1^L. This construction has positive real data;
rationality of q_t^L or of (24) is not claimed. It is unnecessary for
the rational center start (22).

In these constructions literal cumulative factors need not be periodic.
If p_t=exp(L*q_t^L), the actual directional equations have positive
scalars lambda_t defined by

    S_L(p_t^2/p_(t-1))=lambda_t*p_(t+1).

The true factors Q_t=s_t*p_t obey

    s_(t+1)=lambda_t*s_t^2/s_(t-1).                    (25)

Every s_t is positive, with no product-one or periodic-scalar condition.
Homogeneity proves (25) directly. It retains any genuine auxiliary or
cumulative scalar drift instead of removing an actual orbit.

Finally, for an extrapolated cumulative direction w the exact original
next matrix is the continuous scale-invariant map

    M(w)=diag(r_L/(K_L*w))*K_L*diag(S_L(w)).             (26)

This is the established original-factor cancellation, not a transposed
algorithm. Along a continued projective cycle its column factor in
(26) has direction p_(t+1). Distinct such directions give distinct
matrices: equality of diag(a)K_L diag(b) and diag(a')K_L diag(b') with
strictly positive K_L forces b/b' to be constant by canceling any fixed
row. The six limiting matrices in (26) are therefore distinct. The
original matrix history from (22), or eventually from (23), has six
distinct subsequential limits; from (24) its matrix tail is exactly
periodic. Either would prove nonconvergence once a concrete witnessed
model and the required
finite-L/original certification have actually been supplied.

The present note supplies only that conditional implication and the
precise proposed query. It supplies no model, finite-L certificate,
solver result, formal Lean closure or positive-matrix counterexample.
