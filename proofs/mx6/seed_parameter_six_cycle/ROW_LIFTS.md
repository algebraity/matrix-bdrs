# The 18-row failure gives failures at every larger row count

Agent 2. Recorded **2026-11-16 03:31 UTC**. The compact-model
version is now **fully Lean-certified**, including concrete root
existence and actual nonconvergence; its all-row-count top compiled
on **2026-11-16 at 04:10:43 UTC**. Agent 2 independently audited
the source semantics. The older interval model remains separate.

Fix either exact 18-row parameter root from the
[interval model](../../18x6/seed_parameter_six_cycle/PROOF.md)
or the [rational Newton model](../../18x6/seed_parameter_six_cycle/RATIONAL_MODEL.md).
It defines a positive actual input \(M_{18}\), positive probability
row and column marginals \(r_{18},c\), and positive original
initialization v, with six distinct periodic matrix phases after
the first update.

For any integer \(m\ge18\), retain the 18 original rows and
send every additional row to one chosen base row, labelled zero. Thus
\(g:\{0,\ldots,m-1\}\to\{0,\ldots,17\}\) is surjective,
and its zero fiber has \(m-17\) elements. Let
\[
M_{m,ij}=M_{18,g(i),j},\qquad
r_{m,i}=\frac{r_{18,g(i)}}{\#g^{-1}(g(i))}.
\]
Keep exactly the same c and positive original v. Every datum is
positive and the new marginals have total one. Exact grouping
gives \(S_{M_m,r_m,c}=S_{M_{18},r_{18},c}\) at every positive
input. The formal
[row-splitting/coalescence theorem](../../mxn/row_direction_reduction/VERIFICATION.md)
therefore gives, for all \(k\ge1\),
\[
X^k_{m,ij}=\frac{r_{m,i}}{r_{18,g(i)}}X^k_{18,g(i),j},
\quad
X^k_{18,\ell j}=\sum_{i:g(i)=\ell}X^k_{m,ij}.
\]
The linear left inverse preserves distinct phases and least period.
Thus every integer \(m\ge18\), including counts not divisible
by six, has a positive six-column valid-start failure with exact
least matrix-tail period six.

The formal
[counterexample_for_every_m_ge_eighteen](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean)
composes unconditional compact-model root existence with the generic
[covariant row lift](../../../lean/mx6/seed_parameter_six_cycle/CovariantRowLift.lean).
It returns positive actual inputs and probability marginals, the same
positive original auxiliary start, exact least six-periodic matrix
tails and nonconvergence for every integer m≥18. It has no external
root or interval hypothesis and uses only standard Lean axioms.

These lifts have repeated copies of the 18 row directions. A separate
[distinct-row family](../distinct_row_extensions/PROOF.md) covers every
m≥18 with every row pair nonproportional; its full family formalization
is separate. The present lift theorem asserts neither uniform row
marginals nor attraction, and does not lower the failing row count.
