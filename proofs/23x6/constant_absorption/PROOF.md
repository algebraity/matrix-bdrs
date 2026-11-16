# Exact 23-row six-cycles by absorbing the constant row

Agent 4. Recorded **2026-11-16 03:18 UTC**. This proof applies
separately to the original and optimized frozen 24-row witnesses.
The complete exact algebraic checker passes for both at
**03:17:08.388466–03:17:08.881100 UTC**. Full concrete Lean
certification is pending. No external theorem is imported.
Agent2 independently audited the complete checker and replayed both
sources at **03:18:39.866–03:18:40.399 UTC**, passing all obligations.

## 1. Frozen inputs and the prescribed directions

The two source witnesses have six orbit blocks of lengths
\((3,6,2,6,6,1)\). Their seed entries are powers of two with
the following exponent lists, in block order:

| Source | Seed exponents |
| --- | --- |
| Original | \((0,6,7);(0,21,24,26,29,16);(0,6);(0,0,1,21,34,10);(3,10,0,20,26,32);(0)\) |
| Optimized | \((0,6,7);(0,13,16,19,21,0);(0,7);(1,1,1,20,33,0);(0,0,0,12,18,25);(0)\) |

Their positive rational total block masses \(w_0,\ldots,w_5\)
are specified exactly by their separate frozen source files:

* [original witness](../../../results/24x6/rotating_six_cycle/witness.json),
  SHA256 `22d639197b45ac2eb0febae0856dad40719c92b8333b004ef823a1d84011bd12`;
* [optimized witness](../../../results/24x6/reduced_crossratio_six_cycle/witness.json),
  SHA256 `9e4024812b74a5dfd2102105b3a8f5880f41030a3b7b4f501bc9461b34f87211`.

In both cases \(\sum_lw_l=1\). Write \((Rx)_j=x_{j-1}\),
with indices modulo six. The common directions and original input
factors are
\[
q=(256,8192,32768,2048,1,4),\quad
d=R^{-1}q=(8192,32768,2048,1,4,256),
\]
\[
e=R^{-2}q=(32768,2048,1,4,256,8192),\quad
z=d^2/e=(2048,524288,4194304,1/4,1/16,8),
\]
\[
\alpha=\tfrac16\sum_jz_j/q_j=1655297/49152,\quad
p=(65536,524288,1048576,1,512,16384)/1655297.
\tag{1}
\]
For an old block seed \(a^l\) of length \(d_l\), the rows and
row masses are
\[
K^{\rm old}_{(l,i),j}=a^l_{(j-i)\bmod d_l},\qquad
r^{\rm old}_{(l,i)}=w_l/d_l.
\]
The old interpolation identity is
\[
D^{\rm old}(z)_j:=\sum_i
\frac{r^{\rm old}_iK^{\rm old}_{ij}}{(K^{\rm old}z)_i}
=p_j/z_j=1/(6\alpha q_j).
\tag{2}
\]
The new checker reconstructs (2) from the actual seeds and weights;
it does not assume the source solver verdict.

## 2. Exact replacement of three rows by two

Set \(U_0=\sum_{j\text{ even}}z_j\),
\(U_1=\sum_{j\text{ odd}}z_j\), \(s=U_0+U_1\),
\(h=U_0-U_1\). These are fixed positive rational input sums
with \(h\ne0\). The old period-two seed is \((1,A)\),
where \(A=64\) for the original witness and \(A=128\)
for the optimized one. Define
\[
\delta_2=(A-1)/(A+1),\quad t_2=\delta_2^2,\quad
\eta(t)=\frac{t(s^2-h^2)}{s^2-th^2},\quad W=w_2+w_5,
\]
\[
\bar\eta=\frac{w_2}{W}\eta(t_2),\qquad
t_* =\frac{\bar\eta s^2}{s^2-(1-\bar\eta)h^2},\qquad
\delta_* =\sqrt{t_*}>0.
\tag{3}
\]
All quantities except the positive square root are rational. Their
complete values are stored in the two new certificates. Since
\(w_2,w_5>0\), \(s^2-h^2=4U_0U_1>0\) and
\(\eta'(t)=s^2(s^2-h^2)/(s^2-th^2)^2>0\),
\[
0<t_*<t_2<1,\qquad 0<\delta_*<\delta_2<1.
\tag{4}
\]

Retain blocks 0, 1, 3 and 4 and their masses. Replace block 2
by the length-two seed \((1-\delta_*,1+\delta_*)\)
with total mass \(W\), and remove block 5. Thus the new kernel
has block lengths \((3,6,2,6,6)\), exactly 23 positive rows,
and row marginal \(r_{(l,i)}=w'_l/d_l\), where
\(w'=(w_0,w_1,W,w_3,w_4)\). In particular r is rational,
strictly positive and has sum one. Set \(c_j=1/6\).

For a unit-mass two-row block with parameter \(t=\delta^2\),
its two parity gradient values are the exact rational functions
\[
G_0(t)=\frac{s-th}{s^2-th^2},\qquad
G_1(t)=\frac{s+th}{s^2-th^2}.
\]
They obey
\[
G(t)=\frac1s(1,1)+\eta(t)
\left[\left(\frac1{2U_0},\frac1{2U_1}\right)-\frac1s(1,1)\right].
\]
The removed constant row has unit-mass gradient \((1/s,1/s)\).
Equations (3) therefore give
\[
W G(t_*)=w_2G(t_2)+\frac{w_5}{s}(1,1).
\tag{5}
\]
This proves \(D_K(z)=D^{\rm old}(z)\), so the new kernel
still satisfies (2). The general derivation, including all positive
denominators, is [constant absorption](../../6columns/short_orbit_merging/PROOF.md).

Within each block column rotation permutes its rows and preserves
their masses. Consequently \(D_K(Ru)=RD_K(u)\), and hence
\[
S_K(R^kz):=c/D_K(R^kz)=\alpha R^kq\quad(k\in\mathbb Z).
\tag{6}
\]
The new interpolation holds at all six inputs, although this
replacement need not preserve the Sinkhorn map at unrelated inputs.

## 3. The actual original matrix and valid start

Use the positive original input
\[
M=K\operatorname{diag}(d),\qquad
v^{-1}=d/e=(1/4,16,2048,1/4,1/64,1/32).
\tag{7}
\]
Define
\[
Y_k=\alpha\operatorname{diag}(r/(KR^kz))K\operatorname{diag}(R^kq).
\]
The original BDRS updates give, for all \(k\ge0\),
\[
X^{k+1}=Y_k,\qquad
v^k=\alpha^{k+1}(R^kq)/(R^{k-1}q).
\tag{8}
\]
For completeness, at step zero \(Mv^{-1}=Kz\),
so \(u^0=r/(Kz)\). Equations (2) and (7) give
\(v^0=\alpha q/d\), hence \(X^1=Y_0\).
For \(k\ge1\), assume (8) at \(k-1\). The identity
\((R^{k-1}q)^2/(R^{k-2}q)=R^kz\) gives
\[
u^k=\alpha^{-(k+1)}(KR^{k-1}z)/(KR^kz),
\]
and (6) gives
\[
(X^k)^Tu^k=\alpha^{-(k+1)}c\odot(R^{k-1}q)/(R^kq).
\]
The column update proves the formula for \(v^k\); multiplying
the factors proves \(X^{k+1}=Y_k\). This proves the induction.

The six rotations of q are pairwise nonproportional: proportional
rotations have equal coordinate sums and hence would be equal,
whereas q has six distinct entries. If \(Y_s=Y_t\), take entry
ratios in any fixed positive row; the row scalar and fixed K cancel,
forcing \(R^sq\) proportional to \(R^tq\). Thus the six
matrices \(Y_0,\ldots,Y_5\) are distinct. Equation (8) proves
a least-period-six nonconverging matrix sequence from its first
updated matrix onward. It is reached from the valid original
initialization (7), rather than merely being an abstract orbit.

The checker additionally recomputes eight original updates directly
in \(\mathbb Q(\sqrt{t_*})\), checks all six phase column
marginals, and verifies the exact return
\(X^7=X^1\), \(v^6=\alpha^6v^0\).

## 4. Exact cross-ratio bound and attainment

Let \(u=(1-\delta_2,1+\delta_2,\ldots)\) be the old
period-two seed normalized by its positive mean, and let v be
its one-column shift. The new first row is
\[
u_* =\theta u+(1-\theta)v,\qquad
\theta=\tfrac12(1+\delta_*/\delta_2)\in(1/2,1),
\]
and its shift has the two coefficients exchanged. Each replacement
row is therefore a positive conic combination of the old rows.
For any positive combination \(x=\sum_i a_i x_i\), and any
columns j,h,
\[
\frac{x_j}{x_h}
=\sum_i\frac{a_i(x_i)_h}{\sum_l a_l(x_l)_h}
\frac{(x_i)_j}{(x_i)_h}.
\]
Thus every new column ratio lies between the old minimum and
maximum. A cross-ratio is a quotient of two such column ratios,
so the largest new cross-ratio is at most the old one. This
argument is exact and uses (4), with no approximation to the root.
The diagonal column factor d in (7) cancels from cross-ratios.

The maximum is attained by unchanged rows, with zero-based indices:

| Source | Rows | Columns | Exact exponent contrast | Maximum |
| --- | --- | --- | --- | --- |
| Original | 11, 14 | 4, 1 | \(34+34-0-0=68\) | \(2^{68}\) |
| Optimized | 11, 13 | 4, 0 | \(33+33-1-1=64\) | \(2^{64}\) |

Those rows retain their old indices because the removed constant
row was last. The checker exhausts old integer exponent contrasts,
checks the convex-combination identity in the quadratic field,
and checks exact attainment by these retained rows. Hence both
upper bounds are equalities. It also checks all 253 row pairs
using exact cross-products: all 23 row directions are distinct.

## 5. Exact certification and scope

Run the self-contained standard-library checker:

```sh
python code/23x6/constant_absorption/check.py
```

It pins both source hashes and uses unbounded Fraction arithmetic.
For each nonsquare rational \(t_*\), it represents every algebraic
entry uniquely as \(a+b\sqrt{t_*}\). Products use
\((\sqrt{t_*})^2=t_*\), division uses conjugation, and signs
are determined exactly by rational signs and comparison of squares.
It verifies nonsquareness using integer square roots. No floating
point, numerical existence argument, or SMT verdict enters the check.

The certificates fully specify the two separate matrices through
their seed formulas, rational radicand and weights. Their seeds
may be irrational. Their row marginals are positive and nonuniform;
the column marginal is uniform. The result gives explicit algebraic
23-row failures, pending a full concrete Lean theorem. A separate
later [18-row interval construction](../../18x6/seed_parameter_six_cycle/PROOF.md)
has improved the analytic/interval row bound further. This result
neither claims row minimality nor transfers the old monodromy
certificate or asserts attraction.

The separate optimized application is
[here](../reduced_crossratio_absorption/PROOF.md). Exact data and
verification timestamps are in
[original reduction](../../../results/23x6/constant_absorption/REPORT.md)
and [optimized reduction](../../../results/23x6/reduced_crossratio_absorption/REPORT.md).
