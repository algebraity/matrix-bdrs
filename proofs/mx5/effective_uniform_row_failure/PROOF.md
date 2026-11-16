# An explicit threshold for uniform-row failure with five columns

Agent4, 2026-11-16 UTC. This is a concrete analytic application of the
fully reviewed [row-mass perturbation theorem](../../general/multiplicative_row_mass_perturbation/PROOF.md).
The source point is fully Lean-certified and independently rebuilt.
The effective-count deduction itself is not newly Lean-bound. The full
application and finite calibration are submitted for independent review
before promotion.

## 1. Statement and fixed source

Put

N5 = 1346666126861806988920311980043752981.

For every integer N>=N5 there are a positive real N-by-5 input and a
positive original start for which BDRS, with row marginal 1/N and column
marginal 1/5, has six distinct periodic matrix phases from its first
updated matrix, hence least tail period six and no matrix convergence.
The input cross-ratio can be kept strictly below 2^151.

The direct construction repeats eleven physical row classes. There
also exists a construction at each such N having all row and column
directions distinct and rank five, with the same strict cross-ratio
bound. This last construction is a qualitative physical perturbation;
neither construction asserts rational/integer actual input, rational
start, a literal finite list of all entries, or actual-input openness.

Use the rational physical data and phase centers in the compact
[11x5 shooting packet](../../../results/11x5/compact_state_six_cycle/shooting_packet.json),
SHA256

f2dc87fe7c68e67464389e2d5c0cc44f6fd4258836c3dc6d7035dd96520dcf57.

Its exact source probability r has smallest entry at zero-based row1:

r_min = 562284455451828966101700739249593609159
        /499999999999999999999999999999999999999976142959159.

The 24 controls describe six phases of five columns, anchored at
coordinate4. Their cube radius is R=10^-20. The fixed dyadic
preconditioner has exact induced infinity norm

M = 1091253793910203739801/18446744073709551616.

The [source existence proof](../../11x5/compact_state_six_cycle/PROOF.md)
and its formal verification concern this same fixed physical K,r,c.
No identity with the earlier unrounded eleven-row models is used.

## 2. Exact calibration of the perturbation hypotheses

The standalone [source/count checker](../../../code/general/multiplicative_row_mass_perturbation/check.py)
reconstructs the physical row probabilities

p^t_ij = K_ij z^t_j/(K_i dot z^t),
H^t_j = sum_i r_i p^t_ij,
w^t_ij = r_i p^t_ij/H^t_j,
z^t_j = (s^t_j)^2/s^(t-1)_j,

and the center output calibrations. Thus it checks the actual
positive-kernel shooting equations, rather than assuming stored
posterior tables represent them. The center calibrations differ from
one by at most 10^-38 and are at most2. It reconstructs the entire
24-by-24 dyadic center Jacobian and integer preconditioner defect. The
dyadic defect is at most 10^-6. The physical center Jacobian entry
error is below 10^-10, by the separately reviewed probability rounding
bound. The generic physical variation theorem bounds every Jacobian
entry change over the cube by 8000R. Consequently

||I-C DF_r(u)||_infinity
 <= 10^-6 + 24 M (10^-10+8000R) < 1/4,
||C F_r(1)||_infinity <= M*10^-38 < R/16.

All denominators are positive. Each of the fifteen phase pairs is
separated by disjoint intervals of its first current coordinate over
the whole cube. The checker also binds every file in the source
frozen manifest and checks the source contrast bound. The exact
values and all checks are saved in the generic
[certificate](../../../results/general/multiplicative_row_mass_perturbation/source_and_count_certificate.json)
and the concise [application packet](../../../results/mx5/effective_uniform_row_failure/parameters.json).

Exact integer division gives

ceil(256 M/(R r_min)) = N5.

This uses the actual finite preconditioner norm, not merely the older
published norm cap64. The old source proof remains valid; using a
smaller verified norm only improves the perturbation calculation.

## 3. Every row count at and above the threshold

Fix ANY integer N>=N5. Let f_i=floor(N r_i), let
ell=N-sum_i f_i, and put k_i=f_i+1 for the first ell indices and
k_i=f_i for the others. Then

sum_i k_i=N,  k_i>0,
|k_i/N-r_i|<=1/N,
| (k_i/N)/r_i-1 |<=1/(N r_min)<=R/(256M).

The generic theorem therefore supplies a unique exact positive root
of the new shooting equations with r'_i=k_i/N in the same cube,
within 5R/29 of its center. It has nonsingular shooting derivative.
The whole-cube phase gaps prove its six current directions are
distinct. No new numerical solve is needed for any N.

Copy physical row K_i exactly k_i times, give each copy target1/N,
and keep column marginal1/5. For every positive z the aggregate
column denominator equals

sum_i (k_i/N) K_ij/(K_i dot z),

so the whole state map is exactly the perturbed eleven-row map.
If q^0,...,q^5 denote its true directions, define the copied actual
input by K_copy diag(q^0), and take original start q^0/q^5.
The [original realization theorem](../../general/projective_cycle_realization/PROOF.md)
proves every original update. After the first update, summing the
k_i copied rows recovers each old output row. Thus matrix phases
remain distinct, have least tail period six, and do not converge.
The initial copied matrix itself is not asserted to aggregate to the
old initial input.

The copied input has exactly the same eleven physical row classes,
transported by the common positive column scaling at the new root.
No equality with the old actual-input row rays is needed. Repeated
rows and positive column scaling preserve its exact source
cross-ratio, which is below 2^151.

## 4. Optional distinct directions and limitations

Nonsingularity of the shooting derivative implies I minus the state
return derivative is invertible, by eliminating the linearized
one-step phase variables. Row copying leaves the state map unchanged.
The reviewed [simple-state persistence proof](../../general/simple_periodic_state_persistence/PROOF.md)
therefore continues this exact cycle under sufficiently small physical
kernel perturbations at the FIXED uniform row and column marginals.

Choose a rational positive Vandermonde physical matrix of this shape.
Along the line from K_copy toward it, the leading five-by-five minor
and the finitely many row/column two-by-two direction minors are
nonzero polynomials unless already nonzero at the source. They can
all be made nonzero by an arbitrarily small rational line parameter,
avoiding their finitely many roots. Phase gaps and the strict contrast
bound persist by continuity. This gives rank five and all directions
distinct. The actual recentered input and start still involve the
continued real cycle.

There is no conclusion below N5, no divisibility condition on N, no
uniform lower bound on the physical perturbation size, and no
stability or open set of failing actual inputs. This explicit bound
improves an effective existence threshold for real inputs; it is
different from the older compressed integer-input replication and
from the qualitative open-input eventual-uniform result.
