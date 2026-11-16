# Exact rational and integer six-cycles with distinct rows at every m≥24

Agent 4. Recorded **2026-11-16 04:43 UTC**. This is a constructive
analytic theorem with exact rational verification. This file fixes the
tbar parameterization of the saved literal examples; their new full
Lean binding remains pending. The separate ebar parameterization now
has a complete independently rebuilt [Lean proof](VERIFICATION.md)
of the same all-m existence/conditioning conclusions. It uses the already certified
optimized24 six-cycle as exact finite input, and no external theorem.

For every integer m≥24 there is a positive **integer** m-by-6 input,
positive rational probability row marginals, uniform column marginals,
and the same positive rational auxiliary start, whose updated matrices
have exact least period six. All m row directions are distinct, and the
largest cross-ratio is **exactly 2^64**. The construction also supplies
a rational input with identical updated matrices. It does not assert
uniform row marginals or attraction of the cycle.

## 1. The fixed exact source and the rows retained

Use only the
[optimized24 certificate](../../../results/24x6/reduced_crossratio_six_cycle/witness.json),
SHA256 `9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.
Its positive rational block masses are w0,...,w5, with sum one. The
cyclic seed exponent lists, in source order, are

\[
(0,6,7),\ (0,13,16,19,21,0),\ (0,7),
\quad (1,1,1,20,33,0),\ (0,0,0,12,18,25),\ (0).
\]

An exponent e denotes 2^e. A length-d seed a, d dividing six, contributes
the d rows K[(ell,i),j]=a[(j−i) mod d], each of marginal w_ell/d.
The source interpolates at

\[
q=(256,8192,32768,2048,1,4),\qquad
z=(2048,524288,4194304,1/4,1/16,8),
\]
\[
\alpha=1655297/49152,\qquad
D_j(z):=\sum_i\frac{r_iK_{ij}}{(Kz)_i}
=\frac1{6\alpha q_j}.
\tag{1}
\]

Retain unchanged the seed blocks 0,1,3,4 and their masses. These give
21 distinct rows, of least cyclic periods three or six. Only the old
length-two seed (1,128), of total mass H=w2, and constant seed (1), of
mass C=w5, will be redistributed. Put W=H+C.

The source also satisfies the following finite exact facts. For every
pair of distinct columns, its row-ratio range contains [1/4,4]. Its
largest cross-ratio is 2^64, attained by source rows11 and13 and
columns4 and0. Those rows belong to retained block3, at shifts0 and2.
All these facts, including (1), are independently recomputed by the
[new checker](../../../code/mx6/rational_two_moment_extensions/check.py).

## 2. A period-two gradient lies on a rational line

Let U0=sum_even z_j, U1=sum_odd z_j, s=U0+U1 and h=U0−U1. In particular
s>0 and s²−h²=4U0U1>0. The gradient per unit block mass of a positive
period-two seed (a,b), averaged over its two rows, has a common even
coordinate G0 and common odd coordinate G1. Setting

\[
t=((a-b)/(a+b))^2\in[0,1),
\]

direct addition of the two fractions gives

\[
G(t)=\left(\frac{s-th}{s^2-th^2},
                 \frac{s+th}{s^2-th^2}\right).
\tag{2}
\]

The constant seed has G(0)=(1/s,1/s). Define

\[
\eta(t)=\frac{t(s^2-h^2)}{s^2-th^2},\qquad
G_{\rm diag}=\left(\frac1{2U0},\frac1{2U1}\right).
\]

Then subtraction in (2) gives the exact affine identity

\[
G(t)=G(0)+\eta(t)(G_{\rm diag}-G(0)).
\tag{3}
\]

All denominators are positive on [0,1). Moreover

\[
\eta'(t)=\frac{s^2(s^2-h^2)}{(s^2-th^2)^2}>0,
\qquad
\eta^{-1}(y)=\frac{ys^2}{s^2-(1-y)h^2}.
\tag{4}
\]

Both functions map [0,1) onto [0,1). Thus preserving total block mass
and the mass-weighted eta moment preserves the entire gradient vector
of any mixture of two-orbit and constant blocks at z.

## 3. Rational low-contrast seeds and positive rational masses

Put

\[
t_H=(127/129)^2,\quad e_H=\eta(t_H),\quad
\bar e=H e_H/W,\quad \bar t=\eta^{-1}(\bar e).
\tag{5}
\]

Since H,C>0, we have 0<bar e<e_H and 0<bar t<t_H<1. Every number
in (5) is rational. For each i≥0 use the rational seed

\[
(1,b_i),\qquad b_i=1+\frac{\bar t}{i+2},\quad
t_i=\left(\frac{b_i-1}{b_i+1}\right)^2,\quad e_i=\eta(t_i).
\tag{6}
\]

The b_i are distinct and satisfy 1<b_i<3/2. Since
(b_i−1)/(b_i+1)=bar t/[2(i+2)+bar t]<bar t<1,
we get 0<t_i<bar t and consequently 0<e_i<bar e.

For m=24 use the original source. For m≥25 put

\[
k=\lfloor(m-23)/2\rfloor\ge1,\qquad
e_L=\frac1k\sum_{i=0}^{k-1}e_i.
\]

In particular 0<e_L<bar e. Select the optional constant mass

\[
C_m=\begin{cases}0,&m\text{ odd},\\ C/2,&m\text{ even},\end{cases}
\qquad T=W-C_m,
\]

and assign mass

\[
H_m=\frac{W\bar e-T e_L}{e_H-e_L}
\quad\text{to the retained high seed }(1,128),
\qquad
L_m=\frac{T-H_m}{k}
\quad\text{to each of the k low seeds.}
\tag{7}
\]

These are positive rational numbers. Indeed

\[
e_L<\bar e\le\frac{W\bar e}{T}<e_H.
\tag{8}
\]

For odd m the middle equality holds and W bar e/T=bar e. For even m,
the last strict inequality follows from
W bar e/T=H e_H/(H+C/2)<e_H. Thus (7) has 0<H_m<T and L_m>0.
The defining two moments are

\[
H_m+kL_m+C_m=W,\qquad
H_m e_H+L_m\sum_{i=0}^{k-1}e_i=H e_H.
\tag{9}
\]

Equations (3) and (9) preserve exactly the old high-two plus constant
gradient. Together with the untouched21 rows they preserve (1).
The new row count is 21+2+2k=m for odd m and
21+2+2k+1=m for even m. The total mass is still one. Every block has
positive mass and is uniform within its orbit. Thus all row marginals
are rational positive probabilities.

## 4. Every row direction is distinct, and the cross-ratio is exactly 2^64

The retained21 source rows are pairwise nonproportional. The high seed
has least period two and larger-to-smaller coordinate ratio128; every
new two-orbit has the distinct ratio b_i∈(1,3/2). Within such a block,
the two rows are nonproportional. Between low blocks neither b_i=b_j
nor b_i=b_j^-1 is possible. Different least cyclic periods exclude
proportionality with any retained period-three or period-six row.
When present, there is exactly one constant row. This proves all m
row directions are distinct. Common positive column scaling preserves
proportionality and nonproportionality.

Every added low row has each coordinate ratio in (2/3,3/2); the optional
constant row has ratio one. These lie within the source column-pair
ratio ranges. The high row and retained21 rows already belonged to the
source. Hence, for each ordered pair of columns, the maximum row ratio
cannot increase and the minimum cannot decrease. The largest cross-ratio
is at most2^64. Retained old block3, shifts0 and2, still attains

\[
\frac{K_{(3,0),4}K_{(3,2),0}}
     {K_{(3,0),0}K_{(3,2),4}}
=2^{33+33-1-1}=2^{64}.
\tag{10}
\]

Thus the bound is exact. It is invariant under all positive row/column
scalings used below.

## 5. All-time original-algorithm realization from a rational start

Write R for right cyclic column rotation, d=R^-1q and e=R^-2q. Then
z=d²/e. Explicitly

\[
d=(8192,32768,2048,1,4,256),\qquad
v^{-1}=d/e=(1/4,16,2048,1/4,1/64,1/32).
\tag{11}
\]

Every block length divides six. Rotating columns permutes its rows and
preserves their masses. Therefore D(R^nz)=R^nD(z); equation (1) gives
D_j(R^nz)=1/[6 alpha (R^nq)_j] for every integer n.
For the rational input M=K diag(d), define

\[
Y^n=\alpha\operatorname{diag}\left(\frac r{KR^nz}\right)
          K\operatorname{diag}(R^nq).
\tag{12}
\]

The first original update is immediate: X0 v^-1=Kz,
u0=r/(Kz), v0=alpha q/d, so X1=Y0. For n≥1, assume

\[
X^n=Y^{n-1},\qquad
v^{n-1}=\alpha^n R^{n-1}q/R^{n-2}q.
\]

Since (R^{n−1}q)²/R^{n−2}q=R^nz, the row update equals

\[
u_i^n=\alpha^{-(n+1)}
\frac{(KR^{n-1}z)_i}{(KR^nz)_i}.
\]

The column update and (1) then give

\[
v^n=\alpha^{n+1}R^nq/R^{n-1}q,\qquad X^{n+1}=Y^n.
\tag{13}
\]

This proves (12)–(13) for every n≥0 directly for the original algorithm.
The six rotations of q have distinct projective directions: a proportional
rotation must have factor one by multiplying coordinates, whereas the
entries of q are all distinct. Equality Y^n=Y^h would, by positivity of K
and r, force R^nq proportional to R^hq. Hence the six matrices in (12)
are distinct. Since R^6=Id, their exact least tail period is six, and
the sequence does not converge. This argument applies equally to all
positive mixtures constructed above; no initialization reachability
assumption remains.

## 6. An explicit positive integer input with the same rational start

Every entry of M is rational. Let A be the least common multiple of
their positive denominators. Then M_int=A M is positive integer.
For any positive scalar A and the same start v^-1, the first row factor
is divided by A, the first column factor v0 is unchanged, and
X1_int=X1. All subsequent auxiliary vectors and matrices are identical
because their input state is then identical. Thus M_int has the same
rational marginals, the same rational start (11), and the same six
matrix phases. Its row distinctions and exact cross-ratio are preserved.

The checker stores the concrete integer input, scalar A, all rational
seed and mass data, and original start for the requested30/42/44/48
shapes. It independently reconstructs eight actual updates for BOTH
rational and integer inputs, all six gradients, all nonproportional
row pairs, and the upper bound plus exact attaining contrast.
The production runs passed **2026-11-16 04:41:13.747008–04:41:29.063009 UTC**
across the four requested shapes. Controls24/25/26 also passed.

This family keeps a single known six-cycle mechanism. It proves that
divisibility of the row count by six is unnecessary even with integer
inputs and all row directions distinct. It gives no uniform-row result,
and does not improve the smallest certified failing row count18 or
resolve four/five-column failure. The
[23-row quadratic construction](../../23x6/reduced_crossratio_absorption/PROOF.md)
remains a separate exact endpoint. Full Lean certification of the new
two-moment tbar construction is pending; the separately parameterized
ebar family's complete formal status is described in VERIFICATION.md.

A [separate low-seed parameterization](FORMAL_FAMILY.md) simplifies
the in-progress Lean construction by replacing tbar with ebar in (6).
It gives the same analytic existence conclusions with different
literal inputs for m>24. The frozen checker and packets above continue
to use (6); no identification of the two constructions is made.
