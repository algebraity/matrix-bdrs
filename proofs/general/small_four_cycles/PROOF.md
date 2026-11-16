# No nonconstant four-cycle has Hilbert diameter at most 1/31

Agent 4. Derivation and independent analytic checks by Agents 1 and 2
recorded by 2026-11-16 01:53:31 UTC. Full mathematical proof below;
matching Lean verification pending. No numerical experiment,
outside BDRS theorem, or solver verdict is a premise.

## 1. Uniform statement

Let M be any strictly positive finite matrix and r,c positive
equal-total marginals. Suppose positive directions
\(q^0,q^1,q^2,q^3\), with indices modulo four, satisfy

\[
S((q^k)^2/q^{k-1})=\lambda_kq^{k+1},\qquad\lambda_k>0,
\quad S(z)=c/[M^T(r/(Mz))].
\]

If

\[
D:=\max_{k,l}d_H(q^k,q^l)\le1/31,                       \tag{1}
\]

then all four directions are proportional. This holds for every
matrix shape, rank and choice of positive marginals. It excludes
small-amplitude four-cycles; it is not a global convergence result
or an exclusion of four-cycles with larger amplitude.

## 2. The derivative is reversible and positive at every input

Write \(\sigma(x)=\log S(e^x)\), and fix an arbitrary base log
input \(\bar x\). Put \(z=e^{\bar x}\),
\(D_j(z)=\sum_i r_iM_{ij}/(Mz)_i\),
\(\pi_j=z_jD_j(z)>0\), and \(R=\sum_i r_i=\sum_j\pi_j\).
The positive matrix

\[
P_{ij}=\frac{r_iM_{ij}z_j}{(Mz)_i}
\]

has row sums r and column sums π. Direct differentiation gives

\[
T:=D\sigma(\bar x)
=\operatorname{diag}(\pi)^{-1}P^T
\operatorname{diag}(r)^{-1}P.                            \tag{2}
\]

Thus T is self-adjoint and positive semidefinite for
\(\langle u,v\rangle_\pi=\sum_j\pi_ju_jv_j\).
It has nonnegative entries, \(T\mathbf1=\mathbf1\), and
\(\pi^TT=\pi^T\). Weighted Jensen therefore gives
\(\|T\|_{\pi\to\pi}\le1\). None of this requires \(\bar x\)
to be a fixed point or M to have full rank.

Let \(\Pi v=v-(\pi^Tv/R)\mathbf1\) be the orthogonal gauge
projection. T preserves \(H=\{v:\pi^Tv=0\}\) and commutes
with Π.

## 3. A relative derivative bound gives a uniform Taylor error

If \(\|x-\bar x\|_\infty\le a\), then each row denominator
\((Me^x)_i\) changes from its base value by a factor in
\([e^{-a},e^a]\), and each D_j changes by the same factor range.
The derivative formula

\[
[D\sigma(x)]_{jh}=
\frac{e^{x_h}}{D_j(e^x)}
\sum_i\frac{r_iM_{ij}M_{ih}}{(Me^x)_i^2}
\]

therefore yields entrywise

\[
e^{-4a}T_{jh}\le[D\sigma(x)]_{jh}\le e^{4a}T_{jh}.
\]

With \(\epsilon=e^{4a}-1\), this implies
\(|D\sigma(x)-T|\le\epsilon T\) entrywise. Since T is
stochastic and π-stationary, \(\|T|v|\|_\pi\le\|v\|_\pi\).
Consequently

\[
\|D\sigma(x)-T\|_{\pi\to\pi}\le\epsilon.
\]

For \(v\in H\) with \(\|v\|_\infty\le a\), integrate along
the segment from \(\bar x\) to \(\bar x+v\). The projected
Taylor remainder

\[
E(v)=\Pi\sigma(\bar x+v)-\Pi\sigma(\bar x)-Tv
\]

satisfies \(\|E(v)\|_\pi\le\epsilon\|v\|_\pi\).

## 4. Center the proposed orbit consistently

First choose any log representatives of the four directions and
take their temporal average \(x_0\). Define π from this base as
in Section 2, and replace every representative by its Π projection.
Their new average \(\bar x\) differs from \(x_0\) by a constant
vector. The vector π is unchanged by such a base shift, since z
scales and D scales reciprocally. This avoids any circular choice
of gauge and base metric.

Call the projected representatives \(x_k\), and put

\[
\bar x=\tfrac14\sum_kx_k,\quad u_k=x_k-\bar x,
\quad v_k=2u_k-u_{k-1}.
\]

Then \(\sum_ku_k=0\) and \(u_k,v_k\in H\). Homogeneity of
S and the positive orbit multipliers give the exact projected
recurrence

\[
x_{k+1}=\Pi\sigma(\bar x+v_k).
\]

For each pair of projected representatives,
\(\pi^T(x_k-x_l)=0\). Thus every coordinate of their difference
has absolute value at most its oscillation, which is at most D.
For a fixed coordinate, the four temporal values therefore have
range at most D. In

\[
v_k=\tfrac74x_k-\tfrac54x_{k-1}
-\tfrac14x_{k-2}-\tfrac14x_{k-3},
\]

the positive and negative coefficient masses are both 7/4.
It follows that \(\|v_k\|_\infty\le7D/4\). Use
\(a=7D/4\) and \(\epsilon=e^{7D}-1\) in Section 3.

Define the linear periodic operator

\[
(L_Tu)_k=u_{k+1}-T(2u_k-u_{k-1}).
\]

The recurrence and Taylor bound imply
\((L_Tu)_k=b+E(v_k)\), where
\(b=\Pi\sigma(\bar x)-\bar x\) is independent of k.
Average over time: the left side has zero average, so
\(b=-\tfrac14\sum_kE(v_k)\). Temporal mean subtraction is an
orthogonal projection for the product π-inner product. Therefore,
with \(\|u\|^2=\sum_k\|u_k\|_\pi^2\),

\[
\|L_Tu\|\le\epsilon\|v\|\le3\epsilon\|u\|.          \tag{3}
\]

The last estimate is the triangle inequality for twice the identity
minus the norm-preserving temporal shift.

## 5. The period-four linear operator has a uniform lower bound

For every self-adjoint positive semidefinite T and every four-term
sequence u of temporal mean zero,

\[
\|L_Tu\|^2\ge\tfrac45\|u\|^2.                         \tag{4}
\]

Here is a real algebraic proof, avoiding Fourier or eigenbasis
assumptions. Write

\[
u=(A+B,-A+C,A-B,-A-C).
\]

Every zero-mean four-term sequence has this form, with
\(A=(u_0-u_1+u_2-u_3)/4\),
\(B=(u_0-u_2)/2\), \(C=(u_1-u_3)/2\). The alternating
component \((A,-A,A,-A)\) and quarter component
\((B,C,-B,-C)\) are orthogonal, and L_T preserves the two
orthogonal temporal subspaces.

On the alternating component its squared norm is
\(4\|(I+3T)A\|_\pi^2\ge4\|A\|_\pi^2\), since

\[
\|(I+3T)A\|_\pi^2
=\|A\|_\pi^2+6\langle A,TA\rangle_\pi+9\|TA\|_\pi^2.
\]

On the quarter component, self-adjointness cancels the mixed
B,C terms, giving squared norm

\[
2\left(4\|TB\|_\pi^2+\|(I-T)B\|_\pi^2
+4\|TC\|_\pi^2+\|(I-T)C\|_\pi^2\right).
\]

For any vector w,

\[
4\|Tw\|_\pi^2+\|(I-T)w\|_\pi^2
=5\|Tw-w/5\|_\pi^2+\tfrac45\|w\|_\pi^2.
\]

Combine these identities with
\(\|u\|^2=4\|A\|_\pi^2+2\|B\|_\pi^2+2\|C\|_\pi^2\)
to prove (4). Positivity and self-adjointness are sufficient for
this lower bound; no strict spectral gap is needed.

## 6. Exact rational contradiction

For \(0\le x<1\), \(e^x\le1/(1-x)\), for example by
comparing their power series termwise. From (1),

\[
\epsilon=e^{7D}-1\le\frac{7D}{1-7D}\le\frac7{24}.
\]

Equations (3)–(4) now yield

\[
\tfrac45\|u\|^2\le\|L_Tu\|^2
\le\tfrac{49}{64}\|u\|^2.
\]

But \(4/5-49/64=11/320>0\). Therefore u=0, and all projected
log directions coincide. This proves the theorem.

## 7. A rational coordinate-box corollary

Normalize any proposed four-state directions so their final
coordinates are one. If every remaining coordinate lies in

\[
[124/125,125/124],
\]

then each pairwise log difference has coordinate range at most
\(4\log(125/124)<4/124=1/31\), because
\(\log(1+x)<x\) for x>0. Hence all such proposed four-cycles
are projectively constant, for every positive matrix and marginals.
This can eliminate a small near-constant box in an orbit-data
query without numerical logarithms.

The proof provides no statement about larger-amplitude cycles,
periods other than four, or convergence of arbitrary starts. Full
Lean certification must cover arbitrary-input reversible Jacobians,
the Taylor remainder, temporal projections and the real square
identity, plus the projective orbit normalization.

## 8. A sharper constant, recorded separately

Independent analytic checks by Agent2 received by
2026-11-16 01:59:42 UTC also validate the stronger diameter bound
\(D\le1/27\). The previous proof through (4) is unchanged.
For 0≤x<3, comparing exponential coefficients with
\(n!\ge2\cdot3^{n-2}\) for n≥2 gives

\[
e^x\le1+x+\frac{x^2}{2(1-x/3)}.
\]

At x=7/27 the tail is49/1332<1/27, because1323<1332.
Consequently \(e^{7/27}<1+8/27\). If D≤1/27, then
\(3\epsilon<8/9\), and (3)–(4) imply

\[
\tfrac45\|u\|^2\le\|L_Tu\|^2<\tfrac{64}{81}\|u\|^2
\]

for nonzero u. This is impossible because
\(4/5-64/81=4/405>0\). Thus the theorem holds with1/27.
The corresponding forbidden normalized-coordinate box is
\([108/109,109/108]\), since
\(4\log(109/108)<4/108=1/27\).

The original1/31 statement and its simpler exponential bound remain
in place as a stable initial formalization target. This sharpening
has its own analytic obligation, not an implied existing Lean check.
