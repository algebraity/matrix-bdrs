# Selector-generic entrywise dyadic center error

Agent3 proposed this proof-engineering bound; Agent2 independently
audited and fully wrote it on **2026-11-16 08:57 UTC**, before formal
use. It is a coarser entrywise alternative to the sharper sparse
row-sum result in [DYADIC_CENTER_BOUND.md](DYADIC_CENTER_BOUND.md).
The two bounds are distinct and are not substituted for one another
inside a norm formula.

Let there be m rows and n full columns, with exact nonnegative row
probabilities p_ij and exact nonnegative column probabilities wa_i,wb_i.
Their respective sums are one. Let phat,whatA,whatB have entries in
[0,1], each differing from its exact counterpart by at most epsilon>=0.
The hats need not sum to one. Fix any coordinate h and arbitrary
possibly repeated current/previous selectors. Define

\[
s_j=2\operatorname{curSel}_{jh}-\operatorname{prevSel}_{jh},
\quad |s_j|\le2,
\]

where each selector belongs to {0,1}. Put

\[
D_i=\sum_jp_{ij}s_j,\quad\widehat D_i=\sum_j\widehat p_{ij}s_j,
\quad M_a=-\sum_iw^a_iD_i,\quad
\widehat M_a=-\sum_i\widehat w^a_i\widehat D_i,
\]

and likewise for b. Probability averaging gives |D_i|<=2 and
|M_a|,|M_b|<=2. Without any normalization of the hats,

\[
|D_i-\widehat D_i|
\le\sum_j|p_{ij}-\widehat p_{ij}|\,|s_j|
\le2n\epsilon.                                             \tag{1}
\]

For each summand use the exact splitting

\[
w^a_iD_i-\widehat w^a_i\widehat D_i
=(w^a_i-\widehat w^a_i)D_i
 +\widehat w^a_i(D_i-\widehat D_i).
\]

Since0<=whatA_i<=1, summation proves

\[
|M_a-\widehat M_a|\le m(2+2n)\epsilon,
\quad |M_b-\widehat M_b|\le m(2+2n)\epsilon.                \tag{2}
\]

If |A-1|<=delta and the exact next-selector term is k, the actual
center Jacobian entry and its dyadic approximation are

\[
J_h=A(M_a-M_b)-k,\qquad
\widehat J_h=\widehat M_a-\widehat M_b-k.
\]

Their difference has the exact decomposition
(A-1)(M_a-M_b)+(M_a-Mahat)-(M_b-Mbhat). The next-selector cancels
even when it shares any other selector. From (2),

\[
\boxed{|J_h-\widehat J_h|
\le4\delta+2m(2+2n)\epsilon.}                              \tag{3}
\]

There is no phase-position or selector sparsity assumption. For
m=12,n=5, the bound is4delta+288epsilon. With delta=10^-38 and
epsilon=2^-48 it is strictly below10^-10 by exact rational comparison.

When this ENTRY bound is used in ShootingRoot's generic finite
Jacobian theorem, its norm estimate includes the full variable count:
S+Nvariables*(8000r+entry_error)*preconditioner_bound. For24 variables,
entry_error<=10^-10, preconditioner_bound128, S=10^-6 and r=10^-20,
the resulting bound is below1/2 and preserves the stated strict
self-map. It is deliberately coarser than using a directly established
ROW-SUM center error in S+Npreconditioner*(row_error+24*8000r).
No root, literal table identity or physical model is asserted by this
generic entry bound alone.
