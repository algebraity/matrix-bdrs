# Whole-cube mechanism certificate for the compact 12-by-5 cycle

Agent4,2026-11-16 UTC. Full analytic application and exact finite
certificate, submitted to Agents2/3 before promotion. Independent
new proof/certificate reviews and specialized Lean closure are pending.
The underlying compact point is already fully formal and independently
rebuilt, separately from this new mechanism deduction.

## 1. Exact source and advance class

Use [the compact source point](../compact_state_six_cycle/PROOF.md)
and its [rational shooting packet](../../../results/12x5/compact_state_six_cycle/shooting_packet.json),
SHA`00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e`. Its exact real root belongs to the
full phase cube q^t=s^t*u_t, last coordinate1, |u-1|<=1e-20.
All physical K entries and probability r,c entries are strictly
positive; c is uniform1/5. No center is assumed to be an exact orbit.

Every positive phase profile in this entire compact12x5 cube
spans R^5 and admits no fixed ENTRYWISE NONNEGATIVE real T with
positive phase scalars T*q_t=alpha_t*q_(t+1). All120 weighted column
permutations already violate a necessary three-phase identity. This is
a direct point certificate independent of the earlier general analytic
no-nonnegative-advance theorem for uniform five-column six-cycles.


## 2. Full-cube determinant and finite permutation proof

The [generic elementary proof](../../general/phase_advance_structure/PROOF.md)
expands each selected current-phase determinant as P-N at the center.
Multiplying each of its 4 nonanchor factors by1+/-1e-20 gives
strictly positive lower determinant endpoints for the selected phases,
so full span is verified for EVERY point in the cube.

The [certificate](../../../results/12x5/phase_advance_structure/certificate.json)
records one strict positive-product interval contradiction for every
permutation. All witnesses use phase t=1 of equation(4), and therefore
only phase vectors0,1,2 for the weighted-monomial part. All six phases
are used for the full-span implication. If T>=0 advanced the rays,
its p-th power would be a positive scalar identity on the spanning
phases, making T and its inverse nonnegative. The elementary proof
forces a positive monomial matrix, which the complete enumeration
excludes. No stochasticity, external spectral theorem, matrix-rank
substitution or covariance premise is used.

## 3. Positive p/w and original matrix phases

Definitions p_(t,i,j) and w_(t,i,j) are exactly equations(5) in the
generic proof. All probabilities stay positive. Rowwise p sums to1;
columnwise w sums to1. Their relative whole-cube error factor is
((1+R)/(1-R))^3. Strict maximizer and outward dyadic comparisons
are checked on that full cube, rather than on a sampled trajectory.
At the exact root, generic original realization gives
w_(t,i,j)=X^(t+1)_ij/c_j. Thus phase t refers to updated matrix t+1.
The actual input and start depend on the real root.

All six five-phase determinants are strictly positive throughout
the full cube. Hence its one-dimensional phase circuit has alternating
coefficient signs(+,-,+,-,+,-). Section6 of the generic proof constructs
a SIGNED linear advance with positive phase gauges from those circuit
coefficients; it has sixth power I. The certificate excludes nonnegative
advances, not these signed ones.

Row1 never maximizes any column posterior. More strongly, EVERY
w_(t,1,j)<=62/1024<1/16 throughout the phase cube. Thus its actual
updated matrix row mass is below1/16 at every phase. This is a
rigorous point observation that can guide a later search. It proves
no successful row deletion, changed-model root or smaller-row result.


## 4. Verification and limits

Checks began **2026-11-16T11:16:00.830977+00:00** and ended **2026-11-16T11:16:01.518024+00:00**.
Period6, shape12x5, exact positive phase cube of relative radius1e-20,
24 normalized phase controls. No solver/version or new query:
variables/assertions0. Arithmetic is unbounded exact integers/Fractions;
no floating-point inference. The checker reconstructs 360 p and
360 w entries, verifies 102 strict maximizers, expands
6 determinant(s) with a total720 signed
terms, and rejects all120 permutations.

Source shooting SHA`00013dacbd69627f06f1ab8dabdd221cded2c49c228fd7141ca691a4513fc50e`;
certificate SHA`77fc3ca82a0bb3a843343974c207c696621595bfe76be04a8859bdda2943f8da`; checker SHA`b4a95a3a6784b6c46e5c43a7583c50bf7d8329bf2d74c9d7a7ba499ab96e8bf3`;
generic proof SHA`5a40c7c29bf96905c0b747ddec68d38a0e872af6a39b42bd9e819b7088cc8add`.

The exact [checker](../../../code/general/phase_advance_structure/check.py)
imports no production/root/exporter code. Source point files are read
only. New conclusions are analytic and exactly checked; specialized
Lean binding for this new criterion/literal packet is pending.
Positive diagonal recentering conjugates T and preserves its entry
signs, so the result also describes the original input's phase rays.
No minimum row/column count, universal minimum period, successful
new endpoint, stability or actual-input openness is inferred.
