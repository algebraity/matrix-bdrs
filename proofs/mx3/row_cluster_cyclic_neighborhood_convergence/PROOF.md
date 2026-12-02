# A global cyclic-boundary neighborhood with arbitrarily many rows

Root, 2026-11-17 UTC. Complete derivation BEFORE use. This extends
the actual-tail mechanism to positive m-by-3 kernels near a rectangular
row lift of I+P. The rows of a nearby kernel need not be copies.
The proof uses an exact SAME-INPUT effective three-row kernel, not
an assumed autonomous coarse trajectory. No program, solver, numerical
radius, specialized Lean or frozen-source change is used. Independent
full mathematical and original-history reviews are required.

## 1. Exact data and the whole original conclusion

Let I be any fixed finite row set and g:I->{0,1,2} a surjection.
All column indices and additions below are cyclic modulo three.
Choose rstar_i>0 with

    sum_(i:g(i)=a) rstar_i=1, for each a=0,1,2.

Set cstar=(1,1,1) and define the NONNEGATIVE base kernel

    Kstar_ij=1 if j=g(i) or j=g(i)+1, and0 otherwise.

Thus Kstar is an m-by-3 row lift of H0=I+P, P01=P12=P20=1.
Its row and column target totals at rstar,cstar are both3.

There is a joint OPEN neighborhood U of (Kstar,rstar,cstar) in
the finite-dimensional real kernel/row-target/column-target space
with the following property. For EVERY (K,r,c) in U with K>0,
r>0,c>0 and sum r=sum c, every positive cumulative starting pair
has whole directional convergence to the SAME positive fixed column.
Every original positive auxiliary of the SAME K consequently gives
whole original matrix convergence, positive scaling factors and BOTH
original individual prescribed marginals.

For any original total C>0 this applies when

    sum r=sum c=C,
    (K,3r/C,3c/C) in U.

The common target rescaling cancels from the column response. The
matrix conclusion uses the original unscaled r,c. The neighborhood
is qualitative, may depend on I,g,rstar, and contains independent
matrix/target perturbations. No rank, work, velocity or entry premise
is supplied at the final theorem.

The physical response throughout is

    S_K,r,c(z)_j=c_j/sum_i Kij*r_i/(Kz)_i,
    Q_(n+2)=S_K,r,c(Q_(n+1)^2/Q_n), n>=0.

Q0,Q1 are arbitrary positive. An original auxiliary v has its TRUE
canonical Q0=1/v,Q1=ones. No produced-state property is imposed on
these first two arbitrary profiles.

## 2. An exact effective three-row response at ONE input

First consider a unit-row-gauge kernel with row i of the form

    L_i,g(i)=1, L_i,g(i)+1=1, L_i,g(i)+2=p_i,
    0<=p_i<=1/2.

Let r_i>0,c_j>0, and put R_a=sum_(g(i)=a) r_i>0. At any ONE
positive input z define its ACTUAL nominal row denominators

    m_i=z_a+z_(a+1)+p_i*z_(a+2), a=g(i),
    W_a=sum_(g(i)=a) r_i/m_i>0,
    pbar_a=[sum_(g(i)=a) p_i*r_i/m_i]/W_a in[0,1/2].

All groups are nonempty and all these denominators are positive.
Let H(z) be the three-by-three kernel whose row a is
(diagonal1,forward1,reverse pbar_a). Exact summation gives

    W_a*(H(z)z)_a
      =sum_(g(i)=a) r_i*[z_a+z_(a+1)+p_i*z_(a+2)]/m_i
      =R_a.

Likewise every literal column denominator satisfies

    sum_i Lij*r_i/m_i
      =sum_a H(z)_aj*W_a
      =sum_a H(z)_aj*R_a/(H(z)z)_a.

Consequently there is the exact SAME-INPUT identity

    S_L,r,c(z)=S_H(z),R,c(z).                         (1)

The effective reverse coefficients generally depend on z. Identity(1)
does NOT assert that the rectangular history follows one fixed
three-by-three kernel, or that effective coefficients can be chosen
independently of this input. Below only uniform one-output estimates
for H(z) will be used, with its actual pbar at that input.

## 3. Nearby forward coefficients give a uniformly small log error

Allow now the actual normalized row i to have coefficients

    Khat_i,g(i)=1, Khat_i,g(i)+1=f_i,
    Khat_i,g(i)+2=p_i,
    |f_i-1|<delta=1/1024, 0<=p_i<=1/2.

Keep L from Section2 with the SAME p_i and original targets. Put
alpha=(1-delta)/(1+delta)>0. Entrywise, including any zero reverse
entries,

    (1-delta)*Lij<=Khatij<=(1+delta)*Lij.

The same bounds hold for their row denominators at EVERY positive z.
Termwise division therefore bounds the ACTUAL column sums by

    alpha*D_L,j<=D_Khat,j<=alpha^(-1)*D_L,j.

They are positive, since every column has a diagonal row group of
positive r mass. With the SAME individual column target c_j this gives

    alpha<=S_Khat,r,c(z)_j/S_L,r,c(z)_j<=alpha^(-1). (2)

Thus the range of the three logarithmic response errors is at most

    omega_forward=2log[(1+delta)/(1-delta)]
                 =2log(1025/1023)<4/1023.           (3)

For the same effective H(z), suppose the grouped row masses and the
column targets are all in[63/64,65/64]. The literal same-input target
comparison in the fully reviewed a3871fd2 absorber gives

    cmin/Rmax<=S_H(z),R,c(z)_j/S_H(z),one,one(z)_j
                    <=cmax/Rmin.

Its log-error range is at most

    omega_target<=2log(65/63)<4/63.

Combining(1)--(3), at EACH actual input there is a three-by-three
raw-one output Y=S_H(z),one,one(z) such that the coordinatewise
errors log S_Khat,r,c(z)-log Y have range at most omega, where

    omega<4/1023+4/63<1/8.                           (4)

The last comparison is the exact integer inequality34752<64449.
The logarithm estimates use log(1+x)<x for x>0. No parameter or
trajectory has been numerically evaluated.

## 4. Uniform one-output estimates survive this adaptive representation

For a positive vector q set

    e(q)=log(q_median/q_min),
    A(q)=log q_max-[log q_median+log q_min]/2,
    h(q)=log(q_max/q_median).

The fully reviewed unequal-reverse proof a3871fd2, Sections1--2,
gives the following POINTWISE implications for EVERY raw-one H
with diagonal1,forward1 and independent reverse coefficients in[0,1/2]:

    e(S_H(z))<log3;
    signed_arm_j(S_H(z))>log18
       ==> j is the UNIQUE bare-input top,
           signed_arm_j(S_H(z))<signed_arm_j(z)-log2,
           signed_arm_j(S_H(z))<=h(z)+log5.          (5)

The high-output calculation in that proof starts at ANY specified
output label. It does not require that label already be declared the
largest raw-one output, nor assume global order preservation.
In its notation at t=1, the large signed arm first forces eta<1/16.
The other two column denominators are at leastw1, so each exceeds
the selected denominator D0=eta*w1. Thus the raw-one maximum at
that selected label is itself derived when needed.

For vectors of logarithmic error range<=omega, sorting changes each
order statistic by an amount in the same length-omega interval.
Hence the smaller-pair gap changes by at mostomega. Every fixed-label
signed arm changes by at mostomega as well. Apply these facts to(4)
and the H(z) at THIS input only. Put

    cbar=log3+1/8, Hbar=log18+1/8, gbar=log5+1/8.

Every actual produced output has e<cbar. If its largest-label arm
exceeds Hbar, that SAME label's raw-one signed arm exceeds log18.
Equations(4),(5) then give the ACTUAL implications

    unique bare top at the SAME label j,
    A(S_Khat,r,c(z))<signed_arm_j(z)-1/4,
    A(S_Khat,r,c(z))<=h(z)+gbar.                    (6)

Indeed log2>1/2, so the shortening exceeds1/2-1/8>1/4.
Also Hbar>cbar/2, so such a produced high state has a unique maximum.
Neither (5) nor (6) follows a surrogate history between times.

## 5. The full actual tail bound needs no fixed effective kernel

Here is the complete sequence argument for the actual fixed Khat.
Choose a fixed tie convention for its largest labels j_n and let
A_n=A(Q_n). Every n>=2 is produced, so e(Q_n)<cbar. Define

    H1=max(Hbar,3cbar+gbar),
    H2=2H1+2cbar+gbar.

For n>=3, a switch j_(n+1)!=j_n implies A_(n+1)<=H1. Only a
high new output needs checking. By(6) its label is the unique bare
top of Q_n^2/Q_(n-1). If j_(n-1)=j_n, both other labels are the
smaller pair at both produced states; their bare log difference is
at most3cbar. The new top gap is therefore at most3cbar.

If j_(n-1)!=j_n, the new bare top cannot be j_(n-1): its current
log gap against j_n is nonpositive, and its previous gap nonnegative,
so their extrapolated gap is nonpositive. The new label must then
be the third label. It and j_n were the previous smaller pair,
so their previous difference is at mostcbar and the current ordering
favors j_n. Its new bare top gap is at mostcbar. In both cases(6)
proves the reset, including all weak comparisons at ties.

The state after the switch has A_(n+2)<=H2. A second switch uses
the first reset. Otherwise its common label k and the third label l
were both smaller labels at Q_n; their old log difference is at most
cbar. At Q_(n+1) the entire range is at mostH1+cbar/2. The next
bare k,l gap is therefore at most2H1+2cbar. If its output is high,
the unique bare top is k and its top gap is no larger than this
particular gap; (6) gives H2. Nonhigh states already satisfy it.

Consequently, for n>=4,

    A_(n+1)>H2 ==> A_(n+1)-2A_n+A_(n-1)<-1/4.        (7)

Either recent label switch would contradict one of the two resets.
Thus the three labels coincide, the signed extrapolated arm is
exactly2A_n-A_(n-1), and(6) proves(7).

Since A_n>=0, decreasing increments in(7) force some finite k>=4
with A_k<=H2. Every later high excursion is finite. At its first
index l>=5, the preceding low state and A_(l-2)>=0 bound its first
increment byH2. Later high increments decrease by at least1/4.
There are at most4H2+1 positive upper-bound increments, each at mostH2.
Thus every later high peak is at most4H2^2+2H2; low states obey
the same bound. It follows that ALL n>=k satisfy

    osc(log Q_n)<B=4H2^2+2H2+cbar/2.                (8)

This constant is independent of the individual reverse coefficients,
forward coefficients in the stated band, individual row masses,
row count and starting pair. Their entry times may vary. Both anchored
state components lie in the fixed compact box[-B,B]^4 eventually.
No arbitrary-box self-map is claimed. The argument only used actual
one-output estimates and exact extrapolation; time independence of
the effective H(z) was never invoked.

## 6. Boundary attraction and a robust full local basin

At the base, (Kstar z)_i=(H0 z)_(g(i)) and the grouped rstar masses
are exactlyone. Summing by g gives the exact ordinary-map identity

    S_Kstar,rstar,cstar(z)=S_H0,one,one(z), EVERY z>0. (9)

The independently reviewed analytic52b6b36b theorem includes ALL
positive pairs for J-I. The exact uniform-row permutation P H0=J-I
therefore proves that the base anchored pair map Fstar attracts EVERY
real anchored pair to zero. Its true fixed column is ones.

Identity(9) also gives its actual anchored ordinary derivative I/4.
All row and column denominators are positive at every positive base
input. Near the zero anchored pair and the fixed base parameters,
continuity/finiteness therefore give a joint open domain of positive
denominators and target entries, where the actual map is C1.
This uses no strict entrywise positivity of Kstar.

The complete fixed norm N(x,y)=max(||x||infty,2||y||infty/3) has
pair derivative (x/2-y/4,x) of norm at most7/8. Exactly as in the
fully reviewed1433bfff local proof, joint derivative continuity gives
a closed N-ball of radius a>0 with common derivative bound15/16.
Shrink the parameter neighborhood so actual center drift is at most
a/64. Convex mean value then makes the entire closed ball a self-map
and contraction, since15a/16+a/64=61a/64<a. Banach derives one fixed
pair zstar with N(zstar)<=a/4, attracting every pair in the ball.

For positive equal-total data, its two components agree. If its
positive exponential column b satisfies S(b)=lambda*b, the exact
identity sum_j b_j*colDen_j=sum_i r_i gives sum c/lambda=sum r.
Equal positive totals force lambda=1. Thus the local fixed direction
is an actual physical scaling direction, not only projectively fixed.

## 7. Derive global entry on one joint OPEN neighborhood

For a nearby K put f_i=K_(i,g(i)+1)/K_(i,g(i)) and
p_i=K_(i,g(i)+2)/K_(i,g(i)). Choose an open preliminary neighborhood
V0 of the base with

    K_(i,g(i))>0, |f_i-1|<1/1024, |p_i|<1/2,
    63/64<sum_(g(i)=a) r_i<65/64, for each a,
    r_i>0 and63/64<c_j<65/64.

These are genuine open conditions and hold at the base. For positive
K in V0, row-normalizing by K_i,g(i) gives precisely Khat in
Section3. This row gauge cancels from S at the SAME r,c. Equations
(4)--(8) therefore supply one fixed original anchored pair box D
for every positive physical triple in V0. Entry times need not be
uniform, and the original profile coordinates were not column-scaled.

For every x in compact D, base ALL-pair attraction supplies a FINITE
integer Nx such that N(Fstar^[Nx] x)<a/4. Each such finite iterate is
jointly continuous at its base parameter and x: every finite base
intermediate state has positive exponential profile/denominators, and
these guards persist on a joint neighborhood. Choose open Vx about
the base and Wx about x such that

    p in Vx,y in Wx ==> N(F_p^[Nx] y)<a/2.

Take finitely many Wx covering D, and intersect their parameter Vx
with V0 and the derived common local neighborhood. The resulting U
is OPEN and contains the base. Every positive actual history for p in U
eventually enters D by(8), hence some Wx, and after the corresponding
further Nx actual steps enters the local ball. It then converges along
its WHOLE tail to zstar(p). There is no supplied entry time, fictitious
component predecessor or infinite-iterate continuity assertion.

## 8. SAME original matrices, targets, gauges and exact scope

Apply the result to the true canonical Q0=1/v,Q1=ones for ANY original
positive auxiliary. The limit exp of the anchored column is b>0,
normalized at column2. The actual original-projective completion gives

    left_i=r_i/(Kb)_i>0, right_j=b_j>0,
    Mstar_ij=left_i*Kij*right_j,
    sum_j Mstar_ij=r_i, sum_i Mstar_ij=c_j.

For arbitrary original C, both targets can first be divided by C/3
for the profile argument; S is unchanged. The original matrix
completion is then applied directly at the ORIGINAL r,c. Positive
row/column gauges inherit the result by exact arbitrary-pair conjugacy,
including their OWN canonical auxiliary and both original marginals.

This proves genuine all-start positive neighborhoods for arbitrarily
many rows and exactlythree columns, with independent nearby row
patterns rather than duplicate rows. Uniform individual row targets
fit the base when the three row groups have equal cardinality; other
groupings use the stated positive base row masses. No uniform-target
consequence for an unbalanced grouping is substituted silently.

The theorem is restricted to these neighborhoods. It does not settle
all positive m-by-3,3-by-n or3-by-3 matrices, pay arbitrary active
contacts or absorb general signed kinetic transport. It introduces
no transpose equivalence of the algorithm. The result is analytic;
specialized Lean verification and a numerical neighborhood radius
are not claimed. All older sources and README remain unchanged.
