# Five-column finite filters remain feasible under every dihedral symmetry

Agent4. Exact deterministic construction checked
**2026-11-16 03:42:10.878560–03:42:10.900712 UTC**.
Complete analytic proof; Agent2's independent full audit and
exact replay passed **03:58:15.492350–03:58:15.515620 UTC**.
Full Lean binding remains pending.
This is necessary data only, not a positive matrix or a BDRS failure.

The [four-column reflection exclusion](../../4columns/dihedral_rotating_exclusion/PROOF.md)
uses two reflections that each exchange just one coordinate pair.
A pentagon reflection exchanges two pairs. We show that even
adding every reflection-generated sample to the finite supports
and strict order cuts does not give a five-column contradiction.

## 1. Exact data and all ten samples

Let n=5, \((Rq)_j=q_{j-1}\), and choose
\[
x=(81,70,0,30,75),\qquad q_j=2^{x_j}.
\]
All entries of x are distinct, so q has full projective period five.
Put
\[
u=2x-R^{-1}x=(92,140,-30,-15,69),\quad
v=Rx=(75,81,70,0,30),
\]
\[
y=u-v=(17,59,-100,-15,39),\quad
z_j=2^{u_j},\quad H=\sum_j2^{y_j},\quad\alpha=H/5,
\]
\[
D_j=1/(H2^{v_j}),\qquad h_j=2^{y_j}/H,\qquad c_j=1/5.
\tag{1}
\]
Then \(z=q^2/(R^{-1}q)\), \(z\odot D=h\),
\(D\cdot z=\sum_jh_j=1\), and \(c/D=\alpha Rq\).

Let G be the ten coordinate permutations
\[
(g_{\sigma,k}a)_j=a_{(\sigma j+k)\bmod5},\qquad
\sigma\in\{1,-1\},\quad k\in\{0,1,2,3,4\}.
\]
For every g in G supply the input gz, gradient gD, probability
gh, output \(\alpha gRq\), and potential value zero. The
five rotational samples are the core candidate cycle data;
the reflected samples are additional map data that would follow
from actual reflection covariance. They are not incorrectly
identified with a second forward rotating trajectory.

These are exactly the ten samples forced by a putative dihedrally
covariant matrix kernel. Every pairwise filter reduces, by
permutation invariance of the dot product, to a comparison from
the identity sample with one of the nine other group elements.

## 2. All output-log supports pass strictly

Remove the common positive factor log2/H from an output support.
The remaining numerator is
\[
A_g=\sum_j2^{y_j}[(gv)_j-v_j].
\]
Its dominant weight is \(2^{59}\) at coordinate1, while
all other weights sum to less than \(2^{40}\). The maximum
entry of v is its coordinate1, equal to81; all others are at
most75. If g does not fix coordinate1, then
\[
A_g<-6\,2^{59}+81\,2^{40}<0.
\]
There is only one nonidentity group element fixing1: the
reflection \(T:j\mapsto2-j\). For it,
\[
Tv-v=(-5,0,5,30,-30),
\]
\[
A_T=-5\,2^{17}+5\,2^{-100}+30\,2^{-15}-30\,2^{39}<0.
\]
Thus every nonidentity support is strict. All90 ordered
cross-sample output-log supports hold with the same potential
value zero. Input-log supports also hold: the exact equal-mass
log identity implies input support≤output support, and the
checker independently tests that inequality for all pairs.

## 3. Optimized concavity and every multiplicative consequence pass

The normalized cross-gradient ratio is
\[
C_g=D\cdot gz=H^{-1}\sum_j2^{(gu)_j-v_j}.
\]
Here \(H<2^{60}\), and the unique largest entry of u is
140 at coordinate1. If g moves that entry to any other
coordinate j, then \(v_j\le75\), so the numerator has
a term at least \(2^{65}>H\). Thus \(C_g>1\).
For the remaining reflection T, its coordinate3 term is
\(2^{69-v_3}=2^{69}>H\), again giving \(C_T>1\).
Only the identity has ratio exactly one.

Consequently every optimized concavity support is strictly
consistent with the zero potential assignment. Every simple
cycle or permutation product of cross-gradient ratios is at
least one, strictly unless all chosen edges are self edges.
The same potential assignment therefore also satisfies every
mixed upper/lower support difference constraint on these samples.

## 4. All strict gradient-order conditions pass

For each g define input log differences \(a=gu-u\) and
output log differences \(b=gv-v\). Their exact exponent
ranges are

| sign | offset | Input range | Output range |
| --- | --- | --- | --- |
| +1 | 1 | [-170,84] | [-70,45] |
| +1 | 2 | [-155,107] | [-81,75] |
| +1 | 3 | [-107,155] | [-75,81] |
| +1 | 4 | [-84,170] | [-45,70] |
| -1 | 0 | [-71,71] | [-70,70] |
| -1 | 1 | [-99,99] | [-40,40] |
| -1 | 2 | [-122,122] | [-30,30] |
| -1 | 3 | [-170,170] | [-75,75] |
| -1 | 4 | [-155,155] | [-81,81] |

Each output range is strictly inside its input range. For
each gradient coordinate j,
\[
D_jz_i-(gD)_j(gz)_i=D_jz_i[1-2^{a_i-b_j}].
\]
The interior range condition supplies both a positive and a
negative value as i varies. Group invariance proves the same
for every ordered pair. All450 gradient-component sign tests
are also checked directly in exact rational arithmetic.

## 5. Scope and abstract interpolation

As in the [cyclic support obstruction](../../general/rotating_support_filter_obstruction/PROOF.md),
the data admit the dihedrally invariant concave log-homogeneous
interpolant
\(\mathcal F(w)=\log\min_{g\in G}(gD)\cdot w\).
Strict cross ratios make its own term uniquely active at each
sample, with the specified positive gradient and potential zero.
The maximum of the ten output supporting planes gives a finite
dihedrally invariant convex potential with sample values minus1
and gradients gh. Neither their canonical global relationship
nor a positive log-linear row representation is asserted.

Thus the four-column single-pair reflection proof cannot be
extended to pentagon reflections using only the stated finite
support/order information. This is a method limitation for
five columns, not proof of a matrix cycle, and does not assert
that five columns can fail or that six are minimal.

The [standard-library checker](../../../code/5columns/dihedral_filter_obstruction/check.py)
verifies the group, all Euler/output identities, all90 ordered
support pairs and all450 strict gradient conditions. No search,
floating point, approximate logarithm, external theorem or solver
is used. Reproduce with
`python code/5columns/dihedral_filter_obstruction/check.py`.
