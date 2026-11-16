# A six-column four-cycle with two fixed coordinates reduces to five columns

Agent 2. Full analytic conditional reduction recorded
**2026-11-16 04:27 UTC**. The numerical template was proposed by Agent 1;
Agents 2 and 4 independently observed the fixed-column reduction.
This theorem does not assert that a positive orbit in this template exists.
Agent 4's full independent audit passed at **04:33 UTC**. Lean
formalization remains pending.

Let P cycle columns 0,1,2,3 and fix columns 4,5. Suppose a positive
six-column kernel and positive marginals with c_j=1/6 have a nonconstant
four-periodic direction orbit q^t=P^t q, with q4=q5=1 and full period four.
The row permutation implementing P preserves the row masses. Then there
is a positive five-column counterexample with the same number of rows,
column marginal (1/6,1/6,1/6,1/6,1/3), a valid positive original start,
exact least matrix-tail period four, and maximum cross-ratio no larger.

Indeed apply [constant-coordinate merging](../../general/orbit_coordinate_merging/PROOF.md)
to C={4,5}. The fifth kernel column is K4+K5. At each phase the old
inputs have z4=z5=1, so all row denominators remain identical. If the
old Sinkhorn output is lambda_t times the next direction, then
D4=D5=1/(6 lambda_t). The new fifth gradient is their sum
1/(3 lambda_t), and the new mass1/3 therefore gives output lambda_t.
All other outputs are unchanged. The merged direction has last
coordinate one and the same four rotating coordinates, hence retains
full period four. The linked full proof supplies the exact actual input,
positive auxiliary start and all-time trajectory identity.

Conversely, any such five-column orbit with those marginals yields a
six-column orbit with uniform column masses by splitting its fixed fifth
column into two equal halves. The
[exact positive column-splitting theorem](../../mxn/positive_column_splitting/PROOF.md)
proves the actual-start identity and preserves the cross-ratio. Thus the
existence question for this six-column fixed-coordinate template is
equivalent to that five-column question. The old two fixed columns need
not be proportional for the forward reduction; the converse supplies
a realization rather than recovering a particular old column pair.

## The proposed 18-row template would reduce further to 17 by 5

Suppose its row orbits have lengths (4,4,4,4,1,1), giving 18 rows.
The two length-one rows are individually P-invariant. At one phase input
z, let their rows be a,b, masses r_a,r_b and positive denominators
d_a=a z,d_b=b z. Set
\[
W=r_a+r_b,\qquad
g=\frac{r_a a/d_a+r_b b/d_b}{W}.
\]
The last part of the linked merging proof replaces them by the positive
P-invariant row g of mass W. Its denominator is one at every orbit
phase and its gradient contribution is exactly the old sum. The new
row pattern is (4,4,4,4,1), of size17 by6. Merge its two fixed columns
as above to obtain a positive17-by5 exact four-cycle counterexample.
Both operations preserve full period, an actual positive original
initialization and the non-increase of maximum cross-ratio.

Therefore a successful search in that 18-by6 template would establish
failure already at 17 by5. This is a conditional compression theorem,
not a certified new failure or a universal exclusion of the template.
It also makes no assertion of uniform row masses after compression.
