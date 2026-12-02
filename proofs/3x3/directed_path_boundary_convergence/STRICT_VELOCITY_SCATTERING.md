# Strict velocity scattering for the actual directed-path boundary

Agent3, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
Independent full mathematical/semantic reviews are required. This is a
boundary theorem for the SAME nonnegative K_d and arbitrary positive
cumulative pair, not a positive-epsilon transfer or a convergence
claim for a positive circulant. No code, numerical evaluation, solver
or formalization is introduced. All earlier frozen packets are held.

## 1. The actual model and the already closed finite work budget

Fix d>=0 and the literal matrix

    K_d=[[1,1,d],[0,1,1],[0,0,1]].

Use the raw uniform ordinary column map, ANY positive Q0,Q1, and
the actual second-order recurrence of the fully reviewed
ACYCLIC_SUPPORT_EXTENSION.md, final SHA
d9601901ba4b59718431159346e268d97e91d59bcaaa37aa30cb59ace6a6e664.
Write Q_n=(A_n,B_n,C_n), and for n>=1 put

    r_n=A_n/A_(n-1), h_n=B_n/B_(n-1), k_n=C_n/C_(n-1).

For produced states n>=2 define

    u_n=B_n/A_n,
    v_n=C_n*(A_n-B_n)/(A_n*B_n),
    q_n=C_n/A_n, w_n=C_n/B_n.

All are positive; the derived produced constraints are

    0<u_n<1, 2v_n+d*q_n<1, w_n=v_n+q_n,
    q_n=u_n*w_n.                                      (1)

That proof DERIVES an actual finite crossing r_N>k_N and exponential
q_n decay thereafter. It also proves the SAME current-bare storage law

    Gamma_n-Gamma_(n+1)>=K_n/2-e_n,
    Gamma_n>=log3, sum e_n<infinity, K_n>=0.            (2)

No velocity bound was supplied to obtain (2). In particular
Gamma_n<=Gamma_N+sum e=:H after enlarging N. Its interaction is
nonnegative, so

    L_n=log(r_n+h_n+k_n)-(logr_n+logh_n+logk_n)/3<=H.

For any positive triple the logarithmic spread is at most3L_n:
if M=max logR and m=min logR, then logsumR>=M and meanlogR<=
(2M+m)/3. Thus every pair of actual velocities has ratio at most
D=exp(3H). Actual r_n increases, k_n decreases. Consequently

    0<r_N/D<=r_n,h_n,k_n<=D*k_N<infinity, n>=N.        (3)

Both outer velocities have positive finite limits, with

    r_inf>=r_N>k_N>=k_inf>0.                          (4)

Every constant in this proof may depend on the ONE fixed d and the
actual initial pair. No uniform incoming-independent bound is asserted.

## 2. Finite total impulse for K_d, including the shortcut

The exact actual produced identities are

    r_(n+1)-r_n=u_n*h_n+d*q_n*k_n,
    k_n/k_(n-1)=1-v_n-d*q_n,
    h_n/h_(n-1)=(1-u_n)*(1-v_n-d*q_n)
                                      /(1-2v_n-d*q_n). (5)

The first two follow from the literal first output and last column
denominator. To verify the third, let the preceding bare input be z.
As in the reviewed produced-state calculation,

    m1=B_n/(1-u_n), z2=C_n/(1-v_n-d*q_n),
    z1=m1-z2=B_n*h_(n-1)/h_n.

Divide by B_n and use C_n/B_n=v_n/(1-u_n). This gives precisely
the third identity in (5), with its positive denominator from (1).

The nonnegative outer increments telescope to finite totals by (3)--(4).
The lower velocity bound in (3) and (5) therefore imply

    sum u_n<infinity, sum v_n<infinity.                (6)

Here k_(n-1)-k_n=k_(n-1)*(v_n+d*q_n); both terms are nonnegative.
Also q_n is already exponential and summable by the actual crossing.
In particular u_n,v_n,q_n tend to zero, and w_n=v_n+q_n tends to zero.

Eventually u_n<=1/4 and 2v_n+d*q_n<=1/2. Taking logarithms in (5),
the bracket log(1-v-dq)-log(1-2v-dq) is nonnegative and at most
-log(1-2v-dq). The elementary bound -log(1-t)<=2t for0<=t<=1/2 gives

    |logh_n-logh_(n-1)|<=2u_n+4v_n+2d*q_n.            (7)

Thus logh has finite total variation. Together with (3), this proves
a positive finite h_inf. The outer logarithms also have finite total
variation by monotonicity and their positive finite limits.

The exact ratios u_n/u_(n-1)=h_n/r_n and
w_n/w_(n-1)=k_n/h_n, together with u_n,w_n->0, imply

    r_inf>=h_inf>=k_inf, r_inf>k_inf.                  (8)

For example a limiting ratio h_inf/r_inf>1 would make positive u_n
eventually grow by a fixed factor>1, contradicting its zero limit.
This establishes the weak order without assuming an adjacent strict gap.

## 3. BOTH adjacent outgoing gaps are strictly positive

Put

    D_n=logr_n-logh_n, E_n=logh_n-logk_n.

For all sufficiently large n we have v_n+d*q_n<=1/4. By monotonicity
of r and (5),

    D_n-D_(n-1)
      >=-log(1-u_n)+log[(1-2v_n-d*q_n)/(1-v_n-d*q_n)]
      >=u_n-3v_n.                                    (9)

Indeed the ratio in the logarithm is 1-t with
t=v_n/(1-v_n-d*q_n)<=4v_n/3<=1/3. Therefore
log(1-t)>=-2t>=-8v_n/3>=-3v_n. No shortcut error has been discarded:
its denominator is bounded by the stated late produced guard, and
the first term log(r_n/r_(n-1)) is nonnegative.

Suppose r_inf=h_inf. By (4), h_inf>k_inf. Hence
w_n/w_(n-1)=k_n/h_n is eventually at most some rho in(0,1), so
w_n and v_n<=w_n have an exponential upper bound. Since D_n->0,
summing (9) from n+1 to infinity gives

    D_n<=3*sum_(m>n)v_m-sum_(m>n)u_m
         <=3*sum_(m>n)v_m<=B*rho^n                   (10)

for a finite B. All sums here converge by (6). But the EXACT
position ratio gives

    logu_n-logu_(n-1)=-D_n>=-B*rho^n.

Its negative allowance is summable, so logu_n is bounded below on
the entire late tail. This contradicts u_n->0. Thus r_inf>h_inf.

Similarly, by (5),

    E_n-E_(n-1)=log(1-u_n)-log(1-2v_n-d*q_n)
                     >=2v_n-2u_n                    (11)

eventually, using u_n<=1/4 and the elementary logarithm bounds.
If h_inf=k_inf, then r_inf>h_inf by (4), so u_n is exponential.
Summing (11) toward the zero limit of E gives

    E_n<=2*sum_(m>n)u_m-2*sum_(m>n)v_m<=B'*rho'^n.

The exact identity logw_n-logw_(n-1)=-E_n would again bound logw
below, contradicting w_n->0. Therefore

    r_inf>h_inf>k_inf>0.                              (12)

This argument does not assume positive D_n or E_n along the tail.
Their one-sided exponential UPPER bounds alone supply the required
summable lower bounds on the position logarithms.

## 4. Exponential scattering and the same original boundary limit

Choose rho in(0,1) larger than BOTH h_inf/r_inf and k_inf/h_inf.
For every sufficiently large n, (12) and the exact position ratios give

    u_n<=B1*rho^n, w_n<=B2*rho^n,
    v_n<=w_n, q_n=u_n*w_n<=B1*B2*rho^(2n).           (13)

The three increments in (5), or the log form (7), now show that each
absolute log-velocity increment is O(rho^n). Thus

    logR_n,j-logR_inf,j=O(rho^n), for j=0,1,2.

In particular these log errors are summable. The literal product
Q_n,j=Q_0,j*product_(m=1)^n R_m,j consequently gives positive finite
constants Ahat_j with

    Q_n,j=Ahat_j*(R_inf,j)^n*(1+O(rho^n)).            (14)

To justify the error, take logarithms: the normalized log product is
a convergent series, and its tail is O(rho^n); exponentiating that
tail gives 1+O(rho^n). The constants are not finite matrix scaling
factors producing the boundary diagonal limit.

For the actual bare input, the two adjacent ratios are
z1/z0=u_n*h_n/r_n and z2/z1=w_n*k_n/h_n. They are O(rho^n).
The physical posterior edges therefore satisfy

    alpha_n=O(rho^n), beta_n=O(rho^n),
    gamma_n<=d*z2/z0=O(rho^(2n)).

Their column masses tend to ones, and the exact output matrix of the
reviewed K_d proof differs from I by O(rho^n) entrywise. This yields
exponential WHOLE matrix convergence to I for every positive pair.
At original common total C>0 and any original positive auxiliary,
the same canonical recurrence gives the SAME original matrix limit
(C/3)I, with BOTH margins, at this history-dependent exponential rate.

The fixed positive gauges already proved for weighted upper-triangular
paths preserve raw velocities: Q'=E^-1 Q gives R'_n,j=R_n,j. They
therefore carry the same strict ordering to a weighted support that
contains BOTH successive path edges, in its topological label order.
The theorem does NOT impose three strict gaps on an identity, wall,
fork or star with a missing path interaction.

No uniform rate over initial pairs/d, incoming-independent impulse
bound, evaluated scattering constant, positive-epsilon transfer or
global positive-matrix conclusion is asserted. All claims here concern
the fixed actual NONNEGATIVE boundary map. No earlier source was edited.
