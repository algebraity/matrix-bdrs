# Exact necessary polynomial cuts for positive three-by-three cycles

Agent2, **2026-11-16 UTC**. Complete proof supplied to Agents3/4
before production use. The coordinator owns all solver code and
processes. This proof introduces no numerical worker or solver run.
The universal no-two/no-three and generic hybrid convergence theorems
have complete Lean chains; the new gauge/profile/polynomial client
must have its own matching verification scope.

Throughout r,c are positive probability vectors of length3 and K is
strictly positive. Equal positive totals other than one normalize by
the same total without changing S_K. Write

\[
S_K(z)=c/[K^T(r/(Kz))].
\]

## 1. A complete kernel gauge, with free phase zero

For positive diagonal factors alpha,beta, direct cancellation gives

\[
S_{\operatorname{diag}(\alpha)K\operatorname{diag}(\beta)}(z)
=\operatorname{diag}(\beta)^{-1}S_K(\operatorname{diag}(\beta)z).
                                                               \tag{1}
\]

Positive row factors cancel exactly. Hence if positive representatives
q^t obey S_K((q^t)^2/q^(t-1))=lambda_t q^(t+1), then
q'^t=diag(beta)^(-1)q^t obey the same equations for the transformed
kernel, with the same positive gauges. This is reversible. Dividing
each q'^t by its own positive final coordinate gives an equivalent
anchor-one profile, allowing different positive phase gauges.

Choose alpha_i=1/K_i0 and beta_j=K_00/K_0j. Then the canonical kernel is

\[
K'=\begin{pmatrix}1&1&1\\1&A&B\\1&C&D\end{pmatrix},\quad
K'_{ij}=\frac{K_{00}K_{ij}}{K_{i0}K_{0j}},\quad A,B,C,D>0.    \tag{2}
\]

Thus this canonical form loses no positive projective cycle when all
phase directions remain free except for ONE anchor coordinate each.
In particular q^0 must remain free; setting every q^0_j=1 as well as
fixing (2) is not a generally justified completeness reduction. The
physical canonical kernel need not equal the eventual original input.
The marginal vectors r,c remain unchanged by (1).

## 2. Exact polynomial orbit equations and valid original realization

Let p>=2, indices t modulo p, and set q^t_2=1 with all q^t_j>0.
Define the positive polynomial input and row sums

\[
\widetilde z^t_j=(q^t_j)^2\prod_{h\ne j}q^{t-1}_h,\quad
L^t_i=\sum_jK_{ij}\widetilde z^t_j,\quad
E^t_j=\sum_i r_iK_{ij}\prod_{l\ne i}L^t_l.
\]

All L and E are strictly positive. Moreover tilde z is the positive
scalar product_h qprev_h times qcur^2/qprev, and
E_j=(product_i L_i) [K^T(r/(K tilde z))]_j. Therefore precisely
the normalized projective transition is expressed by the polynomials

\[
c_2q^{t+1}_j E^t_j=c_j E^t_2\qquad(j=0,1).                 \tag{3}
\]

Positive homogeneity of S removes the input scalar. Conversely, (3)
with positivity gives a unique positive lambda_t such that
S_K(qcur^2/qprev)=lambda_t qnext; its anchor is lambda_t=S_K(z)_2.
No zero-denominator solutions were introduced. Require additionally

\[
\bigvee_{1\le t<p,\,j<2} q^t_j\ne q^0_j                 \tag{4}
\]

to exclude constant direction profiles. Least period may be a proper
divisor of p unless further justified constraints are supplied.

A degree-lowering equivalent formulation may instead use positive
auxiliaries z_tj,L_ti,a_ti,d_tj with

\[
z^t_jq^{t-1}_j=(q^t_j)^2,\quad
L^t_i=\sum_jK_{ij}z^t_j,\quad a^t_i L^t_i=r_i,\quad
d^t_j=\sum_iK_{ij}a^t_i,\quad
c_2q^{t+1}_j d^t_j=c_jd^t_2\quad(j<2).                    \tag{5}
\]

Positive q,L uniquely determine z,a,d, so this variant is equivalent
to (3) and has no hidden boundedness assumption on its auxiliary
variables. It uses only polynomial equalities of degree at most three.

Any positive nonconstant profile constructs a valid ORIGINAL failure:

\[
M=K\operatorname{diag}(q^0),\quad v^{-1}=q^0/q^{p-1}.
\]

The complete [projective realization](../../general/projective_cycle_realization/PROOF.md)
proves every positive actual update. In particular
X^(t+1)=lambda_t diag(r/(Kz^t))Kdiag(q^(t+1)). This matrix tail is
p-periodic. If every phase matrix were equal, positivity of K would
force all right factors proportional, and anchor one would force all
q^t equal, contradicting (4). Hence two phase subsequences have
different constant limits, so the original matrix sequence does not
converge. Full pairwise phase separation is unnecessary here. The
construction also covers profiles off the prescribed-current-one slice.

Universal [no-two](../../general/no_period_two/PROOF.md) and
[no-three](../../general/no_period_three/PROOF.md) exclude (3)--(4)
outright for p=2,3. For p=4,5,6 a nonconstant p-periodic profile must
have least period p, since all its smaller positive divisors are1,2,3.
For other p use the correct period-dividing-p scope or separately
exclude every proper divisor. No permutation, rank, stationary linear
advance or covariance premise may be added to a GENERAL query.

## 3. The hybrid criterion excludes all such profiles, in every gauge

Let Gamma^r_li and Gamma^c_hj be the EXACT row and column ratio
spreads, and Gamma their global maximum, as defined in the
[complete hybrid proof](../../general/hybrid_overlap_convergence/PROOF.md).
They are all unchanged under positive diagonal row/column scaling:
row ratios gain only alpha_l/alpha_i, column ratios only beta_h/beta_j,
and the spread divides the maximum by the minimum. Hence the exact
overlap sums Theta_r,Theta_c and

\[
\chi=(\sqrt\Gamma-1)/(\sqrt\Gamma+1),\qquad
\kappa=\min(\chi,1-\Theta_r)\min(\chi,1-\Theta_c)
\]

are gauge-invariant for fixed r,c. This includes M=Kdiag(q0).

If a nonconstant profile had kappa<1/3, the fully formal hybrid
convergence theorem applied to M and its displayed positive original
start would force actual matrix convergence. Section2 gives a
nonconstant periodic matrix tail, a contradiction. Thus EVERY positive
nonconstant profile necessarily satisfies

\[
\boxed{\kappa\ge1/3.}                                    \tag{6}
\]

This argument is required: all-start convergence for a particular
literal K alone would not exclude an arbitrary off-slice state cycle
without the invariant criterion and original-input recentering.

## 4. Enforcing the exact maxima with polynomial constraints

For an exact row spread R_li introduce a variable R_li>=1, require

\[
K_{lj}K_{ih}\le R_{li}K_{ij}K_{lh}\quad\hbox{for all }j,h,
\quad\bigvee_{j,h}K_{lj}K_{ih}=R_{li}K_{ij}K_{lh}.           \tag{7}
\]

Because every denominator is positive, upper inequalities plus an
attaining equality are exactly the maximum-ratio condition. Three
variables R01,R02,R12 suffice, with R_ii=1 and symmetry. Do the same
for C_hj>=1 using all row pairs i,l in the column cross-ratios.
These six spreads equal their exact values, rather than arbitrary
upper bounds.

The global Gamma is max(R01,R02,R12), also equal to the maximum
of the three column spreads. Introduce g>=1 and require

\[
g^2\ge R01,R02,R12,\qquad
(g^2=R01\ \lor\ g^2=R02\ \lor\ g^2=R12).                  \tag{8}
\]

Thus g is precisely the positive square root of the EXACT largest
cross-ratio. Alternatively enforce all81 global cross-inequalities
with g^2 and one global attaining equality. Introducing only an
upper bound could weaken a pruning constraint by choosing an
artificially large g; it would not implement the exact (6).

For canonical (2), useful exact ratio lists are:

* R01: A,1/A,B,1/B,A/B,B/A;
* R02: C,1/C,D,1/D,C/D,D/C;
* R12: C/A,A/C,D/B,B/D,BC/(AD),AD/(BC);
* C01: A,1/A,C,1/C,A/C,C/A;
* C02: B,1/B,D,1/D,B/D,D/B;
* C12: B/A,A/B,D/C,C/D,BC/(AD),AD/(BC).

Each spread is the maximum of its six listed positive ratios;
reciprocal pairs make the maximum at least one. An inequality
R>=num/den becomes R*den>=num, and an attaining equality becomes
R*den=num. All cleared denominators are strictly positive.

## 5. Four low-degree hybrid inequalities, without min or division

Set R_ii=C_jj=1 and use the symmetric exact spreads in

\[
A_i=\sum_l r_lR_{li}>0,\qquad
B_j=\sum_h c_hC_{hj}^2>0.
\]

Introduce positive theta_i,tau_j with polynomial equations
theta_i A_i=r_i and tau_j B_j=c_j. Define u,v by

\[
u+\sum_i\theta_i=1,\qquad v+\sum_j\tau_j=1,
\qquad u,v\ge0.                                          \tag{9}
\]

The quantities are exactly 1-Theta_r,1-Theta_c and lie in[0,1).
For any nonnegative chi,u,v,

min(chi,u)min(chi,v)=min(chi^2,chi*u,chi*v,u*v).

Indeed each of the four products is at least the left side, and
one equals it by choosing the minimizing factor in each position.
Since g+1>0, condition (6) is therefore equivalent to the FOUR
polynomial inequalities

\[
\boxed{\begin{aligned}
3(g-1)^2&\ge(g+1)^2,\\
3(g-1)u&\ge g+1,\\
3(g-1)v&\ge g+1,\\
3uv&\ge1.
\end{aligned}}                                           \tag{10}
\]

Use NONSTRICT inequalities: equality kappa=1/3 is not excluded by
the proved convergence criterion. Every transformation in (7)--(10)
is exact polynomial algebra over positive data. No floating-point
square root, approximate maximum or minimum approximation is used.

## 6. The exact infinite-family exclusion in canonical variables

The infinite [K_L family](../hybrid_column_dominant_family/PROOF.md)
uses [[1,1,1],[L,1,1],[1,L,1]]. Its canonical form under (2) is

\[
\begin{pmatrix}1&1&1\\1&1/L&1/L\\1&L&1\end{pmatrix}.
\]

Thus within (2), the locus is A=B, AC=1, D=1, C=L>=4.
The column marginal c=(1,1,T)/(T+2) is characterized by c0=c1
and T=c2/c0. The closed threshold T>=4L^2(L-2)/(L+1) becomes

\[
c_2(C+1)\ge4c_0C^2(C-2).                                 \tag{11}
\]

All factors cleared are positive. For arbitrary positive r, this
family has kappa<1/3, including its threshold boundary. Sections2--3
therefore exclude a nonconstant periodic profile on the conjunction

\[
C\ge4,\quad A=B,\quad AC=1,\quad D=1,\quad c_0=c_1,
\quad\text{(11)}.
\]

Its negation is a safe additional polynomial Boolean constraint.
Mathematically it is already implied by exact (6), so any added
propagation benefit is an implementation matter, not an additional
independent exclusion theorem. Permuted family instances require
the corresponding relabeling of K,c and recanonicalization; arbitrary
unproved symmetry constraints must not be substituted.

## 7. Search scope and proof status

Finite bounds on A,B,C,D, normalized q coordinates or marginal
components restrict the search region. They are not gauge identities.
In particular a floor such as r_i,c_j>=1/100 does not cover all
positive marginals. Canonicalizing a raw bounded matrix/state can
change its normalized bounds; the same numerical box is not
automatically preserved by (1). An empty finite-period or finite-box
query is not universal3x3 convergence or exclusion of all bad orbits.

SAT requires independent fixed-data root/original-start certification.
Solver-reported UNSAT without a checked proof remains unverified.
The no-two/no-three, hybrid convergence and original-realization
components have their complete prior Lean chains. The NEW exact
gauge/profile/polynomial-cut client needs its own source/semantic
binding before a full formal production-cut claim; no new such
client or solver performance is asserted by this document alone.
