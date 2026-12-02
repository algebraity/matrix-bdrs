# A three-row cyclic-boundary neighborhood from clipped row inertia

Agent4, 2026-11-17 UTC. Complete mathematical derivation BEFORE use.
This treats an actual three-row, arbitrarily many-column recurrence.
It does not transpose the original algorithm. The new ingredient is
a uniform actual ROW-history absorber with a clipped high-arm rule.
No program, parameter evaluation, solver, CAS or compiler is used.
All full independent mathematical/history gates are required before use.

## 1. Data, exact row dynamics and the global statement

Let J be any fixed finite set and h:J->{0,1,2} a surjection. Choose
cstar_j>0 with sum_(h(j)=a)cstar_j=1 for every a. All row indices
and additions below are cyclic modulo three. Define the nonnegative
three-by-|J| base by

    Kstar_ij=1 if i=h(j) or i=h(j)-1, and0 otherwise,
    rstar=(1,1,1).

Thus Kstar is a column lift of H0=I+P, P01=P12=P20=1. The two
target totals are3. We prove there is an ambient OPEN neighborhood
U of (Kstar,rstar,cstar) such that EVERY positive physical triple
(K,r,c) in U with equal target totals has whole directional convergence
from EVERY positive cumulative COLUMN starting pair, and SAME-original
matrix convergence from EVERY positive original auxiliary, with positive
factors and BOTH prescribed individual margins. Nearby columns need
not be copies, and nearby targets need not be uniform. The radius
is qualitative. No rank, work, velocity or entry premise is supplied.

For any original common total C>0 the sufficient condition is
(K,3r/C,3c/C) in U. Both targets are rescaled by the SAME factor;
the original matrix completion below uses original r,c themselves.

Here is the literal row map, not a transposed extrapolation rule:

    C_K(a)_j=c_j/(K^T a)_j,
    B_K(a)=K diag(c_j/(K^T a)_j^2) K^T,
    T_K(a,b)_i=r_i/[B_K(a)b]_i.                  (1)

All quantities are positive at positive K,r,c,a,b. They also are
positive on the declared nonnegative base support. Exact algebra gives

    T_K(a,b)=r/[K(C_K(a)^2/C_K(b))],
    C_K(T_K(a,b))=S_K(C_K(a)^2/C_K(b)).           (2)

Consequently EVERY positive current/previous row pair generates a
positive physical column history via C_K. The row map is homogeneous
T_K(ta,sb)=(t^2/s)T_K(a,b), so its current-first anchored log-pair
map is well defined. The complete row-coefficient reduction in
proofs/mxn/row_coefficient_reduction/PROOF.md proves this same interface.

Conversely, for ANY positive original cumulative column pair put

    U_n=r/[K(Q_(n+1)^2/Q_n)], Q_(n+2)=C_K(U_n).

Using Q_(n+2)=C_K(U_n) and Q_(n+3)=C_K(U_(n+1)), the actual bare
for the update U_(n+2) is
Q_(n+3)^2/Q_(n+2)=c*(K^T U_n)/(K^T U_(n+1))^2. Therefore

    U_(n+2)=T_K(U_(n+1),U_n), n>=0.             (2a)

Both TRUE row seeds U0,U1 are positive; neither is assumed to be
ones or otherwise reset. Thus this actual row history obeys(1).

## 2. Uniform bounds for a column-cluster row map

First normalize each column at its h(j) entry. This is legitimate:
for every positive diagonal column factor D,

    B_(KD)(a)=B_K(a), T_(KD)(a,b)=T_K(a,b),       (3)

since the TWO factors D cancel its square in the middle denominator.
This is row-map invariance, not an identification of the original
matrix iterates. Original completion will still use the original K.

Suppose now the normalized column j, h(j)=a, has entries

    Khat_a,j=1, Khat_(a-1),j=f_j,
    Khat_(a+1),j=p_j,
    |f_j-1|<delta=1/1024, 0<=p_j<=1/2.           (4)

Assume all three individual row targets and all three GROUPED column
target masses C_a=sum_(h(j)=a)c_j lie in[63/64,65/64]. Each c_j is
positive; it need not be equal to other c's in its group. Write

    m=min C_a, M=max C_a, gamma=M/m,
    rmin=min r_i, rmax=max r_i,
    alpha=(1-delta)/(1+delta)=1023/1025,
    k0=(rmax/rmin)*alpha^(-4).

Let L have the SAME columns and p_j, replacing only each f_j by1.
At fixed positive a,b, its row-map denominator is

    D_L,i=sum_j Lij*c_j*(L^T b)_j/(L^T a)_j^2.

Entrywise (1-delta)L<=Khat<=(1+delta)L. Thus EVERY term, and then
every positive denominator sum, has ratio between alpha^2 and
alpha^(-2). Hence the output ratio T_Khat/T_L lies in the SAME
interval. Its logarithmic error range is at most4log(alpha^-1).

For ANY selected output row0, put current a=(x,y,z), previous
b=(X,Y,Z), s=y+z, and define

    t0=sum_(h(j)=0)c_j*(X+Z+p_j Y)/(x+z+p_j y)^2,
    t1=sum_(h(j)=1)c_j*(X+Y+p_j Z)/(x+y+p_j z)^2,
    t2=sum_(h(j)=2)c_j*(Y+Z+p_j X)/(y+z+p_j x)^2.

Let v_a be the corresponding sum with an EXTRA factor p_j. Then
0<=v_a<=t_a/2, and the literal denominators are

    D_L,0=t0+t1+v2,
    D_L,1=v0+t1+t2,
    D_L,2=t0+v1+t2.

In particular D_L,1,D_L,2<=t2+(3/2)D_L,0. Including the row targets
and the forward error therefore gives the following bound for the
selected signed arm of the ACTUAL next row output aplus:

    aplus0/sqrt(aplus1*aplus2)
                    <=k0*[2+t2/D_L,0].            (5)

No time-dependent kernel has been inserted into the row recurrence.
These are direct inequalities for its SAME actual a,b and Khat.

The constants have the useful exact bounds

    k0*gamma<6/5, k0<6/5,
    k0*gamma*(65/64)^2<5/4.                      (6)

Indeed rmax/rmin,gamma<17/16. Bernoulli gives
(1023/1025)^4>=(1017/1025), so alpha^-4<=1025/1017<17/16.
Then (17/16)^3<6/5 is exactly24565<24576. The last assertion
follows from(6/5)*(65/64)^2<5/4, equivalently101400<102400.
Since gamma>=1, k0<=k0*gamma as used above.

## 3. Every actual produced row has a uniform smaller-pair bound

Call a row profile produced if a=r/(Khat z) for SOME z>0. Every
output of(1) is produced: its positive z_j is
c_j*(Khat^T b)_j/(Khat^T a)_j^2. Thus after TWO row updates both
current and previous are produced, with no premise on the initial pair.

At one input z, summing the nominal L by column groups gives

    Z_a=sum_(h(j)=a)z_j>0,
    Lz=H_eff(Z) Z,

where H_eff has diagonal1, forward1 and reverse coefficients
sum_(h(j)=a)p_j*z_j/Z_a in[0,1/2]. For any such three-by-three H,
the vector 1/(H Z) has smaller-pair ratio below3. Here and below
the smaller pair means median divided by minimum.

For completeness this is the same elementary inverse-cone fact as
the reviewed a3871fd2 proof. Transpose H and reverse the cyclic labels;
the result has diagonal1,forward1 and reverse entries in[0,1/2].
Its inverse-transpose has positive diagonal and one other coefficient
at most1, and its negative coefficient has magnitude at least3/4.
At a largest reciprocal coordinate the positivity of the corresponding
preimage forces the second-largest reciprocal above3/8 of that largest.
Taking reciprocals gives the smaller-pair ratio<8/3<3. Only positive
preimage Z is used, not a claim that this cone equals the full image.

The actual forward perturbation changes each row denominator by a
factor in[1-delta,1+delta]; actual row targets add at most rmax/rmin
to coordinate ratios. Sorting the logarithmic error preserves this
range bound. Every produced ACTUAL row therefore has

    a_median/a_min <3*(65/63)*(1025/1023)<4.        (7)

The last strict rational inequality is immediate by cross multiplication.
It applies even when some nominal reverse coefficients are zero.

## 4. High outputs derive a clipped inertia inequality

For a positive row vector a set

    e(a)=log(a_median/a_min),
    A(a)=log a_max-[log a_median+log a_min]/2,
    signedA_0(a)=log x-[log y+log z]/2.

First, without ANY condition on the previous row b,

    t0+t1 >=m*(2X+Y+Z)/(x+y+z)^2,
    t2<=M*(Y+Z+X/2)/(y+z)^2.

Thus t2/D_L,0<=gamma*(1+x/(y+z))^2. If x/(y+z)<=64,
(5),(6) bound the selected arm ratio by

    (6/5)*(2+65^2)=25362/5<8192.

Put H=log8192. A next output whose largest-label arm exceeds H
must therefore have the SAME UNIQUE current top, and at that label

    x>64(y+z), U=x/sqrt(yz)>128.                  (8)

Here the implication is direct about CURRENT a, not a false
componentwise row extrapolation or a transposed column map.

On(8), x+y+z<(65/64)x. The elementary square
(s-p_j*x)^2>=0 gives p_j/(s+p_j*x)^2<=1/(4xs), including p_j=0.
Consequently, now writing V=X/sqrt(YZ),

    t2/D_L,0 <=gamma*(65/64)^2 *
      [x^2*(Y+Z)/((2X+Y+Z)*s^2)
                         +x*X/(4*(2X+Y+Z)*s)].                (9)

If the PREVIOUS row b is produced, (7) implies the finite inequality

    F=X*(Y+Z)/[(2X+Y+Z)*sqrt(YZ)]<2.             (10)

Here is a full proof. Exchange Y,Z if needed so Y>=Z. If Y<=4Z,
(Y+Z)/sqrt(YZ)<=5/2 and X/(2X+Y+Z)<1/2, giving F<5/4.
If Y>4Z, the smaller-pair condition forces X<Y and X<=4Z.
Therefore F<X/sqrt(YZ)<=4sqrt(Z/Y)<2. No position/velocity
bound or kernel-generated predecessor has been added to(10).

Use yz/(y+z)^2<=1/4, sqrt(yz)/(y+z)<=1/2, and
X/(2X+Y+Z)<1/2 in(9). Equations(5),(6),(10) yield

    aplus0/sqrt(aplus1*aplus2)
                 <12/5 +(5/8)*U^2/V +(5/64)*U.

For W=max(U^2/V,U), W>=U>128, so12/5<3W/64. The last bound is
therefore at most(3/4)W. Taking logarithms proves the actual HIGH rule

    A(aplus)<max(2A(a)-signedA_0(b),A(a))-1/4,    (11)

since(8) identifies a's largest label and log(4/3)>1/4. The latter
strict bound follows from log(1+t)>t/(1+t) at t=1/3.

We also need a previous-independent HIGH bound. In(9) use
(Y+Z)/(2X+Y+Z)<=1 instead of(10). Then(5),(6) give

    aplus0/sqrt(aplus1*aplus2)
                  <12/5 +(5/16)*U^2 +(5/64)*U <U^2.

The final inequality holds for U>=2: its gap is at least
(39/64)U^2-12/5>=3/80>0. In particular every high output obeys

    A(aplus)<2A(a),                              (12)

without requiring b to be produced. Bounds(8),(11),(12) apply at
each cyclically reindexed label. They use the fixed actual row map.

## 5. Full row-history absorption from clipped descent

Consider ANY positive row starting pair and its exact recurrence(1).
Choose fixed tie labels j_n for the largest coordinate of a_n and put
A_n=A(a_n). All n>=2 are produced; hence e(a_n)<log4 there.

By(8), any switch j_(n+1)!=j_n has A_(n+1)<=H. If the state after
that switch is high, (12) gives A_(n+2)<2H; otherwise it is already
below H. Put H2=2H. For n>=3 a high A_(n+1)>H2 therefore has
j_(n-1)=j_n=j_(n+1), and the previous row is produced. Equation(11)
becomes, for d_n=A_n-A_(n-1),

    d_(n+1)<max(d_n,0)-1/4.                    (13)

This is CLIPPED descent, not ordinary second-difference concavity.
On a hypothetical entire high tail, positive increments decrease by
at least1/4 until nonpositive; thereafter every increment is below
-1/4 while high. Since A_n>=0, that tail cannot persist. Thus some
finite k>=3 has A_k<=H2, and every later high excursion is finite.

At a high excursion's first index l>=k+1>=4, (12) and its preceding
low state give A_l<2H2, hence d_l<H2. Later positive increments
decrease by1/4; there are at most4H2+1 of them, each below H2.
Once an increment is nonpositive, the later high increments stay
below-1/4. This gives the harmless common upper bound

    A_n<4H2^2+2H2, every n>=k,
    osc(log a_n)<Brow=4H2^2+2H2+(log4)/2.        (14)

The bound is independent of individual reverse coefficients, the
positive within-group column masses, column count and initial pair.
Their entry times may vary. BOTH anchored row-state components lie
in the ONE compact box[-Brow,Brow]^4 on a sufficiently late tail.
No arbitrary-pair invariance of that box is asserted.

## 6. Actual boundary attraction and zero-entry local contraction

At Kstar, C_Kstar(a)_j=cstar_j/(H0^T a)_(h(j)). Thus both initial
column profiles obtained from ANY positive row pair already have
the exact fiber shape cstar_j*U_(h(j)); their grouped sums are U.
On this shape, grouping the literal column response gives S_H0 with
raw-one targets, and grouping COMMUTES with extrapolation because
the fixed fiber weights cstar_j occur in both successive profiles.

The reviewed analytic52b6b36b boundary theorem for J-I, together
with P H0=J-I, gives ALL-pair attraction for this literal H0 column
map. Therefore U_n=1/(H0^T a_n) converges in direction to ones.
The matrix H0^T is invertible, and its inverse sends ones to ones/2.
Applying that fixed inverse to normalized H0^T a_n proves whole
directional convergence of a_n to ones. Thus the anchored ROW-pair
map at the base attracts EVERY real row pair to zero. This did not
transpose the original recurrence or assume row attraction from
ordinary Sinkhorn convergence.

At a=b=ones, B0=H0 diag(1/4)H0^T=(I+J)/4 and T_Kstar(1,1)=1.
Direct differentiation in(1) gives current derivative2B0 and previous
derivative-B0: DB(a)[v]*b=-2B0*v at the base. The anchored log-pair
derivative is consequently(x/2-y/4,x), again of norm at most7/8 in

    N(x,y)=max(||x||infty,(2/3)||y||infty).

All Kstar^T a column denominators, all B_Kstar(a)b row denominators,
and all targets are positive at positive base row states. Finiteness
and continuity give a joint open domain around the base and zero
anchored state where the literal row map is C1, despite zero entries
of Kstar. Exactly the closed-ball Banach proof of1433bfff now gives
a radius qball>0, common Lipschitz bound15/16 and actual center drift
at most qball/64. The entire closed ball is a self-map since its
image radius is at most61qball/64. There is one attracting fixed pair
inside the qball/4 ball. No strict-positive-base local theorem or
moving fixed-point premise is supplied.

## 7. A joint open positive neighborhood and true global row entry

For each nearby K divide column j by K_(h(j),j)>0. Conditions(4),
strict positivity of each r_i,c_j, and the grouped-column mass bands
are OPEN at (Kstar,ones,cstar). Choose a preliminary ambient open
neighborhood V0 with those guards. For positive K in V0, the normalized
kernel satisfies(4). Equation(3) makes its row recurrence EXACTLY
the original row recurrence; hence(14) gives the same original row
compact tail box D for every actual positive row pair in V0.

For every x in this compact D, base ALL-row-pair attraction supplies
a FINITE Nx whose base iterate is in the qball/4 local ball. Each
finite iterate is jointly continuous at the base parameter and x,
since every intermediate positive base row state has the strictly
positive denominators just listed. Thus choose open Vx about the
base and Wx about x so its Nx iterate is in the qball/2 ball.
Finitely many Wx cover D. Intersect their finitely many Vx with V0
and the robust local neighborhood to obtain U.

Every positive actual row history for a physical triple in U enters
D on its sufficiently late tail, hence a chosen Wx, and after the
corresponding FURTHER finite Nx steps enters the local basin. Whole
row-pair attraction follows. No infinite-time continuity, surrogate
row path, arbitrary-box selfmap or supplied original entry is used.

At a physical equal-total row-pair fixed point, its two components
agree, and some representative a>0 obeys T_K(a,a)=lambda*a.
But a^T B_K(a)a=sum_j c_j. The fixed equation gives
sum r/lambda=sum c, so equal positive totals force lambda=1.
Put b=C_K(a)>0. Then a_i*(Kb)_i=r_i and
b_j*(K^T a)_j=c_j. This is a true SAME-data scaling pair.

## 8. SAME original matrices and exact scope

Apply global row attraction to the actual row factors from the
honest original projection prefix(2a), for ANY positive column pair.
Their entire directions
converge to a>0; continuity/homogeneity of C_K gives whole normalized
original Q convergence to b=C_K(a)>0. The unchanged original R1
completion therefore proves

    Mstar_ij=a_i*Kij*b_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j,

with BOTH positive factors and EVERY original positive auxiliary.
Equivalently, every original post-projection matrix is the same
degree-zero continuous function diag(a_n)Kdiag(C_K(a_n)) of its
actual row factor; this yields the identical literal limit.

For arbitrary total C, both targets can first be commonly normalized
by3/C for the row/profile argument. The row map in(1) is unchanged,
and the original completion is applied to original r,c. The positive
factors above therefore retain the original common total. Positive
row/column gauges inherit the same conclusion through exact arbitrary
row/column-pair conjugacy, with their own original auxiliary retained.

This is a genuine positive all-start neighborhood for exactlyTHREE
rows and arbitrary finite nonempty column groups, allowing independent
nearby columns. Uniform individual column targets fit the chosen base
when the three groups have equal cardinality. Other groupings use the
stated positive cstar with equal GROUP masses. No uniform target claim
for unbalanced group sizes is substituted. There is no transposition
equivalence of BDRS anywhere in the proof.

Unrestricted positive3-by-n, m-by-3 and3-by-3 convergence remains OPEN,
as do the general active/cyclic and signed kinetic-transport payments.
This theorem's new absorber and global transfer must receive complete
independent gates before adoption. Specialized Lean, a quantitative
neighborhood radius, numerical/CAS/solver result or frozen-source/README
change is not claimed.
