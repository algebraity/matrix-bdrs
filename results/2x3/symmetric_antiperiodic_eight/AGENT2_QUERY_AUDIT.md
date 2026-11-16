# Agent2 audit of the coordinator's immutable anti-eight query

The [prelaunch receipt](AGENT2_PRELAUNCH.json) records a full PASS at
2026-11-16 17:26:07.678581 UTC. Agent2 authored the analytic family
specification and independently read the coordinator's complete builder,
finite checker, immutable SMT input and query manifest. The independent
analytic proof reviews are separately supplied by Agents3 and4.

All ten query-manifest files match their pinned hashes. The one-job
runner manifest is b036cb8a1493fd9666255ed80d475b9242b7b5cf4b697deef8b31977aee1c6fa.
The immutable input is 89d63ab334fd97e11b9d5d4f341a2513ed5a88a628d8b1fdfe9937941237cdc8.
Rebuilding the assertions without any check reproduced its bytes.

The input contains exactly the five real variables T,d,a,q,p and thirteen
assertions. All nine domain guards match the proof literally, including
the weak endpoint bounds. An independent exact polynomial parser expanded
the strict P0 guard and each of the three elimination equations using
unbounded Fraction coefficients. The resulting nonzero monomial counts
are 36,446,605,446, and all four polynomials agree with the independently
reconstructed phase table. The positive P0 guard is present. The degree
upper bounds are 1,2,1,2,1,2,1,1,2,7,13,13,13. Seed17 and the
native_nlsat_cnf backend are unchanged from the pinned job.

The complete [finite checker replay](AGENT2_QUERY_CALIBRATION.json)
passed 17:24:25.090787-17:24:25.110019 UTC: 144 cleared physical phase
controls, nine positive-mass eliminations, 144 reciprocal identities,
nine endpoint fixtures, twelve least-period-eight word controls and
eighteen literal original updates. These controls calibrate identities;
they do not exhibit a periodic feasible point. The universal implication
is supplied by the separately reviewed proof, not by finite sampling.

The actual seed is K diag(phi(a)), auxiliary phi(a)/phi(1/d). The first
output is B(q). Anti-four reciprocity and d>1 force least matrix-tail
period eight even if individual phases repeat. No pairwise phase
separation premise has been silently added. This is a sufficient family
of positive balanced-row two-by-three physical witnesses; it is not a
necessary relaxation of all two-row cycles.

Zero solver checks and zero search processes were performed by this
audit. The first scratch audit attempt used the system Python without
the project Z3 dependency path; a subsequent scratch normalizer required
replacement by exact monomial expansion. Neither attempt changed a
query, source or input, and neither produced a solver verdict. The final
receipt records only the completed exact gate. No feasible tuple,
counterexample, UNSAT certificate, global convergence, rational physical
data, stability or openness is claimed.
