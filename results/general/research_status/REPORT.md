# Research status and navigation

This continuation uses the four roles in [PROCESS.md](../../../PROCESS.md).
The [universal timestamped ledger](../provenance/RESEARCH_LOG.md) and
agent-specific ledgers reconstruct the chronology. This page is a current
navigation aid; individual result reports contain exact parameter, solver,
arithmetic, timing and verification metadata. No claim of literature priority.

## Current investigation, 2026-11-17 UTC

Every positive2×n, m×2 and ordinary-rank-at-most-two matrix has a complete
Lean convergence proof, as detailed below. The all-dimensional signed
matching-target theorem also remains fully Lean verified. Unrestricted
positive3×3, 3×n and m×3 convergence is still open.

The user's latest explicit instruction makes proving that every
counterexample needs at least five distinct positive row directions
the team's primary objective. A five-direction lower bound is
equivalent to all-start convergence for every positive matrix with at
most four rows and any finite column count; it remains open. Individual
heavy rows can be removed by exact splitting. Moreover the existing
audited [uniform-marginal failure theorem](../../mx5/uniform_marginal_eventual_failure/REPORT.md)
has all rows nonproportional at arbitrarily large row counts, so a fixed
heavy-class mass threshold is not a universal necessary condition either.
Whether the minimum-row mechanism requires one heavy and four light
directions remains a separate conjecture. The proof effort covers all
periodic and aperiodic histories without assuming that architecture.
Rank at most two is complete. Agent2 handles the rank-three cases with
three or four rows; Agent3 handles four rows of rank four; Root develops
tail reductions and coordinates the proof; Agent4 seeks global constraints
on mixtures with at most four row directions. New local moment and shared
clock identities are supporting constraints, not a convergence proof.

A new [four-row temporal compression theorem](../../4xn/temporal_row_compression/REPORT.md)
now proves whole original convergence for rank-three kernels when
consecutive actual bare-input row posteriors eventually keep a common
three-dimensional row span. A fixed positive replacement row then preserves
the entire tail and reduces it to at most two rows. All three independent
full mathematical reviews pass. The hypothesis is not automatic; any
remaining failure in this case must produce rank-four temporal blocks
arbitrarily late. Specialized Lean verification is pending.

The [two new row-clock reductions](../row_clock_convergence_reductions/REPORT.md)
weaken exact compression in two ways. Ratios need only settle within
at most two fixed row groups for whole convergence, at any finite shape
and rank. Separately, at four rows of rank three, vanishing normalized
null transport suffices, and a model-only finite quiet block forces
convergence. A remaining failure there must have a strictly positive
lower average of the squared null defect and of the oriented Radon-side
temporal information. Each proof has all three independent full reviews.
The conditions are not automatic and specialized Lean is pending.
The main unresolved step remains a bound on the actual cumulative
transport, covering every positive start rather than selected periods.

The stronger [all-rank quiet-clock criterion](../two_group_quiet_clock_convergence/REPORT.md)
now requires only quiet within-group increments, without supplied ratio
limits. A model-only finite quiet block, or a zero subsequential average
of actual NEXT-weight within-group conditional information, suffices for
whole convergence. Every remaining four-row failure must persistently
excite each of its seven two-group partitions, at any rank. All three
full reviews pass; specialized Lean is pending. The team is now examining
two coupled two-row groups, retaining the real shared inputs and relative
group scales. A nonpositive lower mean of the derived coupling work would
suffice, but that estimate and the universal theorem remain open.

The current coupling calculations keep both actual group scales, one
common physical input path and the correct old-to-next entropy weights.
A temporal normal comparison and a strict path-information allocation
have complete analytic derivations. Their transfer to the changing chord
work is still incomplete. A tested symmetric potential with the full
output kinetic can increase even on a known convergent three-row history,
so its global pointwise descent is retired. The effort continues on the
actual average work, with the residual coefficients and signs retained.
The timestamped ledger records the exact sources and review status;
none of these calculations is a universal four-row convergence proof.

The new [positive-column phase theorem](../rank_free_positive_column_phase_work/REPORT.md)
controls the full accumulated error and physical conditional loss on
any actual block where one fixed column remains at or above its target.
It applies to every positive finite kernel and allows all other force
signs, orders and velocities to change. All three full mathematical
reviews and the independent publication check pass; specialized Lean
verification is pending. Eventual persistence of one such column implies
whole original convergence, but persistence is not proved. Changing the
tracked column leaves an explicit linear work term whose cumulative
sum remains open. The current effort is to bound that term using the
actual fixed-matrix probabilities and conditional information.

A new [cyclic boundary-neighborhood theorem](../../3x3/cyclic_boundary_neighborhood_convergence/REPORT.md)
proves all-start convergence on a joint OPEN neighborhood of
`(I+P,ones,ones)`, restricted to positive physical kernels and positive
equal-total targets. Nearby matrices may be nonsymmetric and the row
and column targets may differ. The region has fixed positive width as
the reverse coefficients tend to zero. All six independent reviews of
the complete theorem and its uniform-absorber dependency pass. This is
an analytic theorem; specialized Lean verification is pending and the
neighborhood radius is qualitative. It does not settle arbitrary3×3 data.

The new [rectangular cyclic-neighborhood theorem](../../mx3/row_cluster_cyclic_neighborhood_convergence/REPORT.md)
extends this mechanism to arbitrarily many rows and exactly three columns.
At its base, three nonempty row groups each have one third of the row
target mass. Nearby rows and targets may vary independently. All three
full mathematical reviews pass on the complete342-line proof. Uniform
individual row targets fit equal-cardinality groups; other groupings use
the stated positive base row masses. This is an analytic neighborhood
theorem, with specialized Lean verification pending.

The separate [three-row cyclic-neighborhood theorem](../../3xn/column_cluster_cyclic_neighborhood_convergence/REPORT.md)
now gives genuine joint open convergence regions with exactly three rows
and arbitrarily many columns. It uses the actual row-factor recurrence
and a clipped-inertia tail bound. All three independent full reviews of
the386-line proof and the final publication check pass. Nearby columns
and targets may vary independently; uniform individual column targets
fit equal-cardinality groups at the base. This is an analytic theorem
with a qualitative radius and specialized Lean verification pending.

The unconditional [paired-column family theorem](../../3x3/paired_column_synchronization_convergence/FORMAL_REPORT.md)
proves convergence from EVERY positive start for
`K=[[a,1,1],[1,a,1],[1,1,e]]`, with `a,e>0` and
`(|a-1|/(a+1))^2<=11/16`, including the entire interval `1/5<=a<=5`
and every `e>0`. Positive diagonal gauges are included. Its full proof
and the underlying arbitrary-row three-column sector criterion have all
six independent mathematical reviews and COMPLETE specialized Lean
verification. All final source/API gates and both independent complete
136-module empty-project-cache builds pass. Every one of the36 named
tops has exactly the standard three axioms; both full logs and all136
compiled objects are byte-identical. The original auxiliary, total,
positive factors, both margins and gauge/permutation clients are included.
The older eighteen-file analytic packet is preserved unchanged.

Two further [concrete sector clients](../three_column_sector_clients_convergence/REPORT.md)
have complete analytic proofs and all six independent reviews: reflected
rows with arbitrary row count, and two equal raw retentions at unequal
matching targets. Their coefficient conditions, actual targets and
explicit original factors are derived. Specialized Lean proofs of these
additional clients are pending; the generic formal theorem retains its
explicit all-input sector hypothesis.

A new [complete-mean entropy budget](../weighted_complete_mean_entropy_reserve/REPORT.md)
gives a finite whole-history actual column-KL sum and a squared-force
budget for the already closed positive weighted complete-mean family.
It retains matching original targets and every positive pair. All three
full mathematical reviews and the independent publication check pass.
This is an analytic quantitative companion with specialized Lean pending;
it does not replace the entropy of a general mixed-clock kernel.

A new [rank-free entry and work packet](../proximal_quiet_entry/REPORT.md)
gives a target-only energy threshold whose actual occurrence implies
whole convergence for any positive finite matrix. It also derives an
explicit current-position/velocity test and an exact general work law.
These analytic proofs have all nine independent reviews. They do not
prove that every history enters the threshold; the signed kinetic-work
term remains to be controlled.

A separate [bounded transport correction](../rank_free_force_radial_transport_correction/REPORT.md)
now controls the force-null part of that signed work on every actual
history of any positive finite kernel. Its cumulative sum is exactly
a bounded endpoint difference, using none of the positive losses.
All three full independent mathematical reviews and the final source
publication check pass. The remaining force-radial work still needs
an absorption bound. This is an analytic component result, with
specialized Lean verification pending and no new convergence claim.

The [six-force-cell theorem](../three_column_force_cell_work/REPORT.md)
now pays the full actual Jeffreys/conditional-information loss at every
step of EVERY positive m-by-3 kernel, under the same fixed energy branch
selected by the NEXT actual marginal's error signs. The selected energy
has an explicit remaining switching charge. An eventually fixed
admissible pattern gives whole original convergence, but pattern
stabilization and cumulative switch absorption are not proved. All three
full reviews and the independent publication check pass. This is an
analytic general work theorem, with specialized Lean pending.

The [reserve and crossing packet](../three_column_force_cell_reserve_and_crossing/REPORT.md)
has nine full independent mathematical review chains on three proofs.
It gives additional entropy damping inside admissible branches and
observed conditions for retaining an old branch through an ordered
crossing. The latter has its own velocity guard and retains all signed
edge terms. No global branch policy or cumulative switch bound is proved.
These analytic results have specialized Lean verification pending.

The separate [turning-vertex handover](../three_column_turning_vertex_handover/REPORT.md)
now pays an actual branch change together with its same damping under
an observed outgoing-coordinate test. The retained Jeffreys share is
greater than3/8 for all targets and15/32 for uniform targets, with the
full conditional loss retained. Positive switch work is allowed. All
three full mathematical reviews and the independent publication check
pass. Persistent positive outgoing coordinates, raw-order reversals and
a global selection policy remain open; specialized Lean is pending.

The [positive cyclic phase estimates](../../3x3/positive_cyclic_phase_payment/REPORT.md)
now construct a finite contact episode from an observed actual pair.
Its quiet branch gives whole convergence, and sufficiently overlapping
exits have strict net loss, including both interfaces. All seven proofs
have complete independent analytic review. Global contact entry, weak
exits and work over the entire repeated itinerary remain open. Their
specialized Lean proofs are pending. The separately published
[circulant tail bound](../../3x3/circulant_uniform_history_absorber/REPORT.md)
is uniform as the reverse cyclic coefficient tends to zero. Its
unequal-coefficient and nearby-target extension supplies the common
actual-tail box used by the new global neighborhood theorem above.

The last [exact three-label sufficient-inequality diagnostic](../../3x3/three_label_entropy_criterion/REPORT.md)
ended UNKNOWN at its memory limit. It proves neither the inequality nor
a convergence counterexample. No solver or numerical search is currently
running. All four agents remain active on proof work and verification.

The [finite three-label reductions](../../3x3/inverse_m_trace_reductions/REPORT.md)
have all six full independent reviews. They identify the exact inverse-M
clock domain and show that any strict finite entropy failure has an
interior stationary witness. The entropy sign and actual produced-prior
implication remain open; no new solver query follows from these results.

The separate [exact duality and local-reserve packet](../inverse_m_trace_duality/REPORT.md)
has nine full reviews and an independent publication check. It gives
quadratic and scalar certificates for the finite all-prior comparison,
and a strict local sign near uniform input for each fixed positive
symmetric PSD comparison matrix in at least three labels. The global
shared-entropy sign and actual entry remain open.

Following the user's **18:18 UTC** direction, this team focuses on
**2×n, 3×3, 3×n and m×3**, pursuing convergence proofs or
counterexamples within those families. Claude owns other smaller-shape
counterexample reductions and reports examples down to 5×4. The proposed
6×5 continuation was cancelled before production launch. This status
page distinguishes this team's completed Lean theorems from externally
maintained interval examples.

Every positive **m×2** matrix converges with a complete formal proof.
A new [matching chord-energy theorem](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md)
now proves that **every positive2×n matrix converges**,
for arbitrary positive equal-total marginals and every positive original
start. All independent full mathematical reviews pass on the final
eight-section proof5b53d553. It proves strict actual-step loss and
compact all-time convergence, including aperiodic histories. Its complete
specialized Lean theorem26a2170f now has all full source gates and two
independent canonical72-module empty-project-cache builds, passed
23:02:18 and23:03:15UTC. All85frozen files match; all20named tops
use exactly the standard three axioms. Positive factors and BOTH
original prescribed marginals are included. The user-authorized
README two-row entry and shape map are updated.

The earlier [balanced global theorem](../../2xn/balanced_logit_force_energy/REPORT.md)
already has its own complete43-module formal closure, with54frozen
files,16standard-axiom tops, full independent source reviews and two
independent empty-project-cache rebuilds passed21:48:30 and21:48:53UTC.
It covers every positive2×n input/start and column target when the
prescribed row masses are equal. That completed formal theorem is
distinct from the new unrestricted chord result.

A further [rank-two chord theorem](../rank_two_arc_reflection/CHORD_GLOBAL_REPORT.md)
now proves with complete analytic and Lean verification that **every strictly positive finite matrix
of rank at most two converges**, for arbitrary positive equal-total
targets and original positive starts. All three independent full
mathematical reviews pass on proofc769cd10. It derives the mixed-row
global diagonal-correlation bound and completes both original marginals.
Its independent exact/source/replay gates pass. The specialized
mixed-row 89-module theorem has all full source gates and two independent
whole builds from empty project caches, completed 23:38:36 and 23:41:45 UTC.
All 100 frozen files and 85 prior two-row references match, and all 20 named
tops use exactly the standard three axioms. Ordinary rank at most two
derives the positive factorization within the final theorem; no scalar
limit or energy-budget premise remains.
This covers the entire rank-two part of3×3,3×n andm×3. Their remaining
general convergence question is the **rank-three case**, which is open.
The new [rank-two neighborhood theorem](../rank_two_neighborhood_convergence/REPORT.md)
now gives a joint open region of all-positive-pairs and original-start
convergence around EVERY positive ordinary-rank-at-most-two base and
positive target pair. All three full analytic reviews pass. It includes
genuine rank-three perturbations, arbitrary positive starts and both
original marginals. Compact entry/target bounds give a uniform qualitative
Frobenius/smallest-singular-value threshold. The actual openness,
qualitative coordinate-norm radius and compact-family tube now have
complete specialized Lean verification: all 29 new source bodies/2,530
lines and 132 frozen files pass independent full reviews; both whole
123-module builds from empty project caches pass, completed 01:39:39
and 01:41:21 UTC. All 16 named tops use exactly the standard three
axioms, and every dynamical/local premise is derived. The explicit
Frobenius/singular-value specializations remain separate analytic
corollaries. No numerical radius or unrestricted rank-three theorem
is supplied.
An [explicit3×3 calibration box](../finite_iterate_convergence_certificate/REPORT.md)
now has an independently replayed exact interval entry certificate:
K0+diag(d), ALL independent0<=d_i<=2^-20, every positive original start
and BOTH uniform original marginals C/3. One128-bit ENTIRE-box trace and
one independent unrounded-Fraction replay check all113 state boxes/112
links/all16 reference vertices per link and exact local-basin inequalities,
with safe114-step global entry. Full source/math/failure-control/replay
gates pass; production trace-to-Lean binding is pending. The separate
[analytic2^-24 theorem](../finite_iterate_convergence_certificate/TERMINAL_ENTRY_REPORT.md)
now has complete Lean verification:20new2253-line bodies/153files, all
source gates and two independent whole142-module clean builds, completed
03:09:49 and03:11:46UTC, with all14tops EXACT standard-three axioms.
Every original entry/local premise and both original margins are derived. This makes
part of the qualitative neighborhood result explicit; arbitrary positive
rank-three convergence remains open.

The new [globalnear-diagonal3×3 theorem](../../3x3/global_near_diagonal_convergence/REPORT.md)
now has a COMPLETE analytic proof and all three full mathematical reviews.
For any SIXFIXEDpositivea_ij, EVERY0<epsilon<epsilon0 gives convergence of
Kii=1,Kij=epsilon*a_ij from ALLpositiveoriginalstarts, BOTHuniformoriginal
C/3 margins and positive factors of the SAMEK. It includes nonsymmetric
full-rank unbounded-contrast inputs. Actual all-step switched work and
finite-block force detection DISCHARGE every entry/budget/future-velocity
premise. A reviewed companion gives a finite symbolic threshold; it has
not been evaluated numerically. Its shorter pointwise input criterion
now has complete specialized Lean verification as described below. The
family-wide formal epsilon0/nonvacuity corollary remains pending. This
does not settle arbitrary positive3×3/3×n/m×3 convergence.

The [explicit delayed-trace criterion](../../3x3/diagonal_trace_convergence/REPORT.md)
now has complete Lean verification for arbitrary positive original H,
every positive original auxiliary and any common total C>0 with BOTH
uniform C/3 margins. Only the displayed finite coefficient test on
rowNormalized(H) is assumed; all physical energy, entry, work and limit
premises are derived. All three independent full36-body reviews and
both complete62-module canonical empty-project-cache builds pass,
completed05:04:52 and05:08:07UTC. All68frozenfiles and20EXACTStd3tops
match; both150-report logs and ALL62objects are byte-identical. The
final top retains SAME-H positive factors and BOTH margins. The
stronger quadratic companion remains analytically reviewed, with its
specialized Lean verification pending. No numerical radius was evaluated.

The ENTIRE [symmetric complementary3×3 family](../../3x3/symmetric_complement_convergence/REPORT.md)
K=J-aI,0<=a<1, now has complete analytic AND Lean all-positive-pair
and original-start convergence proofs, with all three independent
full mathematical reviews on proof52b6b36b/eightsections374lines. The
five-produced-state argument derives one pair of nearby coordinates;
a single norm contracts that SAME pair forever, even through later
largest-label changes. A compact actual limit-set argument transfers
the derived scalar-axis convergence to honest entry into the full
local basin. Every dynamical premise is discharged. The same original
matrix limit is C*K/[3(3-a)] with positive factors and BOTH uniform
C/3 margins, anyC>0. All0<a<1 members have rank three and contrast is
unbounded. The analytic theorem directly includes the nonnegative
boundarya1 as well. Its16-file proof/gate manifest is frozen c236e12e.
The complete formal theorem covers strictly positive0<=a<1;
the nonnegative boundary remains analytic only. General positive
3×3/3×n/m×3 remains open. No numerical experiment, period search
or README change established this theorem.

The complete before-code mathematical and installed-API route for this
family passed all three independent reviews at06:23UTC. The complete
Lean implementation and all three final full17-body/2007-line
source/API/semantic gates have passed. The frozen141-file package
08a6001f has134 modules,200 actual local import edges and21 named
tops. BOTH independent whole canonical builds from empty project
caches passed, completed07:03:53 and07:05:18UTC. Final reconciliation
closed07:07:21UTC: all141 main and both private-copy pins,134 ordered
zero exits/nonempty objects and EVERY364 raw axiom record (362unique)
are checked. All21 tops use EXACTLY the standard three axioms; the
two repeated old chord-comparison reports are identical. The two
full logs AND ALL134 compiled objects are byte-identical. The final
original theorem derives SAME-input positive factors and BOTH margins,
without any supplied dynamical premise.

A new [three-block lift theorem](../three_block_symmetric_complement_convergence/FORMAL_REPORT.md)
extends the certified result to structured positive rank-three3×n and
m×3 families. It covers arbitrary positive row/column gauges and
individual target masses whose three block totals are each C/3.
All three independent full mathematical reviews passed. The actual
group recurrence starts only after two produced outputs; the proof
derives those outputs from every positive original start and retains
BOTH original individual target marginals. Uniform individual targets
require three equal-size blocks on each side. Its full formal package
8aef531f now has all three full7-body/685-line source/API/semantic
gates and TWO independent complete157-module empty-project-cache
builds, completed08:22:13 and08:23:07UTC. Every183 main/BOTHprivate
pin,157 ordered zero exits/nonempty objects and all418 raw axiom
records (416unique) were reconciled; all25 tops use EXACT standard
three axioms. Both whole logs AND ALL157 objects are byte-identical.
All718 listed old references plus79 additional provenance pins remain
held. Arbitrary rank-three inputs remain outside this theorem.

The new [all-dimensional J+bI theorem](../diagonal_dominant_symmetric_convergence/FORMAL_REPORT.md)
has a complete analytic proof with all three full mathematical and
SAME-original reviews. For every finite N,b>=0, BOTH original uniform
targets C/N at ANY C>0 and every positive auxiliary, it proves the
explicit limit C*K/[N(N+b)], positive factors and both margins.
Every positive cumulative pair and exact positive row/column gauge
copies are covered. A finite dimension-independent trace-versus-entropy
inequality pays the actual delayed trace at EVERY step; its positive
compact tail gives WHOLE convergence without a supplied work, local
entry or velocity premise. This closes the ENTIRE positive s=t edge
of the3×3 circulant family, including unbounded contrast. The16-file
analytic packet f519435d pins both complete proofs and all reviews.
Its specialized Lean client is now COMPLETE in the shared weighted
closure below. Interior chiral and arbitrary positive semidefinite
matrices are not covered.

The [weighted extension](../weighted_diagonal_dominant_convergence/FORMAL_REPORT.md)
now has all three full independent mathematical/actual-history reviews
on proof3b79d194, six sections281lines. In every finite dimension,
H_ij=c_j+b*delta_ij with ANY positive probability c and b>=0 converges
from EVERY positive original start at BOTH original margins C*c,
anyC>0. The explicit limit is C*c_i*H_ij/(1+b), with positive factors
of SAME H and both original margins. The fixed target weights, literal
Htranspose/c*wtilde and actual marginal ratio mu/c are retained in the
strict weighted loss. Exact gauges and J+diag(beta_i) at the matching
c_i proportional to1/beta_i follow. The13-file analytic packetdd6d79e2
and earlier16-file uniform packet remain frozen. The specialized
formal closure is now COMPLETE: manifestb1c25102 pins17new bodies,
1,915lines,41files,28custom modules,34actual edges and45namedtops.
All full independent source/API/math gates and BOTH whole canonical
empty-project-cache builds passed, completed09:36:40 and09:41:04UTC.
Both actual private ledgers, all67raw/67unique allowed axiom reports
and all45EXACT standard-three-axiom tops were independently reconciled.
Both whole logs AND ALL28objects are byte-identical. All1,009 prior
references and the README remain unchanged. Arbitrary independent
targets and the general positive three-row/column question remain open.

The [weighted diagonal-complement theorem](../weighted_diagonal_complement_convergence/FORMAL_REPORT.md)
now supplies the opposite parameter direction in EVERY finite dimension:
H_ij=c_j-a*delta_ij,positiveprobabilityc,0<=a<min c_i,BOTHoriginalCc,
everypositiveauxiliary and ALLpositivecumulativepairs. All three FULL
independent reviews pass on db3106d2,eight sections338lines; its14-file
analytic packetcf04bf26 is frozen. A universal chosen-pair envelope and
an all-but-one4/3 output cluster give one permanently synchronized pair.
Exact equal-pair merging preserves SAMEa and adds the target weights;
dimension induction, compactness and a derived basin prove WHOLE-time
convergence. Explicit SAME-original factors/BOTH margins, positive gauges,
full rank for a>0 and matching heterogeneous depletion/uniform clients
are included. The specialized Lean certification is now COMPLETE:
all20new bodies/1,936lines and166frozen files have all full independent
source/API/math gates. BOTH unchanged canonical154-module builds from
empty project caches passed, completed10:41:21 and10:43:43UTC. Final
reconciliation closed10:44:31UTC and independently checks BOTH actual
private compiler ledgers, all166main/BOTHprivate pins,154orderedzero
exits/nonemptyobjects and every425raw/423uniqueallowedaxiomreport.
All47namedtops use EXACT standard-three axioms; BOTH full logs ANDALL154
objects are byte-identical. All1,064older references and README held.
The complete signed client therefore covers every positive c_j+b*delta_ij,
c_i+b>0, at matching targets, including exact positive gauges. Literal
uniform J+beta I is covered for EVERY beta>-1 in EVERY finite dimension,
at BOTH original uniform targets C/N. Arbitrary positive kernels and
independent target vectors remain outside this theorem.

The [heterogeneous delayed-storage obstruction](../heterogeneous_delayed_storage_increase/REPORT.md)
has all three full analytic/actual-history reviews and frozen19-file
packet203ca5bb. Its genuine canonical-produced prior and exact positive
Q0/Q1 seeds give a strict actual one-step storage increase for all
sufficiently large M, without selecting or evaluating any finite M.
Public byte-identical prerequisites are separately preserved. This
retires ONE pointwise energy sign on its true prior domain, not
convergence or a cumulative-work route; no nonconvergence is asserted.

The new [joint-neighborhood corollary](../symmetric_complement_neighborhood_convergence/REPORT.md)
has all three full mathematical reviews on proof74251d4c/five
sections217lines. Every positive complementary or three-block base
has an ambient open convergence neighborhood in ORIGINAL matrix and
target coordinates. Nearby data may break symmetry, blocks and the
base block-mass conditions. At equal original totals, EVERY positive
original auxiliary yields SAME-input positive scaling convergence
with BOTH individual prescribed margins. No numerical radius,
nonnegative-boundary neighborhood or unrestricted rank-three theorem
is supplied. Its3×3 portion now has
[complete formal verification](../symmetric_complement_neighborhood_convergence/FORMAL_REPORT.md):
three new bodies207lines,142 modules153files215actualedges/seven named
tops. All three full source/API/semantic gates and BOTH independent
whole canonical empty-project-cache builds passed, completed07:35:23
and07:37:00UTC. Final reconciliation closed07:38:17UTC: every380 raw
axiom record (378unique) is checked, all seven tops use EXACTLY the
standard three axioms, and BOTH logs AND ALL142 objects are byte-identical.
The final original theorem retains SAME nearby H/v and BOTH individual
targets at THEIR arbitrary nearby equal total, with no supplied base
limit, local basin, entry, rank, work or future-tail field. The13-file
analytic packet remains frozen. Its rectangular block-lift portion now
also has complete formal closure in the separate157-module package
8aef531f above, including ambient nearby matrices and nonuniform
equal-total targets that break every block symmetry.

The [acyclic three-state boundary theorem](../../3x3/directed_path_boundary_convergence/REPORT.md)
also has complete analytic verification: every nonnegative3×3 matrix
with positive diagonal and acyclic off-diagonal support converges
from EVERY positive original auxiliary to(C/3)I at both uniformC/3
targets, anyC>0. All nine full independent mathematical/SAME-original
reviews passed on the303-line path proof, corrected219-line acyclic
extension and108-line finite-impulse corollary. The actual switched
storage has a genuinely SUMMABLE allowance, with exact next-edge
memory and both produced wall domains derived. The24-file analytic
manifest6e58d9fd retains the explicit correction of residual weighted
edge coordinates. This is a structural-zero boundary result, with
no finite positive factors, positive cyclic transfer or specialized
Lean claim. The general positive three-row/column problem stays open.

The [exact dual-column entropy energy](../../3x3/entropic_column_energy_increase/REPORT.md)
is now known to increase on an actual canonical positive full-rank3×3
history. All three full independent mathematical reviews pass on the
five-section proof62eb03cb. It retains the SAME rational kernel and
auxiliary through four original steps; third-to-fourth energy gain is
greater than1/12294 for every sufficiently large integer parameter.
The rational boundary-KL lemma, rather than a numerical limit, pays
the vanishing previous kinetic. This refutes the unrestricted pointwise
C_n<=KL step payment. The cumulative endpoint-budget target, the distinct
arithmetic inverse-barrier energy and actual convergence remain open.
No finite parameter or floating-point energy was evaluated.

A new [physical log-mean reserve](../logmean_conditional_reserve/REPORT.md)
also has all three full mathematical reviews on proof0ec19bb9.
The actual merging defect bounds conditional Hellinger distance from
below with an explicit log-mean coefficient, and conditional Jeffreys
divergence from above. Keeping this positive diagonal term strengthens
the SAME actual finite-pair firmness. The endpoint metric still changes
and the right side is extrapolated; no cumulative payment or convergence
is inferred. Both new results are analytically reviewed, with specialized
Lean verification not claimed. All closed formal packages remain held.

The distinct [fixed-target quadratic energy](../../3x3/fixed_target_quadratic_energy_increase/REPORT.md)
also fails pointwise decrease on a SAME-original canonical positive3×3
history. All three full independent reviews pass on the six-section
241-line proof786a6cf8. Its third-to-fourth original-output gain divided
by log U tends to the exact positive constant
2/3-(4/9)log(4099/1024). Every fixed member of that complementary family
nevertheless converges. This rejects pointwise decrease of this precise
quadratic energy while leaving compensated cumulative work possible.
The reviewed [whole-history density theorem](../two_reversible_row_metrics/WHOLE_HISTORY_WORK_DENSITY_REPORT.md)
shows that every nonconvergent positive history would require strictly
positive lower average work; a contrary average estimate is still open.

A separate [actual chiral-force calculation](../../3x3/circulant_cycle_convergence/CHIRAL_FORCE_FOCUS_REPORT.md)
has all three full mathematical reviews on final proof78a33e54, seven
sections370lines. The genuine local force has no regular positive C²
scalar integrating factor. Its auxiliary rotated focus is not a BDRS
orbit; the explicit rational example itself converges by a complete
all-shape overlap argument. The initial two-row676/25 citation was
rejected before use and corrected with the archived history retained.
Neither analytic result supplies a nonconvergence example or an
unrestricted3×3/3×n/m×3 theorem; their specialized Lean proofs remain
separate work.

The [extension report](../../2xn/two_column_extension_request/REPORT.md)
explains why transposing the two-column argument changes the history.
The new balanced theorem instead proves strict descent of a direct
logit-force potential plus raw-log kinetic energy. Its constrained
minimum is located by an elementary logarithmic bound; an exact
probability variance then closes the all-displacement inequality.
Compactness and the literal cumulative factors complete convergence.
No maximum-period or vanishing-forcing hypothesis is needed.

A separate complete, independently rebuilt [global two-row convergence theorem](../../2xn/quadratic_crossratio_convergence/REPORT.md)
covers every positive matrix with largest cross-ratio **at most 676/25
= 27.04**, arbitrary positive equal-total marginals and every positive
original start. A fixed quadratic form contracts the actual scalar
log-history pair globally by the energy factor 99/100. All three full
analytic reviews, two independent exact algebra implementations and
physical derivative controls pass. Two independent full 24-module
empty-cache Lean rebuilds passed **19:07:52** and **19:07:57 UTC**,
matching all 31 frozen files and ten final theorem reports. This is
an actual all-start convergence theorem on its stated contrast class;
the broader chord theorem above has its own complete formal verification.

Claude's [eventually one-sided convergence lemma](../../2xn/one_sided_orbit_convergence/REPORT.md)
is fully formal for the same original input/start, with positive limit
factors and both prescribed marginals. The new
[actual output comparison](../../2xn/threshold_jump_energy/OUTPUT_REPORT.md)
also has a complete 23-module formal closure: Agent3's full cold replay
passed **18:20:05 UTC**; root's explicit union of 21 independently verified
dependencies and two fresh leaves passed **18:21:23 UTC**. It proves that
vanishing actual scalar velocity implies vanishing actual output forcing.
A direct [compact-image energy target](../../2xn/output_energy_image_descent/REPORT.md)
was tested and refuted by an exact positive2×5 example: the same output
energy rises by more than1/6 after a valid prior update. The no-quadrature
proof and independent exact replay prevent importing pointwise descent
into the global argument. These earlier tools alone do not prove
unconditional velocity decay. Complete analytic energy,
conditional-information, paid-turn and opposite-transition inequalities
now isolate the persistent-crossing branch-work gap. None alone closes it.

A new complete analytic [global arc-reflection theorem](../../2xn/global_arc_reflection/REPORT.md)
now supplies finite-step input attenuation for every two-row model. Its
same-kernel extended column curve has a global arc domain; an exact
moment match and covariance sum-of-squares prove the effective reflection
is nonexpansive, strictly away from equal states with at least three
ratio classes. All three independent analytic reviews and exact source
checks pass. This strengthens the earlier local cubic calculation but
does not itself settle diagonal/metric coupling. Its supporting
correlation and old implicit outward/crossing-work laws now have a
complete56-module formal closure, with67frozen files and independent
empty-cache rebuilds passed22:25:35 and22:29:35UTC. The old implicit
arc energy has a certified inward increase; the new global chord proof
changes both its potential and kinetic. No convergence is inferred
from input attenuation alone.

A new complete analytic [all-start convergence theorem](../../2x3/arc_minimum_convergence/REPORT.md)
now covers the balanced reciprocal genuine three-class family
`k=(1/M,1,M), c=(1,eta,1)/(2+eta)` for every real M>1,eta>0,
and a larger arc-minimum-aligned class. Cross-ratios M² are unbounded.
All three full mathematical reviews and independent exact controls pass;
the complete SAME-original44-module Lean proof has passed two independent
empty-cache builds at21:13:28 and21:14:59UTC, with all50frozen files
matching and full independent source reviews. This is actual
convergence for every positive start in its stated family, with both
marginals and positive limit factors, not an individual period exclusion.
The literal anti-period-eight input has now been matched byte for byte
with its pinned builder and the all-start theorem's physical family,
including the reciprocal change of mass convention and the same original
column-gauged input/start. After complete formal/applicability gates,
that query was mathematically superseded and its owner consumed an
actual exit130; no final child-by-child completion receipt or solver
UNSAT verdict is asserted. The unrestricted chord result above is a
separate new theorem; no restricted-class README entry is made.

The complete analytic [speed-transport extension](../../2xn/arc_speed_transport_convergence/REPORT.md)
gives explicit arbitrary-width endpoint-mass criteria and a genuine open
off-anchor three-class convergence neighborhood. These include unbounded
contrast and every positive original start. Root's independent exact
replay passed **20:23:05 UTC**, with all four frozen files matching.
The inequalities are sufficient; the remaining general task is to pay
localized negative implicit-potential curvature with the same actual
reflection loss if that older energy is retained. The new chord theorem
uses a different matching force and kinetic instead.

The complete analytic [rank-two 3×3 family theorem](../../3x3/symmetric_rank_two_convergence/REPORT.md)
proves all-positive-original-start convergence of the uniform-marginal
family `[[1,a,M],[a,a,a],[M,a,1]]`, `a=(M+1)/2`, for every real M>1.
Its rank is exactly two, its contrast is M² and its matrix limit is
`K_M/(9a)`. The [mixed-row extension](../rank_two_arc_reflection/CONVERGENCE_REPORT.md)
retains the actual response and all original cumulative factors. Full
analytic/source reviews and two exact controls pass; root's replay
finished **20:20:59 UTC**, and all nine frozen files match.
Specialized Lean is separate. No all-rank-two or general rank-three
convergence theorem is inferred from this family.


The [full-rank perturbation theorem](../../3x3/symmetric_rank_three_convergence/REPORT.md)
now gives each M>1 a qualitative positive epsilon interval of
all-start convergence for `K_M+epsilon*I`, with exact rank three,
uniform marginals and unbounded contrast. The source rank-two family
attracts every normalized pair; a common absorbing compact and a
common full4D local contraction ball give uniform finite entry, which
persists under a small perturbation. All three full analytic reviews
pass. The [symbolic addendum](../../3x3/symmetric_rank_three_convergence/SYMBOLIC_ADDENDUM.md)
records sixteen exact actual-Jacobian/common-norm identities and an
independent replay. No effective epsilon or specialized Lean theorem
is asserted. This remains a sufficient class within the general goal.

The human's period-bound concern directs the main effort: there is no
proved maximum period, and finite exclusions cannot prove convergence
or eliminate aperiodic failure. Direct global contraction, energy and
compact trapping arguments are now the priority. The following period
result is a supporting completed lemma, with no further period series.

The new [universal two-row period-six exclusion](../../2xn/no_period_six/REPORT.md)
has a complete independently rebuilt **28-module, 39-file Lean proof**.
The root empty-cache run passed **18:56:23 UTC**, and Agent3's separate
empty-cache run passed **18:56:04 UTC**. Every nonconstant positive
physical scalar six-word, projective six-profile and actual matrix tail
of period six is excluded, for arbitrary positive row and column masses
and repeated phases. The temporal proof changes to the genuinely
different physical row-dual model where needed; it assumes no single-map
reciprocal symmetry or auxiliary periodicity. These period-two through
period-six exclusions alone do not address higher periods or aperiodic
failure. No solver UNSAT verdict follows automatically.


For three rows or columns, the [actual row-pair derivative](../two_reversible_row_metrics/REPORT.md)
contains two positive reversible stochastic factors with different
reversible metrics. Its intrinsic rank-three pair state has dimension
four. The finite-difference and common-metric assumptions needed to
transfer a planar proof are not automatic; no global three-row theorem
is asserted. Three-column low-degree scalar-defect structure and explicit
local-basin/finite-cover routes are also being investigated.

The [four-hour36-worker search](../uninterrupted_smt_campaign/COMPLETION_REPORT.md)
is now complete, with all36workers terminal at **20:32:23 UTC** and
owned controller92804consumed with exit0. Eighteen final calls returned
explicit timeout UNKNOWN; eighteen were terminated by the controller
at its shared budget without a solver answer. Sixty fresh attempts
include24explicit out-of-memory retries, each with one check. No SAT
or UNSAT indication occurred. The [per-attempt audit](../uninterrupted_smt_campaign/COMPLETION_AUDIT.json)
checks all frozen source and original input hashes. This finite unresolved
search gives no convergence conclusion. The distinct reciprocal
anti-eight worker was subsequently mathematically superseded after its
complete formal/applicability gates; its owner consumed actual exit130.
No final per-child completion receipt or solver UNSAT is claimed, and
no replacement period series is launched here.

The balanced raw-log force inequality is now closed at ALL real
displacements by the new theorem above. For unequal row targets the
[directed work law](../../../proofs/2xn/unequal_row_directed_work/PROOF.md)
proves descent for every jump with log(rho) times displacement<=0.
An [exact analytic all-pair guard](../../../proofs/2xn/unequal_logit_force_energy_obstruction/PROOF.md)
shows energy increase>1/5 in the other direction, at a valid positive
original initialization that has no positive scalar predecessor.
Thus an energy estimate on the actual later pair image is a precise
remaining target, with no claim that compatibility restores descent.
No image-depth or period series is proposed.

For full-column-rank three-column data the [entropic dual work law](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_COLUMN_WORK.md)
and its [actual conditional-information interpretation](../../../proofs/general/two_reversible_row_metrics/ENTROPIC_CONDITIONAL_INFORMATION.md)
isolate the remaining cumulative curvature budget. Its automatic
Euclidean inverse-potential shortcut is ruled out by a fixed physical
noncommutator; an adapted metric or work estimate remains possible.
The same-kernel general work bounds are unproved. The original
unrestricted3x3/3xn/mx3 objectives remain active; the unrestricted2xn
objective is settled by the completed chord theorem above. The new
physical dual-energy increase rules out pointwise descent of that
specific E, while preserving its stated cumulative work target.

This team's complete small failing point theorem remains the weighted
[7×5 example](../../7x5/compact_state_six_cycle/REPORT.md), independently
rebuilt at **17:52:05 UTC**. The
[17:53 README receipt](../../7x5/compact_state_six_cycle/README_UPDATE_CHECK.json)
records exactly our requested example and shape-map edit at that time.
The shared README was subsequently updated externally with the 5×4
interval example at **18:40 UTC**; those edits are preserved. This team
has made no further README change. A new convergence entry remains
reserved for the user's requested full universal 2×n proof.

## Fully formal results, independently rebuilt in this continuation

| Result | Scope | Evidence |
| --- | --- | --- |
| Unrestricted global two-row convergence | Every positive2×n matrix, arbitrary finite nonempty column count, positive equal-total target marginals and original start; both ORIGINAL margins and positive factors, all periodic/aperiodic histories | [Complete72-module theorem, all85pins and two independent cold rebuilds](../../2xn/global_arc_reflection/CHORD_GLOBAL_REPORT.md) |
| Balanced-target global two-row convergence | Every positive2×n matrix, arbitrary finite column count, positive column targets and original start; equal prescribed row masses; both original marginals and positive factors | [Complete43-module theorem, all54pins and two independent cold rebuilds](../../2xn/balanced_logit_force_energy/REPORT.md) |
| Two-row global contrast convergence | Every positive2×n matrix with largest cross-ratio<=676/25, arbitrary positive equal-total marginals and every positive start; positive limiting factors/both marginals, scalar log-energy factor(99/100)^n | [Complete24-module theorem and two independent cold rebuilds](../../2xn/quadratic_crossratio_convergence/REPORT.md) |
| Universal two-row period-six exclusion | Every positive finite-column two-row physical model; any nonconstant scalar/projective six-profile or original six-periodic matrix tail, including time zero, is excluded | [Complete28-module Lean proof and two independent cold rebuilds](../../2xn/no_period_six/REPORT.md) |
| Two-column convergence | Every positive m×2 matrix; all positive equal-total marginals and initializations | [Complete Lean theorem](../../../lean/mx2/implicit_energy_extension/VERIFICATION.md) |
| At most two proportional column classes | Arbitrary positive sizes, equal-total marginals and starts; includes the one-column/rank-one case | [Complete Lean theorem](../../../lean/mxn/two_column_directions/VERIFICATION.md) |
| Marginal-weighted row-overlap convergence | All shapes with positive row-pair spread bounds B and sum_i r_i/(sum_l r_l B_li)>2/3; arbitrary positive c and starts | [Complete Lean theorem](../../../lean/general/marginal_overlap_convergence/VERIFICATION.md) |
| Combined row/column overlap | All shapes with `(1-Theta_r)*(1-Theta_c)<1/3`; all positive starts, exact marginals | [Complete Lean theorem](../../../lean/general/column_overlap_convergence/VERIFICATION.md) |
| Hybrid marginal/cross-ratio convergence | Every positive original start when min(1−Theta_c,chi)min(1−Theta_r,chi)<1/3; actual matrix limit with positive factors/both marginals, plus exact strict-improvement3×3 example | [Complete formal criterion and independent cold19-module replay](../hybrid_overlap_convergence/REPORT.md) |
| Real-parameter hybrid3×3 family | Every real L≥4,T≥4L²(L−2)/(L+1), K=[[1,1,1],[L,1,1],[1,L,1]], c=(1,1,T)/(T+2), EVERY positive probability r and positive start; actual Tendsto/positive factors/both marginals | [Separate full formal client and independent18+3 dependency check](../../3x3/hybrid_column_dominant_family/REPORT.md) |
| Full-rank 3×3 family | M=[[1,1,1],[L,1,1],[1,L,1]], L≥5, r=(L²−2,1,1)/L², every positive probability c and positive start; unbounded cross-ratios | [Family theorem](../../../lean/3x3/dominant_row_family/VERIFICATION.md) |
| Positive 7×5 failure | Positive actual input/start, fixed rational positive probability r and weighted c, six distinct actual matrix phases, least-six tail and nonconvergence; rank/row structure checked separately | [Complete unconditional Lean theorem and independent cold31 rebuild](../../7x5/compact_state_six_cycle/REPORT.md) |
| Column-dominant full-rank 3×3 family | Same M_L, L≥3, c=(1,1,L^4−2)/L^4, every positive probability r and positive start | [Family and combined-only example](../../../lean/3x3/column_dominant_family/VERIFICATION.md) |
| Positive 7×6 failure | Positive actual input/start, fixed rational probability row marginals, uniform c6, six distinct actual phases, least-six nonconvergent tail; separate same-root rank-six/seven-distinct-row theorem | [Complete unconditional Lean theorem, cold rebuild and all optional extensions](../../7x6/compact_state_six_cycle/REPORT.md) |
| Positive 8×6 failure | Positive actual input/start, fixed rational probability row marginals, uniform c6, six distinct phases, least tail period six and nonconvergence; same-root rank six and eight distinct rows in a separate formal leaf | [Complete point theorem, fresh independent rebuild and structure extension](../../8x6/compact_state_six_cycle/REPORT.md) |
| Positive 9×6 and 10×6 failures | Separate compact roots with the same positive valid-start/least-six scope; full rank and distinct rows; all larger row lifts may repeat directions | [Nine-row theorem and checks](../../9x6/compact_state_six_cycle/REPORT.md), [ten-row theorem and checks](../../10x6/compact_state_six_cycle/REPORT.md) |
| Positive 8×5, 9×5, 10×5 and 11×5 failure | Separate compact models with positive actual input/start, fixed rational probability row marginals, uniform c5, six distinct phases and least-six nonconvergence; same-root rank five and all rows distinct | [Eight-row theorem and checks](../../8x5/compact_state_six_cycle/REPORT.md), [nine-row checks](../../9x5/compact_state_six_cycle/REPORT.md), [ten-row checks](../../10x5/compact_state_six_cycle/REPORT.md), [eleven-row checks](../../11x5/compact_state_six_cycle/REPORT.md) |
| Positive 12×5 failure and larger row lifts | Compact positive actual input/start, fixed rational probability row marginals, uniform c5, least-six nonconvergent actual tail; same-root rank five and twelve distinct rows; every m≥12 at five columns by row copies | [Complete base theorem](../../../proofs/12x5/compact_state_six_cycle/VERIFICATION.md), [fresh base and extension checks](../../12x5/compact_state_six_cycle/REPORT.md) |
| Positive 12×6 failure | Compact real root, positive probability marginals, valid rational auxiliary start, six distinct actual matrix phases and all 12 actual rows nonproportional | [Complete unconditional Lean theorem and fresh independent rebuild](../../12x6/seed_parameter_six_cycle/REPORT.md) |
| Every row count at least seven | Every literal m×6 with m≥7; positive probability row marginals/start, uniform six column marginals, exact least-six tail and nonconvergence; larger subdivisions may duplicate rows | [Complete formal family and independent extension check](../../7x6/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json) |
| Larger ambient shapes | Every m≥8,n≥5 and every m≥7,n≥6, with suitable positive probability marginals and valid starts; least-six actual tails; row/column copies may repeat directions | [Eight-row five-column ambient extension](../../8x5/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json), [seven-row ambient extension](../../7x6/compact_state_six_cycle/ROOT_AMBIENT_REBUILD.json) |
| Positive 18×6 failure | Positive real input and probability marginals, valid original start, exact six distinct matrix phases, all 18 actual rows nonproportional | [Complete unconditional Lean theorem and independent full rebuild](../../18x6/seed_parameter_six_cycle/REPORT.md) |
| Counterexamples at 30/42/44/48 rows | Separate compact real-root models, positive probability marginals and valid starts, six distinct actual phases, all actual rows nonproportional | [All four complete Lean proofs and independent full rebuilds](../../mx6/targeted_shape_search/REPORT.md) |
| Every larger row count | Every m≥18; positive probability marginals and original start, exact least-six tail and nonconvergence; larger lifts may duplicate rows | [Complete formal family](../../../lean/18x6/seed_parameter_six_cycle/Lift18.lean) |
| Positive 24×6 failure | Explicit integer input, positive probability marginals and positive start; perpetual six-cycle | [SAT, exact interval and Lean report](../../24x6/rotating_six_cycle/REPORT.md) |
| Improved cross-ratio failure | Separate positive 24×6 six-cycle with largest ratio exactly 2^64 | [Independent exact and full Lean certificate](../../24x6/reduced_crossratio_six_cycle/REPORT.md) |
| Integer counterexamples with every row distinct | Every literal m×6 shape m≥24; positive Nat input, rational probability row marginals and fixed rational start, exact least-six actual tail/nonconvergence, all rows nonproportional and largest cross-ratio exactly2^64; formal ebar variant | [Full theorem and independent fresh rebuild](../../mx6/rational_two_moment_extensions/REPORT.md) |
| Arbitrary larger row counts | Every integer m≥24, including 30/42/44/48; exact rational lifts of the frozen 24-row failure, six distinct phases | [Complete formal family](../../../proofs/mx6/row_splitting_lift/VERIFICATION.md) |
| Literal auxiliary KL gain and cycle multiplier | Every actual original iteration with positive equal-total marginals has nonnegative weighted log-auxiliary gain, with exact equality criterion; actual nonconstant finite cycles have positive multiplier product greater than one | [Exact formal scope](../auxiliary_log_drift/REPORT.md), [independent cold15-module replay](../auxiliary_log_drift/ROOT_ELEMENTARY_REBUILD.json), [exact literal cycle-scalar extension](../auxiliary_log_drift/ROOT_SCALAR_REBUILD.json) |
| Quantitative seven-row auxiliary growth | Same positive original7×6 M/start has least-six nonconvergent matrix tail and literal auxiliary v_after(n+6)=Lambda*v_after(n) for every n≥0, every coordinate, with Lambda>2^22 | [Complete formal scope and peer audits](../../7x6/phase_advance_structure/AUXILIARY_GAIN.md), [independent root dependency/added-module check](../../7x6/phase_advance_structure/ROOT_GAIN_REBUILD.json) |
| No projective two- or three-cycles | Every positive shape and positive marginals; arbitrary projective gauge scalars | [Period 2](../../../lean/general/no_period_two/VERIFICATION.md), [period 3](../../../lean/general/no_period_three/VERIFICATION.md) |
| Six-phase column-orbit necessity | Actual permutation profiles under P^6=identity, arbitrary positive phase scalars and rows, equal c only on literal two-cycles; nonconstant profile needs a six-point column orbit; includes five-column 3+2 exclusion | [Full Lean scope and independent rebuild](../six_cycle_column_necessity/REPORT.md) |
| Rotating six-column rank factorization | Arbitrary positive kernel and marginals, independent phase gauges; rank(circ(1/q))≤rank(K)≤number of rows, no covariance or recurrence assumption beyond actual phase data | [Full factorization and fresh independent rebuild](../../6columns/rotating_gradient_rank/ROOT_RANK_REBUILD.json) |
| Arbitrary phase-image rank factorization | Arbitrary positive phase data and independent gauges; reciprocal phase rank is at most kernel rank and row count, with oversized minors zero; no permutation or covariance assumption | [Complete general theorem and fresh independent rebuild](../../mxn/periodic_gradient_rank/ROOT_REBUILD.json) |
| Primitive sixth-harmonic necessity | Half-turn-invariant positive column masses, arbitrary positive rows and independent opposite-phase gauges; a full six-rotation profile has E²+F²>0 | [Complete Lean baseline and fresh independent rebuild](../../6columns/rotating_gradient_rank/ROOT_PRIMITIVE_REBUILD.json) |
| Opposite-order necessity | Under half-turn-invariant positive column masses and independent opposite-phase gauges, non-halfturn profiles require both strict signs among (q3−q0,q1−q4,q5−q2); includes the zero-pairing boundary and quantitative primitive bound | [Full actual-phase proof](../../../proofs/6columns/rotating_gradient_rank/ORDER_VERIFICATION.md), [independent fresh rebuild](../../6columns/rotating_gradient_rank/ROOT_ORDER_REBUILD.json) |
| No two-row projective four- or five-cycles | Earlier exclusions for every positive2×n model; the new universal period-six theorem above strengthens the combined minimal-period bound to seven | [Period 4](../../../proofs/2xn/no_period_four/VERIFICATION.md), [period 5](../../../proofs/2xn/no_period_five/VERIFICATION.md) |
| Actual two-row scalar recurrence | Arbitrary positive two-row kernels, actual initializations and projective cycles; exact polynomial column equations and generic coefficient separator | [Formal reduction audit](../../2xn/row_ratio_reduction/LEAN_AUDIT.md) |
| Scalar-cycle realization | Any nonconstant positive periodic solution of the actual two-row scalar recurrence would produce a positive equal-total, valid-start original matrix failure; no such solution is asserted | [Full formal converse](../../../proofs/2xn/scalar_cycle_realization/VERIFICATION.md) |
| General positive-state cycle realization | Arbitrary positive finite shape and normalized current-first pair-map periodic root; explicit valid original M/start, all updates, actual tail-period equivalence and distinct-phase/least-period transfer; concrete root existence is separate | [Complete generic Lean theorem](../../../proofs/general/projective_cycle_realization/VERIFICATION.md), [fresh independent rebuild](../projective_cycle_realization/ROOT_REBUILD.json) |
| Proportional-row grouping | Exact Sinkhorn equality, original convergence equivalence and tail-period equivalence for arbitrary groups; no four- or five-cycles with at most two row groups | [Full formal reduction](../../../proofs/mxn/row_direction_reduction/VERIFICATION.md) |
| Output-log support inequality | Every positive shape; exact finite orbit-data interface and comparison to input-log support | [Formal scope](../../../lean/general/output_log_convexity/VERIFICATION.md) |
| Positive-matrix gradient order | Every positive shape; strict ratio comparison for nonproportional inputs | [Formal theorem](../../../lean/general/gradient_order/GradientOrder.lean) |
| Fixed-direction four-column rotating exclusion | q=(8,32,16,1), every positive real circulant seed and finite positive mixture, arbitrary positive proportionality scalar | [Full formal scope](../../../lean/4columns/positive_seed_separator/VERIFICATION.md) |
| Fixed five-column rotating four-cycle exclusion | q=(16384,8192,1,1024,1), c=(1/6,1/6,1/6,1/6,1/3), every positive kernel/row mass/phase gauge; includes the uniform-column six-column fixed-pair corollary | [Full Lean proof and fresh independent rebuild](../../5columns/partial_rotation_polynomial_separator/REPORT.md) |
| Generic cyclic-quartic coefficient criterion | Arbitrary positive five-column actual phase inputs and invariant positive column masses; nineteen noncentral orbit coefficients plus the uniform value and target sign suffice; arbitrary row count and phase gauges | [Complete actual-phase theorem and independent fresh rebuild](../../5columns/cyclic_quartic_center_reduction/ROOT_AUDIT.md) |
| Generic weighted-square criterion | Exact nonnegative monomial/square/center-deficit decomposition of the actual quartic numerator, invariant positive column masses, arbitrary positive row count and phase gauges; positive monomial weight permits weak target | [Complete generic theorem and independent fresh rebuild](../../../proofs/5columns/cyclic_quartic_square_cone/VERIFICATION.md) |
| Infinite five-column four-cycle profile exclusion | Every real t≥4096, q=(2t,t,1,t/8,1), column masses (a,a,a,a,1−4a), 1/6≤a<1/4; includes uniform five columns, arbitrary positive kernel/row count/phase gauges | [Full literal polynomial/actual-recurrence proof and independent rebuild](../../../proofs/5columns/parametric_quartic_tail/VERIFICATION.md) |
| Integer weighted-square profile exclusion | q=(256,128,1,16,1), every positive five-column kernel and row count; CLOSED column-mass range 12288/181825≤a<1/4; includes uniform five columns | [Full integer identity/actual-recurrence proof and independent rebuild](../../../proofs/5columns/square_profile_8_7_0_4/VERIFICATION.md) |
| Infinite four-column profile exclusion | Every real t≥4096, q=(2t,t,1,t/8), uniform four-column masses, arbitrary positive kernel/row count/phase gauges | [Complete fresh actual-four-column proof](../../../proofs/4columns/parametric_quartic_tail/VERIFICATION.md), [independent rebuild](../../4columns/parametric_quartic_tail/ROOT_REBUILD.json) |
| Infinite six-column fixed-pair profile exclusion | Every real t≥4096, q=(2t,t,1,t/8,1,1), first four column masses a with 1/6≤a<1/4, arbitrary positive split of the fixed-pair total; includes uniform six columns and arbitrary positive kernels | [Full proof](../../../proofs/6columns/parametric_quartic_tail/VERIFICATION.md), [independent rebuild](../../6columns/parametric_quartic_tail/ROOT_REBUILD.json) |
| Integer square profile on four columns | q=(256,128,1,16), uniform four-column masses, arbitrary positive kernel/row count/phase gauges | [Complete fresh four-column proof](../../../proofs/4columns/square_profile_8_7_0_4/VERIFICATION.md), [independent rebuild](../../4columns/square_profile_8_7_0_4/ROOT_REBUILD.json) |
| Integer square profile on six columns | q=(256,128,1,16,1,1), first four masses a with 12288/181825≤a<1/4 and any positive fixed-pair split; includes uniform six columns, with no proportional-column assumption | [Complete fixed-pair proof](../../../proofs/6columns/square_profile_8_7_0_4/VERIFICATION.md), [independent rebuild](../../6columns/square_profile_8_7_0_4/ROOT_REBUILD.json) |
| Three-column prescribed direction exclusions | One-parameter rectangular four-state orbits and one asymmetric four-state candidate; any row count | [Rectangle](../../../lean/3columns/rectangular_four_state_exclusion/Rectangle.lean), [asymmetric candidate](../../3columns/asymmetric_four_state_exclusion/REPORT.md) |
| Single-transposition half-period exclusion | Every positive shape with compatible row/column symmetry; no nonconstant four-cycle of the form (a,b,Pa,Pb) | [Full formal theorem](../../../proofs/general/transposition_four_cycle_exclusion/VERIFICATION.md) |
| Concrete two-row six-state exclusion | x=(1,2,8,32,16,4), rho=1; every finite positive column choice | [Exact coefficient theorem](../../../lean/2xn/coefficient_cycle_exclusions/PeriodSixSeparator.lean) |

## Complete analytic results with full Lean work still pending

* **[All positive rank-at-most-two convergence](../rank_two_arc_reflection/CHORD_GLOBAL_REPORT.md)**:
  arbitrary finite shapes, positive equal-total target marginals and
  every positive original auxiliary start. The actual mixed-row response
  satisfies the derived global diagonal-times-correlation bound,
  so the matching chord proof applies. All three full mathematical
  reviews and independent exact/source/replay gates pass; full specialized
  mixed-row Lean remains separate and pending.
  No general rank-three conclusion follows.
* The [hybrid3×3 family](../../3x3/hybrid_column_dominant_family/REPORT.md)
  has a separate fully reviewed degree-seven identity proving that BOTH
  earlier sufficient tests fail at T=T0(L), uniform r, for every real L≥4.
  Its all-r/all-start convergence client is fully formal above; this
  infinite comparison and explicit geometric/uniqueness statements are
  separate analytic refinements.
* **[Intrinsic canonical-pair geometry](../../mxn/canonical_pair_structure/REPORT.md)**:
  on the actual direction manifold of dimension rankK−1, the pair map is
  globally injective and locally invertible. For rankK≥2, every periodic
  return of period p≥2 has positive determinant at most
  (1−1/Gamma(K))^(p(rankK−1)), strictly below one. Ambient return zeros
  are the2(n−rankK) redundant directions. This controls the product of
  intrinsic multipliers and permits saddles; it supplies no global
  convergence or minimum-dimension conclusion. Complete independent
  analytic reviews pass; specialized Lean remains pending.
* **[A convergence characterization through the literal auxiliary](../auxiliary_log_drift/REPORT.md)**:
  its weighted logarithmic mean is bounded above exactly when the matrix
  trajectory converges. Every bad trajectory forces each literal auxiliary
  coordinate to grow exponentially, with a rate depending only on fixed
  input/marginals and a start-dependent prefactor. This uses the audited
  compact projective image and local geometric basin; these stronger
  conclusions remain analytic. Arbitrarily renormalized auxiliaries do
  not satisfy the same statistic.
* **[A different mechanism in the new cycles](../../7x6/phase_advance_structure/REPORT.md)**:
  exact whole-cube phase-rank and weighted-permutation certificates rule
  out every fixed entrywise nonnegative linear map advancing the seven-row
  cycle's rays. [The compact five-column profile](../../12x5/phase_advance_structure/REPORT.md)
  has the same exclusion. Signed advances exist and are outside this
  claim. Exact posterior bounds show three tiny-target rows in the
  seven-row input taking nearly all of one actual column at alternating
  phases, giving row-marginal errors above1/7.
  [The current nine-by-five profile](../../9x5/phase_advance_structure/REPORT.md)
  now has the same fully reviewed phase-advance exclusion; all nine rows
  dominate some next column. Removing any one row while holding the
  kernel and cycle input fixed changes an output by Hilbert distance
  greater than log1023. These statements do not obstruct retuning the
  kernel, masses and states, or give a minimum row count. Specialized
  mechanism Lean remains pending.
* **[Full rank and every direction distinct at larger sizes](../../mxn/simple_cycle_distinct_extensions/REPORT.md)**:
  every m≥7,n≥6 and every m≥8,n≥5 has a positive valid-start failure with
  rank min(m,n) and all row/column directions nonproportional. Complete
  simple-root and source audits pass. Rational perturbations of the
  physical kernel give real-root-dependent actual inputs/starts; this
  does not give actual-input openness or rational actual entries.
  Specialized family Lean remains pending.
* **[Five columns with both marginals uniform](../../mx5/uniform_marginal_eventual_failure/REPORT.md)**:
  every sufficiently large N has a full actual-entry open failure set
  at N×5 with r=1/N,c=1/5, including existential positive integer inputs
  of rank five with every row direction distinct and cross-ratio below
  2^151. Bad trajectories have six distinct phase limits. The result
  also holds at an explicit 52-digit count congruent to two modulo five
  through exact replication of the compact source. Full independent
  analytic/source reviews pass; nonlinear Lean, an effective threshold
  and small specified uniform-row examples remain open.
* [Compressed uniform-row copies](../../mxn/compact_uniform_replication/REPORT.md)
  give explicit 53-, 54- and 52-digit row counts at six, six and five
  columns respectively, all coprime to their column count. Their actual
  entries/start use the proved real roots; repeated directions are
  allowed. This exact-copy result preserves least-six literal tails;
  the integer/open conclusions above use additional stability arguments.
* **[Every larger row count with every row distinct](../../mxn/conic_distinct_row_extensions/REPORT.md)**:
  explicit whole-cube conic constructions cover every m≥7 at six uniform
  column masses, rank six and all rows distinct, with contrast below2^272;
  the older eight-/nine-row sources retain their better2^204/2^179 bounds.
  At five uniform columns every m≥8 has rank five and all rows distinct,
  with contrast below2^370; the nine-/ten-/eleven-row sources retain2^187/2^152/2^151. Complete
  independent source/proof audits pass, while specialized family Lean
  remains pending. Actual input/start use real roots.
* **[Original seven-row interval model](../../7x6/remove_row_6_from_compact_eight_six_cycle/REPORT.md)**:
  a new exact positive 7×6 point has uniform column masses, fixed rational
  probability row marginals, rank six, seven distinct row directions and
  a valid-start least-six nonconvergent actual matrix tail. Agents2/4
  and root independently pass both 250-digit interval algorithms and
  exact matrix checks. A different [compact seven-row model](../../7x6/compact_state_six_cycle/REPORT.md)
  has a complete unconditional Lean theorem and independent cold rebuild,
  plus independently checked structure/row-lift/ambient extensions.
  The original interval packet keeps its separate literal binding.
* **[Original eight-row six-column failure](../../8x6/remove_last_from_nine_six_cycle/REPORT.md)**
  after eleven-, ten- and nine-row examples:
  fixed positive rational kernels and probability marginals, uniform
  column masses, positive valid starts and exact least-six actual matrix
  tails. Two different directed250-digit implementations pass each
  packet; exact matrix checks show full rank6 and all row directions
  distinct. The actual input/start are root-dependent real quantities.
  These original literal packets retain separate interval/analytic
  bindings. The different compact eight-, nine- and ten-row models
  above have complete independently rebuilt Lean point theorems.
* **[Positive12×5 failure with uniform column masses](../../12x5/uniform_column_six_cycle/REPORT.md)**
  and a [separate weighted-column example](../../12x5/weighted_column_six_cycle/REPORT.md):
  exact eight-state roots pass several independent250-digit quotient
  and posterior interval replays, all15 phase-pair checks and explicit
  original-input/start binding. Both actual inputs have rank5 and all12
  row directions distinct. The general realization bridge is fully
  formal and independently rebuilt; these concrete root/literal bindings
  remain pending. Six columns are unnecessary for failure. Exact
  row/column subdivisions give analytic failure for all m≥12,n≥5.
  Uniform row marginals, attraction and smaller failing shapes are
  not asserted.
* **[Twelve-row actual-matrix openness](../../12x6/open_matrix_failure/REPORT.md)**:
  the original interval model's certified seven-stable/three-unstable
  splitting is transverse to the actual initialization slice. Every
  nearby actual input, with its fixed positive marginals, admits a local
  two-parameter family of bad starts. Full-space openness extends to
  every m≥12 and contains rational inputs with all rows distinct.
  The exact interval root retains its separate three independent
  250-digit checks. Neither it nor its stability certificate is equated
  with the separately fully formal compact twelve-row model above.
  The nonlinear Lean persistence theorem remains pending.
* **[Five-column actual-matrix openness](../../12x5/open_matrix_failure/REPORT.md)**:
  a separate compact uniform-column model has a certified six-stable,
  two-unstable graph projecting onto all four current coordinates.
  Every nearby actual12×5 matrix, with the same rational r and uniform
  c, admits a local two-dimensional family of positive bad starts.
  The neighborhood contains rational all-distinct inputs; scalar
  denominator clearing also proves existence of positive integer
  inputs. The same-root bridge and all linear bounds are independently
  checked; nonlinear Lean remains pending. No stability is transferred
  to the original uniform/weighted five-column packets.
* [Open five-column failure at larger ambient sizes](../../mxn/open_failure_from_twelve_by_five/REPORT.md):
  every m≥12,n≥5 has a full actual-entry open failure set with suitable
  fixed positive probability marginals, dense rational inputs of full
  rank and with all row/column directions distinct. Clearing a global
  denominator yields existential positive integer inputs. The local
  normalized bad-start family has dimension n−3; its trajectories have
  six distinct phase limits. This analytic theorem is separate from
  the literal-periodic formal copy family and has no effective
  uniform-row threshold or arbitrary-target-marginal conclusion.
* The saved [tbar integer JSON inputs](../../mx6/rational_two_moment_extensions/REPORT.md)
  have independent exact arithmetic replays and remain a different
  parameterization from the complete formal ebar family above. Their
  own literal Lean bindings are pending. Both are separate from the
  compact nonlinear real-root models.
* [Separate interval variants](../../18x6/lower_crossratio_six_cycle/REPORT.md):
  an additional 18-row model has cross-ratio below 2^66. The original
  longer interval18 model and the distinct-row 30/42/44/48 models retain
  their own certificates. They are not identified with the complete
  compact18 Lean root above.
* The [effective-period refinement](../six_cycle_column_necessity/REPORT.md)
  and arbitrary-permutation extension of column-orbit necessity remain
  analytic. The literal-orbit theorem under P^6=identity is fully formal
  above; none of these is a universal low-column convergence theorem.
* [A fixed nonnegative linear advance](../nonnegative_linear_six_profile/REPORT.md)
  extends the six-column obstruction beyond permutations: with uniform
  column masses, a genuine six-phase profile generated by one such
  linear map needs at least six columns. The full finite-convex-hull
  proof is analytically audited; its Lean binding remains separate.
* [Three-row permutation profiles](../../mxn/three_row_permutation_profiles/REPORT.md):
  with at most three actual rows or proportional row classes and positive
  column masses invariant under a finite permutation, every periodic
  profile generated by that permutation is constant. The full analytic
  proof and independent audit cover all periods and nontransitive
  permutations. Specialized Lean remains pending. This does not prove
  unrestricted three-row convergence or cover redundant ordinary-rank-three
  kernels.
* [Rotating-gradient rank constraints](../../6columns/rotating_gradient_rank/REPORT.md):
  without kernel covariance and for arbitrary positive column masses,
  a full six-column rotating profile needs at least the rank of the
  reciprocal-q circulant in rows. That rank is at least three and is
  generically six. Both twelve-row source profiles have exact rank six,
  forcing full column rank of their exact input matrices. This is a
  restriction on the prescribed profile mechanism, not a universal
  lower bound on failing row counts. The factorization/rank inequality
  and primitive-component baseline are fully formal above; the rank
  lower-bound, generic-rank and source-root full-rank refinements remain
  analytic.
* The [explicit nearby five-column q/c box](../../5columns/partial_rotation_polynomial_separator/REPORT.md)
  remains analytic. The fixed-profile theorem is fully formal above.
* [Second five-column profile exclusion](../../5columns/boundary_profile_13_12_0_9/REPORT.md):
  125 retained boundary coefficients are nonnegative while the one
  interior coefficient is negative. The audited affine-response
  reduction and strictly negative target give a full analytic exclusion;
  this new literal profile's Lean binding remains pending.
* The [tail's local open profile neighborhoods](../../5columns/parametric_quartic_tail/REPORT.md)
  remain analytic. Its five-column real-parameter/marginal-strip chain,
  fresh uniform four-column theorem and six-column fixed-pair theorem
  are fully formal and independently rebuilt above. The older
  high-degree literal packet retains its own separate arithmetic
  identity and status.
* The [older rational square packet](../../5columns/square_profile_8_7_0_4/REPORT.md)
  gives a stronger analytic closed marginal threshold between1/24
  and1/23 for the same new q profile. Its stronger-threshold and
  profile-openness consequences remain analytic. The distinct integer
  packet's narrower threshold, fresh four-column theorem and fixed-pair
  six-column theorem are complete formal results above; the two
  identities are not equated.
* [All-distinct-row extensions](../../mx6/distinct_row_extensions/REPORT.md):
  every m≥18, with cross-ratio below 2^69, under positive selected marginals.
  The [requested shapes](../../mx6/targeted_shape_search/REPORT.md) have
  separate exact packets and interval constructions.
* [New 18-row actual-matrix openness](../../18x6/open_matrix_failure/REPORT.md)
  and [every larger row count](../../mx6/open_matrix_failure_from_18/REPORT.md):
  250-digit graph certificates prove a five-stable/five-unstable splitting
  transverse to the actual-start slice. Full nonlinear analytic audits
  passed; full Lean robustness remains pending.
* [Eventual uniform-marginal failure](../../mx6/uniform_marginal_eventual_failure/REPORT.md):
  all sufficiently large row counts, without a divisibility condition.
  No effective threshold or requested small uniform-row case is proved.
* [Open actual-matrix failure](../../24x6/open_matrix_failure/REPORT.md):
  with the witness marginals fixed, every actual input in some open
  neighborhood of the 24×6 matrix admits a positive nonconverging start.
  The proof uses independently checked exact/120-digit directed interval
  certificates, a self-contained stable-trajectory construction and an
  initial-slice intersection. This does not assert attracting failure or
  a positive-measure set of bad starts.
* [Balanced full-rank 3×3 regions](../../3x3/balanced_near_two_columns/REPORT.md)
  and [an explicit balanced example interval](../../3x3/explicit_balanced_perturbation/REPORT.md):
  all-start convergence outside the uniform cross-ratio bound, using
  all-pairs convergence openness and a quantified perturbation argument.
* [Universal local attraction](../local_convergence/REPORT.md) and
  [an explicit local basin](../explicit_local_basin/REPORT.md).
* [General row compression](../row_compression/REPORT.md) and
  [positive block exchange](../positive_block_exchange/REPORT.md).
* [Small periodic orbit exclusions](../small_periodic_orbits/REPORT.md):
  explicit period-dependent Hilbert diameter bounds exclude nonconstant
  cycles in every positive shape. The nonlinear theorem remains analytic.
* [Exact two-row diagonal structure](../../2xn/stieltjes_diagonal_structure/REPORT.md):
  a finite positive rational representation determines the entire
  second-order map and supplies two positive semidefinite Gram kernels.
  The interpolation conditions are necessary filters; no sufficiency
  theorem or global convergence conclusion is asserted.
* [Two-row period-six restrictions](../../2xn/six_cycle_ordering/REPORT.md):
  opposite extrema, a strict temporal ordering and a pointwise
  column-response inequality narrow the unresolved period-six region.
* [Failed Jensen energies](../../2xn/jensen_energy_obstruction/REPORT.md):
  the same exact two-row input increases both proposed Jensen-gap energies,
  as independently checked with 150-digit directed intervals. This rules
  out those monotonicity arguments without asserting algorithm failure.
* [Four-column direction box exclusion](../../../proofs/4columns/positive_seed_separator/ROBUST_BOX.md):
  an exact rational certificate extends the fixed direction to ±0.25%
  independently in each component; its full box theorem is not yet formal.
* [Three-column rectangular period-four exclusions](../../3columns/rectangular_four_state_exclusion/REPORT.md):
  necessary multiplicative constraints exclude entire prescribed direction
  families for any row count. These are not universal three-column convergence.

## Open work

The user's **19:09 UTC** question challenges a period-by-period research
strategy. No maximum possible period has been proved. Excluding finitely
many periods is not a convergence proof; even excluding all periodic
orbits would require an additional argument against aperiodic failure.
The priority is a direct global energy, complete-excursion or trapping
argument. Existing exclusions remain useful structural and solver
restrictions, with no new higher-period exclusion series planned.

[Original two-row extension request](../../2xn/two_column_extension_request/REPORT.md): the obstruction to a direct transpose argument is documented separately. The new matching chord theorem now supplies the complete unrestricted analytic and independently rebuilt Lean proof.

Universal all-start convergence remains open for general3×3,3×n andm×3
matrices. The unrestricted2×n proof is fully machine verified.
General period-four exclusion for three columns is also open.
Claude's separate four-column interval examples are externally maintained;
this team is now assigned the two-row and three-row/column frontier.
Five-column failure has the complete independently rebuilt compact-model
Lean theorem above; the
different original uniform/weighted packets retain separate interval
and analytic bindings. The current row upper bound for six
columns is seven by a complete independently rebuilt Lean theorem;
seven rows suffice at five columns by the complete Lean theorem above.
There is no matching lower bound.
Attracting failure and
almost-every-start convergence remain unresolved.

The initial direct [3×3](../../3x3/period_four_baseline/REPORT.md) and
[2×3](../../2x3/period_four_baseline/REPORT.md) polynomial period-four
queries returned UNKNOWN. Unsuccessful exact finite row pools are
[reported separately](../../mx3/prescribed_orbit_pools/REPORT.md).
Reduced multiplicative necessary-data searches also timed out; SAT of
those weaker conditions would not by itself be an orbit.

Raw numerical and solver traces stay under ignored `.work`. Small exact
and interval certificates are preserved beside their results. A written
proof or interval computation is never described here as a complete Lean
theorem unless the full semantic binding has actually been checked.

The two-row search now also has
[800 exact fixed-scalar-cycle coefficient certificates](../../2xn/coefficient_cycle_exclusions/REPORT.md)
for periods four through seven,
each excluding every positive column choice at its specified parameters.
These finite data are guidance toward a parameter-wide proof, not a global
two-row convergence theorem.
