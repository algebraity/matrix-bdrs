# Exact mixed-row response and original binding for the rank-two chord theorem

Agent2, 2026-11-16 UTC. Complete derivation before specialized
implementation of the coordinator's full
[rank-two chord theorem](CHORD_GLOBAL_CONVERGENCE.md). This uses only
declared finite algebraic controls, with no energy evaluation, root,
trajectory search or new convergence-family assumption. The universal
analytic proof, not these controls, covers arbitrary positive data.

## 1. Retain the actual nonnegative factor and original column gauge

Let A_i,B_i>=0 with A_i+B_i>0, one attained pure-A row and one
attained pure-B row. Let k_j>0 have attained extremes l<b. Put

    Khat_ij=A_i+B_i*k_j>0, K=Khat*diag(d), d_j>0,
    S_K(Q)=c/[K^T(r/(KQ))].

For every positive Q direct substitution proves

    S_K(Q)=diag(1/d)*S_Khat(d*Q).                          (1)

For a positive extrapolated input w, define W=sum w_j,
m=sum k_j*w_j/W and

    U(m)=sum r_i*A_i/(A_i+B_i*m)>0,
    V(m)=sum r_i*B_i/(A_i+B_i*m)>0,
    Phi(m)=V(m)/U(m).

Then the exact output is

    S_Khat(w)_j=(W/U(m))*c_j/(1+k_j*Phi(m)).                (2)

This formula allows arbitrary common target total. It is checked
without normalizing r or c separately or dropping W/U. The two
pure rows and two distinct k values give a nonzero two-by-two
minor; the displayed factorization gives rank at most two, hence
ordinary rank exactly two for these controls.

## 2. Bind the mixed derivative by finite probability identities

Let Delta=b-l and L=Delta/l. For a fixed v in (0,1) put m=l+Delta*v,

    lambda_i=Delta*B_i/(A_i+l*B_i) in[0,L],
    H=sum r_i/(1+lambda_i*v),
    J=sum r_i*(1+lambda_i)/(1+lambda_i*v),
    alpha_i=[r_i/(1+lambda_i*v)]/H,
    gamma_i=[r_i*(1+lambda_i)/(1+lambda_i*v)]/J,
    u_i=lambda_i/(1+lambda_i*v).

Both alpha and gamma have mass one, even if the original r total
is not one. Exact cancellation gives

    Wout=(1+b*Phi(m))/(1+l*Phi(m))=J/H,
    -(log Wout)'(v)=E_gamma u-E_alpha u
               =Cov_alpha(u,1+lambda)/E_alpha(1+lambda)>0. (3)

The pure rows attain lambda=0,L with positive target masses, so
the positive pair-covariance term proves the strict sign. Also

    0<=u_i<=L/(1+L*v),
    chi(v)=v*(1-v)*(E_gamma u-E_alpha u)
       <=v*(1-v)*L/(1+L*v)
       <=L*v/(1+L*v)<=L/(1+L)=Delta/b<1.                  (4)

Every step in (3),(4) is a finite rational identity/inequality at
rational data. No logarithm is evaluated to check its derivative.
The universal sign/bound remains the analytic finite-sum proof.

For an independently expressed derivative define

    U'(m)=-sum r_i*A_i*B_i/(A_i+B_i*m)^2,
    V'(m)=-sum r_i*B_i^2/(A_i+B_i*m)^2,
    Phi'(m)=[V'(m)U(m)-V(m)U'(m)]/U(m)^2<0.

The derivative of log Wout with respect to v is exactly

    Delta^2*Phi'(m)/[(1+b*Phi(m))(1+l*Phi(m))].             (5)

Comparing (5) with the difference of expectations in (3) checks
the literal mixed physical derivative independently of the tilt
normalization formula. Strictness is lost only in a degenerate
rank-one case, which is kept outside these divided-width formulas.

## 3. Check the global diagonal-correlation product without square roots

Put beta_j=(k_j-l)/Delta and choose a positive endpoint exponential
X. The SAME global positive input column vector is

    w_j=c_j/[1+(X-1)*beta_j].

It is positive even outside the original positive-row interval.
With cprob=c/sum c, let P_j=X*beta_j/[1+(X-1)*beta_j],
p=E_cprob P and VP=Var_cprob(P)>0. Compute the ordinary affine
mean v=M_beta(X) and physical m=l+Delta*v. The output endpoint
is S=(1+b*Phi(m))/(1+l*Phi(m)); its probabilities Pout use
that SAME beta,cprob. Then

    Dprime*K(input,output)
        =chi(v)*Cov_cprob(P,Pout)/[p*(1-p)]
        <=chi(v)<=Delta/b<1.                             (6)

The formula on the right is entirely rational. Its positive
denominators and the covariance probability bound are checked
exactly; there is no numerical square root or arc inverse.
This is the GLOBAL product, with no output-between-input premise.

Here is an independent chain-rule normalization. In the affine
chart t=X-1 define

    Hc=sum cprob_j/[1+beta_j*t],
    Aa=sum cprob_j/[1+beta_j*t]^2,
    Ba=sum cprob_j*beta_j/[1+beta_j*t]^2,
    Ca=sum cprob_j*beta_j^2/[1+beta_j*t]^2,
    Gt=Aa*Ca-Ba^2>0.

The ordinary beta mean has derivative with respect to log X
equal to -X*Gt/Hc^2. Combining this raw derivative with (5)
gives the positive log-output slope

    d log S/d log X
      =[Delta^2*Phi'(m)/((1+bPhi)(1+lPhi))]
                                       *[-X*Gt/Hc^2]
      =chi(v)*VP/[p*(1-p)].                              (7)

Equations (6),(7) check the new mixed-row diagonal against its
actual positive finite-sum column map. The previously frozen
column-curve reflection/TP2 controls are unchanged and are not
retested as a new parameter campaign.

## 4. A fixed profile and both original marginals without solving a root

For the declared binding models choose any positive raw row vector
a_raw, then set

    Ua=sum_i A_i*a_raw_i>0, Va=sum_i B_i*a_raw_i>0,
    a_star_i=a_raw_i/Ua, x_star=Va/Ua>0.

Thus sum A_i*a_star_i=1 and sum B_i*a_star_i=x_star.
Choose original positive column targets c of total C and define

    q_j=c_j/(1+k_j*x_star), W=sum_j q_j, D1=sum_j k_j*q_j,
    r_i=a_star_i*(A_i*W+B_i*D1)>0.                         (8)

All row targets are now FIXED once for each declared model. They
sum to W+x_star*D1=C. At m_star=D1/W, direct substitution gives

    U(m_star)=W, V(m_star)=W*x_star, Phi(m_star)=x_star,
    S_Khat(q)=q.

The coordinator's explicit formula
r_i/[W(A_i+B_i*m_star)] is exactly the chosen a_star_i. Hence
the positive original factors a_star and q/d give

    diag(a_star)*K*diag(q/d)
      =diag(a_star)*Khat*diag(q),

with EXACT original row sums r and column sums c. This checks the
fixed-profile normalization and total restoration without a numerical
fixed point. It does not restrict the analytic theorem to these
constructed targets; it only makes the finite binder reconstructible.

## 5. Actual original prefix and the scalar-profile recurrence

For one bounded declared model use the original positive input
K=Khat diag(d) and a fixed positive auxiliary v_initial. The exact
cumulative-column seeds are Q0=1/v_initial,Q1=1, so the gauged
seeds are Qhat0=d/v_initial,Qhat1=d. Their represented input
Khat diag(Qhat1) is literally K, and Qhat1/Qhat0=v_initial.

Perform exactly TWO literal original updates:

    u_i=r_i/sum_j M_ij*v_j,
    vnew_j=c_j/sum_i M_ij*u_i,
    Mnew_ij=u_i*M_ij*vnew_j,

starting at M=K. Track cumulative row and column factors and set
the next auxiliary equal to vnew. Direct cancellation proves the
new cumulative column is S_K(Qcurrent^2/Qprevious), not an
independently selected positive column. Formula (1) identifies
each gauged output with S_Khat of the corresponding gauged input.
Formula (2) identifies both outputs with positive profiles q(x).
Every original matrix/factor stays positive and its new columns
sum exactly to c. No later iterate or transient-energy sign is tested.

Independently, for one fixed positive profile pair x,y check directly

    S_Khat(q(x)^2/q(y)) is proportional to q(Phi(M_x(y))). (9)

The parameter M_x(y) is the physical k-weighted mean in (4) of
the coordinator's full proof. This verifies the scalar transition
after the two actual profile outputs, with all common scales retained.
No scalar ratio is falsely identified with an individual row ratio
when there are more than two rows.

Rank-one data are guarded separately: for K_ij=f_i*g_j>0, a
literal original update has matrix r_i*c_j/C independently of
the positive auxiliary. This is checked without dividing by Delta
or asserting a positive rank-two covariance in the degenerate case.

## 6. Minimal declared calibration and its scope

The planned checker uses a small fixed list: a pure two-row factor,
a three-row mixed factor, and a mixed factor with repeated column
ratios. Each has fixed positive a_raw,c,d, hence exact r through
(8). It checks (1)--(9) on fixed rational v and X lists, including
global endpoint inputs outside the physical positive-row chart.
It uses one bounded two-update original prefix and one separate
rank-one original-update guard. There is no loop until success,
parameter optimization, sampled energy, numerical root, quadrature,
period query, solver call or new trajectory search.

This is an algebra/original-binding gate for the separately reviewed
all-positive rank<=2 theorem. Its full generic chord proof and future
complete Lean/original-input closure remain independent obligations.
It neither proves nor refutes convergence at ordinary rank three.
