# A full rotating six-cycle needs a genuine six-row orbit

Agent 4. Derivation independently audited by Agent 2 before this
writeup; recorded 2026-11-16 03:03:09 UTC. Complete analytic necessity theorem
for the covariant rotating construction. Full Lean verification pending.
Agent2's independent full-writeup audit passed at03:04:00UTC.

## 1. Precise scope

Let K>0 have six columns. Let R be right rotation,
(Rv)_j=v_{j-1 mod6}. Suppose a row permutation Pi satisfies

\[
KR=\Pi K,\qquad \Pi r=r,
\]

with positive row masses r. Let every column mass equal c_0>0.
The total row mass may be normalized to 6c_0 as in matrix scaling;
the proof itself does not use that equality.

Assume every row of K has a proper cyclic period dividing six,
so each row has period 1, 2 or 3. Then there is no q>0 of full
cyclic period six and lambda>0 satisfying

\[
S_K(q^2/(R^{-1}q))=\lambda Rq,\qquad
S_K(z)=c/[K^T(r/(Kz))].                              \tag{1}
\]

Thus a full six-cycle obtained by the covariant rotating construction
must contain at least one genuine row orbit of length six. This is
not a lower bound for arbitrary nonsymmetric matrices, and does not
say that six rows suffice for a counterexample.

Here a genuine orbit means the orbit of the positive row vector,
or equivalently its proportional direction, under column rotation.
It does not mean the length of a chosen permutation orbit of row
indices, which could contain duplicate vectors. If a finite-order
rotation sends a positive row to a positive scalar multiple of
itself, iterating that rotation forces the scalar to equal one.
Thus period six yields six distinct proportional row directions.
Coalescing any duplicate directions preserves covariance after
their row masses are added, so the conclusion is intrinsic to
the row directions.

The row-mass covariance matters. The theorem permits arbitrary
positive masses constant on the row-permutation orbits; it does not
claim the same obstruction for a collection of short-period rows
with unrelated nonsymmetric masses.

## 2. Short row periods give an additive gradient

Partition the rows into I_2, whose period divides two, and I_3,
the remaining rows, whose period is three. This partition is invariant
under Pi, because cyclic rotation preserves a row's minimal period.
Either set may be empty.

Write

\[
D(z)=K^T(r/(Kz)).
\]

The contribution of I_2 depends only on column parity; that of I_3
depends only on the column modulo three. Therefore

\[
D(z)_j=A_{j\bmod2}+B_{j\bmod3}.                       \tag{2}
\]

This is a linear subspace statement about the gradient, not about
the nonlinear response z_j D_j. It holds for any positive z.

Put h_j=1/q_j. If (1) held, then (2) and uniform c give

\[
D(z)=\kappa Rh,\qquad z=R^{-1}h/h^2,\qquad
\kappa=c_0/\lambda>0.                                \tag{3}
\]

Identify the six column indices with the pairs
(a,b)=(j mod2,j mod3). Shifting j changes both coordinates by
one. Equation (3) means that there are numbers u_0,u_1 and
v_0,v_1,v_2 such that

\[
h_{a,b}=u_a+v_b>0,\qquad
A_0-A_1=-\kappa(u_0-u_1).                            \tag{4}
\]

For example take u_a=A_{a+1 mod2}/kappa and
v_b=B_{b+1 mod3}/kappa. These are nonnegative contributions
(strictly positive if their row group is nonempty). No arbitrary
sign decomposition or extra assumption on h has been introduced.

## 3. The parity input sums have the opposite order

In these coordinates, (3) gives

\[
z_{a,b}=\frac{u_{a+1}+v_{b+1}}{(u_a+v_b)^2}.
\]

Let U_a=sum_b z_{a,b}>0. If u_0>u_1, then for every b the
numerator of z_0,b is smaller than that of z_1,b and its
denominator is larger. All factors are positive by (4). Thus
z_0,b<z_1,b termwise, and U_0<U_1. Reversing the two labels
handles u_0<u_1. Consequently, whenever u_0≠u_1,

\[
(u_0-u_1)(U_0-U_1)<0.
\]

By (4), this forces

\[
(A_0-A_1)(U_0-U_1)>0.                                \tag{5}
\]

## 4. The short-period block potential forces the contrary sign

For i in I_2, write its two parity values as a_i,b_i>0.
Its row denominator is a_i U_0+b_i U_1. Define the concave
two-variable potential

\[
\mathcal F_2(U_0,U_1)=
\sum_{i\in I_2}r_i\log(a_iU_0+b_iU_1).
\]

Its gradient is (A_0,A_1). The row permutation and invariant
masses make this potential symmetric under U_0↔U_1.
Concavity and that symmetry imply
(A_0-A_1)(U_0-U_1)≤0.

There is also a direct rational identity, avoiding any appeal to
a general concavity theorem. Reindex the sum under Pi, which
exchanges each row's two parity values and preserves r. Averaging
the original and reindexed gradient differences gives

\[
A_0-A_1=
-\frac{U_0-U_1}{2}
\sum_{i\in I_2}
\frac{r_i(a_i-b_i)^2}
{(a_iU_0+b_iU_1)(b_iU_0+a_iU_1)}.
\]

All denominators are positive, so

\[
(A_0-A_1)(U_0-U_1)\le0,                              \tag{6}
\]

even when I_2 is empty or all its rows are constant.
Equations (5)–(6) contradict each other. Therefore u_0=u_1.

By (4), h and q then have cyclic period dividing three. A positive
vector whose rotation is a positive scalar multiple of itself has
that scalar equal to one, since rotation preserves its coordinate
sum. Thus q cannot have full projective or literal period six.
This proves the theorem.

## 5. Extension to twice an odd prime

The same argument holds for n=2p, where p is any odd prime.
All proper divisors of n are 1,2,p. Without an n-period row,
the gradient is A_(j mod2)+B_(j modp). The same parity calculation
in the coprime coordinate system (j mod2,j modp) forces u_0=u_1,
so any proposed rotating orbit has spatial period at most p.

For prime n or a prime power n, the easier linear observation
already forces a full row orbit: all proper row periods divide
n/p, so the gradient and every Sinkhorn output have that smaller
period. In particular n=4 and n=5 require full-length rows
without the extra sign argument. Six is the first column count
where the proper-divisor span alone does not settle the question.

This does not establish a general classification for all composite
n or explain why a feasible counterexample is currently known at
six but not at four or five.

## 6. Why the input/orbit relation is essential

Short periods two and three can produce a single Sinkhorn output
of full spatial period six. A small exact example uses the 5×6
kernel formed from the full cyclic row orbits of seeds (1,2) and
(1,2,4), each repeated across six columns. Give every row mass 1/5,
every column mass 1/6, and use z=(1,2,4,8,16,32).
The exact output is

\[
S(z)=
(1575/163,\ 3150/307,\ 1575/148,\ 3150/317,\
1575/158,\ 450/41).
\]

None of its rotations by 1,2 or3 fixes it, so its spatial period
is six. The standalone checker verifies positivity, covariance,
the exact gradient/output and these period comparisons.

This is not a BDRS cycle. It shows why the proof needed the special
input z=R^{-1}h/h² and target D=kappa Rh: neither a proper-divisor
least-common-multiple argument nor output spatial period alone gives
the full necessity theorem.

## 7. Relation to row counts and marginals

The theorem concerns orbit lengths in the symmetric kernel, not
divisibility of the total number of rows. A length-six orbit can
coexist with length-one, length-two or length-three orbits. The
known 24-row witness has lengths (3,6,2,6,6,1). Positive
proportional-row splitting preserves its Sinkhorn map and produces
every larger row count with suitable positive marginals.

Uniform row marginals impose additional integer weight restrictions
on orbit multiplicities, unlike the freely chosen positive block
weights in the primary construction. Those restrictions and
full-response-basis rank budgets are separate statements; neither
is replaced by the necessity proved here.
