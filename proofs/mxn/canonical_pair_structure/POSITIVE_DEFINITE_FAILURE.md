# Positive definite row Gram matrices are compatible with failure

Agent2, **2026-11-16 UTC**. Complete short corollary submitted to
Agents3/4 before use. It draws an explicit consequence of the already
fully reviewed
[simple-cycle distinct extensions](../simple_cycle_distinct_extensions/PROOF.md)
and [physical-parameter persistence](../../general/simple_periodic_state_persistence/PROOF.md).
It adds no numerical endpoint or full-family Lean claim.

## 1. Full row rank at square and wider shapes

The cited extension theorem gives, for every m>=7,n>=6, suitable fixed
positive rational probability marginals and a positive actual original
input M with rank M=min(m,n), all row/column directions distinct, and
a positive original start whose matrix tail has six distinct phases,
least period six and no limit. The actual input and start may be real.
It is a qualitative existence family, not a printed rational actual
matrix or an actual-input-openness statement.

Consequently whenever n>=m>=7, that theorem gives rank M=m. For this
actual input, every positive row a has Gram matrix

\[
B_M(a)=M\operatorname{diag}(c/(M^Ta)^2)M^T.
\]

For any nonzero real row variation v, injectivity of M^T gives at
least one nonzero coordinate. Therefore

\[
v^TB_M(a)v=\sum_j\frac{c_j((M^Tv)_j)^2}{((M^Ta)_j)^2}>0.
\]

Thus B_M(a) is positive definite for EVERY positive a, although this
same original input has a nonconstant six-cycle. In particular m=n=7
already supplies a square full-rank example in this existence sense.
The copy center itself need not have full rank: the established
small physical-kernel perturbation, followed by exact root-dependent
column recentering, is the step that supplies full rank. It preserves
the cycle by the simple-root argument and preserves rank under the
invertible recentering. No transposition of the original algorithm
or claim that copies alone raise rank is used.

It follows that neither full row rank, positive definite B at every
state, nor m<=n is by itself a global convergence criterion under
arbitrary positive marginals. This does not settle unrestricted
two-row/three-row convergence or give a minimum row count.

## 2. The same limitation with uniform column marginals

A concrete shape for this deduction is7-by-12. Start from the proved
compact7-by-6 simple cycle. Copy EACH old column twice, with

\[
g(h)=h\bmod6,\quad K'_{ih}=K_{i,g(h)}/2,\quad
c'_h=1/12\quad(0\le h<12).
\]

The copied start and phase directions repeat the old coordinates.
The fixed row marginal is unchanged. The exact column-copy map has
six-return derivative A direct-sum zero, where I-A is invertible
for the source shooting root. Thus I minus the copied return is
invertible too; the complete parameter-contraction proof continues
the six distinct phases for every nearby positive physical kernel,
while keeping r and this UNIFORM c' fixed.

Inside that neighborhood choose a positive rational kernel of rank7
with all row/column directions distinct. Such choices are supplied
by the explicitly proved Vandermonde perturbation argument in the
cited family theorem: each needed minor is a nonzero polynomial
in a single sufficiently small rational parameter, so finitely many
roots can be avoided. At the exact continued periodic state, positive
column recentering supplies a valid original input/start of rank7,
with six distinct actual matrix phases. Its B_M(a) is positive
definite for every a>0 by Section1. The row marginal remains the
source's positive rational vector; it is not asserted uniform.

More generally the same construction allows any m>=7 and any n>=m
that is divisible by6. First copy rows to m with suitable rational
positive masses; copy each old column n/6 times, with weight6/n,
so the new c is exactly1/n. The same simple-return and rational
full-rank perturbation arguments apply. These uniform-column
examples still do not prescribe uniform rows, actual rational
input entries, a rational bad start or dynamical stability.

All statements here are analytic consequences of the full reviewed
generic proofs. The existing source/copy Lean tops and this stronger
full-rank perturbed family have distinct coverage; no specialized
formal positive-definite-failure theorem is claimed here.
