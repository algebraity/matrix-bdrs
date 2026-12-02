# A closed storage law for the simultaneous two-wall star boundary map

Agent2, 2026-11-17 UTC. Complete analytic derivation BEFORE use or
computation. This concerns the explicit NONNEGATIVE boundary kernel
below, with positive column histories. It is not an all-start result
for a strictly positive perturbation, a new energy claim for a
different kernel, or a completed unrestricted rank-three theorem.
No code, trajectory, numerical test or solver is used.

## 1. The literal boundary map and all its positive histories

Use the fixed triangular star

    Kstar=[[1,0,1],[0,1,1],[0,0,1]].

Take equal uniform row/column targets. Their common scale cancels
from the column map, so first use raw r=c=(1,1,1), of total3.
For any positive bare input z=(z0,z1,zH), the literal column map is

    L0_plus=z0+zH, L1_plus=z1+zH,
    1/H_plus=1/zH+1/L0_plus+1/L1_plus.               (1)

This follows by multiplying the displayed Kstar and taking the
three exact column denominators. Every denominator is positive
despite the zero matrix entries.

Let Q_n=(L0_n,L1_n,H_n), n>=0, have arbitrary strictly positive
Q0,Q1, and for n>=1 impose the SAME inertial column recurrence

    z_j,n=Q_j,n^2/Q_j,n-1,
    Q_n+1=S_Kstar(z_n).                              (2)

Equation (1) keeps every Q_n positive. All arguments below concern
these actual generated histories, not independently selectable
stochastic matrices or arbitrary successive states.

Define multiplicative velocities and position ratios

    R_i,n=L_i,n/L_i,n-1, i=0,1,
    R_H,n=H_n/H_n-1,
    A_i,n=L_i,n/H_n,
    sigma_n=sum_(i=0,1)1/A_i,n.

For every PRODUCED state n>=2, multiplying (1) by H_n gives

    0<sigma_n<1,
    R_H,n=R_H,n-1*(1-sigma_n).                      (3)

Thus the high velocity is strictly decreasing. The low updates
in (1),(2) give the exact identities

    R_i,n+1-R_i,n=R_H,n/A_i,n>0, i=0,1.             (4)

Both low multiplicative velocities are strictly increasing. No
ordering of their initial values or separated-wall condition is
assumed.

## 2. An exact pair-state storage and its whole-history loss

For n>=2 define

    L_n=R_0,n+R_1,n+R_H,n/(1-sigma_n).

It is a function of the CURRENT and PREVIOUS positive profiles:
all R_j,n and sigma_n use just that pair. By (3), equivalently

    L_n=R_0,n+R_1,n+R_H,n-1.                         (5)

This identity is used for its proof, not as an assumption of a
third state. The required domain sigma_n<1 is guaranteed after
one output. It must not be silently imposed on an arbitrary pair
before that prefix.

Add (4) over the two low coordinates and subtract consecutive (5):

    L_n+1-L_n=R_H,n*sigma_n+R_H,n-R_H,n-1
             =(R_H,n-R_H,n-1)*sigma_n
             =-R_H,n-1*sigma_n^2.                  (6)

Thus L_n is strictly decreasing and positive along EVERY generated
positive history after the elementary prefix. Formula (6) pays
simultaneous coupling of the two walls, including their cross term
in sigma_n^2. It uses neither a max-velocity comparison nor an
isolated single-wall approximation.

An equivalent kinetic-plus-interaction form is

    L_n=sum_(j=0,1,H)R_j,n + C_n,
    C_n=R_H,n-1*sigma_n=R_H,n-1-R_H,n>0.             (7)

The interaction storage is explicit and nonnegative. It is not
discarded at an interior step.

## 3. The actual entropy factor gives a projectively invariant law

At the same bare input z_n put

    pi_ij,n=Kstar_ij*z_j,n/(Kstar*z_n)_i,
    nu_j,n=sum_i pi_ij,n.

Each row pi is a probability vector and every nu_j is positive;
their sum is3. In fact

    nu_0=z0/(z0+zH)<1,
    nu_1=z1/(z1+zH)<1,
    nu_H=1+zH/(z0+zH)+zH/(z1+zH)>1.                (8)

The update gives, for every coordinate j,

    R_j,n+1/R_j,n=S(z_n)_j/z_j,n=1/nu_j,n.

Consequently the product P_n=R_0,n*R_1,n*R_H,n obeys

    P_n+1/P_n=1/(nu_0,n*nu_1,n*nu_H,n)>1,           (9)

where strict AM-GM uses sum nu=3 and (8). This is the actual
column entropy identity, not an arbitrary product condition.

Define the dimensionless pair storage

    J_n=L_n/P_n^(1/3), n>=2.                        (10)

Under a common geometric cumulative gauge Q_n -> a*b^n*Q_n with
a,b>0, every R_j,n and L_n scales by b, while P_n^(1/3) scales
by b. The recurrence (2) is unchanged up to that gauge by degree-one
homogeneity of S. Thus J_n is genuinely projectively invariant.
Also L_n>=sum_j R_j,n>=3P_n^(1/3), so J_n>=3.

Put alpha_n=R_H,n-1*sigma_n^2/L_n. Equation (6) and positivity
give 0<alpha_n<1. The exact normalized storage ratio is

    J_n+1/J_n=(1-alpha_n)*(nu_0,n*nu_1,n*nu_H,n)^(1/3).

For the probability vector u=(1/3,1/3,1/3) let
K_n=KL(u || nu_n/3)=-(1/3)*sum_j log nu_j,n. Then

    log J_n-log J_n+1=-log(1-alpha_n)+K_n
                                      >=alpha_n+K_n>0.           (11)

Summation pays both channels on EVERY finite block:

    sum_(n=2)^N(alpha_n+K_n)<=log(J_2/3).             (12)

No all-pair one-step energy for a strictly positive K is inferred.
The exact loss (11) belongs to this literal boundary recurrence.

## 4. Entire forward histories have finite impulses and escape the corner

Let B=L_2 and p=P_2>0. From (6),(9) and AM-GM, for all n>=2,

    0<R_j,n<=B, P_n>=p,
    R_j,n>=p/B^2=:mu>0.                             (13)

The high velocity at n=1 is also bounded below by mu, since it
is larger than R_H,2. The low velocities are monotone increasing
and the high velocity monotone decreasing, all with positive
finite bounds. Hence each R_j,n tends to a positive finite limit.
Their logarithms have finite total variation.

By (3),

    R_H,n-1-R_H,n=R_H,n-1*sigma_n>=mu*sigma_n.

Telescoping proves sum_(n>=2)sigma_n<infinity. Thus sigma_n->0,
each A_i,n->infinity, and both walls are left in the forward tail.
All cumulative low/high interactions in (4) are finite. The
outgoing relative-velocity limits satisfy

    lim R_i,n >= lim R_H,n, i=0,1:

otherwise A_i,n+1/A_i,n=R_i,n+1/R_H,n+1 would eventually be
bounded strictly below one, contradicting A_i,n->infinity.
This argument treats simultaneous, asymmetric and overlapping
star contacts without assuming a finite collision duration.

## 5. Full collision payment and literal boundary matrix completion

For a complete two-sided scattering history, assume explicitly that
as n tends to both infinities the positive velocity limits exist
and A_0,n,A_1,n tend to infinity. Forward existence/limits follow
from Section4; the incoming two-sided conditions are premises,
not an asserted inverse extension of every initial pair.
Equation (7) gives C_n->0 at both ends. Therefore (10),(11) imply
the strict full-collision kinetic comparison

    (sum_j R_j,out)/(product_j R_j,out)^(1/3)
       < (sum_j R_j,in)/(product_j R_j,in)^(1/3).     (14)

Strictness follows from any one finite positive loss in (11).
This is a centered sum-exponential velocity storage; no stronger
max/min velocity contraction is assumed.

There is also an entire FORWARD matrix conclusion for the boundary
model itself. Since A_i,n->infinity and all velocities have the
positive bounds (13),

    z_i,n/zH,n=A_i,n*R_i,n/R_H,n ->infinity.

Thus the actual row posterior matrix in (8) tends to the identity,
and nu_j,n->1. The literal scaled matrix output is

    Y_n,ij=Kstar_ij*S(z_n)_j/(Kstar*z_n)_i
             =pi_ij,n/nu_j,n -> identity_ij.         (15)

For the ORIGINAL start M0=Kstar, auxiliary v0>0, take cumulative
Q0=1/v0,Q1=1. Before original update number n>=1, a direct scaling
induction gives current matrix diag(a_n)Kstar diag(Q_n) and
auxiliary Q_n/Q_n-1, with a_1=1. Its row denominator is
a_n,i*(Kstar*z_n)_i. Its column-update denominator is Q_n,j*D_j;
the new auxiliary is Q_n+1/Q_n and the new original matrix is
exactly Y_n in (15).
All divisions are valid from the positive diagonal support. This
proof does not apply a frozen strict-positive-K theorem to zeros.

For original equal targets C/3, the column recurrence is identical
and the matrix output is C/3 times (15). Hence this nonnegative
boundary model converges to (C/3)I for EVERY positive auxiliary.
The limiting off-diagonal support vanishes; finite positive
scaling factors for that boundary limit are NOT claimed.

## 6. What this does and does not settle

The simultaneous two-wall boundary interaction has a closed
projective pair storage, an explicit positive finite-block loss,
finite total velocity impulses and the stated full-collision and
boundary-matrix conclusions. This is stronger than adding two
isolated-wall comparisons, since (6) retains their common high
channel and coupled square exactly.

For a strictly positive near-diagonal K, the other small entries
remain present. Equations (1),(3),(6) are then modified, and
persistent errors cannot be discarded or summed without proof.
No finite-positive-epsilon transfer, all-start theorem for that
family, or unrestricted positive3x3 convergence follows here.
The actual SAME-kernel correction/payment remains the next gap.
All existing positive-kernel proofs, source packages and numerical
candidates remain unchanged. No computation was performed.
