# Compact 12x5 phase structure and posterior dominance

Agent4,2026-11-16 UTC. Exact whole-cube checks and complete Agent2/Agent3 independent
analytic/source/certificate reviews PASS. Specialized mechanism
Lean binding remains separately pending.
The compact point itself is already formal and independently rebuilt.

Every positive phase profile in this entire compact12x5 cube
spans R^5 and admits no fixed ENTRYWISE NONNEGATIVE real T with
positive phase scalars T*q_t=alpha_t*q_(t+1). All120 weighted column
permutations already violate a necessary three-phase identity. This is
a direct point certificate independent of the earlier general analytic
no-nonnegative-advance theorem for uniform five-column six-cycles.


The probabilities have distinct meanings:
`p_(t,i,j)=K_ij*z_tj/(K*z_t)_i` is a ROW distribution across columns;
`w_(t,i,j)=[r_i*K_ij/(K*z_t)_i]/D_j(z_t)` is a COLUMN distribution
across rows. At the exact orbit w_(t,i,j)=X^(t+1)_ij/c_j. Every cell
is positive. These tables identify unique maxima, not zero supports.
All maxima are rigorously unchanged across the full relative1e-20 cube.

| current phase t | unique row maximizing w_(t,i,j), columns j=0,...,4 |
|---|---|
| 0 | 7, 6, 11, 0, 0 |
| 1 | 7, 8, 9, 11, 7 |
| 2 | 2, 8, 9, 10, 11 |
| 3 | 8, 3, 9, 10, 11 |
| 4 | 7, 8, 4, 10, 11 |
| 5 | 7, 10, 5, 5, 11 |

| current phase t | unique column maximizing p_(t,i,j), rows i=0,...,11 |
|---|---|
| 0 | 4, 0, 0, 1, 2, 2, 1, 0, 1, 2, 2, 2 |
| 1 | 3, 3, 0, 1, 2, 3, 3, 0, 1, 2, 3, 3 |
| 2 | 4, 4, 0, 1, 2, 3, 4, 4, 4, 2, 3, 4 |
| 3 | 4, 4, 0, 1, 2, 3, 4, 4, 4, 4, 3, 4 |
| 4 | 4, 4, 0, 0, 2, 3, 4, 0, 0, 0, 3, 4 |
| 5 | 4, 0, 0, 1, 1, 3, 1, 0, 1, 1, 1, 4 |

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


See the complete [size-specific proof](../../../proofs/12x5/phase_advance_structure/PROOF.md),
[generic proof](../../../proofs/general/phase_advance_structure/PROOF.md)
and exact [certificate](certificate.json). Signed advances are outside
the excluded T>=0 class. No row minimum, deletion success, global
period/column restriction or new root existence is inferred.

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


[Agent2 complete audit](AGENT2_AUDIT.md) and [different-arithmetic replay](AGENT2_INDEPENDENT_REPLAY.json) independently verify all source probabilities, integer determinant endpoints, raw/canceled permutation comparisons, dominance and dyadic summaries. No production imports were used.

[Agent3 full audit](AGENT3_AUDIT.md) and [serial exact replay](AGENT3_REPLAY.json) separately confirm the analytic whole-cube scope and all saved non-time certificate fields. Signed advances remain explicitly outside the excluded entrywise-nonnegative class.
