# The dual curvature work is actual conditional information

Agent4, 2026-11-16 UTC. Short exact companion to
[the general three-column dual work law](ENTROPIC_COLUMN_WORK.md).
This identifies its quantities with SAME-kernel row projections.
It supplies no sign or global bound for the remaining work.

## 1. The fixed-row coupling for each positive column marginal

Use the probability marginals r,c and the full-column-rank K
from the linked proof. For p in the positive simplex put

    u(p)=grad Fstar(p),
    a_i(p)=r_i/(K exp(u(p)))_i,
    Pi^p_ij=a_i(p) K_ij exp(u_j(p)),
    pi^p_(i|j)=Pi^p_ij/p_j.

Every entry is positive. The row marginal of Pi^p is r and
its column marginal is p, because nu(u(p))=p. Directly,

    Fstar(p)=sum_j p_j u_j(p)+sum_i r_i log(a_i(p)/r_i).

For p,q, their log coupling ratio is
log(a_i(p)/a_i(q))+u_j(p)-u_j(q). The common row marginal and
the defining gradient grad Fstar(q)=u(q) therefore give exactly

    D_Fstar(p,q)=KL(Pi^p||Pi^q).

The finite KL chain rule along columns now yields

    D_Psi(p,q)
       =KL(Pi^p||Pi^q)-KL(p||q)
       =sum_j p_j KL(pi^p_(.|j)||pi^q_(.|j)).    (1)

Thus the mirror divergence is conditional information of
physical couplings with the SAME K and prescribed row marginal.
It is not a freely chosen pair of reversible metrics. All
probabilities and both orientations in (1) are explicit.

## 2. Literal actual row and column steps, with their prefix indices

Let Q0=1/v_initial,Q1=1. At an original step use

    Z_n=Q_n^2/Q_(n-1),
    P_n=r/(K Z_n), Q_(n+1)=c/(K^T P_n), n>=1.

The original matrix after that step is
M^n=diag(P_n)K diag(Q_(n+1)). The actual row-normalized
intermediate is diag(P_n)K diag(Z_n). It includes the OLD
auxiliary vector in the row denominator: equivalently it is
diag(u_old) M^(n-1) diag(v_old). No ordinary row projection
of M^(n-1) alone is being substituted for that step.

In the linked proof p_(n+1)=nu(logdir(Z_n)), so this actual
row-normalized intermediate is precisely Pi^(p_(n+1)). Its
column correction gives

    M^n=Pi^(p_(n+1))*diag(c/p_(n+1)).           (2)

Common scalar gauges of Z_n cancel in the intermediate. If the
physical marginals have total R rather than one, (2) denotes
M^n/R; the actual cumulative-column recurrence is unchanged
and the prescribed original total is retained.

Write M^p=Pi^p diag(c/p), which has column marginal c and
the same column-conditional row probabilities pi^p. One more
application of the KL chain rule gives

    KL(Pi^p||M^p)=H(p),
    KL(Pi^q||M^p)=H(q)+D_Psi(q,p).              (3)

Consequently the exact dual quantity E(p,q)=H(p)+D_Psi(q,p)
equals KL(Pi^q||M^p)+H(p)-H(q). This is an identification
with two consecutive moving physical row intermediates, not
a proof of Fejer decrease toward a fixed balanced reference.

## 3. The remaining actual transport budget

Define the physical conditional divergence

    Kcond(p,q)=sum_j p_j KL(pi^p_(.|j)||pi^q_(.|j)).

For consecutive actual marginals u,p,w, the unproved work term
in the linked exact energy law is therefore exactly

    C=Kcond(w,u)-2Kcond(w,p)
                     -Kcond(p,u)-Kcond(u,p),
    E_next-E_old=C-KL(p||w).                    (4)

A cumulative upper bound paying C by a strict fraction of
the consecutive KL losses, with only a finite endpoint term,
would give the general convergence implication already proved
in the linked paper. It is NOT established here. Ordinary
data processing proves the nonnegativity of each Kcond, but
does not compare the four terms in (4), whose first arguments
and column weights differ. The actual recursion and the
fixed-kernel relation of all the column-conditionals must
enter any further inequality.

No new kinetic is being declared decreasing; no restricted
family, period test, numerical control, solver cut, formal
client or README claim is added by these identities.
