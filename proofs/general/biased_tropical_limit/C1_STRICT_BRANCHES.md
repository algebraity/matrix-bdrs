# Uniform C1 transfer on a strict physical limiting itinerary

Agent4, 2026-11-16 UTC. Complete derivation before implementation.
This supplements the [biased limit](PROOF.md). It supplies the precise
finite-L continuation obligation for a constructive orbit; no such
orbit is asserted here. All limits and derivatives use the SAME
positive finite kernel and target arrays from that note.

## 1. Uniform strict branches in a fixed anchor gauge

Retain a,rho,gamma,m,n,L,A_i,B_j,D_L,D_infty from the linked proof.
Fix a neighborhood U in real input coordinates and a number delta>0.
Assume actual row indices h_i and column indices i_j satisfy, for
every z in U,

    a_i,h_i+z_h_i >= a_ih+z_h+delta      for h!=h_i,
    a_i_j,j+rho_i_j-A_i_j(z)
       >= a_ij+rho_i-A_i(z)+delta       for i!=i_j.      (1)

Empty lists of inequalities are harmless. The first line specifies
every unique row maximum. The second specifies every unique winning
row in the outer maximum B_j (equivalently the minimum in D_infty).
These are genuine physical nested branches, not freely chosen copying
matrices. On U,

    D_infty,j(z)=gamma_j+a_i_j,h_i_j+z_h_i_j
                                     -a_i_j,j-rho_i_j. (2)

For dynamics use a fixed actual anchor j0 and coordinates z_j-z_j0
on R^(n-1). Insert the representative z_j0=0 on input and subtract
the output coordinate j0. Call these maps d_L,d_infty. No state-dependent
gauge is used. The quotient norm below is the ordinary maximum norm
on these n-1 anchored coordinates.

## 2. Exponential C0 bound after the common scalar is removed

Put epsilon=exp(-L*delta). The exact finite sums in (3) of the linked
proof obey stronger bounds on U:

    1<=s_i<=1+(n-1)*epsilon,
    1/[1+(n-1)*epsilon]<=t_j<=1+(m-1)*epsilon.           (3)

The lower bound uses the selected outer term and its row denominator;
all losing outer terms are at most epsilon. Thus

    -log(1+(m-1)*epsilon)<=-log t_j
                              <=log(1+(n-1)*epsilon).

The terms log R_L-log C_L are common to every output coordinate.
Using log(1+x)<=x for x>=0 and subtracting two coordinates proves
the UNIFORM strict-branch bound

    ||d_L(z)-d_infty(z)||_infty
                         <=(m+n-2)*epsilon/L.          (4)

This estimate does not neglect normalization of exponentially small
target probabilities. Their leading rho,gamma are already present in
(2); their remaining normalization is exactly the common scalar
removed in the fixed projective gauge.

## 3. Differentiate the actual finite sums, not the limiting formula

Use the exact posterior probabilities

    pi_ih=exp(L*(a_ih+z_h-A_i(z)))/s_i(z),
    nu_j=sum_i r^L_i*pi_ij,
    alpha_ij=r^L_i*pi_ij/nu_j.

For each i, pi_i is a positive probability; for each j, alpha_.j
is a positive probability over rows. Direct differentiation of (1)
in the linked proof gives

    (D D_L(z))_jh=sum_i alpha_ij*pi_ih.                 (5)

For clarity, the derivative of nu_j with respect to z_h is
L*(delta_jh*nu_j-sum_i r^L_i*pi_ij*pi_ih); substituting it into
z_j-(log nu_j-log c_j^L)/L gives exactly (5).

The row gap in (1) yields

    ||pi_i-e_h_i||_1<=2*(n-1)*epsilon.

The column-conditional weights alpha are proportional to the outer
terms exp(L*(a_ij+rho_i-A_i-B_j))/s_i. Their selected term is at
least 1/n and each losing term at most epsilon. Consequently

    1-alpha_i_j,j<=n*(m-1)*epsilon.

Insert these inequalities into (5), first replacing every pi_i by
its selected coordinate vector, then retaining the selected row i_j.
If P_jh=delta_(h,h_i_j) is the derivative of (2), the rowwise bound is

    max_j sum_h |(D D_L)_jh-P_jh|
                     <=2*[(n-1)+n*(m-1)]*epsilon
                      =2*(m*n-1)*epsilon.              (6)

The input representative map of the anchor gauge has maximum norm
one. Each output row of d_L-d_infty is a difference of two full
rows in (6). Hence the induced maximum-norm derivative bound is

    ||D d_L-D d_infty||_infty
                             <=4*(m*n-1)*epsilon.       (7)

Equations (4),(7) prove uniform C1 convergence on every uniform strict
branch neighborhood. For m=n=3 the respective constants are
4*exp(-L delta)/L and 32*exp(-L delta).

## 4. Compose a finite actual itinerary without assuming it persists

Let the anchored pair map be

    f_L(x,y)=(d_L(2*x-y),x),
    f_infty(x,y)=(d_infty(2*x-y),x).                   (8)

Suppose a proposed limiting orbit Z_0,...,Z_(p-1),Z_p=Z_0 has strict
nested branch inequalities at every extrapolated input. Because there
are finitely many strict inequalities, choose delta>0 and small open
neighborhoods of the phase points on which all gaps are at least
2*delta. Continuity of the finite number of limiting affine prefixes
gives a closed starting ball B around Z_0 whose limiting prefixes
remain inside those neighborhoods with a positive margin.

The GLOBAL C0 bound and finite-horizon estimate in the linked proof
now show that, for all sufficiently large L, the actual finite-L
prefixes from every point of B stay in the corresponding neighborhoods.
Only AFTER this step may the strict bounds (4),(7) be applied to those
actual prefixes. Thus their use does not presume itinerary persistence.

On this fixed itinerary each limiting derivative is constant. The
actual and limiting anchored one-step derivatives have norm at most
6: the full column derivative is stochastic, an anchored derivative
has norm at most 2, and (8) multiplies its row bound by at most 3.
Their difference is bounded by 12*(m*n-1)*exp(-L delta). Expanding a
product difference one factor at a time therefore gives the sufficient
uniform p-return derivative estimate

    ||D f_L^p-D f_infty^p||_infty
       <=p*6^(p-1)*12*(m*n-1)*exp(-L delta).           (9)

Likewise its return-value error tends to zero, for example by the
finite sum of one-step errors amplified by at most 6 at each prefix.
No infinite-horizon estimate has been asserted to obtain (9).

## 5. A precise sufficient continuation mechanism

Suppose the proposed strict limiting cycle additionally has

    D f_infty^p(Z_0)=0.                               (10)

Because the itinerary is affine and fixed on B, its return map is
then IDENTICALLY Z_0 on B. Equations (4),(9) imply that for sufficiently
large L the actual f_L^p maps B into itself and has Lipschitz constant
at most 1/2 there. For instance first choose B with radius r, then
choose L so the uniform return-value error is at most r/2 and the
bound in (9) is at most 1/2. The finite-dimensional closed ball is
complete, so the elementary contraction iteration gives its unique
return fixed point Z_L. Its distance from Z_0 tends to zero. It is
a locally attracting cycle of the ACTUAL positive finite-L recurrence,
not a cycle of an independently selected affine switching system.

This conclusion is conditional on an actual strict limiting cycle
satisfying (10); none has been provided in this note. Nonconstancy or
least period must also be checked from that supplied orbit and retained
under the finite-L displacement. The original positive matrix/start
binding is the explicit column-gauge construction in Section3 of the
linked proof. Real phases yield positive real original data; rational
physical data or an exact specified finite L require additional
certification and are not implied merely by this existential transfer.

Two consecutive stages whose anchored d_infty derivative is zero give
a convenient sufficient case of (10). A zero stage has pair derivative

    N=[[0,0],[I,0]], N^2=0.

Choose the cycle base immediately before those two stages. Their
consecutive product is zero, so the whole return derivative is zero.
All earlier/later branch and recurrence constraints remain necessary.
These zero stages cannot be inserted freely into an inadmissible word.

## 6. Integer-return restriction and remaining constructive task

In the anchor gauge a strict limiting derivative copies or subtracts
actual coordinate entries, so every pair derivative in (8) and its
return product W are integer matrices. If every eigenvalue of W has
modulus strictly below one, W must be nilpotent. Indeed write its monic
integer characteristic polynomial as t^k q(t), q(0)!=0. If q has any
roots, the absolute product of all its roots is strictly below one,
whereas |q(0)| is a nonzero integer. This is impossible. Thus the
characteristic polynomial is a pure power of t; the elementary
characteristic-polynomial identity gives a finite power of W equal to
zero. A zero return is sufficient, and a nonzero nilpotent return could
also be handled by a further iterate and the same contraction argument.

This restriction and the decreasing-delta selector condition in the
linked proof sharply constrain a proposed attractive witness. They
do not produce one. The open constructive problem is to supply an
admissible full-rank-three orbit, or instead prove a genuine global
work estimate for the actual class. No code, search, solver assertion,
restricted convergence theorem or production input is introduced here.
