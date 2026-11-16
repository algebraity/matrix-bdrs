# A positive 24-by-6 BDRS six-cycle with maximum cross-ratio 2^64

Candidate and exact solver certificate: Agent 1. Independent arithmetic
audit and analytic application: Agent 2. Independent exact replay
passed **2026-11-16 01:38:14.209423–01:38:14.269974 UTC**.
Writeup recorded **2026-11-16 01:39:44 UTC**. The exact certificate and
actual-algorithm proof are complete; consult the matching result's
Lean verification status before claiming full formal certification.

## Exact input

Use six seed blocks of lengths \((3,6,2,6,6,1)\), with exponent seeds
\[
\begin{aligned}
E_0&=(0,6,7),\\
E_1&=(0,13,16,19,21,0),\\
E_2&=(0,7),\\
E_3&=(1,1,1,20,33,0),\\
E_4&=(0,0,0,12,18,25),\\
E_5&=(0).
\end{aligned}
\]
Let \(d_\ell\) be the block length, and define
\(K_{(\ell,i),j}=2^{E_{\ell,(j-i)\bmod d_\ell}}\), with
\(0\le i<d_\ell\), \(0\le j<6\). This is a positive
integer 24-by-6 matrix. Let \(R\) denote right rotation on
six-vectors, and set
\[
\begin{aligned}
q&=(256,8192,32768,2048,1,4)^T,\\
a&=R^{-1}q=(8192,32768,2048,1,4,256)^T,\\
b&=R^{-2}q=(32768,2048,1,4,256,8192)^T,\\
z&=a^2/b=(2048,524288,4194304,1/4,1/16,8)^T,\\
\alpha&=1655297/49152,\qquad
p_j=z_j/(6\alpha q_j).
\end{aligned}
\]
Define the six-by-six block-response matrix
\[
B_{j\ell}=\frac1{d_\ell}\sum_{i=0}^{d_\ell-1}
\frac{K_{(\ell,i),j}z_j}{(Kz)_{(\ell,i)}}.
\]
The exact rational vector \(w\) in
[witness.json](../../../results/24x6/reduced_crossratio_six_cycle/witness.json)
is strictly positive and satisfies \(Bw=p\). The independent
exact/interval certificate checks these equalities, invertibility,
and strict positivity. Every column of \(B\) sums to one;
\(\sum_jp_j=1\), so \(\sum_\ell w_\ell=1\).

Use the original BDRS input and initialization
\[
M=K\operatorname{diag}(a),\qquad
r_{(\ell,i)}=w_\ell/d_\ell,\qquad c_j=1/6,
\qquad X^0=M,\quad v^{-1}=a/b.
\tag{1}
\]
Every entry, marginal and auxiliary coordinate is strictly positive;
both marginal totals equal one.

## Why this is an actual perpetual six-cycle

The equation \(Bw=p\) gives
\[
K^T(r/(Kz))=p/z=c/(\alpha q),\qquad S_K(z)=\alpha q.
\]
Every block length divides six, so column rotation permutes rows
within each block and preserves their masses. Consequently
\(S_K(Rx)=RS_K(x)\). These are exactly the hypotheses of the
[mixed-block original-algorithm induction](../rotating_six_cycle/PROOF.md).
That induction is algebraic and uses neither the old seed values
nor the old weight vector; applying it to the displayed data gives
for every \(k\ge0\)
\[
\begin{aligned}
X^{k+1}&=Y_k:=\alpha\operatorname{diag}(r/(KR^kz))K
\operatorname{diag}(R^kq),\\
v^k&=\alpha^{k+1}(R^kq)/(R^{k-1}q).
\end{aligned}\tag{2}
\]
For clarity, its base step is \(Mv^{-1}=Kz\), so
\(u^0=r/(Kz)\), \(v^0=\alpha q/a\), and \(X^1=Y_0\).
Its inductive step uses
\((R^{k-1}q)^2/R^{k-2}q=R^kz\), the rotated interpolation,
and cancellation of positive diagonal factors in the original
row/column updates. Thus (2) applies to the actual algorithm,
retaining its auxiliary scalar gauge.

Since \(R^6=I\), the matrices \(Y_k\) are periodic with period
six. They are pairwise different during one period: equality of
two phases, after cancelling a fixed positive matrix row, forces
the corresponding rotations of \(q\) to be proportional;
their equal coordinate sums make the scalar one, and the six
distinct coordinates of \(q\) force the rotation to be trivial.
Thus the original matrix sequence does not converge.

## Exact maximum cross-ratio

Positive diagonal factors cancel from every cross-ratio, so it
suffices to consider the integer exponents of \(K\). For two
rows and two columns, the exponent is the sum of one within-row
contrast and the reverse contrast in the other row.

Every row outside block three has exponent range at most 25.
Rows in block three have range 33. Therefore a row pair with
at least one row outside block three has exponent at most
\(33+25=58<64\). It remains to check two rotations of
\((1,1,1,20,33,0)\).

Each within-row contrast is an integer at most 33. A sum greater
than 64 would require one contrast 33 and the other at least 32.
Interchanging the two rows and the two columns if necessary,
assume the first contrast is 33. It uses exponent 33 followed
by exponent zero in the cyclic seed, so the second column is
the immediate successor of the first. A reverse contrast of
at least 32 in the second row would require its exponent 33
in that successor column and exponent at most one in the first.
But the predecessor of 33 in this seed is 20, so its reverse
contrast is only 13. This is a contradiction. Thus every
cross-ratio exponent is at most 64.

Equality is attained by block-three shifts zero and two, using
columns four and zero (zero-based). The four exponents are
\(33,33,1,1\), giving
\[
\max_{i,l,j,h}\frac{M_{ij}M_{lh}}{M_{ih}M_{lj}}=2^{64}.
\]
Accordingly the universal six-column threshold satisfies
\(c_6^*\le2^{64}\), improving the inherited \(2^{68}\)
counterexample upper bound by a factor of sixteen. This does
not change the known universal lower bound or establish the
optimal threshold.

## Independent checks and scope

Agent 2 independently reconstructed all 24 seed rows, read the
stored rational weights, checked positivity and unit masses,
verified the interpolation directly, and replayed eight original
BDRS updates using fresh Python Fraction arithmetic without
importing the construction or certification scripts. Every matrix
phase and auxiliary gauge matched (2), and all six first phases
were different. A separate integer enumeration of every row-pair
exponent spread gave maximum 64, with the attaining indices above.
The [independent audit](../../../results/24x6/reduced_crossratio_six_cycle/AGENT2_AUDIT.md)
records its exact times and pinned witness.

The SAT query, rational Krawczyk certificate, and Lean status are
in [the result report](../../../results/24x6/reduced_crossratio_six_cycle/REPORT.md).
The open-actual-matrix robustness theorem proved for the earlier
24-by-6 witness has separate frozen weights and derivative data;
it is not transferred to this optimized witness without a new
stability certificate. The present result is the exact six-cycle
and the improved cross-ratio upper bound.
