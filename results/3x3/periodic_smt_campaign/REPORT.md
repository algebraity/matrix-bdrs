# Dedicated real three-by-three periodic SMT campaign

The user requested twenty additional host processes specifically searching for real 3×3 periodic counterexamples, alongside the existing numerical work. Twenty worker processes started at **2026-11-16T13:25:27.560221+00:00**. The independently audited source gate opened at **2026-11-16T13:31:48.986226+00:00**. All twenty entered solver checks between **2026-11-16T13:31:49.770783+00:00** and **2026-11-16T13:32:39.236828+00:00**. Their actual owned process handles and query metadata were verified at **2026-11-16T13:32:39.611821+00:00** in the [launch receipt](ROOT_LAUNCH_CHECK.json). No certified SAT or UNSAT answer is claimed.

The [campaign manifest](CAMPAIGN_MANIFEST.json) preserves every initial configuration and all three frozen implementation hashes. Runtime configurations, status files and solver models live in `.work/three-by-three-smt-20261116-1326`, supervised by coordinator tool session 66878. The controller polls its twenty actual owned subprocess handles; namespace-local PIDs must not be signaled from unrelated commands.

This user authorization supersedes the local PROCESS.md twenty-total limit for this campaign: the existing twelve numerical workers continue alongside twenty additional single-threaded SMT workers. Each solver has a 2048 MB memory cap and each process has a 3072 MB address-space cap. Z3 is version **5.4.1.0**, logic **QF_NRA**. Constants and constraints are exact rational/polynomial data; no floating-point arithmetic supplies a conclusion. SAT models also receive 260-digit decimal exports as guidance, while exact expressions are retained.

The general kernel is `[[1,1,1],[1,a,b],[1,c,d]]` with positive real free entries, positive probability marginals, and free phase zero. Only each phase's final coordinate is fixed to one. This is a complete positive diagonal gauge; no condition fixes the first phase to the all-ones vector. The recurrence is encoded independently in cleared-denominator, positive factored, and cubic forms. The nonconstant clause permits repeated current phase values. A period-p query may have a proper least period dividing p.

Every original twenty-worker query includes the four nonstrict necessary hybrid-failure inequalities, exact attained cross-ratio maxima, and the proven structural exclusions. Column pairs are nonproportional at every searched period; row pairs are additionally nonproportional only for periods four and five. Rank-two kernels remain in unrestricted jobs, and worker17 focuses explicitly on that subfamily. The convergent infinite family is excluded at its exact proved threshold; dedicated family jobs search its complement. See the [complete polynomial derivation](../../../proofs/3x3/polynomial_periodic_cuts/PROOF.md), [structural proof](../../../proofs/3x3/polynomial_periodic_cuts/STRUCTURAL_BOUNDS.md), [optional pair-product proof](../../../proofs/3x3/polynomial_periodic_cuts/PAIR_PRODUCT.md), [formal hybrid convergence report](../../general/hybrid_overlap_convergence/REPORT.md), and [infinite-family report](../hybrid_column_dominant_family/REPORT.md).

The [root implementation fixtures](ROOT_PRELAUNCH_CHECK.json) passed at 13:28:00 UTC. All three recurrence encodings accept an exact positive constant fixture and reject a nonconstant rank-one fixture. Exact substitution into every failure-cut clause accepts L=100,T=1 and rejects the proved-convergent L=5,T=60 point. These are finite implementation checks. [Agent2's complete source and mathematical audit](../polynomial_periodic_cuts/AGENT2_CAMPAIGN_AUDIT.md) independently binds all three source hashes. [Agent4’s final all-configuration audit](AGENT4_PRELAUNCH_CHECK.json) passed at 13:31:11 UTC, building all twenty configurations without a solver check and checking twelve exact transition fixtures, including free nonunit phase zero. The [source gate](LAUNCH_GATE.json) binds these receipts and all frozen hashes. The arbitrary-positive projective-profile exclusion and all four nonstrict polynomial inequalities now also have a [complete formal proof and independent 22-module rebuild](../polynomial_periodic_cuts/ROOT_REBUILD.json), passing at 13:35:03 UTC. Full Agent2 and Agent4 source/hash audits passed. Exact canonical/maxima/emitter and finite-indexed recurrence bindings retain their separate verification scope.

Each persistent worker has a four-hour campaign budget measured from process startup, initially searching the portfolio below. A solver check has a fifteen-minute timeout; timeout checks resume on the same solver object. Terminal attempts advance through periods 4,5,6,8,10,12, change seeds and widen any finite bounds. Workers with no finite box remain unbounded over strictly positive reals. A resource limit or unknown answer is not UNSAT.

| Worker | Initial period | Kernel family | Encoding | Row/column marginals | Initial box | Extra restriction/cut |
| --- | --- | --- | --- | --- | --- | --- |
| 00 | 4 | general | cubic | free/free | none | none |
| 01 | 4 | general | cleared | free/free | K:2^±16; q:2^±32; masses≥2^-64 | none |
| 02 | 4 | general | factored | uniform/uniform | none | none |
| 03 | 4 | column_dominant | cubic | free/free | none | none |
| 04 | 5 | general | cleared | free/free | none | pair product |
| 05 | 5 | general | factored | free/free | K:2^±16; q:2^±32; masses≥2^-64 | none |
| 06 | 5 | general | cubic | uniform/uniform | none | none |
| 07 | 5 | column_dominant | cleared | free/free | none | none |
| 08 | 6 | general | factored | free/free | none | pair product |
| 09 | 6 | general | cubic | free/free | none | none |
| 10 | 6 | general | cleared | free/free | none | none |
| 11 | 6 | general | factored | free/free | K:2^±16; q:2^±32; masses≥2^-64 | pair product |
| 12 | 6 | general | cubic | free/free | K:2^±32; q:2^±64; masses≥2^-96 | none |
| 13 | 6 | general | cleared | uniform/uniform | none | pair product |
| 14 | 6 | column_dominant | factored | uniform/uniform | none | none |
| 15 | 6 | column_dominant | cubic | free/free | none | pair product |
| 16 | 6 | column_dominant | cleared | uniform/free | none | none |
| 17 | 6 | general | factored | uniform/free | none | rank two |
| 18 | 8 | general | cubic | free/free | none | pair product |
| 19 | 12 | general | cleared | free/free | none | none |

All solver answers are exploratory until independently checked. SAT is recorded as `SAT_CANDIDATE_UNVERIFIED` and pauses that worker pending independent fixed-data root and original-start certification. The original-start construction uses the actual recentered input and the adjacent periodic phases. UNSAT is recorded as `UNSAT_UNVERIFIED` unless a separate checker verifies a proof; solver proofs are never stored on disk. Any exclusion applies only to its exact recorded period, parameter restrictions and asserted criteria. Neither an unchecked solver answer nor the absence of a candidate proves general three-by-three convergence.

Initial query sizes range from 23 to 103 real variables and 57 to 283 assertions. Exact per-worker counts and query hashes are in the campaign manifest and launch receipt.

## Additional formulation/backend comparisons

Three recurrence-only comparison processes started13:56:31UTC; their audited source gate opened13:57:51UTC. They reuse the unchanged builder with derived cuts disabled as an explicit computational comparison. Their initial periods4/5/6 have18/17/16 real variables and29assertions, with free margins/uniform rows/uniform rows and columns respectively. The period-five cleared query and its subsequent cubic encoding both terminated UNKNOWN at memory limits. The original period-four and period-six comparison children remain supervised by session39682. Source/fixture audits: ROOT_COMPARISON_PRELAUNCH.json and AGENT4_COMPARISON_PRELAUNCH.json. These are additional jobs; the original20 remain unchanged.

A general3×3 period-six native-NLSAT query has uniform row/column marginals, the factored positive recurrence and ALL82 derived-cut assertions:59real variables,171assertions, no finite box or rank restriction. Immutable input849cda0e is generated by the same frozen6d4128e2 builder. Exact high-contrast L100 fixed-ray substitution and independent polynomial roundtrip checks passed. Initial native execution returned UNKNOWN because CNF was required, with no mathematical inference. A separate frozen CNF-enabled driver8988b584 passed four exact/model fixtures and full Agent4 source/diff/input-forwarding review; it began searching at14:33:52.244779UTC. Evidence is in ROOT_NATIVE_INPUT_CHECK.json, AGENT4_NATIVE_MATRIX_PRELAUNCH.json, ROOT_CNF_PRELAUNCH.json, AGENT4_CNF_PRELAUNCH.json and CNF_LAUNCH_GATE.json. The source/model and solver-result certification scopes remain separate.
