# Uniform Jacobian variation for probability-normalized multiple shooting

Agent2. Complete analytic bound recorded **2026-11-16 08:38 UTC** and
submitted to Agents3/4 before formal use. Independent audit and Lean
initially pending. This is a generic derivative estimate; it asserts no
new root or identity with a previously certified periodic-state model.

## 1. Normalized model and the explicit bound

Let u belong to the N-dimensional cube |u_h-1|<=r, with
0<=r<=1/100. Each symbol x_l,y_l denotes either one coordinate u_h
or the fixed constant one. The coordinate selectors may repeat, and
the same coordinate may occur in both roles. Put

\[
z_l=x_l^2/y_l,\qquad
D_i=\sum_l p_{il}z_l,\qquad
G_j=\sum_i w_{ji}/D_i,                                      \tag{1}
\]

where p_il,w_ji are fixed nonnegative weights with each indicated row
sum equal to one. For a fixed output pair a,b, a fixed 0<A<=2, and
another coordinate selector x_next (or the fixed one), define

\[
F(u)=A\,G_a(u)/G_b(u)-x_{\rm next}(u).                       \tag{2}
\]

For every coordinate h, the following dimension-independent estimate
holds on the whole cube:

\[
\boxed{|\partial_hF(u)-\partial_hF(\mathbf1)|\le400r.}       \tag{3}
\]

The number of coordinates, rows and columns does not occur in this
entrywise constant. No positive lower bound for an individual p or w
is needed. Tiny original matrix entries therefore do not enter it.

## 2. Raw ratio and row-denominator bounds

Write alpha_lh,beta_lh in {0,1} for the derivatives of x_l,y_l with
respect to u_h. Each selected scalar belongs to [1-r,1+r], and

\[
z_{l,h}=2(x_l/y_l)\alpha_{lh}-(x_l^2/y_l^2)\beta_{lh},
\quad z_{l,h}(\mathbf1)=2\alpha_{lh}-\beta_{lh}.              \tag{4}
\]

In particular |z_lh(1)|<=2, even with shared selectors. Elementary
positive-denominator estimates give

\[
|z_l-1|\le\frac{3+r}{1-r}r\le4r,
\qquad |x_l/y_l-1|\le\frac{2r}{1-r},
\]
\[
|x_l^2/y_l^2-1|\le\frac{4r}{(1-r)^2}.
\]

Using (4),

\[
|z_{l,h}(u)-z_{l,h}(\mathbf1)|
\le\left(\frac4{1-r}+\frac4{(1-r)^2}\right)r\le9r.          \tag{5}
\]

For the last inequality the coefficient is at most
400/99+40000/9801=79600/9801<9. Convex averaging by p preserves
these uniform estimates:

\[
|D_i-1|\le4r,\quad |D_{i,h}(\mathbf1)|\le2,
\quad |D_{i,h}(u)-D_{i,h}(\mathbf1)|\le9r.                   \tag{6}
\]

Thus 24/25<=D_i<=26/25. In particular

\[
D_i^{-2}\le2,\qquad
|D_i^{-2}-1|
\le4r\frac{2+4r}{(1-4r)^2}\le(425/48)r\le9r.              \tag{7}
\]

Every denominator in the model is strictly positive on the cube.

## 3. Column-average and first-derivative bounds

Since G_j(1)=1, convex averaging by w and (6) give

\[
|G_j-1|\le\frac{4r}{1-4r}\le5r.
\tag{8}
\]

Differentiation of (1) yields

\[
G_{j,h}=-\sum_i w_{ji}D_{i,h}/D_i^2,
\qquad G_{j,h}(\mathbf1)=-\sum_iw_{ji}D_{i,h}(\mathbf1).
\]

The second expression has absolute value at most two. Split the
difference inside each summand into derivative variation and inverse
variation. Equations (6),(7) give

\[
|G_{j,h}(u)-G_{j,h}(\mathbf1)|
\le 9r\cdot2+2\cdot9r=36r.                               \tag{9}
\]

By (8), 19/20<=G_j<=21/20. The following deliberately loose rational
bounds will suffice:

\[
G_j^{-1}\le2,\quad G_j^{-2}\le2,\quad
|G_j^{-1}-1|\le6r,\quad |G_j^{-2}-1|\le12r.                 \tag{10}
\]

Indeed the two difference constants are at most 100/19<6 and
4100/361<12. Also

\[
G_a/G_b^2\le2,\qquad
|G_a/G_b^2-1|\le |G_a-1|G_b^{-2}+|G_b^{-2}-1|\le22r.
\tag{11}
\]

For the first bound, (21/20)(400/361)=420/361<2.

## 4. Quotient derivative and the constant 400

Let H=G_a/G_b, and abbreviate g_a0=G_ah(1), g_b0=G_bh(1).
At the center H_h(1)=g_a0-g_b0. Split its varying derivative as

\[
H_h(u)=G_{a,h}/G_b-G_aG_{b,h}/G_b^2.
\]

The first summand varies by at most

\[
|(G_{a,h}/G_b)-g_{a0}|
\le |G_{a,h}-g_{a0}|/G_b+|g_{a0}|\,|G_b^{-1}-1|
\le72r+12r=84r.                                           \tag{12}
\]

For the second, use (11):

\[
|G_aG_{b,h}/G_b^2-g_{b0}|
\le(G_a/G_b^2)|G_{b,h}-g_{b0}|
 +|g_{b0}|\,|G_a/G_b^2-1|
\le72r+44r=116r.                                          \tag{13}
\]

Therefore |H_h(u)-H_h(1)|<=200r. The derivative of the next-coordinate
selector in (2) is constant, so its derivative difference is exactly
zero even if that selector coincides with others. Multiplying by
A<=2 proves (3). This is a direct cube estimate, rather than a
coordinatewise Hessian sum; it introduces no hidden N factor.

For an N-by-N multiple-shooting system in which every equation has
form (2), (3) immediately implies

\[
\|DF(u)-DF(\mathbf1)\|_\infty\le400Nr.                     \tag{14}
\]

For six phases and four free coordinates per phase, N=24 and the
constant in (14) is 9600. The bound is generic and does not depend on
any particular shooting packet or preconditioner. A concrete Newton
certificate must separately prove its exact normalized probability
model, A bounds, center residual/Jacobian and preconditioner bounds.

## 5. A coarser 2400r version using the existing reciprocal primitives

Agent3 proposed the following proof-engineering variant; Agent2 audited
every constant on **2026-11-16 08:41 UTC** before formal use. It leaves
the stronger analytic estimate (3) unchanged. For r<=1/100, the already
proved raw bounds |D_i-1|<=4r and |D_ih-D_ih(1)|<=9r permit the loose
reciprocal estimates

\[
|D_i^{-1}-1|\le8r,\quad D_i^{-2}\le4,
\quad |D_i^{-2}-1|\le40r.
\]

They follow directly from the positive denominator D_i>=1-4r and
are also instances of the existing formal reciprocal primitives.
Probability averaging consequently gives

\[
|G_j-1|\le8r,\quad |G_{j,h}(1)|\le2,
\quad |G_{j,h}-G_{j,h}(1)|\le9r\cdot4+2\cdot40r=116r.
\]

Now G_j>=1-8r>0. The same loose primitives give

\[
G_j^{-1}\le2,\quad G_j^{-2}\le4,\quad
|G_j^{-1}-1|\le16r,\quad |G_j^{-2}-1|\le80r.
\]

Also G_a<=3/2, so G_a/G_b^2<=6 and
|G_a/G_b^2-1|<=8r*4+80r=112r. Splitting exactly as in (12),(13),
the two quotient-derivative terms vary by at most

\[
116r\cdot2+2\cdot16r=264r,
\qquad 6\cdot116r+2\cdot112r=920r.
\]

Their sum is1184r. Multiplication by fixed A<=2 and cancellation
of the next-selector derivative yield

\[
|\partial_h F(u)-\partial_hF(1)|\le2368r\le2400r.
\]

For N equations this gives the deliberately coarser induced bound
2400Nr, or57600r at N=24. Shared selectors and arbitrary probability
weights remain allowed, and no concrete root or packet is asserted.

## 6. An 8000r version using only the frozen quotient estimates

Agent3 subsequently proposed this even coarser route, independently
audited by Agent2 before formal use. It uses only the following existing
generic rational bounds: if |v-1|<=s<=1/2, then v^-1<=2,
v^-2<=4, |v^-1-1|<=2s and |v^-2-1|<=10s; if numerator and
denominator both differ from one by at most s, their ratio differs
from one by at most4s. All are direct positive-denominator inequalities.

Since |x_l^2-1|<=3r, the last quotient estimate with s=3r gives
|z_l-1|<=12r. The same estimate with s=r gives
|x_l/y_l-1|<=4r. The inverse-square estimate gives

\[
|x_l^2/y_l^2-1|
\le |x_l^2-1|y_l^{-2}+|y_l^{-2}-1|
\le3r\cdot4+10r=22r.
\]

Therefore (4) now gives the looser raw derivative variation30r.
Probability averaging and the reciprocal primitives, successively,
give the complete list

\[
\begin{array}{lll}
|D_i-1|\le12r,&|D_{i,h}(1)|\le2,
 &|D_{i,h}-D_{i,h}(1)|\le30r,\\
|D_i^{-1}-1|\le24r,&D_i^{-2}\le4,
 &|D_i^{-2}-1|\le120r,\\
|G_j-1|\le24r,&|G_{j,h}(1)|\le2,
 &|G_{j,h}-G_{j,h}(1)|\le360r,\\
|G_j^{-1}-1|\le48r,&G_j^{-1}\le2,\ G_j^{-2}\le4,
 &|G_j^{-2}-1|\le240r.
\end{array}
\]

The derivative constant360 is30*4+2*120. Each reciprocal use is
valid: the largest radius is24r<=24/100<1/2. Also G_a<=1+24r<=3/2,
so G_a/G_b^2<=6 and |G_a/G_b^2-1|<=24r*4+240r=336r.
The two quotient-derivative differences in (12),(13) are thus bounded
by360r*2+2*48r=816r and6*360r+2*336r=2832r. Their sum3648r,
times fixed A<=2, gives7296r<=8000r. The next-selector derivative
still cancels exactly. Hence this route proves an entry bound8000r
and induced infinity bound8000Nr, or192000r for N=24, with precisely
the same hypotheses and no new root-existence assertion.
