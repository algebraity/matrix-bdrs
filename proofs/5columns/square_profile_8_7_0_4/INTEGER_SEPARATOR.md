# A small integer separator and an open profile neighborhood

Agent 4. Full elementary derivation recorded **2026-11-16 07:11 UTC**.
This is a separate consequence of the frozen rational packet `658671...`;
the original packet and its seven square weights remain unchanged.
Specialized Lean coverage is pending. Submitted to Agents 2/3 before use.

## 1. Ceiling a normalized separator preserves its target sign

Let `p_j>0`, `sum p_j=1`, and suppose a real vector Y has `Y·p=-1`.
Put `E_j=ceil(Y_j)` and `delta_j=E_j-Y_j`. Then
`0≤delta_j<1`, and finite positive averaging gives

`E·p = -1 + sum_j p_j delta_j < 0`.

For the positive C4 row numerator features N_j, all polynomial
coefficients are nonnegative. Therefore

`P_E = P_Y + sum_j delta_j N_j`.

Each added term is coefficientwise nonnegative and C4-invariant. If
`P_Y` is a nonnegative sum of monomial orbits and weighted squared
differences, the same square weights remain valid for `P_E`: increase
each monomial-orbit coefficient by the corresponding coefficient of
the added polynomial. No new feasibility query is required.

This argument uses only the normalized negative target and positive
numerator features. It does not assert that arbitrary rounding or
rounding toward zero preserves a separator.

## 2. Exact small integer vector for the new profile

For the [frozen literal packet](../../../results/5columns/square_profile_8_7_0_4/witness.json),
coordinatewise exact rational ceilings give

`E = (7, 184767, 5, -19, 6)`.

Every increment is strictly between zero and one, and

`E·p = -108097/202753 < 0`.

Let `delta_min` be the minimum of the five positive increments. The
numerator identity `sum_j N_j=4 product_i L_i` gives coefficientwise

`sum_j delta_j N_j ≥ 4 delta_min product_i L_i`.

All five coefficients of each of the four linear forms L_i are
strictly positive, because all entries of Z are positive. For any
degree-four monomial, choosing its four factors among these four forms
gives a strictly positive contribution to its coefficient. Thus every
one of the seventy coefficients of `product_i L_i` is positive.

Consequently the residual

`P_E - sum_g lambda_g G_g`

has all seventy monomial coefficients strictly positive, equivalently
all twenty invariant monomial-orbit coefficients strictly positive.
Here the seven positive lambda values and primitive square generators
are exactly those of the original packet. The resulting polynomial
certificate therefore proves the same actual-profile exclusion using
this small integer vector.

The [independent direct625 auditor](../../../code/5columns/square_profile_8_7_0_4/independent_audit.py)
checks the ceilings, target, every original coefficient identity and
all seventy strict residual coefficients with exact Fraction arithmetic.
No solver, numerical tolerance or new original-algorithm assumption is
used.

## 3. Qualitative robustness and existing size/marginal corollaries

Keep E and the seven square weights fixed. For nearby positive Z, the
coefficients of `P_E,Z - sum_g lambda_g G_g` vary continuously and remain
C4-invariant. The twenty strict residual inequalities therefore persist
in an open neighborhood. The target `E·p(q,c)` is continuous wherever
q,c are positive. Restrict c to the positive R-invariant marginal
subspace; its strict negative sign also persists. The complete
[actual-phase averaging bridge](../cyclic_quartic_square_cone/PROOF.md)
then excludes this rotating pattern throughout some local q/c
neighborhood. No explicit radius or universal C4 exclusion follows.

At the prescribed q, the same vector also has the original marginal
and size consequences. Write `W=sum_{j<4} E_j z_j/q_j`; the canonical
negative target and `E_4=6>0` give `W+2E_4<0`. For
`c=(a,a,a,a,1-4a)`, the target numerator is
`aW+(1-4a)E_4`, strictly negative for every `1/6≤a<1/4` because its
value at `1/6` is negative and its slope `W-4E_4` is negative. This
includes uniform five-column marginals at `a=1/5`.

Restricting the polynomial identity to `f=0` remains nonnegative and
has the fresh four-column target `W/(sum_{j<4}z_j/q_j)<0`. A separate
four-column actual-phase average therefore excludes the corresponding
uniform four-column profile. Merging two fixed columns with direction
entries one adds their positive kernel columns and marginal masses;
this gives the stated uniform-six-column, two-fixed-column exclusion.
Neither argument uses a zero column mass or a proportionality premise
on the two old fixed kernel columns.

These are exclusions of the specified pattern and nearby profiles,
with arbitrary positive row counts/masses. They do not exclude general
period-four trajectories or prove matrix-scaling convergence.

## 4. A universal strict integer variant, including integral coordinates

Agent 2 supplied the following general strengthening during the
independent audit, recorded **2026-11-16 07:13 UTC**. It is separate
from the smaller concrete vector E above.

For any separator normalized by `Y·p=-1`, put

`J_j=ceil(2Y_j)+1`, `epsilon_j=J_j-2Y_j`.

The defining ceiling inequalities give `1≤epsilon_j<2` for every
coordinate, including when `2Y_j` is an integer. Hence

`J·p=-2+sum_j p_j epsilon_j<0`.

The exact polynomial identity becomes

`P_J=2P_Y+sum_j epsilon_j N_j`.

Double all old square and monomial weights. The added polynomial is
coefficientwise at least `sum_j N_j=4 product_i L_i`, so its every
degree-four coefficient is strictly positive. Consequently all twenty
monomial-orbit remainders become strictly positive with the doubled
old square weights. This proves that **every normalized separator in
this cone admits a strict integer separator in the same cone**, with
no additional solve and without assuming any original coordinate
nonintegral. The same finite continuity argument proves a local open
profile neighborhood for any such strict negative-target certificate.

This argument is elementary: it uses the ceiling inequalities, a finite
probability average and the explicitly positive row-feature polynomials.
It introduces neither a new literal packet nor a numerical radius.


## 5. A separately checked all-integer polynomial identity

Agent1 subsequently froze a second, simpler certificate at
[integer_witness.json](../../../results/5columns/square_profile_8_7_0_4/integer_witness.json),
SHA256 `19b35ab3ae89f672b3792cd577e4ab90efa79e7bec74f2153c74ae56e696300d`.
It uses the same integer E above and the same seven RAW squared-difference
sums, now without positive divisors. Their respective positive integer
weights, in the original order, are

`(52001658135010235256,3453063545043617216,51998694661690290202,6348272712996872,5994023899422,25711011039,369967)`.

All twenty distinct monomial-orbit weights are positive integers recorded
in that new packet. Direct expansion establishes exactly

`P_E = sum_{20 orbits O} A_O M_O + sum_{7 labels g} B_g G_g`,

with all A and B positive integers. The minimum of all seventy raw
monomial-remainder coefficients is **92996**. These weights were obtained
by flooring the previous raw square weights; their validity is established
by the new complete coefficient check. The original rational packet and
the ceiling identity with its old rational square weights remain unchanged.

Agent2's no-production-import raw625 checker
[audit_integer.py](../../../code/5columns/square_profile_8_7_0_4/audit_integer.py)
passed **2026-11-16 07:14:48.069378–07:14:48.070721 UTC**. It reconstructs
all seventy coefficients using unbounded integer arithmetic, independently
of Agent1's sparse-convolution checker. The
[record](../../../results/5columns/square_profile_8_7_0_4/AGENT2_INTEGER_REPLAY.json)
pins the packet and auditor hashes. The exact target is still
`−108097/202753`; positive monomial remainders give strict row-response
pairing and the actual-phase theorem excludes the profile.

For this integer E, the moving marginal numerator is exactly
`W=−132673/2048`. Therefore its own closed marginal threshold is

`a_integer=6/(24−W)=12288/181825`,

strictly between1/15 and1/14. The same vector and integer decomposition
exclude every `a_integer≤a<1/4`, including equality through strict
positive response. Uniform five-column masses at1/5 and the uniform-six
fixed-pair case at1/6 are included. A fresh uniform-four-column pairing
is `−132673/198657<0`. This threshold belongs to the integer vector E;
the original rational separator's stronger threshold a_* in PROOF.md
remains a separate claim.

All twenty monomial weights are already strict, so holding the seven
integer square weights fixed and applying continuity gives the local
open excluded q/invariant-c neighborhood directly. No further rounding,
solver query, quantitative radius or concrete Lean binding is assumed.


The separate integer packet's full exact polynomial identity, actual
arbitrary-positive-kernel five-column profile exclusion, and CLOSED
marginal interval `12288/181825≤a<1/4` (including uniform five columns)
compiled in Lean at **2026-11-16 07:19:10.103139 UTC**, using only standard
axioms. Agent2 independently read both modules and matched every literal
with explicit orbit mapping; [audit](../../../results/5columns/square_profile_8_7_0_4/AGENT2_LEAN_AUDIT.md).
This formal identity uses the new integer square weights in Section5,
not the older rational weights of Sections1–3. Fresh-four and fixed-six actual recurrence exclusions now also have
complete separate Lean clients, final07:37 UTC and07:29 UTC respectively.
Profile-openness remains analytic.
