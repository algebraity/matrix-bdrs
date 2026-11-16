# A positive 24-by-6 matrix with a perpetual BDRS six-cycle

Candidate construction: Agent 1. Analytic proof and independent rational
audit: Agent 2. Independent audit completed
**2026-11-16 01:02:59.840509 UTC**; full proof recorded in the
Agent 2 provenance ledger. Status: exact analytic and rational
verification complete; consult the separate Lean verification report
before claiming machine-formal certification.

The candidate reduces the number of rows in Ma's 36-by-6 construction
by replacing blocks and recomputing their positive masses. The orbit
vector and rotation mechanism are inherited. No priority claim is made.
The proof below is self-contained apart from the explicitly listed
finite rational checks, whose exact data are in
[witness.json](../../../results/24x6/rotating_six_cycle/witness.json).

## Exact definitions

There are six seed blocks, indexed by \(\ell=0,\ldots,5\), of
lengths \(d=(3,6,2,6,6,1)\), with exponent seeds
\[
\begin{aligned}
E_0&=(0,6,7),\\
E_1&=(0,21,24,26,29,16),\\
E_2&=(0,6),\\
E_3&=(0,0,1,21,34,10),\\
E_4&=(3,10,0,20,26,32),\\
E_5&=(0).
\end{aligned}
\]
Every \(d_\ell\) divides six. Index the 24 rows by pairs
\((\ell,i)\), \(0\le i<d_\ell\), and columns by
\(j=0,\ldots,5\). Define the positive integer matrix
\[
K_{(\ell,i),j}=2^{E_{\ell,(j-i)\bmod d_\ell}}.
\]
Let \(R\) be right rotation on six-vectors,
\((Rx)_j=x_{j-1\bmod6}\), and let \(\Pi\) rotate the row index
inside each block, \((\Pi y)_{(\ell,i)}=y_{(\ell,i-1\bmod d_\ell)}\).
The divisibility of block lengths gives
\[
KR=\Pi K,\qquad K^T\Pi=RK^T,\qquad R^6=I,\quad\Pi^6=I.\tag{1}
\]
For example, the first identity follows because both relevant entries
are \(2^{E_{\ell,(j+1-i)\bmod d_\ell}}\).

Set
\[
\begin{aligned}
q&=(256,8192,32768,2048,1,4)^T,\\
a:=R^{-1}q&=(8192,32768,2048,1,4,256)^T,\\
b:=R^{-2}q&=(32768,2048,1,4,256,8192)^T,\\
z:=a^2/b&=(2048,524288,4194304,1/4,1/16,8)^T,\\
\alpha&=1655297/49152,\\
p&=(65536,524288,1048576,1,512,16384)^T/1655297.
\end{aligned}\tag{2}
\]
The squares and quotients are componentwise. Exact arithmetic gives
\(p_j=z_j/(6\alpha q_j)>0\) and \(\sum_jp_j=1\).

Define the six-by-six rational block-response matrix
\[
B_{j\ell}=\frac1{d_\ell}\sum_{i=0}^{d_\ell-1}
\frac{K_{(\ell,i),j}z_j}{(Kz)_{(\ell,i)}}.\tag{3}
\]
Every column of \(B\) sums to one: summing over \(j\) cancels
each row denominator and leaves \(d_\ell/d_\ell=1\).
The exact rational weight vector \(w\) stored in witness.json is
strictly positive and satisfies \(Bw=p\); these are finite verified
identities, not numerical approximations. Consequently \(\sum_\ell
w_\ell=1\). Equivalently, because the stored rational inverse is
checked, one may define \(w=B^{-1}p\).

The original BDRS input, marginals, and initialization are
\[
M=K\operatorname{diag}(a),\qquad
r_{(\ell,i)}=w_\ell/d_\ell,\qquad c_j=1/6,\qquad
X^0=M,\quad v^{-1}=a/b.
\tag{4}
\]
In particular
\(v^{-1}=(1/4,16,2048,1/4,1/64,1/32)^T\).
Every entry of \(M\) is a positive integer; every row and column
mass is positive and both total masses equal one. Thus this is a
valid initialization of the original algorithm.

## The exact interpolation and rotation identities

For these fixed \(K,r,c\), define \(S(x)=c/[K^T(r/(Kx))]\).
Equations (3)--(4) give
\[
\left[K^T\frac r{Kz}\right]_j
=\frac1{z_j}\sum_\ell B_{j\ell}w_\ell
=\frac{p_j}{z_j}=\frac{c_j}{\alpha q_j}.
\]
Therefore
\[
S(z)=\alpha q.\tag{5}
\]
The row masses are invariant under \(\Pi\) because they are
constant within each block. The column masses are invariant under
\(R\). Componentwise operations commute with permutations, so
(1) proves
\[
S(Rx)=RS(x),\qquad
K^T\frac r{KR^kz}=\frac c{\alpha R^kq}
\quad(k\in\mathbb Z).\tag{6}
\]
These equalities work for the mixed block lengths; six rows per
block are not required.

## Direct induction for the original BDRS algorithm

For \(k\ge0\) define
\[
Y_k=\alpha\operatorname{diag}\left(\frac r{KR^kz}\right)
K\operatorname{diag}(R^kq).
\tag{7}
\]
We prove, in the original update variables, that
\[
X^{k+1}=Y_k,\qquad
v^k=\alpha^{k+1}\frac{R^kq}{R^{k-1}q}
\quad(k\ge0).\tag{8}
\]
At \(k=0\), (2)--(4) give \(X^0v^{-1}=Kz\), hence
\(u^0=r/(Kz)\). Equation (6) gives
\(v^0=\alpha q/a\), and the matrix update gives \(X^1=Y_0\).
This proves the base case.

Assume (8) at \(k-1\), with \(k\ge1\). The componentwise
identity
\[
\frac{(R^{k-1}q)^2}{R^{k-2}q}=R^kz
\]
follows by rotating \(z=(R^{-1}q)^2/(R^{-2}q)\).
Substituting the induction hypotheses in the row update yields
\[
X^kv^{k-1}
=\alpha^{k+1}r\frac{KR^kz}{KR^{k-1}z},\qquad
u^k=\alpha^{-(k+1)}\frac{KR^{k-1}z}{KR^kz}.
\]
Using (6) in the column denominator then gives
\[
(X^k)^Tu^k
=\alpha^{-k}\operatorname{diag}(R^{k-1}q)
K^T\frac r{KR^kz}
=\alpha^{-(k+1)}c\frac{R^{k-1}q}{R^kq}.
\]
The prescribed column update therefore gives the formula for
\(v^k\) in (8). Multiplying the positive diagonal factors in the
matrix update cancels the intermediate factors and leaves \(Y_k\).
This proves (8) for every \(k\), retaining the auxiliary scalar
\(\alpha^{k+1}\) explicitly.

## Period six and failure to converge

Equation (7) and \(R^6=I\) give \(Y_{k+6}=Y_k\). The first six
matrices are pairwise distinct. Indeed, if \(Y_k=Y_h\), cancellation
of \(\alpha r_iK_{ij}>0\) in a fixed row gives
\(R^kq=\gamma R^hq\) for a positive scalar \(\gamma\).
Rotations preserve the sum of coordinates, so \(\gamma=1\).
The six coordinates of \(q\) are all different; hence only a
multiple of six can be a rotation fixing \(q\). For
\(0\le k,h<6\), this forces \(k=h\).

Thus the original matrix sequence has six different constant
subsequences \(X^{6t+k+1}=Y_k\), \(t\ge0\), and cannot converge.
The auxiliary multipliers return after six steps only up to the
factor \(\alpha^6\), which causes no difficulty because it is
already included in the exact induction. No statement that the full
auxiliary state is periodic is needed.

## A feasible scaling exists

Let \(s_\ell=\sum_{j=0}^{d_\ell-1}2^{E_{\ell,j}}>0\), and set
\[
X^*_{(\ell,i),j}=\frac{w_\ell}{6s_\ell}K_{(\ell,i),j}.
\]
Every row in block \(\ell\) has sum
\((6/d_\ell)s_\ell\), and every column has block sum
\(s_\ell\). Consequently the row masses of \(X^*\) are
\(w_\ell/d_\ell\), and each column mass is
\(\sum_\ell w_\ell/6=1/6\). This is a positive diagonal scaling
of \(M\), because its right factor is \(1/a\). Failure of BDRS
therefore occurs even though the prescribed positive scaling exists.

## Exact certificate obligations and independent audit

The following finite obligations are all rational arithmetic:

1. Reconstruct \(K,q,a,b,z,\alpha,p,B\) from (1)--(3).
2. Verify positivity of all stored rational weights and \(Bw=p\).
3. Verify positive equal-total marginals and initialization in (4).
4. Check (5), or its six denominator-cleared equations.
5. Check the interval certificate and the concrete finite-return
   identities using the original algorithm.

Agent 1's [independent verifier](../../../code/general/certify_cycle.py)
reconstructs the weights from \(B,p\), checks the rational inverse,
all eight original update steps, six distinct phases, and the
finite return of the matrix with auxiliary scalar \(\alpha^6\).
The dedicated
[interval certificate](../../../results/24x6/rotating_six_cycle/interval_certificate.json)
uses \(F(w)=Bw-p\), the exact preconditioner \(B^{-1}\), and a
positive rational endpoint box. Its Krawczyk image is exactly the
singleton \(w\), strictly inside the box, since \(F(w)=0\) and
\(I-B^{-1}B=0\). This certifies the reduced six-variable orbit
system; equations (5)--(8) supply the semantic bridge to the original
algorithm.

Separately, Agent 2 directly read the saved rational weights and
reconstructed the matrix, interpolation, and eight original BDRS
updates using a fresh Fraction-arithmetic calculation, without
importing the construction or certification code. That check passed
at **2026-11-16 01:02:59.840509 UTC**. Its scope includes positivity,
unit masses, (5), (7)--(8) for eight steps, and six distinct phases.
The infinite conclusion follows from the analytic induction above.

See [the result report](../../../results/24x6/rotating_six_cycle/REPORT.md)
for solver metadata, precise query timestamps, formal verification
status, and provenance. A generic energy lemma or a finite-arithmetic
check alone must not be described as a full Lean proof of this result.
