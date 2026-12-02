# Soft half roots have finite probability control with the true odd and posterior resets

Agent3, 2026-11-17 UTC. Complete private derivation BEFORE use. Root
requested ONE companion to the exact431 lift: the SAME-probability
finite Bregman comparison, literal arithmetic/harmonic odd-gradient
reset, and Agent2's frozen/coherent posterior repair. All cross terms
and changing column marginal weights remain. A small posterior error
does NOT make the frozen future column marginal close to the original
one. No model reset, Port or cumulative sign is assigned. No native
mathematical program, coefficient evaluation, numerical or compiler
is used.

## 1. One fixed exact lift and the original honest probability box

Keep FOUR positive ORIGINAL rows K, positive probability targets r,c,
the original positive cumulative seeds and the SAME actual recurrence

    z_n=Q_n^2/Q_(n-1), a_n=r/(Kz_n),
    Y_n=Q_(n+1)=c/(K^T a_n),
    J_n=diag(a_n)Kdiag(z_n)=diag(r)pi_n=A_n diag(p_n).

Write v_n=log Y_n-log Y_(n-1), as in338. These are raw actual
column velocities; only the displayed projective quantities remove
their common scales.

Use honest n>=4 and exactly431's gauged label lift. Thus H has the
three orthonormal four-row Hadamard columns, t_l=E_r H_l,
b_l=H_l-t_l*ones, and

    C_l(+|i)=1/2+epsilon b_li,
    C_l(-|i)=1/2-epsilon b_li,
    (Th)_(l,g)=(C_l h)_g/3.

The lifted kernel is pi(s|i)K_i and its target is pi(s|i)r_i,
where pi(s|i)=product_l[1/2+s_l epsilon b_li]. Raw column histories,
literal matrix histories after summing clones, and ALL full joint
KL costs are exactly unchanged. Each cut target is half. The full
original target r is NOT uniform.

Put rmin=min_i r_i and use the ORIGINAL row crossratio

    Gamma=max_(i,k) [max_j(Kkj/Kij)/min_j(Kkj/Kij)]>=1.

Choose ONCE for this model a positive parameter satisfying

    epsilon<=min(1/8,rmin/(8sqrt(Gamma))).             (1)

This is a permitted smaller fixed choice in431, not a time-dependent
alteration of the original problem. Any further separately required
fixed weak-contrast upper bound may be met by reducing it once.

For R_n=a_(n-1)/a_n define the two TRUE original row probabilities

    s_n=r*R_n/E_r R_n,
    h_n=r/(R_n E_r(1/R_n)).

The actual crossratio bound gives max R_n/min R_n<=Gamma. Both
probabilities therefore lie in the convex positive box

    Pbox={h:sum_i h_i=1, r_i/Gamma<=h_i<=Gamma r_i}.  (2)

Segments between such probabilities stay in Pbox. Raw R scales are
not bounded. If Gamma=1 the actual projected velocities, probabilities
and comparisons are zero directly; the estimates below remain valid.

## 2. The original probability kinetic has a uniform positive Hessian

For a positive probability f and variable positive probability h put

    F_f(h)=sqrt[sum_i f_i^2/h_i]-1,
    B=sqrt[sum_i f_i^2/h_i], v_i=f_i^2/h_i^2.

This is the PROBABILITY kinetic of338, not its log-coordinate or a
column-chord variance. Direct ordinary differentiation gives

    Hess F_f(h)=diag(f_i^2/h_i^3)/B-v v^T/(4B^3).    (3)

For every real direction u, weighted Cauchy gives

    (sum_i f_i^2 u_i/h_i^2)^2
       <=B^2 sum_i f_i^2 u_i^2/h_i^3.

Consequently

    (3/(4B))diag(f_i^2/h_i^3)
       <=Hess F_f(h)<=diag(f_i^2/h_i^3)/B.          (4)

These inequalities hold before restriction to the simplex tangent.
For f=r and h in Pbox, B<=sqrt(Gamma) and h_i<=1. Thus

    Hess F_r(h)>=mF I, mF=3rmin^2/(4sqrt(Gamma)).   (5)

For positive probability arguments B>=1 as well. We will use that
fact for the upper Hessian of each coarse probability kinetic.

## 3. BOTH the average and RMS half-root probability functions contract finitely

The exact fixed channel satisfies Tr=(1/6,...,1/6). For any positive
probability h, each (C_l h)_g>=1/2-epsilon and
(Th)_(l,g)>=(1-2epsilon)/6. For any tangent direction sum u_i=0,

    (C_l u)_plus=epsilon H_l^T u,
    (C_l u)_minus=-epsilon H_l^T u,
    sum_l ||C_l u||^2=2epsilon^2||u||^2,
    ||Tu||^2=(2epsilon^2/9)||u||^2.                (6)

The mean-zero Hadamard isometry is used only on this original
four-row tangent. Define the two actual functions

    Kbar(h)=(1/3)sum_l F_half(C_l h),
    Krms(h)=F_(Tr)(Th)
           =sqrt[(1/3)sum_l(1+F_half(C_l h))^2]-1,  (7)

where half=(1/2,1/2). Both are convex functions of the SAME h because
their channels are linear and (4) is positive. In particular there
is no target-dependent Mobius change of probability in(7).

For F_half at C_l h, (4) and B>=1 give upper Hessian
2I/(1-2epsilon)^3. For F_Tr at Th they give
6I/(1-2epsilon)^3. Using(6), both pullbacks therefore satisfy

    0<=Hess Kbar,Hess Krms<=Mcoarse I on the tangent,
    Mcoarse=4epsilon^2/[3(1-2epsilon)^3].          (8)

For D_F(a,b)=F(a)-F(b)-grad F(b) dot(a-b), finite integration on
the SAME segment in Pbox proves, in either orientation,

    0<=D_Kbar(h1,h0)<=etaB D_Fr(h1,h0),
    0<=D_Krms(h1,h0)<=etaB D_Fr(h1,h0),
    etaB=16sqrt(Gamma)epsilon^2/
                          [9rmin^2(1-2epsilon)^3]
         <=16/[243sqrt(Gamma)]<=16/243<1.          (9)

Here the last bound uses(1) and 1-2epsilon>=3/4. Coinciding
probabilities are included. No strict lower bound for a coarse
divergence is claimed. These are
finite PROBABILITY-coordinate bounds, stronger than a pointwise
storage-value bound and valid at every pair in the honest box.

One may also retain the exact RMS weights. With
B_l(h)=1+F_half(C_l h), Bbar(h)=1+Krms(h), and
omega_l(h0)=B_l(h0)/(3Bbar(h0)), the norm identity gives

    D_Krms(h1,h0)
       =D_norm(B(h1),B(h0))
                       +sum_l omega_l(h0)D_Fhalf(C_l h1,C_l h0),
    norm(B)=sqrt[(1/3)sum_l B_l^2], D_norm>=0.      (10)

The weights omega are actual moving weights, not1/3. The direct
Kbar estimate in(9), rather than silently replacing these weights,
is what supplies the uniform average of root finite Bregmans.

## 4. The true OLD and arithmetic momenta differ by the SAME actual odd gradient

For the current frozen root of431 set its physical OLD inverse
root ratios to 1/B_l,g, where B_l,g=E_(rtilde|cut g)(1/R_n).
Its TRUE proper probability is

    Pold_l,n=swap(C_l h_n).                       (11)

Indeed C_l h_n has entries B_l,g/[B_l,+ +B_l,-], whereas the proper
probability proportional to1/B_l,g swaps these two entries. This
uses the HALF target and is an exact linear swap. The arithmetic
momentum supplied by the previous frozen model at its TRUE future
is

    Parith_l,n=C_l s_n.                          (12)

It is a different model reference from the current physical OLD one.
No independently generated component trajectory is assigned.

Use exactly392's projected original incoming row increment

    w_n=Pi0 log(a_n/astar)-Pi0 log(a_(n-1)/astar),
    O_r(w)=J_r(-w)-J_r(w), J_r(w)=log E_r expw-E_r w.

Since s_n=r exp(-w_n)/E_r exp(-w_n) and
h_n=r exp(w_n)/E_r exp(w_n), its ordinary row gradient is

    grad O_r(w_n)=2r-s_n-h_n.

Thus the EXACT old/arithmetic reset vector in the three binary
first probabilities is

    (Parith_l,n)_plus-(Pold_l,n)_plus
                 =-epsilon H_l^T grad O_r(w_n).   (13)

There is no Dr^-1 in(13). Pairing it with root forces does not
identify it with392's Dr^-1 f dot gradOdd without the real metric
conversion. The all-target gradient and raw normalization are those
of the ORIGINAL row law, not a uniform32-clone law.

The finite bound(9) therefore has these two honest occurrences:

    (1/3)sum_l D_Fhalf(Parith_l,n+1,Parith_l,n)
                               <=etaB D_Fr(s_(n+1),s_n),
    (1/3)sum_l D_Fhalf(Pold_l,n+1,Pold_l,n)
                               <=etaB D_Fr(h_(n+1),h_n). (14)

The swap in the second line preserves F_half and its Bregman
exactly. The FIRST line uses precisely the SAME probability states
s_n as338's proper finite D_K. That term is POSITIVE in338's drift,
so(14) does not label it favorable damping. The second line has
reciprocal row states and is not renamed the first line by EVENness.

At a SAME current frozen model, the actual incoming state is
Pold_l,n while outgoing is Parith_l,n+1. Write a=Pold_l,n,
c=Parith_l,n and b=Parith_l,n+1. The complete finite reference change is

    D_Fhalf(b,a)=D_Fhalf(b,c)+D_Fhalf(c,a)
                              +[grad Fhalf(c)-grad Fhalf(a)] dot(b-c). (15)

The last cross term is signed. The reset c-a is exactly(13),
but neither it nor D_Fhalf(c,a) is removed. Equation(15) is also
the needed warning when transferring(14) to an actual frozen-root
finite law. It does not compare a column-chord Bregman with row
probability K, or change279's fixed CURRENT column marginal.

## 5. A fixed full-channel reset pays the genuine scalar reference error once

We give the information constant explicitly, before using it.
For every positive input z, original conditional row laws
pi_i,j=Kij z_j/(K_i dot z) satisfy

    pi_i,j/pi_k,j in[1/Gamma,Gamma].

This follows by comparing each entry quotient with its weighted
mean over that SAME input. Fix any row k. If Gamma>1, every pi_i
has the exact reset decomposition

    pi_i=(1/Gamma)pi_k+(1-1/Gamma)pi_i', pi_i'>=0.

Joint convexity of KL followed by data processing therefore gives,
for any two positive row probabilities f,h,

    KL(f*pi||h*pi)<=(1-1/Gamma)KL(f||h).          (16)

For Gamma=1 the rows coincide and this is direct. The reset may
depend on the current input, but its coefficient1/Gamma is fixed.

At the TRUE step Rplus=R_(n+1), define the positive row tilt
splus=rRplus/E_rRplus. The actual future joint and its comparison
splus*pi_next have column marginals p_next and t_n respectively,
and posteriors A_next and A_current. Their exact KL chain gives

    t_n=normalize[c exp(v_n)],

    Jplus=J_r(log Rplus)
       =KL(p_next||t_n)+Dplus,
    Dplus=sum_j p_next,j KL(A_next^j||A_current^j)
       >=Jplus/Gamma.                           (17)

Similarly hminus=r/(Rplus E_r1/Rplus) through the CURRENT row channel
gives the reciprocal comparison at the TRUE current input, and

    u_next=normalize[p_current exp(-v_(n+1))],

    Jminus=J_r(-log Rplus)
       =KL(p_current||u_next)+Dminus,
    Dminus=sum_j p_current,j KL(A_current^j||A_next^j)
       >=Jminus/Gamma.                          (18)

These are the SAME two actual conditional orientations already
present in279/321/338, not extra losses. To discuss the OLD model
comparison at time n, shift(18) back one index: its column weight
is p_previous and its cost is Dminus_n.

## 6. The true frozen/coherent posterior repair has a small SAME-loss bound

For one cut at time n put, at each CURRENT column posterior,

    B_j=(A_current^T b_l)_j, Bnext_j=(A_next^T b_l)_j,
    m=E_splus b_l.

The current coherent root posterior is Theta_j=1/2+epsilon B_j.
Direct substitution of the TRUE future root factors from431 gives
its frozen future posterior

    Thetabar_j=1/2+epsilon(B_j-m)/(1-4epsilon^2 B_j m).

The coherent NEXT root posterior is instead
Thetanext_j=1/2+epsilon Bnext_j. Their difference is exactly

    Thetanext-Thetabar
       =epsilon[(Bnext-B)
                    +m(1-4epsilon^2 B^2)/(1-4epsilon^2 B m)]. (19)

All B and m belong to the SAME b_l range of length1 and absolute
value<1. The denominator is at least1-4epsilon^2. Hence

    |Thetanext-Thetabar|^2
       <=2epsilon^2[(Bnext-B)^2+m^2/(1-4epsilon^2)^2].

For any two probabilities, the expectation change of a function
with range1 is at most their total variation. Pinsker in its two
displayed orientations yields

    (Bnext_j-B_j)^2<=KL(A_next^j||A_current^j)/2,
    m^2<=KL(r||splus)/2=Jplus/2.                 (20)

The frozen future physical posterior has coordinates at least
1/2-2epsilon>=1/4 by431. Thus binary KL is at most its chi-square,

    KL((Thetanext,1-Thetanext)||(Thetabar,1-Thetabar))
            <=(16/3)|Thetanext-Thetabar|^2.

Taking the TRUE NEXT original marginal weights, and using(17), gives

    sum_j p_next,j KL(C_l A_next^j||Thetabar_l^j)
       <=deltaRef Dplus,
    deltaRef=(16/3)epsilon^2[1+Gamma/(1-4epsilon^2)^2]
       <=481rmin^2/2700<=481/43200<1/80.           (21)

The last estimate uses(1), rmin<=1/4 and1-4epsilon^2>=15/16.
It is uniform in time and the original starts. Averaging all three
cuts uses1/3 and the SAME Dplus, not three copies. All binary
posteriors here lie in[1/4,3/4]; on that interval the entropy Hessian
is between4 and16/3. Consequently the reverse error also satisfies

    sum_j p_next,j KL(Thetabar_l^j||C_l A_next^j)
                                  <=(4/3)deltaRef Dplus. (22)

For the TRUE OLD comparison at current model n, replace Rplus by
R_n, splus by h_n, m by E_hn b_l, A_next by A_previous, and the
weight p_next by p_previous. Exactly the same proof using(18)
shifted back gives(21),(22) with Dminus_n. These are actual
OLD/current references, not an invented next inverse profile.

## 7. All posterior and marginal three-point terms stay in the actual work

The small bound(21) alone is not the frozen-root canonical cost.
To make the remaining reference changes explicit, at a column j
write a=C_l A_current^j, b=C_l A_next^j, d=Thetabar_l^j as binary
probability vectors. Let p0=p_current, p1=p_next, and pbar be the
CURRENT frozen root's TRUE future COLUMN marginal.

The exact categorical KL three-point identity gives

    sum_j pbar_j KL(d_j||a_j)
      =sum_j p1_j KL(b_j||a_j)+sum_j p1_j KL(d_j||b_j)
       +sum_j p1_j(d_j-b_j) dot log(b_j/a_j)
       +sum_j(pbar_j-p1_j)KL(d_j||a_j).           (23)

The first term is the coherent cut conditional cost; averaged over
cuts it obeys431's fixed-channel coefficient eta<=1/90 relative
to ORIGINAL Dplus. The second has(22)'s small bound. The final two
terms are SIGNED and retained, especially the changing marginal.
There is no KL triangle inequality eliminating them.

The reverse conditional appearing in the root279 Dback uses p0:

    sum_j p0_j KL(a_j||d_j)
      =sum_j p0_j KL(a_j||b_j)+sum_j p1_j KL(b_j||d_j)
       +sum_j p0_j(a_j-b_j) dot log(b_j/d_j)
       +sum_j(p0_j-p1_j)KL(b_j||d_j).             (24)

Its first term is the coherent CURRENT-weighted reverse cost, its
second has(21), and the cross and weight-transport terms keep their
real signs. Formula(24) is not a declaration that a reverse cost
has NEXT weights. The OLD analogues retain their OLD marginal.

The column-marginal gap need not shrink with epsilon. At the exact
epsilon=0 comparison, the two frozen rows coincide, proportional to
K^T a_current. At the true future input their column marginal is

    pbar_j=z_next,j (K^T a_current)_j/
                             sum_k z_next,k(K^T a_current)_k
           =normalize[c_j exp(v_current,j)]=t_n,j. (25)

The original p_next is a different actual marginal; (25) does not
set it equal to t_n. In contrast both binary label posteriors tend
to half, so their error in(21) tends to0. This is why no O(epsilon^2)
bound for the column discrepancy, whole chord, or Port follows from
the small posterior repair. The marginal term in(23) remains.

## 8. The actual budget and the open finite-work transfer

All probabilities in(9),(14) are true original momentum states,
and their segments are only integration paths for a fixed convex
function, not new matrix iterates. These results do not uniformize
original r or transfer uniform full-row Heven convexity. The roots
are half because of the exact lift, and use the SAME fixed epsilon.

The finite338 probability remainder is positive in its drift. The
negative implicit279 divergence holds CURRENT COLUMN p fixed and
uses an actual force; it is not F_r or an automatically identical
root Bregman. Likewise234's scalar calibration uses ONE-SIDED row
Jensen, not the EVEN row function. Every such distinction remains.

The signed momentum-base cross term(15), posterior crosses and
marginal transports(23),(24), and the whole input/model reset are
not paid by simply adding(9),(21) to an old ledger. Dplus,Dminus
are the SAME physical conditional losses already allocated in321
and the reverse338 budget. They may be allocated once, never as
independent money. A further actual work identity and absorption
are required for431's mean Port+Reset target or392's signed odd work.

No frozen/coherent marginal replacement, free model reset, cumulative
Port sign, universal at-most-four-direction convergence, necessary-
five theorem, standalone publication, new global-energy proposal,
specialized Lean, native mathematical execution or old frozen-source
edit is claimed. The original positive K,seeds,auxiliary,all factors,
literal matrices,individual margins and common total are unchanged.
