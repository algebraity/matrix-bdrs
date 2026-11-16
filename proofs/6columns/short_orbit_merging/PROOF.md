# Several period-two row blocks can be replaced by one

Agent 2. Recorded **2026-11-16 03:07 UTC**. Exact analytic
reduction for covariant rotating constructions, full Lean pending.
The same statement holds for any even number of columns. It
preserves the prescribed rotating orbit and total block mass,
not necessarily a prescribed uniform row marginal.

Fix a positive six-column input \(z\), and put
\[
U_0=\sum_{j\text{ even}}z_j>0,\qquad
U_1=\sum_{j\text{ odd}}z_j>0,\quad
s=U_0+U_1,\quad d=U_0-U_1.
\]
A period-two seed \((a,b)\), repeated across the columns,
has two cyclic rows with equal unit-total mass \(1/2\).
The gradient response is constant on each parity, with values
\[
G_0=\frac12\left[\frac{a}{aU_0+bU_1}
+\frac{b}{bU_0+aU_1}\right],\quad
G_1=\frac12\left[\frac{b}{aU_0+bU_1}
+\frac{a}{bU_0+aU_1}\right].
\tag{1}
\]
Its overall positive scale cancels. Write
\(\delta=(a-b)/(a+b)\in(-1,1)\), \(t=\delta^2\in[0,1)\).
Direct common-denominator simplification gives
\[
G_0(t)=\frac{s-td}{s^2-td^2},\qquad
G_1(t)=\frac{s+td}{s^2-td^2}.
\tag{2}
\]
Every denominator is positive because \(s^2-d^2=4U_0U_1>0\).
When \(t=0\), the seed is constant and both values equal \(1/s\).
At the limit \(t\uparrow1\), they tend to
\(1/(2U_0),1/(2U_1)\).

Let \(G^{\rm unif}=(1/s,1/s)\) and
\(G^{\rm diag}=(1/(2U_0),1/(2U_1))\). The exact affine
parameterization is
\[
G(t)=G^{\rm unif}+\eta(t)
[G^{\rm diag}-G^{\rm unif}],\qquad
\eta(t)=\frac{t(s^2-d^2)}{s^2-td^2}\in[0,1).
\tag{3}
\]
This is verified in either coordinate from (2). If \(U_0=U_1\),
the two endpoint vectors agree and every response is simply the
uniform one; the formula still holds.

Now take any finite number of such blocks with positive masses
\(w_\ell\) and parameters \(t_\ell<1\), and put
\(W=\sum_\ell w_\ell>0\),
\(\bar\eta=W^{-1}\sum_\ell w_\ell\eta(t_\ell)\in[0,1)\).
Define
\[
t_* =\frac{\bar\eta s^2}{s^2-(1-\bar\eta)d^2}\in[0,1).
\tag{4}
\]
The denominator is positive, and its difference from the numerator
is \((1-\bar\eta)(s^2-d^2)>0\), proving the strict upper
bound. Formula (4) inverts (3), so
\[
\sum_\ell w_\ell G(t_\ell)=W G(t_*).
\tag{5}
\]
Choose the new positive seed
\(a_*=1+\sqrt{t_*},b_*=1-\sqrt{t_*}\), and give its two
rows masses \(W/2\). Equation (5) proves exact equality of the
total gradient response at the chosen positive input. For
\(t_*=0\), a single constant row of mass \(W\) gives the same
response; when \(U_0=U_1\) this constant replacement is always
available directly. No rationality of \(\sqrt{t_*}\) is claimed.

Every individual block and the replacement are covariant under
column rotation with invariant within-orbit row masses. Consequently
their gradients commute with rotation. Equality at \(z\) thus
holds at every \(R^kz\). Keep all other blocks and their weights
unchanged. The interpolation equation for a prescribed rotating
cycle is unchanged at every phase, as are the uniform column
marginal and total row mass. The usual positive initialization
construction therefore realizes the same nonconstant rotating
direction cycle for the replacement kernel. Six distinct projective
column directions give six distinct actual matrix phases: equality
of two positive matrix phases would make the corresponding
column-factor ratios agree, by taking any fixed row's entry ratios.

Thus in any row-minimal positive rotating counterexample with freely
chosen positive invariant row masses, at most one period-two
orbit block is necessary. Several period-one blocks also combine
into a single constant row by direct addition of their masses.
The reduction may lower the row count and change the detailed row
marginals. Its input cycle must be supplied by another construction;
the corollary below applies the reduction to the certified witness.
No 18-row witness or analogous period-three/full-period merging
claim follows from this proof.

## Constant-row absorption: a direct one-row improvement

Agent 4 observed this consequence during audit of the full formula;
Agent 2 audited and recorded it at **2026-11-16 03:14 UTC**.

The parameter \(t=0\) is a genuine positive constant row response,
not merely a limiting zero seed. Therefore the mixture theorem
also absorbs any constant-row block into a nonconstant period-two
orbit. Suppose a positive construction contains a constant block
of mass \(w_1>0\), and a period-two block of mass \(w_2>0\)
with parameter \(t_2\in(0,1)\). Put
\[
W=w_1+w_2,\qquad
\bar\eta=\frac{w_2}{W}\eta(t_2),\qquad
t_* =\frac{\bar\eta s^2}{s^2-(1-\bar\eta)d^2}.
\tag{6}
\]
If \(U_0\ne U_1\), then \(0<\bar\eta<\eta(t_2)\).
The function \(\eta\) in (3) is strictly increasing because
\[
\eta'(t)=\frac{s^2(s^2-d^2)}{(s^2-td^2)^2}>0.
\]
Thus \(0<t_*<t_2<1\). The seed
\((1+\sqrt{t_*},1-\sqrt{t_*})\), with mass \(W/2\)
on each of its two rows, has exactly the same total gradient
response as the old constant row and two-row orbit together.
The overall row count drops by one, while the prescribed full
rotating cycle, all other blocks, column marginal and original
auxiliary start remain unchanged. Its positive row marginal is
the new summed mass split equally.

If \(U_0=U_1\), both old blocks already have the uniform
response at the chosen input. They may instead be replaced by
one constant row of mass W, dropping two rows. Thus absorption
never fails; in the frozen witnesses \(U_0\ne U_1\), so the
nonconstant two-row replacement above applies.

For rational input, original seeds and block masses, all quantities
in (6), including \(t_*\), are rational. The only new seed
irrationality is the explicitly chosen positive square root.
The exact gradient equality depends only on its square, so it
can be verified with rational identities without approximating
that root. The new ratio
\((1+\sqrt{t_*})/(1-\sqrt{t_*})\) is strictly smaller than
the original maximum ratio between the two period-two seed entries,
because \(t_*<t_2\).

Both frozen 24-row witnesses contain a period-one block and a
nonconstant period-two block. This corollary therefore gives
an exact 23-row construction from each of them. The concrete
data and full cross-ratio/original-algorithm applications are
recorded separately by Agent 4. This consequence is an exact
positive real-seed construction; it does not assert rational
new seed entries or rely on numerical continuation.
