# An explicit threshold for uniform-row failure with six columns

Agent4, 2026-11-16 UTC. This is a concrete analytic application of the
fully reviewed [row-mass perturbation theorem](../../general/multiplicative_row_mass_perturbation/PROOF.md).
The source point is fully Lean-certified and independently rebuilt.
The effective-count deduction is not newly Lean-bound. The complete
application and finite calibration are submitted for independent review
before promotion.

## 1. Statement and exact source data

Put

N6 = 9665287637786090719219274818451494126.

For every integer N>=N6 there are a positive real N-by-6 input and a
positive original start for which BDRS, with row marginal1/N and
column marginal1/6, has six distinct periodic matrix phases from its
first updated matrix, least tail period six and no matrix convergence.
The input cross-ratio can remain strictly below 2^204.

The direct construction repeats eight physical row classes. An
optional qualitative physical perturbation gives rank six and all
row and column directions distinct at these same uniform marginals.
Actual inputs and starts depend on a real root. No rational/integer
actual-input or rational-start assertion follows.

The fixed rational physical data and phase centers are those of the
compact [8x6 shooting packet](../../../results/8x6/compact_state_six_cycle/shooting_packet.json),
SHA256

a925d8c4eea2d9cc14e4d185a72880ae1b0f34020de88e57af1645f52d398bf9.

The 30 controls give six phases of six columns, anchored at coordinate5.
Their radius is R=10^-20. The smallest source row probability is at
zero-based row0:

r_min = 4411611032473301548843587500203476305273
        /10000000000000000000000000000000000000000596839518573.

The fixed dyadic preconditioner has exact induced infinity norm

M = 3072499029771518965235/18446744073709551616.

The [source proof](../../8x6/compact_state_six_cycle/PROOF.md) and its
formal verification use this same compact physical data. No identity
with the earlier unrounded eight-row model is assumed.

## 2. Calibration and threshold

The standalone [checker](../../../code/general/multiplicative_row_mass_perturbation/check.py)
reconstructs all physical row and column posteriors and center output
calibrations directly from K,r,c and the phase centers. It verifies
positive probabilities, center calibration error at most10^-38,
all thirty-by-thirty integer dyadic Jacobian defects, the actual
preconditioner norm, physical center entry error below10^-10, and
every file in the frozen source manifest. The generic physical
Jacobian variation bound is 8000R per entry on the positive cube.
Thus, uniformly on that cube,

||I-C DF_r(u)||_infinity
 <=10^-6+30M(10^-10+8000R)<1/4,
||C F_r(1)||_infinity<=M*10^-38<R/16.

All fifteen current-phase pairs are separated throughout the whole
cube by disjoint first-coordinate intervals. The source cross-ratio
is checked exactly and is strictly below2^204. All finite values are
in the generic [certificate](../../../results/general/multiplicative_row_mass_perturbation/source_and_count_certificate.json)
and the concise [application packet](../../../results/mx6/effective_uniform_row_failure/parameters.json).
Exact integer division yields

ceil(256M/(R r_min))=N6.

Using the verified exact norm instead of the source proof's older
cap256 changes no old formal assertion and improves this new bound.

## 3. Every N at and above N6

For any integer N>=N6, floor N r_i and add one to the first
ell=N-sum_i floor(N r_i) indices. The resulting positive integers
k_i sum to N and obey

|k_i/N-r_i|<=1/N,
| (k_i/N)/r_i-1 |<=1/(N r_min)<=R/(256M).

The generic theorem supplies an exact positive six-phase root for
row probabilities r'_i=k_i/N at the SAME physical K and column
marginal1/6. Its displacement is at most5R/29 and its shooting
derivative is nonsingular. The source whole-cube gaps prove that
its six current directions are distinct.

Copy row K_i exactly k_i times and assign each copy probability1/N.
For every positive input z, its column denominator is exactly

sum_i (k_i/N) K_ij/(K_i dot z).

Hence the enlarged state map equals the perturbed eight-row map.
For its true phase directions q^0,...,q^5, take actual input
K_copy diag(q^0) and original start q^0/q^5. The complete
[original realization](../../general/projective_cycle_realization/PROOF.md)
then proves all updates. After the first updated matrix each group
of copied rows aggregates to its old output row. Aggregation keeps
all six matrix phases distinct and preserves least tail period six.
No corresponding aggregation claim is made for the initial input.

The physical row classes are exactly the eight source classes,
transported by the common positive column recentering. The new root
may change that scaling; equality with the old actual-input rays
is not claimed. Copying and positive column scaling preserve the
exact source cross-ratio, so its strict2^204 upper bound remains.

## 4. Distinct directions and scope

The simple shooting root gives an invertible I-minus-state-return
derivative, and copying leaves that map unchanged. The reviewed
[parameter-contraction argument](../../general/simple_periodic_state_persistence/PROOF.md)
continues the cycle under sufficiently small physical kernel
perturbations while keeping r=1/N and c=1/6 fixed. A rational
Vandermonde line perturbation, with a sufficiently small rational
parameter avoiding the finitely many determinant roots, makes the
leading six-by-six minor and all row/column direction minors
nonzero. This yields rank six and all directions distinct, while
phase gaps and the strict contrast bound persist. The actual input
and start continue to depend on the real cycle.

There is no result for N<N6 and no divisibility restriction. In
particular N6 is4 modulo6. This is an effective real-input existence
theorem, not a displayed huge matrix, a rational/ integer actual
input, a rational start, an actual-input open set, or a stability
deduction. The older explicit integer-input uniform replication
retains its separate, stronger arithmetic properties.
