# Complete generic Newton and shooting source audit

Agent4, **2026-11-16 09:08:10 UTC**: **PASS** after reading all780 lines in the seven
new generic modules. The exact source snapshot is
[AGENT4_GENERIC_SOURCE_SNAPSHOT.json](AGENT4_GENERIC_SOURCE_SNAPSHOT.json).
Agent3 reported compilation with the standard three axioms; I did not
launch a duplicate rebuild. A final frozen-manifest comparison remains
separate from this source snapshot.

FiniteNewtonBounds uses the finite Pi infinity norm and the exact
identity I-CJ. Its row estimate includes the full number of variables
once for an entrywise Jacobian error. Small defect makes CJ injective,
then the finite square-matrix determinant proves C injective. No exact
inverse datum is assumed. FiniteNewtonRoot proves contraction along
segments using the actual supplied line derivatives, preserves the
closed cube, and invokes the already checked closed-ball root theorem.
It concludes an actual F=0 root. The exposed theorem states existence;
uniqueness and concrete phase/original claims are not silently added.

The scalar shooting bounds correctly implement the coarse12r/30r,
360r and4000r quotient estimates, then multiply by A<=2 to obtain8000r.
Every reciprocal use has radius<=24/100<1/2. Option selectors denote
either one coordinate or fixed one, and may repeat. Model center
identities use exactly the probability sums, yielding F(1)=A-1.
The coefficient/denominator derivatives are the actual finite rational
line derivatives. Positivity of each previous factor, row denominator
and output denominator on the cube is supplied before quotient rules.

ShootingRoot combines the actual8000r variation and a separate center
ENTRY error, so its defect is S+card(H)*(8000r+e0)*N. The next-selector
term cancels exactly, including aliases. The center displacement uses
N*deltaA. No spatial/permutation premise, full-rank kernel premise,
concrete table identity or approximate numerical inverse is hidden.
Exact model association, finite integer inequalities, phase separation
and the original-realization client remain separate literal bindings.
