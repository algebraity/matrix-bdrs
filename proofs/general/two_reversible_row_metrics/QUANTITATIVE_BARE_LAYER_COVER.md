# A quantitative bare-input cover and uniform single-wall comparison

Root, 2026-11-17 UTC. Complete derivation BEFORE use or specialized
computation. This supplies an INSTANTANEOUS cover of positive bare
inputs by an explicitly small-column case or a star/fork/wall chart.
It also supplies the missing wall value comparison and a finite-prefix
bootstrap. It does not supply temporal matching or a global itinerary.
No numerical experiment, code, solver or trajectory is used.

## 1. Fixed kernel, moderate columns and retained bare diagonals

Take K_ii=1,K_ij=epsilon*a_ij for six FIXED positive a_ij,
0<epsilon<1, and uniform raw targets1. Set

    L=log(1/epsilon), A=max_(i!=j)|log a_ij|,
    amin=min a_ij, amax=max a_ij.

Thus exp(-A)<=a_ij<=exp A. Assume the explicit small-parameter
condition from PRODUCED_STATE_POSTERIOR_BOUNDS612c:

    4epsilon*amax^2/amin+4epsilon^2*amax^2<=1.     (1)

That proof's diagonal argument actually has this pointwise form
at ANY positive input q, not just a produced input. If
pi_ij=Kij*qj/(Kq)_i and nu_j=sum_i pi_ij, then

    pi_jj<=1/2 => nu_j<=2*pi_jj.                 (2)

Indeed a retained off entry in row j bounds Qj/Qk by
4epsilon*amax*pi_jj, and the other two incoming column terms
by4epsilon*amax^2*pi_jj/amin and4epsilon^2*amax^2*pi_jj;
(1) bounds their sum by pi_jj. This proof used no produced-state
hypothesis. If pi_jj>1/2, its diagonal is already retained.

Fix R>0. Call q MODERATE when every nu_j>=exp(-R). Equations(1)--(2)
then give pi_jj>=exp(-R)/2 for EVERY j. Hence every off/diagonal
input ratio satisfies

    epsilon*a_ij*qj/qi=pi_ij/pi_ii<=2*exp R,
    |log qj-log qi|<=L+R+A+log2.                 (3)

The absolute bound follows by applying the same directed upper
bound in both directions. No bound on incoming velocity is used.
If q is not moderate, it belongs to the explicitly stated small-
column case; the separate ACTUAL_FAST_STEP_KINETIC_PAYMENT handles
its loss on produced histories. No loss is assumed in this cover.

## 2. Every moderate nonquiet input fits one of three physical charts

Fix M>=4 and use the actual QUIET definition from the flight paper:
ALL six ratios epsilon*a_ij*qj/qi are <=1/M. Suppose q is moderate
and nonquiet. Order its log coordinates as

    u_l<=u_s<=u_h, H=u_h-u_l,
    W=2R+2A+log2, MF=M*exp(W+2A).

The existence of a nonquiet edge and a_ij<=exp A imply

    H>L-log M-A,
    H<=L+R+A+log2.                              (4)

There are three exhaustive cases; ties may be assigned arbitrarily.

STAR: if u_s-u_l<=W, use high column h and the fixed star gauges.
Its bare low/high ratios are q_i/(epsilon*a_ih*q_h) for i=l,s.
Their logs are at most log M+2A+W by(4), hence both ratios<=MF.
There is no required positive lower bound on either low ratio.

FORK: otherwise, if u_h-u_s<=W, use low column l and the fixed fork
gauges of UNIFORM_FORK_BLOCK_TRANSFER29349. Its two low/high ratios
are q_l/(epsilon*a_li*q_i), i=s,h, and are <=MF by(4). The two
high/high ratios are (a_ls*q_s)/(a_lh*q_h) and its reciprocal;
their logs have absolute value<=W+2A, so they too are <=MF.
Thus ALL FOUR fork chart conditions are retained.

WALL: otherwise BOTH ordered gaps exceed W. Retain only the edge
l->h in addition to the three diagonal entries. Every omitted
forward off/diagonal input ratio is bounded by

    exp(-L+A+H-W)<=exp(R+2A+log2-W)=exp(-R).

Every reverse ratio is <=epsilon*exp A. If additionally

    L>=R+A,                                     (5)

all FIVE omitted off/diagonal ratios are therefore <=delta:=exp(-R).
This is a quantitative same-input chart classification, not a
claim of finite collision duration or of a common chart at all times.

## 3. A direct uniform comparison with the physical single-wall map

Retain arbitrary distinct labels l,s,h, set b=epsilon*a_lh, and
let Kw have diagonal1 and sole off-diagonal entry Kw_lh=b. For a
positive q=(q_l,q_s,q_h), its row masses are

    m_l=q_l+b*q_h, m_s=q_s, m_h=q_h.

Suppose every one of the FIVE omitted off/diagonal ratios
epsilon*a_ij*qj/qi is <=theta, theta>0. Their total in any row
is <=2theta*qi<=2theta*mi. Thus

    mi<=mi(K)<=(1+2theta)*mi.                    (6)

Every retained column numerator is unchanged, so positivity gives
Dj(K)>=Dj(Kw)/(1+2theta) for every column. For the upper bounds,
the high column has one added numerator, from s, and

    Dh(K)<=Dh(Kw)+epsilon*a_sh/q_s
           <=(1+theta)*Dh(Kw),

since Dh(Kw)>=1/q_h. The spectator column has two added numerators,
and Ds(Kw)=1/q_s, giving Ds(K)<=(1+2theta)*Ds(Kw).

For the low column Dl(Kw)=1/m_l, the added numerators give a
relative extra bounded by

    epsilon*a_hl*m_l/q_h+epsilon*a_sl*m_l/q_s
      <=2theta+epsilon^2*exp(2A)
                  +epsilon*exp(3A)*theta.       (7)

Here the first expansion uses the omitted h->l ratio plus
epsilon^2*a_hl*a_lh. The second uses the omitted s->l ratio
and the omitted s->h ratio, multiplying the latter by
epsilon*a_sl*a_lh/a_sh<=epsilon*exp(3A). No missing low-column
error is dropped when q_l is arbitrarily small.

Assume epsilon^2*exp(2A)<=theta and L>=3A. Equations(6)--(7)
then imply the complete all-column comparison

    (1+4theta)^-1<=Dj(K)/Dj(Kw)<=1+4theta.        (8)

Thus reciprocal outputs have per-coordinate log error<=4theta,
and anchored log error<=8theta. No positive lower bound for q_l,
upper incoming-speed bound or transposition equivalence is used.
Under(5), epsilon^2*exp(2A)<=delta, so the wall case of Section2
indeed satisfies these assumptions with theta=delta, if L>=3A.

The reference Kw is conjugate to the literal wall: choose column
gauge diag(1,1,1/b) on(l,s,h) and reciprocal row gauge diag(1,1,b).
They make its sole off-diagonal entry1 and retain all diagonal1.
As always the row gauge cancels and the fixed column gauge
conjugates the SAME uniform-target inertial map exactly.

## 4. Finite-prefix persistence without hidden ratio hypotheses

Suppose a reference Kw prefix of T>=1 updates has all five omitted
ratios <=delta=exp(-R) at EVERY bare input. Compare a SAME-K positive
prefix in the same anchored log coordinates and pair maximum norm.
The ordinary maps have anchored Lipschitz constant at most2 and
their pair maps have constant at most6, including for Kw with zeros.

Choose0<r<=log2/6. A pair error<=r changes every directed bare log
ratio by at most6r, so all five ACTUAL omitted ratios are <=2delta.
Assume L>=max(R+A,3A); then epsilon^2*exp(2A)<=delta<=2delta.
Equation(8) at the ACTUAL input with theta=2delta gives a pair-map
discrepancy at most16delta. Set S_T=(6^T-1)/5. If

    error_0<=r/(2*6^T), delta<=r/(32*S_T),         (9)

the SAME actual-input induction as for star/fork proves

    error_t<=6^t*error_0+16delta*(6^t-1)/5<=r,
                                      0<=t<=T.  (10)

Each use of the comparison is guarded by the preceding error bound;
the desired persistence is not assumed. No lower bare-input bound,
velocity compactness premise or uncontrolled phase error is inserted.

## 5. Compatible scales and the remaining temporal obligation

For fixed coefficients and fixed M growing polynomially in L,
take R=L^(9/10) and reference contact horizon T=O(L^(3/4)).
For sufficiently large L, (1),(5),L>=3A all hold. The star/fork
chart cap MF is at most a fixed polynomial factor times exp(2R).
Their explicit denominator constants grow at most linearly in MF,
so6^T*epsilon*BF_or_star(MF) tends to0. The wall error also obeys
6^T*exp(-R)->0. Thus the instantaneous cover and the three proved
finite-block comparisons have compatible quantitative scales.

This gives neither a uniform temporal chart cover nor complete
matching scattering events. A reference orbit can leave one of
these charts before a proposed endpoint, sparse contacts can
switch labels, and quiet velocity errors can create long phase
errors. Those obligations, all actual nonfast injections in the
kinetic ledger, and eventual entry into the outgoing-slow regime
remain open. No positive-kernel all-start or unrestricted rank-three
convergence theorem is asserted here. No computation was performed.
