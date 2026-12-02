# Convergence from two asymptotic row-clock groups

Root, 2026-11-17 UTC. Complete actual-history proof BEFORE use in the
five-distinct-row-directions investigation. Within-group row-denominator
ratios need only have limits, rather than being exactly constant on a
tail. A fixed two-row comparison and a proved vanishing-error argument
then give convergence of the ORIGINAL model. No clock-limit hypothesis
is proved automatic. Independent full mathematical/history gates are
pending. No mathematical program, solver, CAS, numerical or compiler run
is used; the complete earlier two-row theorem is not rerun.

## 1. Actual history and the clock-partition hypothesis

Let K>0 have any finite nonempty row and column sets I,J. Normalize
both original positive equal-total targets to probabilities r,c.
The ordinary map is unchanged by this common normalization. Keep ANY
positive cumulative pair Q0,Q1 and the SAME literal history

    z_n=Q_n^2/Q_(n-1),
    D_K,j(z)=sum_i r_i Kij/(K_i dot z),
    S_K(z)=c/D_K(z), Q_(n+1)=S_K(z_n), n>=1.

Suppose I has a partition into one or two nonempty groups G. In
each group choose an anchor i_G and suppose the actual ratios

    d_i(n)=(K_i dot z_n)/(K_(i_G) dot z_n)

have limits d_i for every i in G. In particular d_(i_G)=1.
Every such limit is strictly positive and finite: each ratio at
EVERY positive input lies between the minimum and maximum of the
finite positive coefficients Kij/K_(i_G),j. Thus existence of these
limits imposes no hidden extra lower-bound premise.

We will prove whole original convergence. There is no rank condition
on K and no assertion that the clocks converge for every history.
If J has one column the first updated matrix is already r, so the
conclusion is immediate. Henceforth assume at least two columns.

## 2. Construct ONE fixed positive comparison with at most two rows

For each group put

    R_G=sum_(i in G)r_i,
    L_G=sum_(i in G)(r_i/d_i)*K_i.

These are positive targets and fixed strictly positive rows. Keep
the ORIGINAL column target c, and let S_L use row targets R_G.
They have the same total one as c. L has at most two rows.

At the actual input z_n let e_G(n)=K_(i_G) dot z_n, and define

    V_Gj(n)=sum_(i in G) r_i Kij/d_i(n),
    E_Gj=sum_(i in G) r_i Kij/d_i,
    H_G(n)=sum_(i in G) r_i d_i(n)/d_i.

Every quantity is positive. The ORIGINAL and comparison group
contributions to the ordinary denominator are respectively

    D_K,Gj(z_n)=V_Gj(n)/e_G(n),
    D_L,Gj(z_n)=R_G E_Gj/[e_G(n) H_G(n)].

Since V_Gj(n)->E_Gj and H_G(n)->R_G, their ratio tends to one,
uniformly over the finitely many groups and columns. Let epsilon_n
be the maximum absolute discrepancy of these group ratios from1;
then epsilon_n->0. Summing the positive group contributions gives

    1-epsilon_n <=D_L,j(z_n)/D_K,j(z_n)<=1+epsilon_n

for every column on a sufficiently late tail. Consequently

    max_j |log S_L,j(z_n)-log S_K,j(z_n)| ->0.       (1)

This relative comparison cancels each raw e_G(n); no bound on the
raw common column scale is assumed. L is FIXED by the clock limits.
It is not a freshly fitted model at each time, and no equality of
ordinary maps away from the visited inputs is asserted.

## 3. A common compact pair set and the closed two-row attractor

Fix one column h and use anchored log profiles

    x_n,j=log(Q_n,j/Q_n,h), X_n=(x_n,x_(n-1)).

For a fixed positive model A, define its C1 pair map on the fixed
finite-dimensional anchored log space E times E by

    T_A(x,y)=(anchor log S_A(exp(2x-y)),x).

Actual X_(n+1)=T_K(X_n). By(1) it also satisfies

    X_(n+1)=T_L(X_n)+e_n, ||e_n||->0.              (2)

The second component of e_n is exactly zero. First-component
anchoring merely subtracts one of the errors in(1). All norms are
equivalent on this fixed finite-dimensional space.

For either A=K or A=L, its ordinary output ratios obey

    (c_j/c_h) min_i A_ih/A_ij
       <=S_A,j(z)/S_A,h(z)
       <=(c_j/c_h) max_i A_ih/A_ij                 (3)

at EVERY positive input. Indeed the corresponding ratio of the
ordinary denominators is a positive weighted average of A_ih/A_ij.
Choose a fixed closed log-coordinate box D containing both sets of
bounds. Both T_K and T_L send D times D into D times D: their first
component is bounded by(3), and their second is the incoming x in D.
Thus B=D times D is a common convex compact invariant pair set.
The actual X_n lies in B from n>=3, after both profiles were produced.
This proves the needed box invariance rather than supplying it.

The complete all-positive two-row theorem applies to L, for every
positive original start. To see its ALL-PAIR implication explicitly,
realize arbitrary positive column seeds q0,q1 by the original input
L*diag(q1) and auxiliary q1/q0. Direct original updates give precisely
the matrices diag(R/(Lz_n))*L*diag(S_L(z_n)). The two-row theorem
gives a strictly positive balanced limit; any one matrix row then
recovers the common positive column-direction limit by entry ratios.
One row updates directly to c. Hence T_L^n(X) converges for EVERY
finite anchored log pair X to one positive fixed pair Ystar.

Uniqueness of its fixed direction follows from strict convexity and
coercivity of sum_G R_G log(sum_j L_Gj exp x_j)-c dot x on the
centered log subspace. Its Hessian is a sum of strictly positive
posterior variances on nonconstant tests, and its value is at least
log(min L_Gj)+min(c_j)*osc(x). The unique critical point has actual
marginal c, and Euler removes its ordinary-map eigenvalue scalar.

The closed two-row source and original theorem are recorded in
`proofs/2xn/global_arc_reflection/CHORD_ENERGY_GLOBAL_CONVERGENCE.md`
and `results/2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md`.

## 4. Prove robustness to the actual vanishing forcing

We give the local fact as well, without imposing a stability premise.
At the positive balanced fixed column of L, let pi_G be its positive
row posteriors and P=diag(1/c)sum_G R_G*pi_G*pi_G^T. This is positive,
stochastic, c-reversible and PSD in the c inner product. Every
projective eigenvalue lambda is in[0,1), because diag(c)-diag(c)P
is strictly positive on nonconstant tests by row-posterior variance.
The pair derivative has modal blocks[[2lambda,-lambda],[1,0]], with
spectral radius sqrt(lambda)<1 for lambda>0 and nilpotent zero modes.

There is therefore a fixed equivalent norm ||.||star in which the
pair derivative has norm below1. One elementary construction sums
q^(-k)||J^k v|| with spectral radius<q<1; finite-dimensional Jordan
estimates give convergence and the shifted series gives norm<=q.
Derivative continuity then gives rho>0 and kappa<1 such that

    ||T_L(X)-Ystar||star<=kappa||X-Ystar||star
    whenever ||X-Ystar||star<=rho.                 (4)

Every smaller concentric ball is invariant. All quantities here
come from the FIXED comparison L, not changing time-dependent norms.

Since every point of compact B converges to Ystar, choose for each
X in B an iterate m_X whose image lies within rho/8. Continuity gives
a relatively open neighborhood whose m_X image lies within rho/4.
Take a finite cover and let T>=1 be the maximum of these finitely
many entry times. Invariance from(4) implies

    ||T_L^T(X)-Ystar||star<=rho/4 for EVERY X in B. (5)

No uniform convergence was assumed to obtain this fixed finite T.
Let M>=1 bound ||D T_L||star on convex compact B, and set
J_T=sum_(k=0)^(T-1) M^k. Both are finite. Comparing the actual forced
orbit with the exact T_L orbit starting at X_n, both in B, gives

    ||X_(n+T)-T_L^T(X_n)||star
       <=J_T max_(0<=j<T)||e_(n+j)||star.          (6)

This follows by induction from the derivative mean-value bound on
the segment in B; it is only a FIXED finite-time comparison.
Choose epsilon>0 with J_T*epsilon<=rho/4 and
epsilon<=(1-kappa)*rho/2. Since e_n->0, all sufficiently late errors
are at most epsilon. Equations(5)-(6) put X_(n+T) in the rho/2 ball.
Equation(4) and(2) then keep every later actual state in that same
ball, and their distances d_m obey

    d_(m+1)<=kappa*d_m+||e_m||star.

The distances are bounded and the errors tend to zero. Taking limsup
gives limsup d<=kappa limsup d, hence d_m->0. This proves convergence
of the ACTUAL forced tail to Ystar. It neither sums the errors nor
exchanges a finite shadowing estimate with an infinite-time limit.

## 5. Restore the ORIGINAL kernel, matrix and BOTH targets

The conclusion is that the original Q_n have a common strictly
positive direction limit qstar. Adjacent columns then give the same
bare direction limit for z_n=Q_n^2/Q_(n-1). Continuity of ORIGINAL
S_K and its unchanged actual recurrence imply S_K(qstar)=lambda*qstar.
Euler's identity sum_j qstar_j D_K,j(qstar)=1=sum c_j forces lambda=1.

The original physical matrix map is continuous and scale-invariant:

    F_K(z)=diag(r/(Kz))*K*diag(S_K(z)).

It therefore converges along the WHOLE original history to

    diag(r_original/(Kqstar))*K*diag(qstar),

restoring the original common total. Every factor is positive and
both ORIGINAL prescribed margins hold. For original input K*diag(Q1)
the positive column factor is qstar/Q1; a genuine original auxiliary
has its canonical pair Q0=1/v_previous,Q1=ones. No original state is
restarted, and no component-generated predecessor is substituted.

## 6. Consequences for the three-row and four-row proof obligations

Define i~j when (K_i dot z_n)/(K_j dot z_n) has a limit on the
actual history. This is an equivalence relation: positive finite
uniform ratio bounds allow reciprocals, and products give transitivity.
The theorem proves that at most TWO such classes imply convergence.

For THREE rows, convergence of ANY one pair clock is sufficient.
Thus any remaining three-row failure must keep every pair ratio
nonconvergent. For FOUR rows, a settled triple plus one row suffices,
as do two disjoint settled pairs. A remaining four-row failure must
have at least three asymptotic clock classes. These are exact
all-period/aperiodic necessary restrictions, not assertions that
the required limits exist or that a nonconvergent ratio has a rate.

The result does not prove convergence for every three/four-row model
or a universal five-direction lower bound. It gives a rigorous
closure step if a separate actual-history inequality settles the
needed clocks. It is distinct from the vanishing-null criterion,
which does not assume clock ratios have limits. No new counterexample,
period search, numerical tolerance or specialized Lean certificate
is claimed. Earlier frozen sources and README remain unchanged.
