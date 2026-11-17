# Exact first target: a three-dimensional diagonal perturbation box

Coordinator, 2026-11-17 UTC. Complete fixed-data derivation before
specialized code. This specifies a constructive ALL-start convergence
certificate target under the [finite-iterate proof](PROOF.md). It does
not claim that a finite certificate or numerical perturbation radius has
already been found. The fixed-infinity-norm and dyadic-rounding client
requires its separate complete before-code proof.

## 1. Literal matrix/target box and its exact rank-two source

For positive rational delta<=1/2 use raw target weights rbar=cbar=(1,1,1)
and anchor column2. The physical targets are r=c=(1/3,1/3,1/3).
The parameter box P_delta consists of

    K(d0,d1,d2) = [[1+d0,11/2,10],
                   [11/2,11/2+d1,11/2],
                   [10,11/2,1+d2]],  0<=d0,d1,d2<=delta. (1)

All three diagonal parameters are independent. Off-diagonal entries and
raw target weights are fixed exact rationals. This is an ordinary
positive matrix-entry box; all of its entries lie between1 and10.

The source K0=K(0,0,0) has ordinary rank EXACTLY two. Its middle row
is half the sum of its endpoint rows, while its endpoint 2-by-2 corner
minor is 1-100=-99. Thus the completed unrestricted rank-two theorem
and its derived all-pairs bridge apply to this literal source with no
symmetry-restricted start premise. The entire K0 pair space converges.

## 2. A fixed rational profile absorber for the entire box

For every delta<=1/2 the exact global output-ratio bounds give

    1/10 <= normalize(Shat(Q))_0 <=10,
    2/11 <= normalize(Shat(Q))_1 <=20/11,
    normalize(Shat(Q))_2=1,                             (2)

independently of EVERY positive input Q and of d0,d1,d2 in (1).
Indeed column0's denominator ratios use K_i2/K_i0: the three possibilities
are 10/(1+d0),1,(1+d2)/10, all in [1/10,10]. Column1 uses
10/(11/2), (11/2)/(11/2+d1), (1+d2)/(11/2). The first is20/11,
the third is at least2/11, and the middle is between11/12 and1.
All are within the second interval in (2). The raw target ratios are1.
Positive weighted averaging proves the bounds without sampling.

Use the SAME fixed rational D=[1/10,10] x [2/11,20/11] x {1}, for
current and previous profiles. Its logarithmic pair box has dimension
FOUR, is compact and convex, and is forward invariant. EVERY initial
positive profile pair enters it after two steps. The parameter uncertainty
does not enlarge D as delta is decreased.

Each finite checker cell may cover a rational subrectangle of D x D
while retaining the WHOLE P_delta. Such cells still cover the full
parameter-state product if their state rectangles cover all D x D.
No assumption that uncertain diagonal entries are equal is permitted.

## 3. What an accepted finite certificate would prove

Use the literal normalized state update and actual ordered LOG-Jacobian
product in the main proof, with some finite iterate M>=1. A complete
exact interval cover proving a valid contraction bound on the ENTIRE
log absorber proves convergence from every positive initial pair and
every original positive auxiliary start, for EVERY matrix in P_delta.
The same original matrix and both original probability marginals are
retained. M is an iterate length, not a period bound or orbit search.

The fixed-norm companion may use the sufficient cell test

    max_row sum_column max(abs(lower J_M entry),abs(upper J_M entry))
                                                       <=1/2.       (3)

This is the coordinate-infinity operator norm in the SAME anchored
logarithmic coordinates throughout. It is not the derivative of the
positive-profile map in Euclidean profile coordinates. Its all-history
soundness and completeness require the reviewed companion proof.

For optional quadratic guidance, the fixed integer matrix

    Q=[[10,-5,-2,1],[-5,10,1,-2],
       [-2,1,4,-2],[1,-2,-2,4]]                        (4)

is positive definite. It is the tensor product of
[[5,-1],[-1,2]] with [[2,-1],[-1,2]] in CURRENT,PREVIOUS order.
Both factors are positive definite (their leading entries are positive,
with determinants9 and3), so their orthogonal eigenvalue products are
positive. The latter factor is the anchored mean-zero Euclidean Gram
up to a positive scalar. No quadratic guidance value is itself a result;
the first implementation may use only (3).

## 4. Genuine full-rank matrices and their exact balanced limit

The correlated subfamily d0=d1=d2=e has

    K_e=K0+e I, 0<e<=delta,
    s_e=33/2+e,
    det K_e=s_e*e*(e-9)!=0.                            (5)

The eigenvectors are (1,1,1), (1,-2,1) and (1,0,-1), with respective
eigenvalues s_e,e,e-9. Thus its rank is exactly THREE. Every row and
column sum is s_e. If the all-start certificate in Section3 passes,
the actual original matrix limit for K_e is exactly

    K_e/(3*s_e),                                      (6)

with both uniform marginals. It is the balanced scaling fixed point;
the certificate supplies global attraction, which does not follow
merely from these row/column sum identities.

For e<=1/2 all entries of K_e lie between1+e and10. Its largest
oriented cross-ratio is exactly

    Gamma(K_e)=100/(1+e)^2 >=400/9,                    (7)

attained by the opposite corner entries on rows/columns0,2.
Consequently a successful positive-delta certificate would give an
explicit full-rank high-contrast convergence interval, not merely a
rank-two or low-contrast control. Without such a certificate the
positive numerical interval is not claimed.

## 5. Existence, fair search and the limits of a finite attempt

The main finite-power theorem gives a globally contracting finite power
on D x D at the actual rank-two source K0. Joint continuity gives a
strict margin for a small positive diagonal parameter box P_delta.
Fixed finite-dimensional norm equivalence also makes the derivatives
of sufficiently large powers uniformly small in the coordinate infinity
norm. Thus SOME positive delta and finite M satisfy a strict version
of (3). Choosing dyadic delta=2^(-k), k>=1, loses no existence.

For such a finite M, joint continuity of the finite rational expressions
and sufficiently small delta allow a cover which subdivides state
coordinates only and retains the whole P_delta in every cell. Exact
interval refinement then proves (3) with a strict margin on a finite
grid; outward dyadic rounding additionally requires sufficient precision.
Fair search over M,k,state mesh and precision is therefore complete
once the fixed-norm/rounding companion is proved. A particular finite
budget need not find that certificate. Failure or unresolved cells are
reported as inconclusive, never as a periodic counterexample, verified
exclusion or divergence.

All values and algebra above are exact rationals or real identities.
No numerical trajectory, Jacobian sample, solver, rounding implementation
or certificate has been executed for this target. Specialized source
reviews, independent exact replay and the physical Lean bridge remain
separate gates before reporting any certified parameter interval.
The README is unchanged.
