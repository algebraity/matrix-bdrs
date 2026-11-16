# Whole-cube mechanism certificate for the compact 7-by-6 cycle

Agent4,2026-11-16 UTC. Full analytic application and exact finite
certificate, submitted to Agents2/3 before promotion. Independent
new proof/certificate reviews and specialized Lean closure are pending.
The underlying compact point is already fully formal and independently
rebuilt, separately from this new mechanism deduction.

## 1. Exact source and advance class

Use [the compact source point](../compact_state_six_cycle/PROOF.md)
and its [rational shooting packet](../../../results/7x6/compact_state_six_cycle/shooting_packet.json),
SHA`9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8`. Its exact real root belongs to the
full phase cube q^t=s^t*u_t, last coordinate1, |u-1|<=1e-20.
All physical K entries and probability r,c entries are strictly
positive; c is uniform1/6. No center is assumed to be an exact orbit.

Every positive phase profile in this entire compact7 cube has
full spatial span6 and admits no fixed ENTRYWISE NONNEGATIVE real
matrix T and positive phase scalars alpha_t satisfying
T*q_t=alpha_t*q_(t+1). In particular, it is not a weighted column
permutation profile. This independently confirms that the new point
has lost the old rotating-phase construction, without assuming any
kernel covariance or row permutation.


## 2. Full-cube determinant and finite permutation proof

The [generic elementary proof](../../general/phase_advance_structure/PROOF.md)
expands each selected current-phase determinant as P-N at the center.
Multiplying each of its 5 nonanchor factors by1+/-1e-20 gives
strictly positive lower determinant endpoints for the selected phases,
so full span is verified for EVERY point in the cube.

The [certificate](../../../results/7x6/phase_advance_structure/certificate.json)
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

The desired masses of rows0,2,4 respectively belong to
[2^-51,2^-50), [2^-49,2^-48), [2^-54,2^-53). Their column
posterior fractions exceed1023/1024 at(t,i,j)=(1,0,5),
(3,2,1), (5,4,3), respectively. Since c_j=1/6 and
w_(t,i,j)=X^(t+1)_ij/c_j, their ACTUAL updated row masses exceed
1023/6144 at updates2,4,6. Subtracting their desired masses gives
an error strictly greater than1/7 in each displayed case.
All seven rows have some posterior above1023/1024, but this is
not a proof that seven rows are necessary. Rows0,2,4 are each the
unique column-posterior maximizer at only ONE phase/column cell;
the full table records those cells without a deletion prediction.

A signed advance exists: the six phase vectors form a basis, so
cyclically mapping that basis to itself gives T^6=I. Our certificate
implies that this matrix has a negative entry. Entrywise nonnegative
advance, including weighted column permutations, is the excluded class.


## 4. Verification and limits

Checks began **2026-11-16T11:16:00.312716+00:00** and ended **2026-11-16T11:16:00.642668+00:00**.
Period6, shape7x6, exact positive phase cube of relative radius1e-20,
30 normalized phase controls. No solver/version or new query:
variables/assertions0. Arithmetic is unbounded exact integers/Fractions;
no floating-point inference. The checker reconstructs 252 p and
252 w entries, verifies 78 strict maximizers, expands
1 determinant(s) with a total720 signed
terms, and rejects all720 permutations.

Source shooting SHA`9b5a94102bf6d2ec9a83f900dd0b875ba788ac3838211380079f218d942e29a8`;
certificate SHA`6f9016ad3a05f0853de1482c6934963cf55015ae44764b64ef93be9df922ce18`; checker SHA`b4a95a3a6784b6c46e5c43a7583c50bf7d8329bf2d74c9d7a7ba499ab96e8bf3`;
generic proof SHA`5a40c7c29bf96905c0b747ddec68d38a0e872af6a39b42bd9e819b7088cc8add`.

The exact [checker](../../../code/general/phase_advance_structure/check.py)
imports no production/root/exporter code. Source point files are read
only. New conclusions are analytic and exactly checked; specialized
Lean binding for this new criterion/literal packet is pending.
Positive diagonal recentering conjugates T and preserves its entry
signs, so the result also describes the original input's phase rays.
No minimum row/column count, universal minimum period, successful
new endpoint, stability or actual-input openness is inferred.
