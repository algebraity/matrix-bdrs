# Contrast-independent posterior bounds on every produced state

Agent2, 2026-11-17 UTC. Complete derivation BEFORE use. This is an
actual-history constraint for the ordinary column response used inside
the inertial recurrence. It is not an all-history convergence theorem.
There is no code, parameter test, trajectory, solver or numerical
evaluation. All existing frozen sources remain unchanged.

## 1. One full response and its next row projection

Let K be any positive finite m by n matrix, and r_i,c_j>0 have the
same original total R. For z_j>0 set

    A_ij=r_i Kij zj/(Kz)_i,  m_j=sum_i A_ij,
    Qplus_j=zj*c_j/m_j=S_K(z)_j.

Thus A has row marginal r, and its positive column marginal m has
total R. Define its literal column projection

    B_ij=A_ij*c_j/m_j,
    b_i=sum_j B_ij.

The column marginal of B is c; in particular 0<b_i<=R. The NEXT
row projection at the produced profile Qplus is exactly

    Aplus_ij=r_i Kij Qplus_j/(K Qplus)_i
             =r_i B_ij/b_i.                         (1)

Indeed B_ij=[r_i/(Kz)_i] Kij Qplus_j, and its row sum is
b_i=[r_i/(Kz)_i](K Qplus)_i. These factors are positive, so
the claimed cancellation is valid. No independent stochastic
channel or transposed dynamics is substituted for the actual map.

Writing rmin=min_i r_i, its next column marginal satisfies

    mplus_j=sum_i r_i B_ij/b_i
                 >=(rmin/R)*c_j.                   (2)

It is also <=R because its total is R. This already gives a lower
bound depending only on the target masses, independent of K, z
or its contrast.

## 2. A sharper exact square-uniform bound

Now take an n by n kernel and raw targets r=c=(1,...,1), of total n.
The common target scale cancels from S, so this also covers original
targets C/n at arbitrary C>0. All the following column marginals
are RAW sums of n probability rows.

For each fixed row i, positivity and m_j<=n give

    b_i=sum_j A_ij/m_j
       =n-sum_j(m_j-A_ij)/m_j
       <=n-(1/n)*sum_j(m_j-A_ij)
       =n-(n-1)/n=(n^2-n+1)/n.                    (3)

Here sum_j A_ij=1 and sum_j m_j=n; each m_j-A_ij is
nonnegative. Applying (1), using sum_i B_ij=1, yields

    mplus_j>=a_n:=n/(n^2-n+1).                    (4)

Its total is n, so the other n-1 lower bounds give

    mplus_j<=b_n:=n-(n-1)*a_n,
    max_j mplus_j/min_j mplus_j
                         <=b_n/a_n=n^2-2n+2.     (5)

For n=3 these exact bounds are

    3/7<=mplus_j<=15/7,
    osc_j log mplus_j<=log 5.                     (6)

Closed inequalities suffice. The proof includes every positive
kernel and every positive input; no closeness to the identity,
symmetry, rank condition or diagonal dominance is required.

## 3. Actual inertial indices and the remaining fast input

Let Q0,Q1 be any positive cumulative profiles, and for n>=1 use
the SAME physical recurrence

    z_n=Q_n^2/Q_(n-1), Q_(n+1)=S_K(z_n),

with operations coordinatewise. Each Q_n for n>=2 is a produced
ordinary output. Consequently (2), or (6) in the square-uniform
case, holds for the row-projection column marginal at Q_n.
For n>=3 it holds at BOTH the current and previous profiles.

This is not a bound on the column marginal at the extrapolated
bare input z_n. In particular log m_j(z_n) may be arbitrarily
negative. It would be incorrect to infer bounded acceleration,
small velocities or convergence from (6).

There is nonetheless an exact amplitude constraint. For the rest
of this section specialize to the square-uniform case with RAW
targets r=c=(1,...,1). At a produced current Q, put
R_j=Q_j/Qprevious_j, let P_ij=Kij Qj/(KQ)_i,
and write p_j=sum_i P_ij for its RAW column marginal. The actual
next multiplicative velocity is

    Rnext_j=1/[sum_i P_ij/(sum_h P_ih R_h)].        (7)

This follows directly from S_K(Q*R)/Q; every P row sums to one.
For u=min_j R_j and v=max_j R_j, every row mean in (7) belongs
to [u,v]. Thus

    u/p_j<=Rnext_j<=v/p_j.                         (8)

In the three-column square-uniform setting, (6) gives

    (7/15)*u<=Rnext_j<=(7/3)*v,
    osc(log Rnext)<=osc(log R)+log5.               (9)

The last inequality allows expansion and is not a Lyapunov law.
Its useful content is that even an unbounded bare-column log
force cannot overshoot the incoming largest multiplicative
velocity by an unbounded factor on an actual produced pair.
Large changes of a very small component remain possible.

## 4. Uniform diagonal retention for the same near-diagonal kernel

Consider Kepsilon,ii=1 and Kepsilon,ij=epsilon*a_ij for i!=j,
with six FIXED positive a_ij and epsilon>0. Write

    amin=min_(i!=j) a_ij>0, amax=max_(i!=j) a_ij.

Choose epsilon so that

    4epsilon*amax^2/amin+4epsilon^2*amax^2<=1.      (10)

There is such a positive range for every fixed coefficient array.
At every produced Q the literal posterior P then satisfies

    P_jj>=3/14 for j=0,1,2.                       (11)

To prove it fix j and let t=P_jj>0. If t>1/2 there is nothing
to prove. Otherwise one of the other two labels k has
P_jk>=(1-t)/2. Since P_jk/P_jj=epsilon*a_jk*Qk/Qj,

    Qj/Qk<=2epsilon*a_jk*t/(1-t)
                                      <=4epsilon*amax*t.

For the remaining label i distinct from j,k, comparison within
its SAME row gives

    P_ij/P_ik=(a_ij/a_ik)*Qj/Qk,
    P_ij<=4epsilon*amax^2*t/amin.

Within row k, similarly,

    P_kj/P_kk=epsilon*a_kj*Qj/Qk,
    P_kj<=4epsilon^2*amax^2*t.

Therefore p_j=sum_i P_ij<=2t by (10). But p_j>=3/7 by (6),
which proves (11). The constants do not depend on the input Q
or the duration of a history. This is a finite inequality, not
an interchange of an infinite-time limit with epsilon->0.

## 5. Consequence for limiting corner supports and precise gap

For any sequence epsilon->0 satisfying (10), any sequence of
actual produced profiles and any convergent subsequence of their
three posterior rows, all limiting diagonals are >=3/14 and all
limiting RAW column sums belong to [3/7,15/7]. Thus the positive
column-mass premise of the separately proved wall/fork/star
support classification is automatically met for CURRENT and,
after the stated prefix, PREVIOUS profiles on every actual tail.
Their nonself limiting supports have no directed cycle or
directed two-edge path by the same fixed-coefficient cycle and
ratio arguments in COUPLED_FORK_BOUNDARY_STORAGE Section6.

This does not automatically classify the extrapolated bare-input
posterior at a fast step. Nor does (11) identify the posterior
at two different times or make its channel fixed along an orbit.
Bounds (8)--(9) alone do not prove a decreasing global velocity
storage. The remaining problem is the actual payment through
these fast inputs and between successive layers, including
persistent finite-positive-epsilon terms. No strictly positive
near-diagonal global theorem or unrestricted positive3x3 result
is asserted here. No computation was performed.
