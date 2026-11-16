# Compact 7x6 phase structure and posterior dominance

Agent4,2026-11-16 UTC. Exact whole-cube checks and complete Agent2/Agent3 independent
analytic/source/certificate reviews PASS. Specialized mechanism
Lean binding remains separately pending.
The compact point itself is already formal and independently rebuilt.

Every positive phase profile in this entire compact7 cube has
full spatial span6 and admits no fixed ENTRYWISE NONNEGATIVE real
matrix T and positive phase scalars alpha_t satisfying
T*q_t=alpha_t*q_(t+1). In particular, it is not a weighted column
permutation profile. This independently confirms that the new point
has lost the old rotating-phase construction, without assuming any
kernel covariance or row permutation.


The probabilities have distinct meanings:
`p_(t,i,j)=K_ij*z_tj/(K*z_t)_i` is a ROW distribution across columns;
`w_(t,i,j)=[r_i*K_ij/(K*z_t)_i]/D_j(z_t)` is a COLUMN distribution
across rows. At the exact orbit w_(t,i,j)=X^(t+1)_ij/c_j. Every cell
is positive. These tables identify unique maxima, not zero supports.
All maxima are rigorously unchanged across the full relative1e-20 cube.

| current phase t | unique row maximizing w_(t,i,j), columns j=0,...,5 |
|---|---|
| 0 | 5, 6, 3, 5, 5, 5 |
| 1 | 1, 6, 3, 3, 5, 0 |
| 2 | 1, 6, 3, 3, 5, 1 |
| 3 | 1, 2, 3, 3, 5, 6 |
| 4 | 6, 3, 3, 3, 5, 5 |
| 5 | 1, 6, 3, 4, 5, 5 |

| current phase t | unique column maximizing p_(t,i,j), rows i=0,...,6 |
|---|---|
| 0 | 5, 0, 1, 2, 2, 0, 1 |
| 1 | 5, 0, 1, 3, 3, 3, 1 |
| 2 | 4, 0, 1, 3, 3, 4, 1 |
| 3 | 5, 5, 1, 3, 3, 5, 5 |
| 4 | 5, 0, 0, 2, 3, 4, 0 |
| 5 | 5, 0, 1, 1, 3, 5, 1 |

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


See the complete [size-specific proof](../../../proofs/7x6/phase_advance_structure/PROOF.md),
[generic proof](../../../proofs/general/phase_advance_structure/PROOF.md)
and exact [certificate](certificate.json). Signed advances are outside
the excluded T>=0 class. No row minimum, deletion success, global
period/column restriction or new root existence is inferred.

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


[Agent2 complete audit](AGENT2_AUDIT.md) and [different-arithmetic replay](AGENT2_INDEPENDENT_REPLAY.json) independently verify all source probabilities, integer determinant endpoints, raw/canceled permutation comparisons, dominance and dyadic summaries. No production imports were used.

[Agent3 full audit](AGENT3_AUDIT.md) and [serial exact replay](AGENT3_REPLAY.json) separately confirm the analytic whole-cube scope and all saved non-time certificate fields. Signed advances remain explicitly outside the excluded entrywise-nonnegative class.

The separately scoped [quantitative auxiliary result](AUXILIARY_GAIN.md) is now fully formally bound and independently checked: the SAME proved matrix cycle has literal auxiliary multiplier Lambda>2^22 every six original updates, for every update count including zero. Its48-module/60-file closure has full peer semantic audits and independent44+4 root dependency coverage. This does not promote the remaining geometric mechanism statements to Lean.
