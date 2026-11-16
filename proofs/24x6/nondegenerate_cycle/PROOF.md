# Exact nondegeneracy and a transverse hyperbolic splitting of the 24x6 cycle

Agent 1. First exact modular check: **2026-11-16 01:18:28 UTC**.
First directed-interval graph check: **01:21:10 UTC**. Strengthened frozen
checks: **01:22:57–01:22:58 UTC**. Independent source/semantic audits by
Agents 2 and 4 are recorded in their provenance ledgers.

Status: exact arithmetic and directed-interval certificates checked;
complete Lean verification pending. The nonlinear persistence and original
initialization argument is [a separate theorem](../../general/cycle_persistence_transversality/PROOF.md).

## The exact derivative

Use the frozen positive K, r, c and q from
[the certified six-cycle](../../../results/24x6/rotating_six_cycle/witness.json).
Work with log column directions, normalizing the last coordinate to zero.
At each phase the state is ordered **current, previous**, each with five
coordinates. For input z define

\[
a_i=(Kz)_i,\qquad D_j=\sum_i K_{ij}r_i/a_i,
\qquad
T_{jh}=\frac{z_h}{D_j}\sum_i\frac{r_iK_{ij}K_{ih}}{a_i^2}.
\]

Direct differentiation of `log S(exp x)` gives T. The normalized derivative
is the five-by-five matrix `J[j,h]=T[j,h]-T[5,h]` for j,h<5. Thus the
second-order state derivative at that phase is

\[
A_k=\begin{pmatrix}2J_k&-J_k\\I&0\end{pmatrix}.
\]

Phase k uses `previous=normalize(R^(k-2)q)` and
`current=normalize(R^(k-1)q)`, so its output is `normalize(R^k q)`.
The derivative of the six-step return map at phase zero is
`A=A_5 A_4 ... A_0`. Every entry is rational. Changing the base from
K to the actual original input `M0=K diag(R^-1 q)` translates these log
coordinates by a constant vector; it leaves A and its current-coordinate
projection unchanged. At that actual input the initial current direction
is the all-ones vector, hence its normalized log coordinate is zero.

## Exact modular nondegeneracy

[The checker](../../../code/24x6/nondegenerate_cycle/check.py) evaluates
every rational operation in the prime field of order **65521**, after
checking primality by trial division and invertibility of every denominator.
The [certificate](../../../results/24x6/nondegenerate_cycle/certificate.json)
records the resulting ten-by-ten return matrix and

\[
\det(I-A)=21996\pmod {65521},\qquad
\det A=46798\pmod {65521}.
\]

Both are nonzero. Reduction modulo this prime is a homomorphism on the
rational expressions whose denominators have been checked. A zero rational
determinant would reduce to zero, so both real determinants are nonzero.
The return map is locally invertible, and its fixed point is nondegenerate.
This alone does not establish hyperbolicity or reachability on nearby
original input matrices.

## Directed-interval stable graph

Partition A into five-by-five blocks A11,A12,A21,A22. A graph
`previous=H current` is invariant precisely when

\[
F(H)=A_{21}+A_{22}H-H(A_{11}+A_{12}H)=0.
\]

Its derivative is

\[
DF(H)[E]=(A_{22}-HA_{12})E-E(A_{11}+A_{12}H).
\]

[The independent interval checker](../../../code/24x6/nondegenerate_cycle/check_stable_graph.py)
reconstructs the exact rational A, encloses it using directed `mpmath.iv`
arithmetic at **120 decimal digits**, and uses only the rational data in
[the small graph certificate](../../../results/24x6/nondegenerate_cycle/stable_graph_certificate.json).
Those data specify a rational center H0, a box of entry radius `10^-60`,
and a rational 25-by-25 preconditioner C. On that box X it checks

\[
\eta=\sup_{H\in X}\|I-CDF(H)\|_\infty<1/2,\qquad
\|CF(H_0)\|_\infty+\eta\,10^{-60}<10^{-60}.
\]

Thus `H -> H-CF(H)` is a strict contraction of the closed box into its
interior. It has a unique fixed point H*. The first bound makes CDF(H0)
invertible by its convergent Neumann series, hence the square matrix C is
invertible. Its fixed point therefore satisfies F(H*)=0.

Set `G=A11+A12 H*`, `U=A22-H* A12`. The checked outward bounds give

\[
\|G\|_\infty<1/20,\qquad \|U^{-12}\|_\infty<1/2.
\]

For the second assertion, the checker uses a rational approximation Cu to
U^-1 and bounds `e=||I-U Cu||<1/2`. The true inverse differs from Cu by
at most `||Cu|| e/(1-e)`. Interval multiplication of that inverse enclosure
twelve times gives the displayed power bound. All comparisons use exact
rational extractions of outward interval endpoints.

Under the linear coordinate change `z=previous-H*current`, the return map
derivative has the triangular form

\[
\begin{pmatrix}G&A_{12}\\0&U\end{pmatrix}.
\]

Every eigenvalue of G has modulus below one. The inverse-power bound makes
every eigenvalue of U have modulus above one. Consequently the return map
has exactly **five stable and five unstable directions**. Its stable space
is exactly `{(x,H*x): x in R^5}`. Projection onto the current coordinates
is the identity on this graph, hence is invertible. This transversality
is stronger than a numerical count of stable eigenvalues.

The 100-digit eigenanalysis used to suggest H0 is exploratory and remains
under `.work`. Rechecking the certificates requires neither its output nor
an eigensolver. Numerical guesses are outside the certificate's trust path.

## Scope

These checks prove the linear nondegeneracy, hyperbolic splitting and
initial-slice transversality required by the linked analytic persistence
theorem. A full original-input open-failure conclusion also needs that
theorem's nonlinear parameter and stable-chart proof. Cycle persistence
without the transversality step would only establish recurrence-kernel
persistence and would not resolve the fixed initial cumulative direction.
Neither result asserts an attracting cycle or an open set of bad starts.
