# Exact phase rank, positive linear advance and posterior dominance

Agent4, **2026-11-16 UTC**. Complete elementary proof, submitted to
Agents2/3 before promotion. This certifies finite properties on an
entire phase cube; root existence is supplied separately by the
corresponding compact-point proof. No external theorem, new numerical
search or compiler is used.

## 1. A whole-cube rank certificate

Let `s^t in R^n_{>0}`, `0<=t<p`, be rational phase centers, with
`s^t_a=1` at one fixed anchor `a=n-1`. Put

\[
 q^t_j=s^t_j u_{tj},\quad u_{ta}=1,\qquad
 1-R\le u_{tj}\le1+R,\quad0<R<1.
\]

Choose any ordered set of n distinct phases. Form the n-by-n matrix
whose columns are the corresponding q vectors. In each determinant
term exactly one factor belongs to anchor row a, and equals one.
The other n-1 positive factors differ from their center factors by
multipliers in `[1-R,1+R]`. Let P be the sum of the positive center
terms and N the absolute sum of the negative center terms. Direct
termwise addition gives the exact enclosure

\[
 P(1-R)^{n-1}-N(1+R)^{n-1}
 \le\det Q\le
 P(1+R)^{n-1}-N(1-R)^{n-1}.                    \tag{1}
\]

Here P,N are computed by the complete n! determinant expansion in
exact rational arithmetic. A strictly positive lower endpoint or
strictly negative upper endpoint proves that these phases span
R^n for EVERY point in the cube. The argument does not cancel
correlated uncertain factors: repeated variables are still enclosed
by their positive factor bounds.

## 2. Nonnegative finite-period advance becomes monomial at full span

Suppose the p positive phases span R^n and one fixed real matrix T
advances their positive rays:

\[
 Tq^t=\alpha_tq^{t+1},\quad\alpha_t>0,
 \qquad t\pmod p.                                      \tag{2}
\]

Assume ENTRYWISE `T>=0`. Write `g=product_t alpha_t>0`. Iterating
(2) gives `T^p q^t=g q^t` for every t, hence `T^p=gI` by spanning.
Thus `B=T^(p-1)/g` is nonnegative and `TB=BT=I`.

We prove directly that T has exactly one positive entry in each row
and column. Each row i has some `T_ij>0` because TB=I. For k!=i,

\[
 0=(TB)_{ik}=\sum_hT_{ih}B_{hk}
\]

is a sum of nonnegative terms, so `B_jk=0`. Row j of B cannot be
zero since BT=I; consequently `B_ji>0`. If also `T_ih>0` for
h!=j, then `(BT)_jh=B_ji T_ih>0`, contradicting BT=I. Hence row i
has exactly one positive entry. Two different rows cannot use the
same column j: the preceding argument would force nonzero row j
of B to be supported on two different singleton sets. Therefore

\[
 (Tx)_i=\beta_i x_{\pi(i)},\qquad\beta_i>0,              \tag{3}
\]

for a permutation pi. This proof needs neither row stochasticity
nor a spectral/Perron theorem. It uses full phase span explicitly;
ordinary physical-kernel rank alone is not a substitute.

## 3. Exact rejection of each weighted permutation

For (3) to satisfy (2), dividing row i by anchor row a gives

\[
 \frac{\beta_i}{\beta_a}
   =\frac{q^{t+1}_i q^t_{\pi(a)}}{q^t_{\pi(i)}}
       \quad(i\ne a),
\]

because all phase anchors equal one. Equating this with its value
at t=0 yields the necessary positive-product identity

\[
 q^{t+1}_i q^t_{\pi(a)}q^0_{\pi(i)}
   =q^1_i q^0_{\pi(a)}q^t_{\pi(i)}.                    \tag{4}
\]

For any product of these factors let C be its positive center
product and k its number of nonanchor factors, counted with
multiplicity. Its value is enclosed by
`[C(1-R)^k,C(1+R)^k]`. If the two intervals in (4) are disjoint,
that permutation is impossible everywhere in the cube, regardless
of its unknown positive beta and phase gauges alpha.

Enumerating all n! permutations and giving one such exact strict
comparison for each is a complete weighted-monomial exclusion.
Combining this with (1) and Section2 excludes EVERY fixed entrywise
nonnegative T in (2). No kernel covariance, marginal symmetry or
claimed row permutation is assumed. The resulting statement is
about advancing THIS finite phase profile, not arbitrary dynamics.

## 4. Exact p and w bounds on the full phase cube

Fix positive K,r,c. For phase t put

\[
 z^t_j=(q^t_j)^2/q^{t-1}_j,\quad L_i^t=(Kz^t)_i,\quad
 D_j^t=\sum_i r_iK_{ij}/L_i^t,
\]
\[
 p_{t,i,j}=\frac{K_{ij}z^t_j}{L_i^t},\qquad
 w_{t,i,j}=\frac{r_iK_{ij}/L_i^t}{D_j^t}.                \tag{5}
\]

Every entry is STRICTLY POSITIVE. For each row i, `sum_j p=1`;
for each column j, `sum_i w=1`. They are different probabilities:
p describes the row distribution of the weighted extrapolated
input, whereas w describes which rows contribute to its column
gradient. Tables list maxima, not zero/nonzero supports.

Let p0,w0 be their exact rational center values. The multiplier
of each extrapolated coordinate is
`zeta_j=u_tj^2/u_(t-1,j)`, with the anchor multiplier one. Define

\[
 A=\frac{(1-R)^2}{1+R},\quad
 B=\frac{(1+R)^2}{1-R},\quad
 \tau=\frac BA=\left(\frac{1+R}{1-R}\right)^3.
\]

Each row denominator relative to its center is the p0-weighted
mean of the zeta values and lies in `[A,B]`. Thus
`p/p0=zeta/rowDenRatio` lies in `[1/tau,tau]`. Each column
gradient ratio is the w0-weighted mean of reciprocal rowDenRatio
values and lies in `[1/B,1/A]`. Dividing a reciprocal rowDenRatio
by that mean gives the SAME enclosure for w:

\[
 p^0/\tau\le p\le\min(1,p^0\tau),\qquad
 w^0/\tau\le w\le\min(1,w^0\tau).                       \tag{6}
\]

A center maximizer remains the UNIQUE maximizer if its lower
endpoint exceeds every competitor's upper endpoint. All these
comparisons use exact Fractions. Coarse displayed bounds are rounded
OUTWARD to multiples of1/1024. Upper probability bounds are also
intersected with the exact bound one. Row target masses are enclosed
by exact dyadic bands, not floating logarithms.

## 5. Meaning for the original updated matrices

At an actual phase root write `S_K(z^t)=lambda_t q^(t+1)` with
`S=c/D`. The generic all-time original realization uses
`M=K diag(q0)` and valid start `q0/q^(p-1)`. Its updated matrix is

\[
 X^{t+1}_{ij}
   =\lambda_t\frac{r_iK_{ij}q^{t+1}_j}{L_i^t}
   =c_jw_{t,i,j}.                                      \tag{7}
\]

Consequently w is EXACTLY the row's fraction of column j in the
NEXT original matrix, not a proxy for that fraction. An established
w lower bound yields an actual updated-row-mass lower bound by
retaining that column alone. A small desired row mass r_i can
coexist with a large updated mass; the update always normalizes
columns to c, while its row marginal need not equal r.

The phase index is important: t=0 means the update X1, t=1 means
X2, and so on. Original inputs and starts may depend on real roots;
the finite probability calculation does not make them rational.
All formulas are invariant under positive diagonal column
recentering of the physical kernel and simultaneous inverse scaling
of phase directions. Linear advances conjugate by that same positive
diagonal, preserving entrywise nonnegativity and monomial form.

## 6. Limits of the advance exclusion

The class excluded in Sections2/3 is `T>=0`. Signed matrices are
outside it. For example, if p=n and the phase vectors form a basis,
define the real linear map taking each basis phase to the next,
cyclically. Then T^p=I and it advances those phases exactly. The
finite monomial certificate proves that this T has some negative
entry; it does not prohibit the signed advance itself.

For p=n+1 with all n-phase minors nonzero, put
`a_t=(-1)^t det Q_without_t`. Expanding a determinant with a
repeated row gives `sum_t a_t q^t=0`. If the a_t signs strictly
alternate cyclically, choose positive
`alpha_t=-a_(t+1)/a_t`. Then
`sum_t a_t alpha_t q^(t+1)=-sum_t a_(t+1)q^(t+1)=0`.
Defining T on any n basis phases therefore also gives the desired
image of the last phase. The images of those n basis phases are
again independent, so T is invertible and T^p=I. This is another
SIGNED advance, not an exception to the nonnegative exclusion.

The accompanying checker reports the relevant minor/circuit signs
so this distinction can be checked for the five-column example.
No minimum row/column count or minimum possible period follows from
one profile's advance exclusion. A row attaining a posterior maximum
does not prove that all constructions need that row. Posterior
patterns may guide another finite search, without certifying its
endpoint or predicting deletion success. Root existence, concrete
Lean binding, stability and actual-input openness are separate.

## 7. Verification interface

The standalone
[checker](../../../code/general/phase_advance_structure/check.py)
imports no production evaluator, exporter or root checker. It
reconstructs exact physical p/w, expands every determinant and every
weighted permutation, supplies strict interval witnesses, and checks
all displayed dominance/dyadic bounds. It reads a hash-pinned
shooting packet and changes no point data. These are finite exact
checks of the conditional whole-cube statements above. The compact
point proofs separately supply the roots in those cubes.

The matching size-specific results record source hashes, precision,
period6, cube radius1e-20, complete finite counts and original-phase
indices. No SMT solver/version/variables/assertions or new numerical
worker is involved. Full specialized Lean closure for this new
mechanism certificate remains pending.
