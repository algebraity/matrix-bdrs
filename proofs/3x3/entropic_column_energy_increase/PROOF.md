# The exact dual-column entropy energy can increase on a canonical positive 3x3 history

Coordinator, 2026-11-17 UTC. Complete analytic proof BEFORE any specialized
implementation, numerical evaluation or use. This addresses precisely
E=H(p_current)+D_Psi(p_previous,p_current) from ENTROPIC_COLUMN_WORK,
not the old row Jensen energy or its current-probability variants.
It rejects pointwise decrease of this exact candidate, including on a
genuine canonical original history. It does NOT prove non-convergence,
failure of a cumulative work estimate, or failure of the unoptimized
arithmetic inverse-barrier energy.

## 1. One exact positive family and its canonical original start

Let u>=2 be real, delta=u^-8, a=1-delta, S=2+delta, and

    K=J-aI, so Kii=delta and Kij=1 for i!=j.

All entries are positive. The eigenvalues S,-a,-a are nonzero, so K
has full rank three. Use BOTH original target vectors (S,S,S), whose
common total is C=3S. Thus this literal original input K is already
balanced. Normalize the targets to r=c=(1/3,1/3,1/3) only when writing
probability joints and entropies. The common target scale cancels
from the ordinary cumulative-column map.

For a positive bare input of direction (1,1,h), symmetry preserves
this two-class direction under the SAME ordinary map. Its outgoing
third/first coordinate ratio is

    f_delta(h)=(A+B*h)/(D+E*h),
    A=3+3delta, B=1+delta+delta^2,
    D=4+delta+delta^2, E=3delta.                            (1)

To verify this, the two distinct row denominators of K*(1,1,h) are
1+delta+h and 2+delta*h. The first-column denominator of the next
column map is (1+delta)/(1+delta+h)+1/(2+delta*h), and its third-column
denominator is 2/(1+delta+h)+delta/(2+delta*h). Their ratio, first
divided by third, is exactly (1).

Put M=u^2 and choose the ORIGINAL positive auxiliary

    v_initial=(1,1,H), H=(M*D-A)/(B-M*E).                  (2)

For u>=2 the denominator is at least 1-3u^-6>=61/64>0. The numerator
is at least 4u^2-3-3delta>0. Thus H is positive and (1) gives
f_delta(H)=M exactly. All these data are rational for integer u>=2.

The canonical raw cumulative seeds are Q0=1/v_initial and Q1=ones,
with Q_(n+1)=ordinary_K(Q_n^2/Q_(n-1)). Writing only their projectively
invariant third/first ratios, the first four physical steps are

    bare h1=H,          output Q2 ratio=M,
    bare h2=M^2=u^4,    output Q3 ratio=N=f_delta(h2),
    bare h3=N^2/M,      output Q4 ratio=L=f_delta(h3),
    bare h4=L^2/N,      output Q5 ratio=f_delta(h4).        (3)

Common raw scales cancel from both the next ratio and the physical
row projection below. The SAME original K, start, auxiliary and target
vectors are used at all four steps. No invented predecessor or
transposition is involved.

## 2. The exact physical joints and the precise dual energy

For a bare direction (1,1,h), let Pi(h) be the ACTUAL row-normalized
intermediate, divided by the original total C. It is the probability
joint

    Pi(h)=(1/3)*diag(1/(1+delta+h),
                        1/(1+delta+h),1/(2+delta*h))
                      *K*diag(1,1,h).                    (4)

Its rows are exactly r. Write p(h) for its column marginal. Directly,

    p_low(h)=(1/3)*[(1+delta)/(1+delta+h)+1/(2+delta*h)],
    p_high(h)=(1/3)*[2h/(1+delta+h)+delta*h/(2+delta*h)].  (5)

Thus p(h)=(p_low,p_low,p_high) and its total is one. Its column
projection is the normalized original matrix output at that step.

For two such joints define their conditional row divergence

    Kcond(Pi_old,Pi_new)
       =sum_j p_old,j KL(Pi_old(.|j)||Pi_new(.|j))
       =KL(Pi_old||Pi_new)-KL(p_old||p_new)>=0.            (6)

The second equality is the finite KL chain rule. In particular
Kcond<=KL(Pi_old||Pi_new). The conditioning is on the COLUMN; the
conditional probabilities are on rows, and their weight is p_old.

This is exactly D_Psi(p_old,p_new) in ENTROPIC_COLUMN_WORK. Briefly,
for F(z)=sum_i r_i log((K exp(z))_i), its conjugate Fstar satisfies
D_Fstar(p_old,p_new)=KL(Pi_old||Pi_new): expand the log coupling ratio,
use the common row marginal r, and use grad Fstar(p_new)=z_new in the
fixed mean-zero plane. Subtracting the entropy divergence
D_H(p_old,p_new)=KL(p_old||p_new) gives (6) for Psi=Fstar-H.
All inputs here are in the positive physical chart; K has full column
rank, so the accepted strictly convex Psi derivation applies.

Let Pi_k=Pi(hk), p_k=p(hk) for the physical steps in (3), and define

    mathcalE_k=Hc(p_k)+Kcond(Pi_(k-1),Pi_k), k>=2,
    Hc(p)=sum_j p_j log(p_j/c_j), c_j=1/3.               (7)

In the indexing of ENTROPIC_COLUMN_WORK, p_(k+1) there equals p_k
here, and its E_(k+1) equals mathcalE_k. We compare mathcalE_4 to
mathcalE_3, i.e. the THIRD to FOURTH literal original matrix outputs,
or E5-E4 in that paper. Both energies occur after the honest positive
output prefix.

## 3. The two earlier joints approach the SAME boundary joint at rational rates

All the following limits are as u tends to positive infinity. From (1),

    N/u^4 ->1/4,
    h3/u^6 ->1/16,
    L/u^6 ->1/64,
    h4/u^8 ->1/1024.                                    (8)

For example N/u^4=[A/u^4+B]/[D+3u^-4] tends to 1/4. Then
delta*h3 tends to zero, so L/h3 tends to 1/4, proving the remaining
claims. Thus h2,h3 tend to infinity, while delta*h2 and delta*h3
both tend to zero. Substitution in (4) yields

    Pi_2,Pi_3 -> Pi0=[[0,0,1/3],
                     [0,0,1/3],
                     [1/6,1/6,0]],
    p_2,p_3 -> p0=(1/6,1/6,2/3).                        (9)

Convergence to the same boundary joint alone would NOT prove that
their KL divergence tends to zero. The following elementary rational
rate lemma supplies the missing fact.

If positive probability entries U_i(u),V_i(u) are rational functions
of u, positive for all sufficiently large u, and both vectors converge
to the SAME possibly boundary probability vector, then

    KL(U(u)||V(u)) ->0.                                 (10)

Indeed every nonzero rational function R positive eventually has
R(u)=c*u^k*(1+o(1)), c>0 and integer k. Hence log(U_i/V_i)=O(log u).
If the common limit at i is positive, U_i*log(U_i/V_i) tends to zero
directly. If it is zero, U_i=O(u^-s) for an integer s>=1, so the same
term tends to zero because u^-s*log u tends to zero. There are only
finitely many entries, proving (10).

Every entry of Pi_2 and Pi_3 is a positive rational function of u by
(1)--(4). Applying (10) to their flattened joint arrays, then (6),
gives

    0<=Kcond(Pi_2,Pi_3)<=KL(Pi_2||Pi_3) ->0.

The continuity of entropy on the positive limiting vector p0 therefore
proves the FULL energy limit

    mathcalE_3 -> Hc(p0).                               (11)

This is an analytic limit, not an evaluated decimal approximation.

## 4. The next target entropy has a strictly larger rational limiting profile

In contrast, (8) gives delta*h4 -> d=1/1024. Equations (5) give

    p_4 -> pstar=(1024,1024,4099)/6147,
    pstar_high=2/3+1/6147.                              (12)

For a profile ((1-t)/2,(1-t)/2,t), put

    h(t)=t*log(3t)+(1-t)*log(3(1-t)/2).

Direct differentiation gives h'(t)=log(2t/(1-t)). For t>=2/3 this
is at least log4>0. Therefore the limiting entropy gap satisfies

    Hc(pstar)-Hc(p0)
       >=(log4)/6147 >1/6147.                           (13)

The final elementary inequality log4>1 follows, for example, by
integrating 1/t on [1,2] and [2,4] and comparing strictly with the
constant lower bounds 1/2 and 1/4, respectively.

By (6)--(7), mathcalE_4>=Hc(p_4). Combining (11)--(13) gives

    liminf_(u->infinity) [mathcalE_4-mathcalE_3]
        >=Hc(pstar)-Hc(p0)>1/6147.                       (14)

Consequently, for EVERY sufficiently large integer u, the strictly
positive rational original data (1)--(2) satisfy

    mathcalE_4-mathcalE_3 >1/12294>0.                    (15)

No particular finite threshold for u has been evaluated or claimed.
The rational lower bound in (15) follows from the strict limiting
gap; it is an existence result on an explicit rational family.

## 5. Exact consequence and the unaffected convergence problem

This is a physical increase of precisely the dual-column energy (7),
on the SAME original canonical history, third to fourth output.
The exact work law from ENTROPIC_COLUMN_WORK reads

    E5-E4=C4-KL(p4||p5),

where the indices in this last display are that paper's indices.
Thus its pointwise target C_n<=KL(p_n||p_(n+1)) is FALSE even for
positive full-rank 3x3 matrices with uniform targets. It cannot be
assumed or proved as an unrestricted one-step convergence mechanism.

The weaker cumulative budget with a finite endpoint constant remains
undecided: the input parameter u changes along the explicit family,
and each fixed input could pay this finite gain through later losses.
No periodicity, divergent trajectory, nonconvergent matrix, failure
of the distinct arithmetic inverse-barrier energy, or arbitrary-target
counterexample is claimed. The true requested convergence question
for general positive3x3/3xn/mx3 remains open.

Independent full mathematical and semantic reviews are required before
using this guard. No solver, compiler, simulation, finite-u energy
evaluation, frozen-source mutation or README change was performed.
