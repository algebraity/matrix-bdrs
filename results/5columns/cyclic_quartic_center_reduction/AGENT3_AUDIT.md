# Cyclic quartic center criterion semantic audit

Agent3, recorded **2026-11-16 06:08:32 UTC**. Prescribed period4
four-moving/one-fixed profile; arbitrary positive finite row count and
positive input coordinates. Solver/version, variables/assertions and
interval precision:N/A. Exact general analytic audit; new generic and
literal Lean bindings remain pending.

The full [proof](../../../proofs/5columns/cyclic_quartic_center_reduction/PROOF.md)
was read independently. Its displayed fourth-power SOS identity expands
exactly to (sum x)^4−256 product x; all three terms are nonnegative
for nonnegative inputs. It proves the required four-term inequality by
factoring the difference of fourth powers, without roots or variable
division. The four rotations of a moving degree-four monomial have
product M^4, so their sum dominates4M. Grouping distinct monomial orbits
gives their orbit-size multiple of M, including repeated/short orbits.

Every noncentral orbit coefficient is nonnegative, while the exceptional
central coefficient multiplies exactly M and is never multiplied by an
inequality. Hence Q(a)≥Q(1,1,1,1)M. Fixed-variable terms are nonnegative,
so the full quartic satisfies the claimed lower bound. The uniform-moving
test is necessary and sufficient within the stated noncentral-coefficient
class. Uniform≥0 supports a strictly negative target; uniform≥1 yields
strict positivity on all positive moving seeds for a weak target.

The slice extension also checks: the sole exceptional f^d M lies in
a moving quartic slice, and other slices have nonnegative coefficients.
The actual response polynomial at(1,1,1,1,t) is exactly
4b^4(4+t)^d(S+z4 t)^3(A+y4 z4 t). For d≥1, nonnegative f=0 coefficients
force A≥0 and the nonnegative pure-fixed coefficient forces y4≥0.
Thus the required quartic-slice uniform coefficient is automatically
nonnegative for this actual model. The proof does not assert that result
for arbitrary invariant polynomials without its slice condition.

The parent proposed strict-target/noncentral-nonnegative/uniform-nonnegative
prototype is therefore within the audited analytic scope. A matching
certificate still requires exact literal replay and a complete formal
bridge before a Lean claim. No affine-fiber premise is used in this
criterion, and no universal C4 exclusion or periodic matrix is introduced.
