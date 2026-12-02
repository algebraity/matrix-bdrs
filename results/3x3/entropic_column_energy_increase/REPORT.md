# Physical increase of the exact dual-column entropy energy

Complete analytic proof and all three independent full mathematical
reviews closed **2026-11-17 05:48 UTC**. This is a counterexample to
pointwise decrease of a specified energy, **not a counterexample to
BDRS convergence**. No numerical experiment or solver was needed.

The [five-section proof](../../../proofs/3x3/entropic_column_energy_increase/PROOF.md),
SHA256 `62eb03cb5a57c19f0329f4d6a7e2fb4afc3ecdd00bad74afe19c9170129e4b10`,
addresses precisely the energy from
[ENTROPIC_COLUMN_WORK](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_COLUMN_WORK.md):

    E_n=KL(p_n||c)+D_Psi(p_(n-1),p_n).

Here p_n is the column marginal of the actual row projection at the
extrapolated input. Its kinetic divergence is conditional **row** KL,
weighted by the **previous column** marginal, in the old-to-new
orientation. It is distinct from the old row Jensen energy and the
unoptimized arithmetic inverse-barrier energy.

For every sufficiently large integer u, take the strictly positive
full-rank original matrix K with diagonal u^-8 and off-diagonal entries
one. Both original target vectors are (2+u^-8,2+u^-8,2+u^-8). The proof
gives an explicit positive rational original auxiliary, valid for every
u>=2, and follows the SAME canonical history through four actual steps.
Between the third and fourth matrix outputs the displayed energy gains
more than **1/12294**. No finite threshold for u has been evaluated.

The proof retains the actual rational row joints. At the third output,
the full energy tends to the target entropy of (1/6,1/6,2/3): the
conditional kinetic tends to zero by an explicit rational-rate KL
lemma, including the zero entries of the limiting joints. At the fourth
output, the intermediate column marginal tends to
(1024,1024,4099)/6147. Its entropy alone exceeds the preceding limit
by more than 1/6147. Nonnegativity of the next conditional kinetic
gives the claimed gain without evaluating a logarithm numerically.

In the original work paper's indices the gain is E5-E4. Its exact law
therefore shows that C4>KL(p4||p5). The unrestricted pointwise payment
C_n<=KL(p_n||p_(n+1)) is false. For unrestricted3x3 data the cumulative
payment with a finite endpoint constant remains open; a fixed input
could recover this finite gain later. This very family now has a separate
[complete analytic convergence proof](../symmetric_complement_convergence/REPORT.md)
using coordinate synchronization and actual local entry. Thus the energy
increase occurs along convergent histories. That theorem assumes no
decrease of this energy or of the distinct arithmetic barrier.

[Final analytic gates](ANALYTIC_FINAL_GATES.json) and the
[source manifest](ANALYTIC_SOURCE_MANIFEST.json) retain the exact proof
and three full reviews. Specialized Lean verification is pending and
is not claimed. Scope: shape 3x3; the explicit rational family above;
four canonical steps; period search none; solver/version none;
variables/assertions none; arithmetic exact rational formulas and
analytic limits, with no floating-point or interval evaluation. No
README edit was made.
