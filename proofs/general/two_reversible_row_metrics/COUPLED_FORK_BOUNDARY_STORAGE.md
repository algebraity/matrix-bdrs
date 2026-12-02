# A closed storage law for the complementary fork boundary map

Agent4, 2026-11-17 UTC. Complete analytic derivation before use or
computation. This derives the transpose-shaped boundary dynamics
directly; no transposition equivalence of inertial histories is assumed.
The strictly positive near-diagonal problem remains open. The final
section classifies bounded-force limiting posterior supports, without
asserting an exhaustive infinite-time scattering decomposition.

## 1. The literal nonnegative map and its produced domain

Use the fixed fork, with one low column L and two high columns0,1,

    Kfork=[[1,1,1],[0,1,0],[0,0,1]].

First take raw equal targets r=c=(1,1,1), of total3. For every positive
bare input z=(zL,z0,z1), multiplication and reciprocal column sums give

    Lplus=zL+z0+z1,
    Hi_plus=zi/(1+zi/Lplus), i=0,1.                 (1)

Every denominator is positive. For arbitrary positive Q0,Q1, let
Qn=(Ln,H0n,H1n) satisfy the actual inertial recurrence

    z_j,n=Q_j,n^2/Q_j,n-1, Q_n+1=S_Kfork(z_n), n>=1.

All future profiles remain strictly positive. Define

    r_n=Ln/L_n-1, h_i,n=Hi,n/Hi,n-1,
    u_i,n=Hi,n/Ln.

At every PRODUCED state n>=2, put w_i=zi,n-1/Ln. Equation(1) implies

    0<w_i<1, w0+w1<1,
    u_i,n=w_i/(1+w_i),
    0<u_i,n<1/2, sum_i u_i,n/(1-u_i,n)<1.           (2)

These are derived output-domain statements. They are not imposed on
an arbitrary initial pair. In particular, 1-u_i,n is always positive
on every pair where the storage below is used.

## 2. Exact multiplicative velocities and coupled storage

The low update in(1) and the definition of the bare input give

    r_n+1-r_n=sum_i h_i,n*u_i,n>0.                  (3)

The high update at the preceding step gives, for n>=2,

    h_i,n=h_i,n-1/(1+w_i)
         =h_i,n-1*(1-u_i,n).                       (4)

Thus the low multiplicative velocity increases, while each high
velocity decreases. Define one CURRENT/PREVIOUS pair storage

    A_n=r_n+sum_i h_i,n/(1-u_i,n)
       =r_n+sum_i h_i,n-1.                        (5)

The second equality is a proved identity(4), not an assumption of
an independently supplied third state. Subtracting consecutive(5),
and using(3),(4), proves the exact physical square loss

    A_n+1-A_n
      =sum_i[h_i,n*u_i,n+h_i,n-h_i,n-1]
      =-sum_i h_i,n-1*u_i,n^2<0.                  (6)

Equivalently,

    A_n=r_n+h_0,n+h_1,n+C_n,
    C_n=sum_i h_i,n-1*u_i,n>0.                    (7)

The interaction term is retained. This is the complementary fork
law to the star's common-high square: here the two separate high
channels pay the sum of their two squares exactly.

## 3. The actual column entropy and gauge-invariant loss

At the same bare input z_n, the first row posterior of Kfork is
(1-w0-w1,w0,w1); its other two rows are deterministic at their own
high columns. Consequently the RAW column marginal is

    nu_L=1-w0-w1<1, nu_i=1+w_i>1, sum_j nu_j=3.     (8)

Every entry is strictly positive. The ordinary column map is
S(z)_j=zj/nu_j, so the product of the three current multiplicative
velocities P_n=r_n*h_0,n*h_1,n satisfies

    P_n+1/P_n=1/product_j nu_j,n>1.                 (9)

Strictness is AM-GM, since the three positive entries in(8) are not
all equal. Define J_n=A_n/P_n^(1/3), n>=2. Under a geometric common
cumulative gauge Q_n -> a*b^n*Q_n with a,b>0, all velocities and A
scale by b, whereas P^(1/3) scales by b; J is invariant. Any two
independent positive rescalings of a single pair extend to such a
geometric gauge, so J is a genuine projective pair function.

By(7), A_n>=sum_j R_j,n>=3P_n^(1/3), hence J_n>=3. Put

    alpha_n=(sum_i h_i,n-1*u_i,n^2)/A_n in(0,1),
    K_n=KL((1/3,1/3,1/3) || nu_n/3)
       =-(1/3)*sum_j log nu_j,n>0.

Equations(6),(9) give the exact strict law

    log J_n-log J_n+1=-log(1-alpha_n)+K_n
                          >=alpha_n+K_n>0.        (10)

Thus every finite generated block satisfies the closed bound

    sum_(n=2)^N(alpha_n+K_n)<=log(J_2/3).           (11)

No numerical energy, integral, trajectory or root was evaluated.

## 4. Every forward fork history has finite impulses and escapes

Set B=A_2 and p=P_2>0. Equations(6),(9) imply for all n>=2

    0<R_j,n<=B, P_n>=p,
    R_j,n>=p/B^2=:mu>0.                            (12)

Indeed A_n contains the low current velocity and the two previous
high velocities, which dominate the current high velocities by(4).
The low velocity increases and the highs decrease, all with the
positive bounds(12). Each therefore tends to a finite positive
limit; the logarithmic velocities have finite total variation.

Telescoping(4), using h_i,n-1>=mu, gives

    sum_(n>=2)u_i,n<infinity, i=0,1.               (13)

Both u_i,n tend to zero: the low profile dominates both high
profiles in the forward tail. All physical velocity impulses in
(3),(4) are finite. Moreover lim r_n>=lim h_i,n for both i. Otherwise
u_i,n+1/u_i,n=h_i,n+1/r_n+1 would eventually exceed one by a fixed
factor, contradicting u_i,n->0. This includes simultaneous,
asymmetric, overlapping and sequential fork interactions.

For a COMPLETE two-sided scattering history, assume explicitly that
the positive velocity limits exist and u_i,n->0 at both infinities.
Equation(7) then gives C_n->0 at both ends. Taking endpoints in(10)
and retaining any one strictly positive finite loss yields

    (sum_j R_j,out)/(product_j R_j,out)^(1/3)
       <(sum_j R_j,in)/(product_j R_j,in)^(1/3).    (14)

The incoming conditions are premises, not a claimed backward
extension of every initial pair. No max/min velocity contraction
is asserted or needed for this normalized sum-exponential payment.

## 5. Literal original boundary matrices converge

The bare ratios obey

    zi,n/zL,n=u_i,n*h_i,n/r_n ->0

by(12),(13). Thus the first row posterior tends to its diagonal
point mass, the other two rows are already diagonal, and nu_n->1.
The actual scaled matrix is

    M_n+1,ij=Kfork_ij*S(z_n)_j/(Kfork*z_n)_i
             =pi_ij,n/nu_j,n -> identity_ij.        (15)

For ORIGINAL input M0=Kfork and arbitrary positive auxiliary v0,
take the deterministic cumulative seed Q0=1/v0,Q1=1. An exact
scaling induction proves(15): a current matrix diag(a_n)Kfork
diag(Q_n), with auxiliary Q_n/Q_n-1, has row denominator
a_n,i*(Kfork*z_n)_i. The new auxiliary is Q_n+1/Q_n and the new
matrix is(15). The positive diagonal ensures all row/column sums
and divisions remain positive despite structural zeros.

For original equal target masses C/3, the column recurrence is the
same and the matrix output is C/3 times(15). Hence every such
original boundary history converges to (C/3)I. The off-diagonal
limit support vanishes; finite positive limit scaling factors are
not asserted for this nonnegative input.

## 6. Why stars and forks are the bounded-force near-diagonal layers

This is a separate finite-support observation, not a global
decomposition theorem. Let K_epsilon,ii=1 and
K_epsilon,ij=epsilon*a_ij for six FIXED positive a_ij. Let epsilon
tend to zero and allow arbitrary positive inputs Q_epsilon. Pass
to a convergent subsequence of the three posterior rows pi.
Suppose the limiting column sums nu_j are ALL strictly positive.

Then every limiting diagonal pi_jj is strictly positive. For if
pi_jj->0, some k!=j has epsilon*Qk/Qj->infinity after a further
subsequence. In every other row i, the ratio of its k contribution
to its j contribution also tends to infinity: for i distinct from
j,k it is (a_ik/a_ij)*Qk/Qj, and for i=k it is
Qk/(epsilon*a_kj*Qj). Therefore every pi_ij->0, contradicting the
positive limiting nu_j. The row j itself already has pi_jj->0.

The nonself edges with positive limiting posterior weight cannot
contain a directed cycle: multiplying pi_ij/pi_ii around that cycle
gives epsilon^k times the fixed product of a_ij, whereas the left
side has a positive limit. Nor can there be a directed two-edge
path i->j->k with three distinct labels. The edge j->k gives
Qk/Qj of order1/epsilon, so in row i the k contribution dominates
its positive j contribution, a contradiction.

On three vertices, an acyclic nonself graph without a two-edge
directed path is empty, a single edge, a common-source fork, or a
common-target star. Thus every NONTRIVIAL bounded-force posterior
limit is a single-wall, fork or star layer with positive retained
diagonals. Their positive edge coefficients can be reduced to one
by fixed row/column gauges, since each support graph is a tree.
This observation does not identify different temporal layers or
transpose their dynamics. The fork and star storage proofs are
separate literal calculations.

If a limiting nu_j vanishes, the corresponding log force can
diverge, and the hypothesis above fails. Those fast transitions,
all changes between layers, and accumulated finite-epsilon errors
are still unclosed. On a chosen compact positive layer chart the
ordinary rational formulas have the usual finite-prefix continuous
limit, but no infinite-time error estimate follows. No positive
kernel global theorem, certified orbit or numerical campaign is
supplied by this paper.
