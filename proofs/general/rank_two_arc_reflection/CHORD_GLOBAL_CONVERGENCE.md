# Every strictly positive rank-two matrix converges

Coordinator, 2026-11-16 UTC. Complete analytic extension written before
specialized implementation. The new ingredient is a global bound for
the actual mixed-row response. It discharges the missing hypothesis in
the [rank-two reflected-input reduction](PROOF.md) and permits the
complete [matching chord-energy proof](../../2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md)
to apply without row-balance, alignment, contrast or support-count
restrictions. Specialized exact binding and complete Lean verification
are separate gates. The rank-three case is not addressed by this theorem.

## 1. The same original positive matrix and its exact scalar prefix

Let K be a strictly positive finite m-by-n matrix of ordinary rank two,
with positive prescribed row and column marginals r,c of the same total
C, and any positive original auxiliary start v. There are at least two
rows and two columns. Normalize each row at a fixed actual column j0.
The resulting row directions form a nonconstant finite subset of one
affine line. Its two attained endpoints are positive directions p,q.
Consequently, exactly as proved in the rank-two reduction, there are

    d_j=p_j>0, k_j=q_j/p_j>0,
    A_i>=0, B_i>=0, A_i+B_i>0,
    K_ij=d_j*(A_i+B_i*k_j).                              (1)

One attained row has B=0,A>0 and another has A=0,B>0. The k_j are
not all equal. Write l=min k_j>0, b=max k_j>l, Delta=b-l. These
are attained extrema, not limiting or signed physical data.

Put Khat_ij=A_i+B_i*k_j, so K=Khat diag(d). The ordinary column map

    S_K(Q)=c/[K^T(r/(KQ))]

satisfies the literal positive-gauge identity

    S_K(Q)=diag(1/d)*S_Khat(d*Q).                          (2)

For the actual cumulative-column history, Q0=1/v,Q1=1 and
Q_(n+1)=S_K(Q_n^2/Q_(n-1)). Thus Qhat_n=d*Q_n obeys the SAME
recurrence for Khat, with Qhat0=d/v,Qhat1=d. Its represented original
input Khat diag(Qhat1) is exactly K, and its auxiliary start ratio is
exactly v. This is an exact original-algorithm conjugacy.

For any positive extrapolated column vector w, let

    W=sum_j w_j, m=sum_j k_j*w_j/W,
    U(m)=sum_i r_i*A_i/(A_i+B_i*m),
    V(m)=sum_i r_i*B_i/(A_i+B_i*m), Phi(m)=V(m)/U(m).

Both U,V are positive by the attained pure endpoint rows. Direct
substitution gives

    S_Khat(w)_j=(W/U(m))*c_j/(1+k_j*Phi(m)).                (3)

Every column output therefore has the positive profile
q_j(x)=c_j/(1+k_j*x). At two distinct k values this projective profile
has a unique positive parameter x. After two outputs the actual
parameter pair obeys

    x_next=Phi(M_x(y)),
    M_x(y)=sum_j c_j*k_j*(1+k_j*y)/(1+k_j*x)^2
                    /sum_j c_j*(1+k_j*y)/(1+k_j*x)^2.      (4)

Its complete prefix and common-scale cancellations are the same as in
the rank-two reduction. Every positive original start is included.
For the analysis only, divide r and c by C. Their common scaling
does not change S, Phi, (4) or the actual cumulative-column recurrence.
Restore the original masses in Section 8.

## 2. The unchanged global column curve, reflection and tangent kernel

Put beta_j=(k_j-l)/Delta in [0,1], and for w in the whole real line set

    L_j(w)=1-beta_j+beta_j*exp(w)>0,
    P_j(w)=beta_j*exp(w)/L_j(w),
    p(w)=sum_j c_j P_j(w), Vc(w)=Var_c(P(w))>0.

Here c sums to one, with positive masses at beta=0 and beta=1.
The actual positive physical parameter x has endpoint coordinate

    w(x)=log[(1+b*x)/(1+l*x)].                            (5)

The global arc h, with h'=sqrt(Vc), is an increasing smooth bijection
R to R. Let X(q) be the c-centered vector log L_j(h_inverse(q)),
T(q)=X'(q) and

    Kc(q,r)=<T(q),T(r)>_c.

All the following statements depend only on this same column curve,
not on the special pure-two-row response rho/m:

    ||T(q)||_c=1, 0<Kc(q,r)<=1;
    Kc(z,r) decreases as z moves away from r on either side;
    Kc(u1,v1)Kc(u2,v2)>=Kc(u1,v2)Kc(u2,v1)
                    if u1<=u2 and v1<=v2.                (6)

The last inequality follows from the same finite positive Hankel
cross-moment determinant in the chord proof. Repeated ratio classes
and exactly two classes are included. The same moment-matched
reflection E satisfies

    E(q,q)=q,
    E(q,r)=q+theta(q,r)*(q-r), 0<theta<=1,
    a_lag=-partial_r E(q,r)>0,
    a_lag<=Kc(E(q,r),r).                                 (7)

These are the already proved global curve and covariance identities.
In particular the reflection remains defined for all real arc inputs.
Only the ordinary physical output diagonal is changed by mixed rows.

## 3. Derive the literal mixed-row endpoint response

Let z in (0,1) be the ordinary affine mean M_beta(w). The corresponding
physical mean is m=l+Delta*z. The scalar output is Phi(m), so its
endpoint exponential and its logarithm are

    Wout(z)=(1+b*Phi(m))/(1+l*Phi(m))
           =(U(m)+b*V(m))/(U(m)+l*V(m)),
    S(w)=log Wout(M_beta(w)).                             (8)

For each original physical row put

    a_i=A_i+l*B_i>0,
    lambda_i=Delta*B_i/a_i in [0,L], L=Delta/l>0.

The bound follows from l*B_i<=A_i+l*B_i. The pure-A row attains
lambda=0 and the pure-B row attains lambda=L, both with positive
target mass. Since A_i+B_i*m=a_i*(1+lambda_i*z), exactly

    H(z)=U(m)+l*V(m)=sum_i r_i/(1+lambda_i*z),
    J(z)=U(m)+b*V(m)=sum_i r_i*(1+lambda_i)/(1+lambda_i*z),
    Wout(z)=J(z)/H(z).                                   (9)

Every denominator is positive, including endpoint row coefficients.
No change of kernel, target ratio or physical start occurs in (9).

## 4. A uniform strict bound for its mean-logodds derivative

Define positive row probabilities and increasing row observations

    alpha_i=[r_i/(1+lambda_i*z)]/H(z),
    gamma_i=[r_i*(1+lambda_i)/(1+lambda_i*z)]/J(z),
    u_i=lambda_i/(1+lambda_i*z).

Then gamma is alpha tilted by the positive increasing function
1+lambda. Logarithmic differentiation gives

    -(log Wout)'(z)=E_gamma u-E_alpha u
       =Cov_alpha(u,1+lambda)/E_alpha(1+lambda)>0.         (10)

The covariance is strictly positive: its pair expansion has only
nonnegative terms, with a strictly positive contribution from the
two attained distinct endpoint rows. Also
0<=u_i<=L/(1+L*z). Hence the exact derivative with respect to the
input mean-logodds is

    chi(z)=-z*(1-z)*(log Wout)'(z)>0,
    chi(z)<=z*(1-z)*L/(1+L*z)
           <=z*L/(1+L*z)<=L/(1+L)=:kappa=Delta/b<1.       (11)

The final comparison follows by multiplying positive denominators
and using z<=1. This coarser positive constant is sufficient; it is
derived from the SAME actual finite contrast, with no small-contrast
assumption and no restriction on the positive target row masses.

For the ordinary column mean z=M_beta(w), the unchanged endpoint
identities give

    Z(w)=log[(1-z)/z]=w-logit(p(w)),
    Z'(w)=Vc(w)/[p(w)(1-p(w))] in (0,1].                  (12)

Thus S'(w)=chi(z)*Z'(w) lies in (0,kappa]. The map S has bounded
range because Phi is positive and finite on [l,b]. It follows that
w-S(w) is strictly increasing, with derivative at least 1-kappa,
and has opposite signs at sufficiently negative and positive w.
There is exactly one fixed endpoint w_star. The resulting arc
diagonal D=h o S o h_inverse is strictly increasing, has its unique
restoring fixed point q_star=h(w_star), and maps R bijectively onto
its actual bounded open output interval Jarc.

## 5. The missing global diagonal-times-correlation bound

Let q=h(w), s=D(q), and write Vc(S(w)) for the SAME output column
variance. The exact arc chain rule gives

    D'(q)=chi(z)*sqrt(Vc(w)*Vc(S(w)))/[p(w)(1-p(w))].      (13)

Multiplying by the unit-tangent correlation cancels both arc speeds:

    D'(q)*Kc(q,D(q))
      =chi(z)*Cov_c(P(w),P(S(w)))/[p(w)(1-p(w))]
      <=chi(z)<=kappa<1.                                (14)

The covariance inequality is the finite probability bound
Cov(P,Q)<=p(1-p) for 0<=P,Q<=1 and p=E P. It holds for every
pair of states, with no output-between-inputs condition. This is
the precise new hypothesis needed by the full chord-energy argument.
It does not assert that D alone contracts in arc length.

## 6. The same matching chord energy strictly decreases at every step

On Jarc define the actual inverse restoring force and its potential

    gX(s)=<X(Dinv(s))-X(s),T(s)>_c,
    VX(q)=integral_(q_star)^q gX(s) ds,
    EX(q,r)=VX(q)+||X(q)-X(r)||_c^2/2.                    (15)

The positive kernel and restoring signs imply VX>=0, with its only
zero q_star. X is injective because projecting its chord on any
fixed tangent integrates a strictly positive kernel. Thus EX>=0
and has its only zero at the fixed pair. Every inverse and potential
is used only on its true open range.

For completeness the strict work proof uses precisely (6),(7),(14)
and the restoring signs; none of its remaining steps uses Phi=rho/m.
Fix current q and positive incoming speed v, r=q-v, R=E(q,r),
s=D(R). Write F(v)=EX(s,q)-EX(q,r). Differentiation gives

    F'(v)=D'(R)*a_lag*integral_q^R Kc(z,s) dz
                              -integral_r^q Kc(z,r) dz.

If s>=q, TP2 at rows z<=R and columns r<=s, followed by (7),(14),
gives D'(R)*a_lag*Kc(z,s)<=kappa*Kc(z,r). Correlation order and
R-q<=q-r then give

    F'(v)<=-(1-kappa)*integral_r^q Kc(z,r) dz<0 for v>0.

From rest, inverse monotonicity on the interval between q and D(q)
pays the entire outgoing chord kinetic, strictly off q_star. At a
turn s<=q with v>0, inverse monotonicity Dinv(z)>=R>q on [s,q]
pays the outgoing chord and leaves at most
-||X(q)-X(r)||_c^2/2<0. Output equality gives the same loss.
For a positive outgoing step, if q<=q_star the whole finite speed
segment from zero is nonturn; otherwise strict output-speed increase
and IVT give a finite threshold with s=q and strictly negative
incoming-chord baseline. Integrating the displayed strict derivative
in either case gives negative work. All intervening lags lie between
the actual r and q, inside Jarc. Reversing the arc coordinate and
curve handles negative incoming velocity, preserving both TP2 orders,
(7),(14), the force and the chord. This is the complete case argument
of the reviewed chord proof with its hypotheses now derived for (8).

Consequently EX(D(E(q,r)),q)<EX(q,r) for every nonfixed pair in Jarc^2.
No convexity, period bound or unproved cumulative work is assumed.

## 7. An actual compact absorber gives whole-history convergence

The physical output interval has closure I=[Phi(b),Phi(l)], with
positive finite endpoints. The mean in (4) is strictly between l
and b because all column weights are positive and both extreme
classes occur. Thus every output lies in the interior of I.
Continuity on the compact positive square I^2 gives a compact image
I0 contained in that interior. After a fixed finite prefix every
actual scalar pair lies in I0^2. Its endpoint/arc image is compact
and contained in Jarc^2, the true inverse domain.

The energy in (15) is continuous and bounded below on this compact
tail. Its successive differences tend to zero. The continuous loss
is strictly positive away from the fixed pair, so every subsequential
pair limit is that fixed pair. Compactness then forces convergence
of the entire pair history. The physical chart (5) has continuous
inverse at the positive fixed parameter x_star; therefore every
actual scalar history (4) converges to x_star. All periodic and
aperiodic histories are covered.

## 8. Complete the same original matrix with both original marginals

Restore the original masses, with common total C. Put

    q_j=c_j/(1+k_j*x_star), W=sum_j q_j,
    m_star=sum_j k_j*q_j/W.

The fixed equation is x_star=V(m_star)/U(m_star). Direct summation gives

    U(m_star)+m_star*V(m_star)=C,
    W+x_star*sum_j k_j*q_j=C.

Hence U(m_star)*(1+m_star*x_star)=W*(1+m_star*x_star)=C,
so U(m_star)=W. Formula (3) yields S_Khat(q)=q exactly, not only
projectively. The explicit positive original scaling factors are

    a_i=r_i/[W*(A_i+B_i*m_star)], b_j=q_j/d_j,
    M_star=diag(a)*K*diag(b)=diag(a)*Khat*diag(q).          (16)

Its row sums are r. Its column sums are c because
sum_i a_i Khat_ij=(U+V*k_j)/W=1+x_star*k_j.

To verify convergence of the actual matrices, let the gauged actual
extrapolated column direction be w_n=Qhat_n^2/Qhat_(n-1). Both
profile parameters tend to x_star, so w_n tends projectively to q.
The exact original next matrix is the continuous scale-invariant map

    M(w)=diag(r/(Khat*w))*Khat*diag(S_Khat(w)).             (17)

Thus M(w_n)->M(q)=M_star. Equation (2) identifies this with the
SAME original K and auxiliary start v. No literal auxiliary or
cumulative scalar limit, transposition, changed kernel, or independent
scalar-convergence premise is used.

Rank-one positive matrices have constant projective column-map image
and converge after the corresponding finite prefix by the same
continuous original formula; they were already covered separately.
Together this gives the analytic conclusion for every positive matrix
of rank at most two, including every positive2xn andmx2 and the entire
rank-two part of3x3,3xn andmx3. General rank-three convergence and all
specialized new implementation/formal gates remain separate.
