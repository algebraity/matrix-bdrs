# Matrix BDRS campaign: final time-stamped report

Prepared by the four-agent team at the user's request on **2026-11-18 UTC**.
All times below are UTC; Eastern Standard Time is UTC minus five hours.
The final administrative completion time and stopped-work state are recorded
in [SHUTDOWN.json](SHUTDOWN.json). This report closes the campaign; it does
not certify that the overarching mathematical objective was achieved.

| Event | Time |
| --- | --- |
| Goal creation | 2026-11-16 00:56:36 UTC |
| First captured opening clock | 2026-11-16 00:57:11 UTC |
| Latest explicit five-direction proof instruction | 2026-11-17 16:10:43 UTC |
| Final research wind-down instruction observed | 2026-11-18 00:20:25 UTC |
| User's thirty-minute closeout deadline | 2026-11-18 00:50:25 UTC |
| Research window before administrative closeout | 47 hours, 23 minutes, 49 seconds |

The approximately 48-hour description is accurate for the campaign including
closeout. Observation times are distinguished from exact execution times.
The original delivery time of some user messages was unavailable; their
next captured clock or archive time is used rather than an invented time.

## 1. Outcome and present mathematical status

The campaign completed substantial convergence and counterexample results.
Its strongest unconditional positive result is now:

> Every strictly positive finite matrix of ordinary rank at most two has
> convergent original BDRS matrix iterates, for arbitrary positive prescribed
> row and column marginals of equal total and every positive original
> auxiliary start. The limit is a positive diagonal scaling of the same
> input matrix and has both prescribed marginals.

This includes every positive two-row and every positive two-column matrix.
The two-row theorem and the general rank-two extension have complete
specialized Lean proofs, independent source/semantic reviews, and independent
whole builds from empty project caches. Several full-rank structured
families and open convergence regions were also completed.

The final requested universal theorem remains **OPEN**:

> Every counterexample requires at least five distinct positive row
> directions; equivalently, every positive matrix with at most four row
> directions converges from every positive original start.

The unresolved cases include ordinary rank three with three or four rows,
and ordinary rank four with four rows. In particular, **unrestricted positive
3×3 convergence was not proved**, and this team found no certified 3×3 or
four-direction counterexample. Aperiodic histories remain part of the
unresolved claim. There is no proved maximum period that turns a finite
period search into a convergence proof.

The late campaign produced more precise actual-history estimates and removed
important technical obstacles. It did **not** finish the cumulative signed
work estimate. That missing estimate is the central mathematical problem,
not an administrative verification step. There is no defensible percentage
complete or completion date for it.

The goal is therefore stopped at the user's request, with its mathematical
objective unachieved. It must not be marked mathematically complete merely
because the campaign and its report have been closed.

## 2. What the statements mean and how they were verified

The common recurrence is

```text
S_K(z) = c / (K^T (r / (K z))),
Q_(n+1) = S_K(Q_n^2 / Q_(n-1)).
```

All divisions and products in these formulas are componentwise. The work
retains the original positive matrix, target vectors, common total and
positive auxiliary. Arbitrary cumulative starting pairs are connected to
canonical original starts by an explicit fixed diagonal gauge. A tail is
not silently restarted with a new kernel or a separately generated component
history.

Convergence of matrix iterates is distinguished from convergence of raw
auxiliary vectors or cumulative scaling factors, which can have common
scalar drift. The complete positive theorems supply positive limiting
diagonal factors of the same original matrix and both prescribed marginals;
they do not generally assert convergence of every raw factor sequence.

Four verification levels are kept separate throughout this report:

| Level | Meaning |
| --- | --- |
| Fully formal | A specialized Lean theorem has its stated hypotheses discharged; frozen-source, semantic and execution gates are recorded. |
| Analytic, independently reviewed | A complete written proof passed full independent mathematical and actual-history reviews; specialized Lean certification is not claimed. |
| Exact or directed-interval certificate | The specified finite algebraic/interval statement was checked, with its original-start binding and parameter model identified. This is not automatically a formal all-time theorem. |
| Exploratory or unresolved | Numerical guidance, a partial derivation, a timeout, a finite unsuccessful search, or an unverified solver answer. None establishes the desired global theorem. |

For the complete formal packages, the designated theorem reports have only
`propext`, `Classical.choice` and `Quot.sound`. Shared imports mean that
module counts from different packages must **not** be added to produce a
fictitious number of distinct formalized modules. The exact per-package
counts, frozen manifests and build receipts are retained.

No successful historical compiler or solver run was repeated merely to
produce this closeout. Closeout checks read records, verify hashes, preserve
sources and inspect shutdown state. Their success does not upgrade a
previously analytic lemma into a Lean theorem.

Agent3's closeout additionally rehashed 1,466 frozen reference entries in
fourteen principal packages, representing 427 distinct paths, with no
conflicting expected hashes. Its [formal freeze inventory](AGENT3_FORMAL_FREEZE_INVENTORY.json)
also catalogs 104 existing source manifests. The catalog is not a claim
that every package was newly rebuilt during shutdown.

## 3. Completed convergence results

### 3.1 Broad results with complete formal closure

| Result | Exact scope and qualification | Evidence |
| --- | --- | --- |
| All positive m×2 | Every finite row count, all positive equal-total marginals, every positive original start. The inherited analytic result was audited and given full formal closure and a sharper slope bound. | [Two-column report](../../mx2/implicit_energy_extension/REPORT.md) |
| All positive 2×n | Every finite nonempty column set, arbitrary positive equal-total targets, repeated column-ratio classes and every original start; covers periodic and aperiodic histories. | [Global chord theorem](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md), [final gates](../../2xn/global_arc_reflection/ROOT_CHORD_FINAL_GATES.json) |
| All positive ordinary-rank≤2 matrices | Arbitrary finite shape and positive original targets/starts. Positive attained factorization is derived from ordinary rank, rather than supplied as an extra hypothesis. | [Rank-two theorem](../rank_two_arc_reflection/CHORD_GLOBAL_REPORT.md), [final gates](../rank_two_arc_reflection/ROOT_CHORD_FINAL_GATES.json) |
| Open neighborhoods of rank≤2 data | Joint open convergence regions around each positive rank≤2 matrix/target pair, retaining all positive starts. Qualitative coordinate-space openness and compact-family tubes are formal; explicit norm/singular-value specializations have separately stated analytic status. | [Neighborhood report](../rank_two_neighborhood_convergence/REPORT.md) |
| Explicit local 3×3 region | The analytic 2^-24 calibration/terminal-entry theorem has complete formal closure. A distinct, larger 2^-20 interval box has its own exact trace certificate; production trace-to-Lean binding is separate. | [Terminal-entry report](../finite_iterate_convergence_certificate/TERMINAL_ENTRY_REPORT.md), [certificate report](../finite_iterate_convergence_certificate/REPORT.md) |

The unrestricted two-row package has 72 dependency modules, 85 frozen files
and 20 named tops. Its two independent full builds finished on
2026-11-16 at **23:02:18** and **23:03:15**. The general rank-two package has
89 modules, 100 frozen files and 20 named tops; its builds finished at
**23:38:36** and **23:41:45** that day. These are whole-history results,
not extrapolations from period exclusions or numerical trajectories.

The general rank-two neighborhood closure followed on 2026-11-17, with
123-module builds completed at **01:39:39** and **01:41:21**. Its radius is
qualitative; no numerical universal radius is claimed.

### 3.2 Completed structured full-rank families

These results genuinely cover rank-three or higher-rank matrices, but their
structural and target conditions must be retained.

| Family or criterion | Completed scope | Evidence |
| --- | --- | --- |
| Finite delayed-trace test in 3×3 | Every positive original input satisfying the explicit coefficient test, both uniform C/3 targets, all positive original starts; the energy, entry and limit premises are derived. | [Diagonal-trace report](../../3x3/diagonal_trace_convergence/REPORT.md) |
| Symmetric complementary 3×3 matrices | K=J-aI, 0≤a<1, both uniform targets and all starts. The strictly positive range is formal; the nonnegative a=1 boundary is analytic only. | [Complement report](../../3x3/symmetric_complement_convergence/REPORT.md) |
| Ambient neighborhoods of complementary bases | Nearby matrices and equal-total target pairs may break symmetry. The actual all-start theorem and its original-input connection are formal in the stated packages. | [Neighborhood formal report](../symmetric_complement_neighborhood_convergence/FORMAL_REPORT.md) |
| Three-block rectangular lifts | Structured rank-three 3×n and m×3 families, positive gauges, and individual targets with the stipulated equal block totals; includes ambient nearby perturbations in the formal package. | [Block-lift formal report](../three_block_symmetric_complement_convergence/FORMAL_REPORT.md) |
| Signed weighted matching-target family | H_ij=c_j+b delta_ij with c>0 and c_i+b>0, both original targets Cc, arbitrary finite dimension and all starts, including positive gauges. In particular J+bI is covered for every b>-1 at uniform matching targets. Arbitrary independent target vectors are not covered. | [Positive direction](../weighted_diagonal_dominant_convergence/FORMAL_REPORT.md), [negative direction and signed closure](../weighted_diagonal_complement_convergence/FORMAL_REPORT.md) |
| Paired-column 3×3 family | K=[[a,1,1],[1,a,1],[1,1,e]], a,e>0, ((abs(a-1))/(a+1))²≤11/16, both uniform C/3 targets and all starts; includes 1/5≤a≤5 and every e>0, gauges and permutations. | [Paired-column formal report](../../3x3/paired_column_synchronization_convergence/FORMAL_REPORT.md) |

The signed weighted closure includes a 154-module/166-file package with
47 designated tops. The paired-column closure includes 136 modules,
155 files and 36 designated tops. Each has its own independent full source
reviews, two whole empty-project-cache builds and actual exit records.

The generic paired-column sector theorem retains an explicit all-input
response hypothesis. The concrete clients above derive that hypothesis;
it is not silently assumed for every three-column matrix.

### 3.3 Complete analytic theorems not promoted to specialized Lean here

Several further theorems have complete independent analytic reviews:

- Joint open convergence neighborhoods of positive cyclic boundary models,
  including nonsymmetric perturbations and nearby targets.
- Rectangular cyclic-neighborhood lifts for three rows or three columns.
- Global near-diagonal 3×3 convergence for each fixed positive off-diagonal
  coefficient pattern and sufficiently small common scale; a shorter finite
  coefficient criterion is formal, while the full family-wide parameter
  corollary has separate analytic status.
- A nonnegative acyclic three-state boundary theorem, with its structural
  zeros and absence of positive limiting factors stated explicitly.
- Exact temporal row compression, two-group limiting clocks, finite quiet
  blocks, and vanishing within-group information criteria that force whole
  convergence in their stated conditional domains.
- Positive-column phases, force-cell work, crossing and handover estimates,
  and rank-free entry/density reductions. Their observed phase or cumulative
  work hypotheses are not proved automatic for general inputs.

See [Agent2's analytic closeout](AGENT2_CLOSEOUT.md),
[Agent3's verification closeout](AGENT3_VERIFICATION_CLOSEOUT.md),
and the [research navigation report](../research_status/REPORT.md) for the
full catalog. These conditional results are not a substitute for the
unrestricted small-row theorem.

## 4. Counterexamples, dimensions and the six-column question

The campaign began with an inherited verified 36×6 failure. It produced or
independently certified smaller actual examples, with separate interval
models and compact formal models kept distinct.
The inherited verification was a starting premise; an older Ma36 report
still has pending independent-rebuild wording. No unrecorded new cold Lean
closure of that inherited packet is claimed here. The independently closed
24-row and later compact packets below supply their own concrete evidence.

| Milestone | Time and result | Verification/qualification |
| --- | --- | --- |
| 24×6 reduction | 2026-11-16 01:02 exact original-cycle certification; independent Lean replay recorded by 01:05:31. | A reduction of the inherited rotating mechanism; not a claim of minimality. [Report](../../24x6/rotating_six_cycle/REPORT.md) |
| Requested 18×6 example | Directed interval certification 03:17:44; compact formal theorem compiled 04:10:43, independent chain replay recorded 04:26:13. | Positive valid original start, six distinct matrix phases, all 18 rows nonproportional. [Report](../../18x6/seed_parameter_six_cycle/REPORT.md) |
| All requested shapes | 18×6, 30×6, 42×6, 44×6 and 48×6 were completed. | All five compact models have unconditional Lean cycle/root/original-start theorems and independently rebuilt same-root row-direction statements. [Campaign report](../../mx6/targeted_shape_search/REPORT.md) |
| Five-column failure | Compact 12×5 independent base rebuild finished 09:18:43; structure/lift extensions followed at 09:27:23 and 09:28:29. | Uniform five column masses, rank five, twelve distinct row directions in the structure extension. [Report](../../12x5/compact_state_six_cycle/REPORT.md) |
| Further row reductions | Seven-row/six-column and eight-row/five-column closures were completed before the incoming seven-by-five candidate. | Their explicit larger-shape lift regions have their own formal clients. [7×6](../../7x6/compact_state_six_cycle/REPORT.md), [8×5](../../8x5/compact_state_six_cycle/REPORT.md) |
| Claude's 7×5 candidate independently certified | Incoming preparation 17:33–17:34; compact directed check 17:39:35; independent full Lean rebuild finished 17:52:05. | Root existence, positive original data/start, six distinct actual matrix phases and nonconvergence are formal. The candidate and ideas are credited to Claude. [Report](../../7x5/compact_state_six_cycle/REPORT.md) |

The seven-by-five model has a nonuniform column target. Its interval
certificate used 330 directed decimal digits; independent exact data audits
and a specialized Lean proof use the fixed rational model and its proved
real root. The actual matrix/start are root-dependent real quantities, not
claimed rational merely because their centers and fixed data are rational.
Rank five and seven distinct row directions have separate exact structure
checks. The equation-solving contraction does not assert dynamical
attraction of the cycle.

Two questions from the initial search direction were answered:

1. **Six columns are not necessary.** Certified five-column examples exist;
   Claude subsequently reported four-column examples.
2. **Divisibility of the row count by six is not necessary.** The requested
   44-row example and formal row-lift/distinct-row constructions already
   invalidate that proposed necessity. Six phases, six columns and the
   lengths of covariant row/column permutation orbits are different notions.

Some orbit-length necessities were proved for the specific permutation-
covariant six-phase construction. They were not promoted into restrictions
on every BDRS counterexample. Exact row/column splitting and larger-shape
lifts retain their individual formal scopes; copied rows can repeat
directions.

Claude's later examples down to **5×4** motivated the final proof direction.
Those ongoing external searches are documented in
[Claude's provenance note](../provenance/CLAUDE_SHRINK_20261116.md).
The [attracting five-by-four report](../../5x4/attracting_six_cycle/REPORT.md)
records a 330-digit point certificate and two point replays, a separately
computed interval stability bound, and a paper openness argument. It
explicitly states that there is no Lean theorem, that its stability check
was not independently replayed, and that its openness argument was not
reviewed by this team. Those evidence levels are retained here.
This report does not relabel every externally maintained five-row example
as a newly rebuilt Lean theorem of this team. The last note inspected at
23:46 UTC on November 17 also records an LP-pruning soundness caveat:
non-definitive solver statuses were previously pruned. Such old exhausted
searches are not certified exclusions. No absence of a four-row witness
there establishes convergence.

Exact row splitting also explains why a universal requirement for one
individually heavy row cannot hold in every raw matrix representation.
Uniform-marginal, all-distinct-row failure constructions at large row counts
further rule out treating a fixed heavy-class mass threshold as universal.
A heavy/light description of **minimal-direction** examples remains a
separate conjecture. It was not assumed in the final theorem target.

## 5. Numerical and SAT/SMT work: what it did and did not settle

### 5.1 Numerical continuation

Early exact seed-pool and high-precision continuation work supplied the
counterexample reductions above. Typical guidance used 120 decimal digits;
accepted roots were then certified with directed intervals, independent
raw quotient/posterior implementations, exact data checks and, for the
completed compact models, Lean proofs of real root existence.

The requested uniform-row probes at the five shapes completed 2,000 starts
without an approximate endpoint. This is a finite unsuccessful search,
not an impossibility theorem. Source changes, rounding and gauge changes
were distinguished: rounding fixed coefficients creates a different model;
an exact allowed diagonal gauge preserves the specified map/history.

The late proof-guidance runs were small and explicitly uncertified. Root's
last native mathematical run was on **2026-11-17 20:35:52–20:35:58 UTC**:
eight fixed cases, mpmath 1.4.1 at 100 digits, a 10^-70 scalar bracket and
32-node quadrature without a certified quadrature error. It informed hand
analysis; it is not evidence of convergence or a new counterexample.

### 5.2 Requested real 3×3 solver portfolio

The corrected long-check campaign ran from
**2026-11-16 16:32:16.911101** to **20:32:23.020376 UTC**. It included:

| Group | Initial jobs |
| --- | ---: |
| Requested general real 3×3 shards | 20 |
| Additional 3×3 physical/control queries | 6 |
| Physical two-row queries | 9 |
| Abstract necessary-state cone | 1 |
| Total | 36 |

Z3 5.4.1.0 used exact rational QF_NRA inputs, one check per fresh attempt,
single-threaded workers, a 2,048 MB solver limit and a 3,072 MB process
limit. The expanded portfolio followed the user's request for twenty
additional processes. There were 60 fresh attempts including 24 resource
retries. **No SAT or UNSAT answer was produced.**

Of the final 36 calls, 18 returned explicit timeout `UNKNOWN`. The other 18
were still unanswered at the budget deadline and were terminated and reaped
by their owner; they are not relabeled as solver-returned `UNKNOWN` or
`UNSAT`. See the [completion report](../uninterrupted_smt_campaign/COMPLETION_REPORT.md)
and its [per-attempt audit](../uninterrupted_smt_campaign/COMPLETION_AUDIT.json).

An important operational error was corrected during the campaign: repeated
checks on the earlier tactic-backed solver objects restarted NLSAT search.
They were not checkpointed continuations of one uninterrupted search.
The replacement runner used one long check per fresh worker, preserved
the audited initial inputs, and kept resource retries distinct. Earlier
timeout accounting was corrected without changing existing mathematical
certificates. See the [installed-version audit](../z3_timeout_resume_audit/REPORT.md).

The separate reciprocal 2×3 anti-period-eight query was stopped after its
entire physical family was covered by a complete all-start convergence
theorem. Its owned tool handle returned exit 130. This was mathematical
supersession, **not an SMT UNSAT verdict**. The historical record does not
contain a final per-child exit receipt, and this report does not invent one.
See the [supersession record](../../2x3/arc_minimum_convergence/ANTI_EIGHT_SUPERSESSION.json).

Exact finite-pool separators and some prescribed-profile polynomial
exclusions did succeed, but their scope is their stated pool, profile or
parameter family. A timeout, an exhausted tropical pattern queue, and a
restricted UNSAT certificate do not prove arbitrary 3×3 convergence.

### 5.3 Why the strategy changed

The user's concern about excluding periods indefinitely was correct.
There was no maximum-period theorem and no finite-period route to excluding
aperiodic failure. The decisive two-row result ultimately used a matching
chord potential, exact finite-step descent and compactness. Later work
therefore focused on whole-history inequalities, actual original starts,
and cumulative work rather than extending a period checklist.

## 6. The final five-direction investigation

### 6.1 Exact objective

The final objective covered arbitrary positive targets and starts, arbitrary
finite column count, and both periodic and aperiodic histories. Exact
merging reduces at most four positive row directions to at most four
literal rows. The rank≤2 theorem settles that portion. No symmetry,
uniform full target, heavy/reset architecture or small-contrast assumption
was added to the original problem.

Most late results were independently reviewed **analytic support**, not
new specialized Lean theorems. Nine late proof bodies, their author records,
all 27 full peer reviews, and final gates have been copied byte-for-byte to
a versionable [support archive](../../../proofs/general/campaign_closeout_20261118_support/INDEX.md).
The [manifest](ANALYTIC_SUPPORT_MANIFEST.json) verifies their source hashes
and direct prerequisites. It does not claim a self-contained transitive
import closure. The original `.work` sources and prerequisites are preserved.

### 6.2 What was established in the final phase

| Support result | Established statement | Remaining limitation |
| --- | --- | --- |
| Exact balanced-label lift | A fixed positive gauged splitting preserves the original initialization, raw history, auxiliary, matrix iterates and information. Three genuine half-target binary comparisons can be made for arbitrary original row targets. | It does not make the full target uniform or create three independent information budgets. |
| Weak whole-column-chord convexity | One fixed sufficiently weak representation gives a convex scalar whole chord on the actual comparison intervals, including crossings of its minimum, with an exact negative future-based Bregman term. | Its endpoint power and changing model remain. |
| Finite probability/reference transport | Small same-probability coarse divergences and precise old/arithmetic and posterior-reference comparisons were proved. | Frozen-future and coherent-next **column marginals** can stay different by order one. Signed cross terms and changing weights remain. |
| Actual plateau guard | A genuinely reachable, convergent canonical four-row history has exactly zero forcing Port and zero new Port Bregman, but positive whole model reset. | It rules out payment by that Bregman alone, not payment by canonical information or a signed block argument. |
| Normalized weak-model calculation | Whole reset has the same leading order as the local comparison energy. The leading combined supply is a next-force merit; it contains no leading independent lag energy. | Small representation parameters alone cannot establish convergence. |
| Fixed nonproportional cut selection | Rank-four kernels retain all three cuts. At rank three, omit at most one full-support 2+2 null-sign cut; all retained kernels are nonproportional, and every actual dominant new direction is retained. | This repairs the domain of the comparison, not the global energy estimate. |
| Actual crossing charge | Positive column-chord crossing supply can consume an arbitrarily small chosen fraction of the **same next conditional loss**, using one fixed parameter. | All noncrossing signed work and the original canonical transport still remain. |
| Input-fibre unforced contraction | For its own storage Pi+one-sided Jensen, a fixed weak nonproportional binary model has E_out≤C d² E_in and strict loss. | This is a different storage from the column chord; its own forcing/model reset must be analyzed. |
| Actual all-target balanced product | Positive reversible factors at the original row target produce a genuinely balanced flow inside the literal energy identity. A finite cycle-sector proof has coefficient cot(pi/m), at most one through four rows, and a strict compact margin. | The second symmetric term, skew area and moving-metric transport have not been paid. |

The nonproportional selection is a genuine actual-row-image result. If the
four-row rank-three left null vector has a 2+2 sign pattern, the produced
constraint `sum_i v_i r_i/a_i=0` solves its associated Hadamard coordinate
as a smooth function of the other two. Its derivative row sum is strictly
less than one on the honest compact domain. Hence the omitted coordinate
cannot be the largest nonzero actual increment. The retained forces and
true old harmonic moments still determine the original fixed pair.
This avoids a false continuity assertion for the unweighted fibre potential
at a proportional model; it does not restrict allowed starts.

The balanced-product result also repairs a real applicability issue.
Let `Dr=diag(r)`, and let `Lx,Lw` be the actual radial Hessian secants of
the row potential and row log-partition function. For fixed positive
`alpha,beta<4 min r_i`, define

```text
S = I - alpha Dr^(-1) Lx,
T = I - beta  Dr^(-1) Lw.
```

Both are positive row-stochastic and reversible at the same **original**
`r`. Their product has balanced flux `Dr S T`. The literal fixed-clock
work, rather than an unused auxiliary expression, is

```text
f · [w + beta(qminus-1)]
    = x^T Dr[(I-ST)-(I-T)]w / alpha.
```

The cycle-sector constant is `0`, `1/sqrt(3)` and `1` for two, three and
four rows. Extracting symmetric positive pair flow makes it strict on the
actual compact domain. However, `Dr(I-T)=beta Lw` is a real companion term.
The exact finite polarization retains it, the signed area, the changing
symmetric metric and the factor `1/alpha`. Shrinking parameters does not
delete these terms or turn a sector estimate into a convergence theorem.

### 6.3 The exact remaining gap

For the existing whole-chord storage, the actual finite identity has form

```text
E_(n+1) - E_n = -Loss_n + Port_n + WholeReset_n.
```

The selected aggregate loss has the original fixed pair as its unique
zero. Compactness and the derived original local basin show that any
remaining nonconvergent history would require strictly positive lower
average loss and therefore strictly positive lower average combined
`Port+WholeReset`. Proving the appropriate nonpositive or strictly paid
cumulative bound would close that route. **It has not been proved.**

The new input-fibre storage has its own strict unforced loss and its own
forced ledger. Its potential can remain order one as the representation
becomes weak, while the column-chord potential shrinks quadratically.
Column-chord crossing prices cannot be copied into that ledger by renaming
the energy. The new balanced-product identity supplies a row-count-sensitive
bound at an actual occurrence, but its remaining three-time transport and
area terms still require a joint estimate.

All of these reductions address every actual history in their stated
domains; none silently discards difficult periods or assumes eventual
phase stabilization. Their missing hypotheses are recorded as missing.

## 7. Failed routes and corrections retained for future work

The campaign did not discard inconvenient tests or promote suggestive
experiments to theorems. Particularly useful negative findings were:

1. **Transposition does not automatically transfer m×2 to 2×n.** It changes
   the relevant history. The eventual two-row theorem used a separate
   matching chord argument.
2. **Several proposed energies increase on actual convergent histories.**
   These include an output-energy candidate, a fixed-target quadratic
   column energy, and an exact entropic-column energy. A failed pointwise
   energy sign is not an algorithm counterexample.
3. **Binary convexity does not imply full three-row reduced-potential
   convexity.** An exact positive 3×3 curvature example gives
   `-6560/9801`. Uniform small-row velocity convexity also does not extend
   automatically to arbitrary target weights.
4. **A balanced matrix that does not occur in the actual work cannot pay
   that work.** The late product construction was developed specifically
   to repair this occurrence problem. Even there, its companion terms are
   retained.
5. **A small coarse posterior error does not imply a small column-marginal
   error.** The true frozen/coherent references and their weights must be
   kept in every chain rule.
6. **The representation parameter does not provide a free gain.** Depending
   on the chosen energy, loss and reset shrink together, or the normalized
   reverse-projection value remains order one.
7. **Canonical starts must be derived.** The late plateau example required
   an explicit fixed column-gauge bridge; arbitrary positive cumulative
   seeds were not simply called canonical starts for the same displayed
   balanced matrix.
8. **Local, boundary and structured results are not unrestricted results.**
   Neighborhood radii, matching targets, coefficient tests and structural
   zero assumptions retain their exact scopes.
9. **No literature shortcut was adopted without its required proof-level
   verification.** In particular, the late copositive/SPN order-four
   suggestion supplied no qualifying actual quadratic form and was not
   used as a theorem in the convergence argument.

Complete sources, model distinctions and rejected applications remain in
the [universal timed log](../provenance/RESEARCH_LOG.md), original proof
directories and teammate closeouts. Earlier reports are historical
snapshots: for example, a report that said two-row convergence was open
before 23:03 on November 16 is superseded by the final chord theorem.

## 8. Chronology and changes of direction

| UTC time | Event and significance |
| --- | --- |
| Nov 16 00:56–01:14 | Team opened, inherited sources read, 24×6 reduction certified, inherited m×2 proof audited/formalized, initial direct small-shape searches started. |
| Nov 16 02:56 | User redirected numerics to 18,30,42,44,48 rows with six columns and asked whether the dimensions were special. |
| Nov 16 03:06–04:26 | Requested-shape interval certificates and compact formal 18-row chain completed; larger requested shapes followed their own source-bound formal replays. |
| Nov 16 08:36–09:28 | Compact uniform-five-column state and shooting packets certified; 12×5 base, distinct-row/rank and lift formal checks completed. |
| Nov 16 morning–afternoon | Row-deletion/column-merging reductions reached smaller formal examples; exact prescribed-profile exclusions and robustness results were developed with restricted scopes. |
| Nov 16 13:21–16:32 | Requested extra real 3×3 solver work was assembled; timeout/restart behavior was audited and corrected; the 36-worker long-check campaign launched. |
| Nov 16 13:36 | User explicitly requested the 2×n extension; its proof could not be obtained by simply transposing the two-column history. |
| Nov 16 17:28 | User supplied Claude's new ideas and asked for the 7×5 certification and two-row proof work. |
| Nov 16 17:37 | User limited README changes to the certified 7×5 entry/graphic and the completed 2×n result. |
| Nov 16 17:39–17:52 | Compact 7×5 interval/data/formal independent checks completed. |
| Nov 16 18:18 | User assigned Claude the general counterexample reductions and this team convergence for small sizes. |
| Nov 16 19:10 | User questioned the usefulness of period exclusions without a maximum period; direct convergence became the priority. |
| Nov 16 20:32 | Corrected 36-worker search finished with no SAT/UNSAT verdict. |
| Nov 16 21:25–21:28 | Restricted reciprocal anti-eight query mathematically superseded and its owned execution consumed terminal; no UNSAT claimed. |
| Nov 16 23:02–23:20 | Unrestricted two-row complete formal closure and authorized README update. |
| Nov 16 23:38–23:43 | General ordinary-rank≤2 formal closure. |
| Nov 17 01:39–03:11 | Rank-two neighborhood and explicit terminal-entry formal closures. |
| Nov 17 05:04–10:44 | Diagonal-trace, complementary, ambient-neighborhood, block-lift and signed weighted-family formal packages completed. |
| Nov 17 13:48 | Independent paired-column full formal replay completed. |
| Nov 17 15:46–16:10 | User shifted the main target to five necessary distinct row directions. |
| Nov 17 afternoon–Nov 18 00:18 | Actual row-clock, compact failure criteria, information/normal identities, guarded energy comparisons, exact label lift, nonproportional physical subsystem, fibre contraction and actual balanced-product sector developed and reviewed. |
| Nov 18 00:20:25 | User requested final report and shutdown within thirty minutes; new mathematical exploration stopped. |

The detailed ledger contains execution start/stop times, source hashes,
failed attempts, corrections and individual review times. The table is a
milestone narrative, not a replacement for those records.

## 9. Shutdown, preservation and a possible future restart

All teammates were instructed at the wind-down request to stop new proof,
solver, numerical and compiler work, finish their records, verify their own
execution state, and then remain idle. Old terminal handles were not
repolled or restarted. No unrelated or Claude-owned job was managed.

Root's current owned-session inventory has no live mathematical handle.
The last owned native guidance session was already terminal on November 17.
A fresh [read-only process metadata scan](PROCESS_SCAN.json) found no matching
known team campaign executable in the current tool/container namespace.
That scan is scoped evidence, not a claim to inspect other owners'
namespaces or reconstruct a missing historical child-exit receipt.
The final [shutdown record](SHUTDOWN.json) consolidates owner attestations,
team states, verification checks and completion time.

Agent4 closed at **00:28:02 UTC**, Agent3 at **00:30:36 UTC**, and Agent2
at **00:30:42 UTC** on November 18. Root confirmed all three teammates had
ended their turns and were idle. Each owner reported no live research
process, interactive session or yielded execution cell. Their full
closeout reports and administrative receipts are preserved in this directory.

The root README remains exactly at SHA256
`0323384032c0b4ab72b4fa1f704afd77fa6eb5f8b800232004c33ca1b0c6d93b`.
Only its previously authorized seven-by-five and completed two-row changes
were made. No closeout README edit, git commit or push is performed. Existing
frozen proof/data/Lean sources and the verification repository are preserved.
Private scratch sources are retained, not cleaned away. Selected late
analytic bodies and their complete review records are additionally archived
under versionable proof/result directories.

The full chronological record is [RESEARCH_LOG.md](../provenance/RESEARCH_LOG.md).
Human prompts, including the final status question and shutdown instruction,
are in [USER_PROMPTS.md](../provenance/USER_PROMPTS.md). Automatic goal-control
messages are not misrepresented as human prompts.

If the project is resumed, the useful starting point is the actual
three-time signed work in the all-target balanced-product identity and the
correctly scaled, nonproportional selected input-fibre ledger. The two
energies' forcing/reset units must remain separate. The stopped hand leads,
including a possible strict projection-share bound and integrating-factor
calculations, are recorded as **unfinished**, not promoted to premises.
There is no running task or promised automatic continuation after closeout.

The central objective remains the same: a proof for all positive matrices
with at most four row directions, or contrary certified evidence. The
campaign established new theorems and useful restrictions, but did not
achieve that universal conclusion.
