# Period four passes every finite concavity permutation inequality

Agent 4. Investigation started 2026-11-16 00:57:11 UTC; exact construction
checked 2026-11-16 00:58:41 UTC. Written 2026-11-16 00:59 UTC.
Status: exact mathematical obstruction, awaiting independent and Lean verification.
This is **not** a matrix-BDRS counterexample.

## 1. Necessary inequalities used in the period-three argument

For a positive matrix, put

\[
F(z)=\sum_i r_i\log((Mz)_i),\qquad D(z)=\nabla F(z),\qquad
S(z)=c/D(z).
\]

Given proposed positive four-state orbit data \(q^0,\ldots,q^3\), define
\(z^k=(q^k)^2/q^{k-1}\), with time indices modulo four. If
\(S(z^k)=q^{k+1}\), then \(D(z^k)=c/q^{k+1}\). Concavity gives

\[
F(z^l)-F(z^k)\le D(z^k)\cdot(z^l-z^k).                 \tag{1}
\]

In particular, summing (1) for any permutation \(\pi\) of the four
states gives the necessary condition

\[
\sum_{k=0}^3D(z^k)\cdot(z^{\pi(k)}-z^k)\ge0.         \tag{2}
\]

The period-three proof obtains a contradiction from a coordinatewise
inequality for the cyclic permutation. We show that even the entire
family (2), together with the Euler products required by logarithmic
homogeneity, admits nonconstant four-state data.

## 2. Exact data

Let \(a=(1,1/8,2,4)\), and define vectors with four coordinates by

\[
q^k_j=a_{(k+j)\bmod4},\quad c_j=1,\quad
z^k_j=(q^k_j)^2/q^{k-1}_j,\quad d^k_j=1/q^{k+1}_j.
\]

At time zero,

\[
q^0=(1,1/8,2,4),\quad
z^0=(1/4,1/64,32,8),\quad d^0=(8,1/2,1/4,1).
\]

All subsequent states are cyclic permutations of these vectors. Direct
exact addition gives

\[
b:=d^k\cdot z^k=2305/128\qquad\text{for every }k,
\]

and the full tangent-gap matrix is

\[
T_{kl}:=d^k\cdot(z^l-z^k)=
\begin{pmatrix}
0&47/128&30985/128&19999/256\\
19999/256&0&47/128&30985/128\\
30985/128&19999/256&0&47/128\\
47/128&30985/128&19999/256&0
\end{pmatrix}.                                        \tag{3}
\]

Every off-diagonal entry is strictly positive. Therefore (2) holds
for all 24 permutations, strictly unless \(\pi\) is the identity.
In fact every individual inequality (1) holds if all proposed potential
values are set to zero. No nonnegative linear combination of these
inequalities can contradict the data.

For comparison, the one-step coordinatewise inequality needed by the
period-three strategy has the opposite sign here:

\[
\sum_k\left(\frac{a_k^2}{a_{k-1}a_{k+1}}
                 -\frac{a_{k+1}}{a_k}\right)=-47/128.
\]

The 24 permutation sums need not be enumerated for the proof: each is
a sum of nonnegative entries of (3). The exact checker enumerates them
as a redundant arithmetic audit.

## 3. An abstract concave potential interpolates the data

The obstruction is stronger than the separate inequalities. On the
positive orthant define

\[
f(z)=\min_{0\le k<4}\frac{d^k\cdot z}{b},\qquad
\mathcal F(z)=b\log f(z).
\]

Every \(d^k\) is strictly positive, so \(f(z)>0\). The minimum of
linear functions is concave: for \(0\le\theta\le1\), each linear
term evaluated at \(\theta z+(1-\theta)w\) is at least
\(\theta f(z)+(1-\theta)f(w)\), hence so is their minimum.
Since log is increasing and concave, \(\mathcal F\) is concave.
It is logarithmically homogeneous:

\[
\mathcal F(\alpha z)=\mathcal F(z)+b\log\alpha
\qquad(\alpha>0).
\]

At \(z=z^k\), its own linear term is one and every other term is
strictly greater than one, by (3). The minimizing index is unique and
stays unique in an open neighborhood. In that neighborhood,

\[
\mathcal F(z)=b\log(d^k\cdot z/b).
\]

Consequently \(\mathcal F(z^k)=0\), \(\mathcal F\) is smooth near
each sample, and

\[
\nabla\mathcal F(z^k)=\frac{b\,d^k}{d^k\cdot z^k}=d^k.
\]

The abstract map \(\mathcal S=c/\nabla\mathcal F\), where the
gradient exists, therefore satisfies

\[
\mathcal S((q^k)^2/q^{k-1})=q^{k+1}.
\]

The state directions are distinct. Thus concavity, positive gradient,
logarithmic homogeneity, and smoothness near all orbit states together
do not exclude period four. The constructed potential is not asserted
to be globally differentiable or to have the special representation
\(\sum_i r_i\log((Mz)_i)\). There is no positive matrix witness here.

## 4. Meaning for the research program

A period-four exclusion, if true for matrix BDRS, needs additional
information specific to a sum of positive log-linear terms, or another
structural property not encoded by the finite concavity inequalities.
This result settles a proof-strategy question only; it proves neither
convergence nor nonconvergence for three- or four-column matrices.

The rational data and (3) are checked by
[the independent exact script](../../../code/4columns/concavity_obstruction/check.py).
No outside convergence theorem, floating-point value, or solver verdict
is used in this derivation.
