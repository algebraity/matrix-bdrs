# Row counts and row masses in the rotating construction

Agent 4. Primary construction re-read and exact accounting recorded
2026-11-16 03:07:01 UTC. No claim of priority or of a new smaller witness.
The statements below distinguish the symmetric construction from
arbitrary positive-matrix BDRS.

## 1. Rotation acts on row directions

Let R rotate n columns cyclically. A strictly positive row vector
has a cyclic period d dividing n: the shifts fixing it form a subgroup
of the finite cyclic group. Its rotation orbit therefore has exactly d
distinct members. A rotated positive row proportional to itself is
in fact equal to itself, because rotation preserves the sum of entries.

Positive scaling of an individual row has no effect on its normalized
gradient contribution K_ij/(Kz)_i. Thus rows may be normalized to have
coordinate sum one, and proportional duplicates may be coalesced by
adding their masses. If rotation permutes the original rows and
preserves their masses, its action on the resulting distinct normalized
row classes also preserves their aggregate masses.

Partition those classes into rotation orbits of lengths d_l|n.
The aggregate mass of every member of orbit l is the same, say
w_l/d_l. Every such row orbit is a cyclic seed block of least period
d_l, repeated over n columns. This is the canonical block accounting
underlying the primary construction.

It follows that the number of distinct row directions is

\[
m_{\mathrm{distinct}}=\sum_l d_l.
\]

There is no conclusion that this sum is divisible by n. At six columns
the possible orbit lengths are 1,2,3,6; the certified 24-row witness
uses (3,6,2,6,6,1). Conversely the presence of a full-length orbit
does not prescribe the lengths or counts of the other orbits.

## 2. Why the column masses are uniform in a full rotating orbit

Write D(z)=K^T(r/(Kz)). Row covariance and invariant masses imply
D(Rz)=R D(z). For arbitrary positive column masses c, the map is
S(z)=c/D(z), so

\[
S(Rz)=\frac{c}{Rc}\odot R S(z).
\]

Suppose two successive transitions of a rotation orbit obey
S(z)=lambda Rq and S(Rz)=eta R²q, with positive scalars.
Cancelling the positive vector R²q gives

\[
c/(Rc)=(eta/lambda)\mathbf1.
\]

Multiplying over n coordinates shows (eta/lambda)^n=1, and
positivity gives eta=lambda. Hence Rc=c. A full cyclic column
rotation has only one orbit on columns, so every c_j is equal.

Thus uniform column masses are intrinsic to this particular full
rotation/covariance ansatz. This says nothing about arbitrary
nonsymmetric BDRS cycles, whose column masses need not be uniform.

## 3. Arbitrary positive row masses versus uniform row masses

For a canonical orbit block l of length d_l, covariance requires
equal masses inside that orbit, but its total w_l may be any positive
number. After probability normalization, sum_l w_l=1. The primary
interpolation solves for these free real weights.

If instead the entire m-row matrix has uniform row masses 1/m,
and every distinct row in block l is copied t_l times, then

\[
m=\sum_l d_l t_l,\qquad
w_l=\frac{d_l t_l}{m},\qquad t_l\in\mathbb N_{>0}.       \tag{1}
\]

The counts t_l are the same for every class in that orbit whenever
the literal row multiset is invariant under rotation. Therefore
uniform row masses impose discrete weight restrictions. Merely
increasing m or adding an arbitrary row copy does not leave those
restrictions unchanged.

For a finite positive orbit-response matrix B, the arbitrary-mass
condition is the convex-mixture equation Bw=p with free w>0.
Uniform row masses instead impose the additional rational/integer
form (1). These are different feasibility questions.

## 4. Exact duplication can uniformize rational marginals, at a different size

Take any positive kernel with rational probability row masses
r_1,...,r_h. For the explicit operation that duplicates each row
class and preserves its total mass, a uniform m-row realization
exists exactly when every m r_i is a positive integer. Necessity
is simple counting: the aggregate mass of N_i copies of mass 1/m
is N_i/m. Conversely take N_i=m r_i copies and apply exact
row coalescence; their Sinkhorn map and column recurrence agree
with the original at every positive input.

If each fraction r_i is reduced, this condition is equivalent to

\[
L\mid m,\qquad L=\operatorname{lcm}_i\operatorname{denominator}(r_i).
\]

The equal-total masses, original auxiliary initialization and
post-first-step matrix-cycle behavior transfer by the established
row-splitting theorem. This is a constructive large uniform-row
lift, not a statement that every other uniform-marginal instance
at a smaller row count is impossible.

For the frozen original 24-row witness, L has 264 decimal digits.
For the separate optimized 24-row witness, L has 251 digits.
Neither frozen marginal vector can be uniformized by this exact
class-preserving duplication at m=24,30,42,44 or48. The standalone
checker reads the exact witness fractions, computes L and checks
these assertions; no floating point or enormous matrix is needed.

## 5. Larger arbitrary-mass matrices do not require row divisibility

In contrast, allowing arbitrary positive row masses makes splitting
one row enough: replace its mass by any positive pieces summing to
it, and duplicate its positive row. The all-input Sinkhorn map is
unchanged. Applying this repeatedly to the certified 24-row witness
gives failure at every integer m≥24, including44. See the complete
[explicit family](../../mx6/row_splitting_lift/PROOF.md).

Such a lift preserves the 24 underlying row directions. It proves
existence at the new size and disproves a row-divisibility necessity;
it does not improve the smallest known failing number of distinct
row classes or certify an18-row failure.

## 6. Exact response-dimension comparison for four, five and six columns

For fixed z>0, a period-d block has gradient response in the
d-dimensional subspace V_d of d-periodic column vectors. The actual
normalized response is diag(z) times that gradient. This common
invertible diagonal leaves all independence relations unchanged.

At n=4, all proper-period responses lie in V_2, dimension2.
A rank-four response basis therefore needs at least two full
four-row blocks. With exactly two, the other two independent proper
columns cost at least1+2 rows, because all constant responses
coincide. Hence any rank-four orbit-response family costs at least
11 rows, with cheapest permitted pattern (4,4,2,1).

At n=5, all proper-period responses are constant, dimension1.
A rank-five basis needs at least four full five-row blocks, and
one other row, for a lower cost of21. The cheapest permitted
pattern is (5,5,5,5,1).

At n=6, the proper-period span is V_2+V_3, dimension4, because
V_2 intersects V_3 in the constants. A rank-six response basis
needs at least two full six-row blocks. The least cost of four
independent proper columns is1+2+3+3=9, giving21 rows in total.
The full proof and all full-block-count cases are in the
[rank-budget result](../../mx6/orbit_rank_budget/PROOF.md).

\[
\begin{array}{c|ccc}
n&4&5&6\\\hline
\text{proper-period span dimension}&2&1&4\\
\text{necessary full-length columns in a rank-n basis}&2&4&2\\
\text{necessary rank-n basis row cost}&11&21&21
\end{array}
\]

These costs are lower bounds for the full-rank interpolation ansatz.
They are not minimum failing matrix dimensions or existence claims
at those row counts. At special z, some block responses may have
still lower rank.

## 7. What six does and does not explain

Six is the first n with proper divisors of least common multiple n.
Its proper-period response span has larger relative dimension than
at four or five, and full-dimensional six-column interpolation
needs only two full-length responses rather than the four required
for prime five. This is an exact construction-specific distinction.

However, the [proper-row-orbit necessity theorem](../../6columns/rotating_row_orbit_necessity/PROOF.md)
shows that mixing only periods two and three cannot itself yield
a full rotating six-cycle. At least one genuine six-row orbit is
required despite that least common multiple. Nor do the rank bounds
or known24-row construction prove that six columns are universally
minimal: arbitrary four/five-column failure remains unresolved.

All statements in this note are algebraic accounting, exact lifts,
or necessary bounds. No unsuccessful finite search or primary
construction choice is promoted to an impossibility theorem.
