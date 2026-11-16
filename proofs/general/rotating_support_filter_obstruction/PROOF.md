# Rotating four- and five-column data pass all finite support and order tests

Agent4. Derived **2026-11-16 03:24–03:26 UTC**. Exact rational
check passed **03:26:07.254001–03:26:07.265437 UTC**.
This is a proof-strategy obstruction, not a positive matrix witness.
Agent2's full independent analytic audit and exact replay passed
at **03:33:09 UTC**; the later Section8 and its fresh replay
passed independently at **03:42:45 UTC**. Full Lean certification
remains pending.
No external theorem is used.

## 1. Precise finite constraints being tested

For a positive matrix with total row mass one define
\[
F(z)=\sum_i r_i\log((Kz)_i),\quad D(z)=\nabla F(z),
\quad h(z)=z\odot D(z),\quad S(z)=c/D(z).
\]
For an n-column rotating orbit, put
\(q^k=R^kq\), \((Rv)_j=v_{j-1}\),
\(z^k=(q^k)^2/q^{k-1}\), with uniform \(c_j=1/n\).
Covariance and equal within-orbit row masses force the same
transition scalar \(\alpha\), equal potential values and rotated
gradients at all phases. Normalize these potential values to zero.
The established necessary finite constraints then include:

1. positive vectors, Euler products \(D^k\cdot z^k=1\),
   and exact formal outputs \(c/D^k=\alpha q^{k+1}\);
2. all optimized concavity supports
   \(0\le\log(D^k\cdot z^l)\);
3. all output-log supports
   \(h^k\cdot(\log q^{l+1}-\log q^{k+1})\le0\);
4. all input-log convex supports
   \(h^k\cdot(\log z^l-\log z^k)\le0\);
5. for every nonproportional pair of inputs and every gradient
   coordinate j, both signs occur among
   \(D^k_j z^k_i-D^l_j z^l_i\), as i varies.

The last is precisely the strict finite gradient-order condition,
not just a bound on the norm of a direction difference. The
output supports also imply the input supports using the equal-mass
relative-entropy identity, but the checker verifies both directly.

We give data satisfying all five families, strictly for distinct
phases wherever the conditions permit strictness. Thus any logical
consequence using only these finite inequalities, including their
mixed-potential cycles, cannot exclude every rotating four- or
five-column candidate.

## 2. Exact profiles and inferred gradient data

Use the following base-two exponents:
\[
x=(14,13,0,9)\quad(n=4),\qquad
x=(28,26,0,18,18)\quad(n=5),
\qquad q_j=2^{x_j}.
\tag{1}
\]
The four-entry profile has distinct entries; the five-entry profile
is nonconstant and five is prime. All their nonidentity rotations
are therefore distinct and nonproportional. Define
\[
u=2x-R^{-1}x,\quad v=Rx,\quad y=u-v,
\quad z_j=2^{u_j},\quad H=\sum_j2^{y_j},
\]
\[
\alpha=H/n,\qquad D_j=1/(H2^{v_j}),\qquad h_j=2^{y_j}/H.
\tag{2}
\]
The exact exponent vectors are

| n | Input u | Output v, omitting common alpha | Raw h exponents y |
| --- | --- | --- | --- |
| 4 | (15,26,-9,4) | (9,14,13,0) | (6,12,-22,4) |
| 5 | (30,52,-18,18,8) | (18,28,26,0,18) | (12,24,-44,18,-10) |

All entries are positive rational numbers. Directly from (2),
\[
z=q^2/(R^{-1}q),\quad z\odot D=h,\quad
\sum_jh_j=D\cdot z=1,\quad c/D=\alpha Rq.
\]
Set \(z^k=R^kz\), \(D^k=R^kD\), \(h^k=R^kh\).
These identities then hold at every phase. The positive scalar
and marginals have exactly the values forced by the Euler identity.

## 3. Output supports are strictly consistent

Every log is an integer times the positive constant \(\log2\).
At phase zero, multiply an output support by H/log2. Its value
is \(\sum_j2^{y_j}(R^kv-v)_j\). The coefficient vectors are

| n | k | \(R^kv-v\) |
| --- | --- | --- |
| 4 | 1 | (-9,-5,1,13) |
| 4 | 2 | (4,-14,-4,14) |
| 4 | 3 | (5,-1,-13,9) |
| 5 | 1 | (0,-10,2,26,-18) |
| 5 | 2 | (-18,-10,-8,28,8) |
| 5 | 3 | (8,-28,-8,18,10) |
| 5 | 4 | (10,-2,-26,18,0) |

For n=4 the three exact numerators are
\[
-20848+2^{-22},\quad -56864-4\,2^{-22},\quad
-3632-13\,2^{-22},
\]
all strictly negative. For n=5 they are
\[
-160956416+2\,2^{-44}-9/512,
\]
\[
-160505856-8\,2^{-44}+1/128,
\]
\[
-465010688-8\,2^{-44}+5/512,\qquad
-28794880-26\,2^{-44},
\]
again strictly negative. Rotation reduces every ordered pair of
distinct phases to one of these rows. Thus every output support
holds strictly with the common potential values zero. All
nonnegative sums of these inequalities, including every output
cyclic-monotonicity permutation, are consistent.

## 4. Optimized concavity and every multiplicative cycle pass

Write
\[
C_k=D\cdot R^kz=H^{-1}\sum_j2^{(R^ku)_j-v_j}.
\]
We have \(C_0=1\). For the four-column example \(H<4177\),
whereas the numerator of \(C_k\) contains respectively
\(2^{13},2^{26},2^{17}\) for k=1,2,3. Hence every \(C_k>1\).
For five columns \(H<2^{25}\); the four numerators respectively
contain \(2^{26},2^{52},2^{34},2^{34}\), so again \(C_k>1\).
Every ordered cross-phase concavity ratio is a rotated \(C_k\).

Consequently \(0<\log(D^k\cdot z^l)\) for k≠l. This
satisfies even the optimized log-homogeneous concavity upper bounds
with all potential differences zero. Every product along any
nontrivial phase permutation or any simple directed cycle is
strictly larger than one. This includes all20 elementary cycles
for n=4 and all84 for n=5, not only the single time shift.
It also shows that mixing these upper supports with the lower
output supports leaves a feasible potential assignment.

## 5. Every strict gradient-order condition passes

For phase zero and phase k, put
\(a_i=(R^ku-u)_i\) and \(b_j=(R^kv-v)_j\).
Then
\[
D_jz_i-(R^kD)_j(R^kz)_i
=D_jz_i[1-2^{a_i-b_j}].
\]
It has both signs among i whenever every b_j is strictly between
the minimum and maximum of the a_i. These exact extrema are

| n | k | Input difference range | Output difference range |
| --- | --- | --- | --- |
| 4 | 1 | [-13,35] | [-9,13] |
| 4 | 2 | [-24,24] | [-14,14] |
| 4 | 3 | [-35,13] | [-13,9] |
| 5 | 1 | [-36,70] | [-18,26] |
| 5 | 2 | [-44,48] | [-18,28] |
| 5 | 3 | [-48,44] | [-28,18] |
| 5 | 4 | [-70,36] | [-26,18] |

Each output interval lies strictly inside its input interval.
Again rotation supplies every ordered phase pair. The checker
also tests all48/four-column and100/five-column individual
gradient-component conditions directly with exact rational signs.
Input-log supports are checked directly and satisfy
input support ≤ output support <0 for distinct phases.

## 6. Why the single-transposition proof does not extend by summation

For four rotating columns the half rotation exchanges the pairs
(0,2) and(1,3). In the notation of the
[single-transposition proof](../transposition_four_cycle_exclusion/PROOF.md),
the antisymmetric logarithms of the two anchors are
\[
A=(14,4)\log2,\qquad B=(-4,14)\log2.
\]
Their pairwise products have opposite signs. The phase-zero h
differences, multiplied by H, are
\((64-2^{-22},4080)\). Their pairing with B/log2 is
\[
-4(64-2^{-22})+14(4080)=56864+4\,2^{-22}>0.
\]
At the next phase the h differences are
\((-4080,64-2^{-22})/H\), and their pairing with A/log2
is exactly the negative of that number. These are the two
required opposite support signs. Neither support is an equality;
all four antisymmetric anchor components are nonzero. Thus the
one-pair scalar AB contradiction and its subsequent equality step
do not survive summing two exchanged pairs. Rotation makes these
two half-period inequalities equivalent rather than contradictory.

## 7. Abstract interpolating potentials and the remaining structural gap

The finite data even admit a positive-gradient, concave,
log-homogeneous interpolant on the full positive orthant:
\[
\mathcal F(w)=\log\min_k(D^k\cdot w).
\]
The minimum of positive linear forms is positive and concave;
composition with increasing concave log preserves concavity.
At \(w=z^k\) its unique active form is \(D^k\), since its
own value is one and every other form exceeds one. It is smooth
near every sample and has value zero and gradient \(D^k\).
Its logarithmic homogeneity has total one.

There is also a finite convex output potential with the desired
sample values and subgradients. Set
\(b^k=\log(\alpha R^{k+1}q)\) and
\[
\mathcal P(b)=\max_k[-1+h^k\cdot(b-b^k)].
\]
The strict output support inequalities make the kth plane uniquely
active at \(b^k\). Thus \(\mathcal P(b^k)=-1\) and
\(\nabla\mathcal P(b^k)=h^k\), exactly the finite value
relation expected from \(F(z^k)-1\). Both interpolants are
rotation invariant; \(\mathcal P(b+t\mathbf1)=\mathcal P(b)+t\).

These two abstract interpolants are not asserted to have the global
canonical relationship of a genuine Sinkhorn pair, nor is
\(\mathcal F\) asserted to be a sum of positive log-linear
row terms. That special representation, together with any
constraints beyond the tested finite families, can still exclude
these profiles. No actual positive matrix, periodic BDRS failure
or convergence conclusion follows.

The result precisely limits the proposed universal four/five-column
proof route: the finite output-log, concavity and gradient-order
constraints cannot by themselves distinguish these sizes from six.
It leaves full rotating-cycle existence for four and five columns open.

The [exact standard-library checker](../../../code/general/rotating_support_filter_obstruction/check.py)
and per-size certificates use no approximate logarithms or solver.
Reproduce with `python code/general/rotating_support_filter_obstruction/check.py`.

## 8. Explicit open parameter regions pass the same filters

The obstruction is not confined to two isolated directions. For
either profile in (1), let \(\xi=x\log2\) and choose any real
\(\xi'\) with
\[
\|\xi'-\xi\|_\infty\le\varepsilon=1/1000,\qquad
q'_j=e^{\xi'_j}.
\tag{3}
\]
Recompute all inferred quantities from q', keeping c uniform and
the common potential assignment zero. Every strict finite condition
above still holds throughout this box.

Here are uniform elementary bounds proving that claim. At the
center, every normalized output support, after removing log2,
is less than -3/4. This follows directly from the numerators in
Section3 and H bounds; the checker verifies every pair. Since
\(\log2>2/3\), each natural-log support is less than -1/2.
The bound on log2 follows, for example, by integrating
\(2/(1-t^2)>2\) on \((0,1/3)\). Also \(\log2<1\).

For a nonidentity rotation k write
\(a=2\xi-R^{-1}\xi-R\xi\),
\(b=R^{k+1}\xi-R\xi\). The unnormalized support is
\(A_k=\sum_je^{a_j}b_j\), and its raw mass is
\(H=\sum_je^{a_j}\). The perturbations satisfy
\(\|a'-a\|_\infty\le4\varepsilon\),
\(\|b'-b\|_\infty\le2\varepsilon\), while every
center \(|b_j|<28\). Therefore
\[
|A'_k-A_k|\le H[(e^{4\varepsilon}-1)28
                         +2\varepsilon e^{4\varepsilon}].
\]
The elementary exponential series bound \(e^t\le1/(1-t)\)
for \(0\le t<1\) gives
\(e^{4\varepsilon}\le250/249<201/200\).
The square bracket is consequently less than
\(14201/100000<1/2\). Since \(A_k<-H/2\), all perturbed
output supports remain strictly negative. Normalization by the
new positive H' does not change their signs. Rotation supplies
all phase pairs. Input-log supports follow from the exact
equal-mass log inequality, valid for every inferred positive h.

Every center optimized concavity ratio C exceeds3/2. The exponent
of each term in its numerator and its denominator changes by at
most4epsilon, because input logs change by at most3epsilon and
output logs by at most epsilon. Hence
\[
C'\ge e^{-8\varepsilon}C
>\tfrac32e^{-8\varepsilon}>1,
\]
where \(e^{8\varepsilon}\le125/124<3/2\).
Thus all optimized upper supports and multiplicative cycles remain
strictly valid as well.

Finally every center gradient-order interval in Section5 has
endpoint slack at least \(4\log2>8/3\). Each input-log
difference changes by at most6epsilon, and each output-log
difference by at most2epsilon. Maxima and minima are Lipschitz
with the same bounds, so the slack decreases by at most8epsilon,
which is less than8/3. Every strict order condition persists.
The four-column profile stays nonperiodic under the half rotation
since its coordinates0and2 remain different. The five-column
profile stays nonconstant, hence has period five. Positive sums
again exclude proportional nonidentity rotations.

The checker verifies all rational center margins and constants
in this argument. Thus two explicit boxes with nonempty interior
in all positive direction parameters pass the entire stated
finite filter collection. They are regions of necessary data
only; actual positive-matrix realization remains unproved.
