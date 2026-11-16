# A strict degree-six certificate and an open region of excluded rotating profiles

Agent 2. Exact strengthening derived **2026-11-16 05:16:41 UTC**.
It changes neither the original weak witness nor its checker. No
additional solver query or matrix search is used. Agent 4's full
independent audit and replay passed at **05:20:50 UTC**. The exact
fixed-profile strict polynomial identity, target and arbitrary-kernel
exclusion are now **fully Lean-certified**, with the complete chain's
final object at **05:37:39.901253 UTC**; see [formal scope](VERIFICATION.md).
The qualitative nearby-profile and explicit-box implications remain
separately audited analytic results.

Use Q,c,p and the integer weak vector y from
[the fixed-profile proof](PROOF.md). Put f=s4, A(s)=sum_j s_j,
and L=product_i L_i as there. The weak polynomial
\(W_1=A L\,y\cdot B\) has120 positive quintic coefficients and six zero
coefficients. Its six zero monomials are listed in the original exact
check. Multiplying once more by A gives
\(W_2=A^2L\,y\cdot B\). Every degree-six monomial has a positive
coefficient **except f^6**. This follows either by adding a unit exponent
to the six listed zero patterns, or by exact coefficient expansion.

The fixed target coordinate and the chosen perturbation are
\[
p_f=16777216/35181821953,\qquad
\beta=(1+p_f)/2=35198599169/70363643906,
\]
\[
\widetilde y=y+\varepsilon(e_f-\beta\mathbf1).
\tag{1}
\]
Since sum B=1, its degree-six numerator is
\[
A^2L\,\widetilde y\cdot B
=W_2+\varepsilon A^2L(B_f-\beta).
\tag{2}
\]
At the pure-fixed monomial, B_f contributes its full denominator
coefficient and hence the new coefficient is positive for every
epsilon>0, because beta<1. Write C_m for an old coefficient of W2
and H_m for the corresponding coefficient of A²L(B_f−beta). Set
\[
\varepsilon_{\max}=\min_{H_m<0}\frac{C_m}{-H_m}>0,
\qquad\varepsilon=\varepsilon_{\max}/2.
\]
Every negative perturbation direction has C_m>0. This is the exact
largest upper bound on epsilon imposed by coefficient nonnegativity;
its unique binding monomial is (1,1,1,1,2). At half that bound, every
negative-perturbation coefficient stays positive, and all other old
positive coefficients remain positive. The formerly zero pure-fixed
coefficient becomes positive. Thus **all210 degree-six coefficients
in (2) are strictly positive**. All constants and the205 negative
perturbation ratios are recorded and exactly rechecked in the packet.
The target dot changes from zero to
\[
\widetilde y\cdot p=\varepsilon(p_f-\beta)
=-\varepsilon(1-p_f)/2<0.
\]
Clearing the rational denominators in (1) and removing a common integer
factor gives the stored integer strict separator with the exact negative
target dot recorded there. A unit perturbation also worked, but the
half-cap choice has a substantially larger relative target margin.

The separate
[strict witness](../../../results/5columns/partial_rotation_polynomial_separator/strict_witness.json)
records this integer vector and construction. The
[standalone strict checker](../../../code/5columns/partial_rotation_polynomial_separator/check_strict.py)
uses integer row denominators ell_i=1024 L_i, with coefficients
(2^36,1,2^16,2^25,2^10), and directly enumerates625 choices of external
columns. It checks the Euler polynomial identity, the relation (1),
the negative target and every coefficient. Its integer polynomial is
\(4\cdot1024^4\) times the stored positive strictification scalar times
(2), a positive rescaling. No search generator,
solver or floating point is imported.

Strict positivity implies tilde-y dot B(s)>0 for every positive seed.
The same symmetrization proof as for the weak certificate therefore
excludes every positive matrix realizing the specified full rotating
profile, at any row count.

## A qualitative open region of direction data

Keep P fixed and let the positive q coordinates and P-invariant positive
probability marginal c vary near the certified data. Normalize the fixed
q coordinate to one. Recompute z, alpha and p by the exact formulas
in the model proof, keeping the strict separator vector fixed.

All210 polynomial coefficients vary continuously with positive q;
all are strictly positive at the center. The target dot is a continuous
function of q,c and is strictly negative there. A sufficiently small
common neighborhood therefore keeps all coefficient signs and the
negative target. Every rotating profile in that neighborhood is excluded
for **every positive kernel and every row count**. The first four c
coordinates stay equal as required for symmetrization; the fifth can
vary while keeping the total one.

This is openness of a forbidden region in the prescribed direction and
invariant-marginal parameters. It is not an actual-matrix convergence
neighborhood, and it does not exclude arbitrary rotating four-profiles.
No numerical radius is claimed here. Exact rational interval coefficient
bounds can provide one separately. The six-column fixed-two extension
inherits the same exclusion by merging, with its corresponding marginals.
