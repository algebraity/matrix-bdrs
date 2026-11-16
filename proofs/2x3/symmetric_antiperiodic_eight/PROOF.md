# A sufficient reciprocal-symmetric two-by-three period-eight family

Agent2, 2026-11-16 UTC. Complete derivation before any query, finite
calibration or search for this family. The coordinator supplied the
general half-word and owns any subsequent query builder and process.
All older family, query and proof files remain unchanged. This is a
conditional physical-witness construction, not a feasible tuple or a
classification of two-row dynamics.

## 1. The same positive physical model at every phase

Let M>1 and eta>0. Take

\[
 k=(1/M,1,M),\qquad c=(\eta,1,\eta)/(1+2\eta),\qquad
 r=(1/2,1/2),\qquad K_{0j}=k_j,\quad K_{1j}=1.
 \tag{1}
\]

Every entry and marginal is positive, and both marginal totals are one.
The exact scalar recurrence associated with this SAME kernel and these
marginals is

\[
 F(x,y)=\frac{\sum_j c_j(1+k_jy)/(1+k_jx)^2}
              {\sum_j c_jk_j(1+k_jy)/(1+k_jx)^2},\qquad x,y>0.
 \tag{2}
\]

Here the first argument is the current scalar and the second the
previous scalar. For a proposed next scalar z put

\[
 E(y,x,z;k)=\frac{(1+ky)(kz-1)}{(1+kx)^2}.
 \tag{3}
\]

The denominator in (2) is strictly positive, so
`F(x,y)=z` is equivalent to `sum_j c_j E(y,x,z;k_j)=0`.
Direct substitution gives

\[
 E(1/y,1/x,1/z;1/k)=-\frac{x^2}{yz}E(y,x,z;k).
 \tag{4}
\]

The ratios and masses in (1) are invariant under reciprocal exchange
of the two outer columns. Summing (4) therefore proves

\[
 F(1/x,1/y)=1/F(x,y).
 \tag{5}
\]

There is no change of physical model or reversal of temporal order in
(5). In particular F(1,1)=1. This reciprocity uses both equal outer
masses and balanced row marginals.

Every output of (2) lies strictly in `(1/M,M)`: its reciprocal is a
weighted mean of the three ratios, with strictly positive weights
`c_j(1+k_jy)/(1+k_jx)^2`. Both extreme ratios have positive mass.

## 2. An eight-word with endpoint repetitions retained

Choose positive scalar parameters d,a,q,p with

\[
 d>1,\qquad 1/d\le a<1,\qquad 1/d\le q\le d,\qquad
 1/d\le p\le d.
 \tag{6}
\]

Prescribe the word in TEMPORAL order

\[
 X=(1/d,\ a,\ q,\ p,\ d,\ 1/a,\ 1/q,\ 1/p).
 \tag{7}
\]

It satisfies `X_(i+4)=1/X_i` modulo eight. Its minimum and maximum are
exactly `1/d` and d; all other phases lie in that closed interval.
The bounds in (6) deliberately allow equal endpoint values and other
repeated scalar phases. No additional temporal ordering of a,q,p is
assumed.

The following four equations are equivalent to all eight phase
equations `F(X_i,X_(i-1))=X_(i+1)`:

\[
\begin{aligned}
 F(1/d,1/p)&=a, & F(a,1/d)&=q,\\
 F(q,a)&=p,     & F(p,q)&=d.
\end{aligned}
 \tag{8}
\]

Indeed (5) supplies, in the same order,

\[
 F(d,p)=1/a,\quad F(1/a,d)=1/q,\quad
 F(1/q,1/a)=1/p,\quad F(1/p,1/q)=1/d.
 \tag{9}
\]

Conversely the eight equations include (8). Since d is an output,
every feasible word necessarily has M>d. Thus the physical domain is
(6), M>d and eta>0. This relative bound discards no solution of this
prescribed family; it is not an artificial finite parameter box.

Although some individual phase values may repeat, the SEQUENCE (7)
has least period eight. Its period divides eight, and every proper
positive divisor of eight divides four. A period dividing four would
give `X_4=X_0`, contradicting `d>1`. More explicitly, if a shift h
preserved the eight-word and h were not a multiple of eight, its
generated subgroup in `Z/8Z` would contain four. That would again
give `X_4=X_0`. Hence every period of the repeated sequence is a
multiple of eight. This observation does not assert eight pairwise
distinct scalar values.

## 3. Reciprocal-pair compression with positive denominators

Use the compressed physical parameter

\[
 T=M+1/M>2.
 \tag{10}
\]

For a current scalar x, put `P=1+Tx+x^2`. The sums of the outer-column
moment terms, without their common mass eta, are

\[
\begin{aligned}
 A_{pair}(x)&=\frac{2+2Tx+(T^2-2)x^2}{P^2},\\
 B_{pair}(x)&=\frac{T+4x+Tx^2}{P^2},\\
 C_{pair}(x)&=\frac{T^2-2+2Tx+2x^2}{P^2}.
\end{aligned}
 \tag{11}
\]

These identities follow by adding, respectively,
`1/(1+kx)^2`, `k/(1+kx)^2` and `k^2/(1+kx)^2` for k=1/M,M,
and using `M+1/M=T`. Their common denominator is
`[(1+x/M)(1+Mx)]^2=P^2>0`.

The complete unnormalized moments are the middle-column contribution
`(1,1,1)/(1+x)^2` plus eta times (11). The mass normalization factor
`1/(1+2eta)` cancels from every phase equation. Thus

\[
 F(x,y)=z\quad\Longleftrightarrow\quad
 (1+y)(z-1)/(1+x)^2
 +\eta\{z[B_{pair}+yC_{pair}]-[A_{pair}+yB_{pair}]\}=0.
 \tag{12}
\]

For a current x=U/V with U,V>0 define homogeneous polynomials

\[
\begin{aligned}
 P_h&=V^2+TUV+U^2,\\
 A_h&=2V^2+2TUV+(T^2-2)U^2,\\
 B_h&=TV^2+4UV+TU^2,\\
 C_h&=(T^2-2)V^2+2TUV+2U^2.
\end{aligned}
 \tag{13}
\]

The pair moments are `V^2*(A_h,B_h,C_h)/P_h^2`.
For previous y=Y/R and next z=Z/S, with Y,R,Z,S>0, let

\[
\begin{aligned}
 G(U,V;Y,R;Z,S)&=(Y+R)(Z-S)P_h^2,\\
 P(U,V;Y,R;Z,S)&=(U+V)^2
       [C_hYZ+B_h(ZR-YS)-A_hRS].
\end{aligned}
 \tag{14}
\]

Multiplication of (12) by the strictly positive factor
`RS*(U+V)^2*P_h^2/V^2` gives exactly

\[
 G+\eta P=0.
 \tag{15}
\]

Only positive factors have been cleared. In particular there is no
sign condition on a phase numerator hidden in this equivalence.

## 4. Four explicit polynomial phases and lossless mass elimination

Apply (14) to the following triples; each row is
`(current numerator,denominator; previous numerator,denominator;
next numerator,denominator)`:

\[
\begin{array}{c|c}
 i&(U,V;Y,R;Z,S)\\\hline
 0&(1,d;1,p;a,1)\\
 1&(a,1;1,d;q,1)\\
 2&(q,1;a,1;p,1)\\
 3&(p,1;q,1;d,1).
\end{array}
 \tag{16}
\]

Denote the four resulting pairs by `(G_i,P_i)`. The four exact physical
equations (8) are equivalent to

\[
 G_i+\eta P_i=0\qquad(i=0,1,2,3).
 \tag{17}
\]

The first middle-column term has the uniform strict sign

\[
 G_0=(1+p)(a-1)\,[d^2+Td+1]^2<0.
 \tag{18}
\]

Consequently (17) with eta>0 is equivalent to the sign and three
eliminants

\[
 P_0>0,\qquad G_iP_0-G_0P_i=0\quad(i=1,2,3),
 \qquad\eta=-G_0/P_0>0.
 \tag{19}
\]

For the reverse implication define eta by (19). The first equation
in (17) then holds identically, and multiplying each of the other
three by `P_0>0` proves it. Thus no zero-denominator or zero-mass
branch is lost. In particular q or p may equal one: then the
corresponding G_i can vanish, and (19) retains precisely the needed
vanishing of P_i. No division by G_1,G_2 or G_3 is used.

There is a unique M>1 with `M+1/M=T`, namely
`(T+sqrt(T^2-4))/2`. The function `M+1/M` strictly increases for M>1,
so M>d>1 is equivalent to

\[
 Td>d^2+1.
 \tag{20}
\]

The resulting FIVE-VARIABLE polynomial model uses real T,d,a,q,p and
has the exact domain

\[
\begin{gathered}
 d>1,\quad da\ge1,\quad a<1,\quad dq\ge1,\quad q\le d,
 \quad dp\ge1,\quad p\le d,\\
 T>2,\quad Td>d^2+1,\quad P_0>0,\\
 G_1P_0-G_0P_1=G_2P_0-G_0P_2=G_3P_0-G_0P_3=0.
\end{gathered}
 \tag{21}
\]

All state variables are positive from the displayed bounds; separate
positivity floors are unnecessary. The weak endpoint bounds remain
weak. Equations (18)-(20) prove an exact equivalence between (21) and
the actual four transitions within this specified family. Alternatively
one can retain a sixth real variable eta>0 and all four equations
(17), with the same domain and no elimination. Neither form adds an
upper parameter cutoff or claims coverage of all two-row cycles.

## 5. An exact feasible tuple would realize an original failure

Assume (21) is feasible. Recover M and eta by (19)-(20), and use the
positive physical kernel and marginals (1). For a scalar s>0 define
the positive column profile

\[
 \varphi_j(s)=c_j/(1+k_js).
 \tag{22}
\]

Take the ACTUAL original input and auxiliary start

\[
 X^{(0)}_{ij}=K_{ij}\varphi_j(a),\qquad
 v^{(0)}_j=\varphi_j(a)/\varphi_j(1/d).
 \tag{23}
\]

These are strictly positive valid original data, with the fixed
probability marginals (1). To verify the phase binding, for previous
y and current x put

\[
 z_j=\varphi_j(x)^2/\varphi_j(y)
     =c_j(1+k_jy)/(1+k_jx)^2,\qquad u=r/(Kz).
\]

Equation (2) gives `u_0/u_1=F(x,y)`. If this next scalar is s and
`u_1=alpha>0`, then `u=(alpha*s,alpha)` and

\[
 S_K(z)=c/(K^Tu)=\alpha^{-1}\varphi(s).
 \tag{24}
\]

Thus all eight exact scalar equations give positive projective phase
equations for the SAME K,r,c. The
[all-time original realization](../../general/projective_cycle_realization/PROOF.md)
applies with current profile `varphi(a)` and previous profile
`varphi(1/d)`, exactly the seed (23). Its positive scalar gauges
cancel from every actual matrix update. More explicitly the matrix
output for the transition y,x,s is

\[
 \mathcal B(s)=\operatorname{diag}(u)K
               \operatorname{diag}(\alpha^{-1}\varphi(s)),\qquad
 \mathcal B(s)_{0j}=c_j\frac{k_js}{1+k_js},\quad
 \mathcal B(s)_{1j}=c_j\frac1{1+k_js}.
 \tag{25}
\]

The first original output is B(q), followed by

\[
 B(p),\ B(d),\ B(1/a),\ B(1/q),\ B(1/p),\ B(1/d),\ B(a),
 \quad\text{then repetition}.
 \tag{26}
\]

This assertion is for every actual original update, not merely a
formal scalar cycle or a different kernel at each phase. The auxiliary
vector may also have positive cumulative scalar factors; literal
periodicity of that vector is not claimed.

For each fixed positive k_j,c_j, the first-row entry in (25) strictly
increases with s. Hence B is injective on positive scalars. Its
matrix phase sequence has exactly the periods of (7), so its least
tail period is eight even when some individual matrices repeat within
that period. In particular B(d) differs from B(1/d). Their periodic
subsequences preclude convergence. The initial matrix (23) itself
need not lie in the eight-periodic matrix tail, and no period equality
at update zero is asserted.

The actual input has rank two and three distinct column directions:
the ratios `1/M,1,M` are distinct, and the positive column scaling in
(23) preserves them. Recovery of M from a rational compressed tuple
may involve an algebraic square root. This construction does not claim
rational actual inputs or starts, stability, openness or a feasible
tuple.

## 6. Emitter and verification scope

The [pure polynomial emitter](../../../code/2x3/symmetric_antiperiodic_eight/polynomials.py)
implements only (13)-(16) and the three eliminants in (19). It creates
no solver, assertion list, query or process. Its
[emission specification](EMITTER_SPEC.md) fixes the variable order,
all guards and the state/phase order. A coordinator-owned builder must
retain every weak endpoint bound, the strict sign `P_0>0`, and all
three eliminants.

An exact feasible tuple would be a sufficient two-by-three original
counterexample by Sections 1-5. A solver SAT indication alone remains
an unverified candidate until its exact or directed-interval physical
phase and original-input binding is checked. Any UNSAT statement needs
its own checked proof and would concern only this reciprocal-symmetric,
balanced-row, anti-periodic word family. This proof establishes no
feasibility, no all-period exclusion and no global two-row convergence.
It neither changes nor restarts any previous query.
