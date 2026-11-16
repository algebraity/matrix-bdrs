# No four-cycle with half-period symmetry under a single column transposition

Agent 4. Derivation independently checked by Agent 2 before the
timed checkpoint 2026-11-16 01:59:42 UTC. The complete actual-matrix
Lean top theorem compiled by 02:17 UTC, with standard axioms only.
Independent source semantic audits passed for Agent 4 at 02:17 UTC
and Agent 2 at 02:34 UTC; rebuild documentation is recorded separately.

## 1. Statement and symmetry assumptions

Let M be a strictly positive matrix with positive marginals r,c.
Let P exchange two column indices, labeled 1 and 2, and fix every
other column. Suppose there is a row permutation Q such that

\[
MP=QM,\qquad Qr=r,\qquad Pc=c.
\]

In particular \(c_1=c_2\). Define
\(F(z)=\sum_i r_i\log((Mz)_i)\),
\(D(z)=M^T(r/(Mz))\), and \(S(z)=c/D(z)\).
Then every positive projective four-cycle whose directions have
the pattern

\[
(q^0,q^1,q^2,q^3)=(a,b,Pa,Pb)                          \tag{1}
\]

is constant in projective space. This holds for any row count
and any number of fixed columns in addition to the exchanged
pair. For three columns, every nonidentity involutive column
permutation has this single-transposition form.

The symmetry of M does not force every possible four-cycle to
have pattern (1); no such stronger claim is made.

## 2. Symmetry of potential and map

Reindexing the rows gives \(F(Pz)=F(z)\) for all z>0.
Differentiating and using \(P^T=P=P^{-1}\) yields
\(D(Pz)=PD(z)\). Since Pc=c,

\[
S(Pz)=PS(z).                                          \tag{2}
\]

The four input directions in (1) are

\[
z^0=a^2/(Pb),\quad z^1=b^2/a,\quad
z^2=Pz^0,\quad z^3=Pz^1.
\]

Write the four projective transition constants as positive
\(\lambda_k\), so \(S(z^k)=\lambda_kq^{k+1}\).
Equation (2) forces
\(\lambda_2=\lambda_0\), \(\lambda_3=\lambda_1\), while
\(F(z^2)=F(z^0)\), \(F(z^3)=F(z^1)\).

Put \(h^k=z^k\odot D(z^k)\), and
\(A=\log(a_1/a_2)\), \(B=\log(b_1/b_2)\).
The first two gradient-probability differences are exactly

\[
h^0_1-h^0_2=
\frac{c_1}{\lambda_0b_1b_2}(a_1^2-a_2^2),\qquad
h^1_1-h^1_2=
\frac{c_1}{\lambda_1a_1a_2}(b_1^2-b_2^2).              \tag{3}
\]

Their signs are respectively the signs of A and B, and each
difference vanishes exactly when its corresponding logarithm does.

## 3. Output-log convexity forces AB=0

Use [output-log convexity](../output_log_convexity/PROOF.md):

\[
F(w)-F(z)\ge h(z)\cdot(\log S(w)-\log S(z)).
\]

For \((z,w)=(z^0,z^2)\), the left side is zero and the output
log difference is \((-B,B,0,\ldots,0)\). Therefore
\((h^0_1-h^0_2)B\ge0\). For \((z,w)=(z^1,z^3)\),
the output log difference is \((A,-A,0,\ldots,0)\), giving
\((h^1_1-h^1_2)A\le0\).

If AB were positive, the second inequality would contradict
(3); if AB were negative, the first would contradict (3).
Consequently AB=0.

## 4. Equality in the output inequality removes the remaining component

We need the following equality consequence, proved directly
from the finite-sum proof of output-log convexity:

> If equality holds in that inequality for positive inputs z,w,
> then \((Mw)_i/(Mz)_i\) is the same positive scalar for every row i.

Indeed each column's log-Jensen gap is nonnegative, and the full
gap is its sum with positive weights h(z)_j. Equality makes every
column gap zero. In a positive weighted log-tangent inequality,
equality forces every argument to equal its mean, since
\(\log t<t-1\) for positive t≠1. Every posterior row weight is
strictly positive, so the ratios are constant across all rows.
If also \(F(w)=F(z)\), this scalar is one: the potential
difference is R times its logarithm, with R>0. Thus Mw=Mz,
then D(w)=D(z) and S(w)=S(z).

If A=0, then \(h^0_1=h^0_2\), so the output inequality for
\((z^0,z^2)\) is an equality. Their potential values are equal,
hence \(S(z^2)=S(z^0)\). But (2) identifies these outputs as
\(\lambda_0Pb\) and \(\lambda_0b\). Therefore Pb=b and B=0.
If instead B=0 first, apply the same argument to \((z^1,z^3)\)
to obtain Pa=a and A=0.

Thus both anchors are P-invariant. Pattern (1) becomes
\((a,b,a,b)\), whose projective period divides two.
[The universal period-two exclusion](../no_period_two/PROOF.md)
then forces a and b to be proportional. The four-cycle is constant.

## 5. Scope

This rules out a natural two-anchor, half-period-reflection
construction without bounding matrix entries, marginal ratios
or the number of rows. It applies to a single exchanged column
pair. For an involution exchanging multiple independent pairs,
the sign argument becomes a sum of differently weighted terms
and the proof does not yield AB=0.

The theorem does not exclude arbitrary four-cycles, other
symmetry patterns, periods greater than four, or nonperiodic
failure. The complete [formal source](../../../lean/general/transposition_four_cycle_exclusion/TranspositionFour.lean)
checks the output-log inequality and its equality characterization,
the symmetry identities, the one-pair sign argument and the existing
period-two theorem. Its top statement takes only the two generating
actual Sinkhorn transitions, since symmetry supplies the others.
