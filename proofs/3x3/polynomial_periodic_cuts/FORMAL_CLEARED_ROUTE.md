# Literal positive cyclic query to the formal profile theorem

Agent2, 2026-11-16 UTC. Complete pre-use bridge for the finite query
client. The earlier proofs and frozen 22-module chain are unchanged.
The coordinator's three encodings use strictly positive data and a
free phase-zero direction with only the last coordinate anchored one.

## 1. Positive cleared denominators and the exact phase gauge

Fix p>0 and positive q_tj, t in Fin p, with q_ta=1. Let predecessor
and successor be the cyclic shifts. Define

\[
z_{tj}=q_{tj}^2/q_{t-1,j},\quad
\sigma_t=\prod_jq_{t-1,j}>0,\quad
\widetilde z_{tj}=q_{tj}^2\prod_{h\ne j}q_{t-1,h}
                 =\sigma_t z_{tj}.
\]

Let L_ti=sum_j K_ij tilde_z_tj>0, G_t=product_i L_ti>0 and
E_tj=sum_i r_i K_ij product_(l!=i) L_tl>0. Dividing the positive
product one factor at a time gives

\[
E_{tj}=G_t\sum_i\frac{r_iK_{ij}}{L_{ti}}
      =\frac{G_t}{\sigma_t}\,D_j(z_t),\qquad
D_j(z)=\sum_i\frac{r_iK_{ij}}{(Kz)_i}.                  \tag{1}
\]

Therefore the query identities
c_a q_(t+1),j E_tj=c_j E_ta for j!=a imply

\[
S_K(z_t)_j=\lambda_t q_{t+1,j},\qquad
\lambda_t=\frac{G_t c_a}{\sigma_t E_{ta}}>0.             \tag{2}
\]

The anchor equation follows from q_(t+1),a=1; the same lambda works
for all coordinates. Conversely (2) implies the query identities.
All division was by explicitly positive numbers, so no spurious
zero-denominator solution or phase gauge was introduced.

In `cubic`/`factored`, the positive inverse variables obey
u_ti sum_j K_ij z_tj=r_i, hence u_ti=r_i/(Kz_t)_i. Their D_tj is
exactly D_j(z_t), with or without a named intermediate variable.
Then lambda_t=c_a/D_ta>0 proves the identical phase equations.
The anchor z_ta=1 equals the raw extrapolated anchor, so omitting
its redundant inverse relation is valid.

## 2. A natural-number lift with the exact original seed

Define tau(n)=(n+(p-1)) mod p and x_n=q_(tau(n)). Positivity is
immediate. The three indices at n,n+1,n+2 are respectively
(n-1) mod p,n mod p,(n+1) mod p. Thus (2) becomes exactly

S_K(extrap x n)=lambda_(n mod p) x_(n+2).

The representatives, hence their normalized directions, are p-periodic.
Every finite phase q_t occurs as x_(t+1). Since all anchors are one,
the query nonconstant disjunction supplies two unequal normalized x
values without requiring pairwise phase separation.

The original seed is exactly

Kdiag(x_1)=Kdiag(q_0),  x_1/x_0=q_0/q_(p-1).

The frozen formal periodic-profile theorem therefore applies to the
same original realization as the analytic query proof, with no off-slice
or indexing assumption left over. It accepts any positive phase gauges.

## 3. Binding overlap variables without stronger max premises

The query's row-spread cross inequalities directly certify the formal
row bound. The global bound follows from every row-spread variable
being at most g², and g≥1 also covers equal row indices. Its attaining
equalities guarantee exact maxima for the search specification.

For the column bound put a_i=K_ij/K_ih>0 and
l_jh=min_i a_i>0. If C_jh bounds every column cross-ratio, then
a_i≤C_jh*a_k for all i,k. Choose a minimizing k; this gives
a_i≤C_jh*l_jh. Consequently valid finite bounds are

lower_jh=l_jh,  upper_jh=C_jh*l_jh.

Their ratio is exactly C_jh, so the formal column denominator is
sum_h c_h C_hj², precisely as in the query. For three rows, the
minimum is simply min(a_0,min(a_1,a_2)); a minimizer exists by the
two elementary binary-min cases.

This construction needs only the upper cross inequalities, not their
attainment. Thus a formal client may prove a stronger statement with
weaker premises and still cover every exact-max query assignment.
The query's independent max-attainment audit remains the justification
of its stronger specification 'EXACT maximum'. There is no need to
identify an arbitrary upper bound with a true extremum.

The denominators in theta_i sum_l r_l R_li=r_i and
tau_j sum_h c_h C_hj²=c_j are positive. Dividing these identities
therefore identifies the query variables with the formal row and column
overlap weights. The exact sum identities bind u,v to their complements.
The frozen `periodic_profile_polynomial_cuts` then gives all four
nonstrict polynomial inequalities at this exact assignment.

## 4. Scope

Positive r,c and their equal total remain explicit. Every finite phase
and auxiliary coordinate remains positive. Canonical diagonal gauge,
structural repeated-direction exclusions, optional pair-product clauses,
solver proof checking and completeness of any bounded search are
separate statements. This bridge does not claim any solver SAT/UNSAT,
global three-by-three convergence, or least period p from nonconstancy
alone for arbitrary p.
