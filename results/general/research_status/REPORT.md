# Research status and navigation

This continuation uses the four roles in [PROCESS.md](../../../PROCESS.md).
The [universal timestamped ledger](../provenance/RESEARCH_LOG.md) and
agent-specific ledgers reconstruct the chronology. This page is a current
navigation aid; individual result reports contain exact parameter, solver,
arithmetic, timing and verification metadata. No claim of literature priority.

## Current investigation, 2026-11-16 18:08 UTC

Every positive m×2 matrix converges, while arbitrary positive2×n and3×3 remain open. The [requested-extension report](../../2xn/two_column_extension_request/REPORT.md) explains why transposition does not directly transfer the scalar energy proof. The exact Bernoulli/original-start identities and quadratic transposition-error bound are formal; actual global velocity decay is still missing.

The [strict Hermite physical-witness criterion](../../2xn/strict_hermite_stieltjes_realization/REPORT.md) now has a complete independently rebuilt21-module Lean proof: explicit strict feasible data construct a positive finite-column periodic counterexample with a valid original input/start. No feasible word is known. The complete bounded-pole criterion including singular measures remains analytic. The fully peer-reviewed analytic [amplitude gap](../../2xn/six_cycle_amplitude_gap/REPORT.md) forces max/min state>5/3 for every nonconstant two-row six-cycle; its combined Lean binding remains pending. The [2,000 fixed-word exclusions](../../2xn/coefficient_cycle_exclusions/ADMISSIBLE_REPORT.md) are exact finite exclusions, not all-period convergence.

An [installed-version/source audit](../z3_timeout_resume_audit/REPORT.md) found that the old15-minute checks restarted internal NLSAT search. Those UNKNOWN checks are separate attempts, not cumulative progress. The [corrected campaign](../uninterrupted_smt_campaign/REPORT.md) launched36 actual workers at16:32:16UTC, including all twenty requested3×3 shards, using one remaining-four-hour-budget check per fresh process. All36 were solving at2026-11-16T17:54:32.836673+00:00; 29 continue their initial check, while seven jobs have retried memory failures in fresh processes. Initial formulas, backend choices and seeds were preserved; retries retain the original period/seed/box palette. There is no certified two-row/3×3 periodic witness or proof-checked general UNSAT answer. Existing mathematical certificates are unaffected.

New fully reviewed analytic restrictions include an [all-fixed-period amplitude theorem](../../2xn/relative_curvature_amplitude_gap/REPORT.md): D²exp(3D)>=256/(81p²), D²>=32/(81p²), and max/min>1+5/(8p). Its real operator proof retains the physical damping factor; the sharper six-period bound remains separate. Five new [lag-root product cuts](../../2xn/lag_root_product_constraints/REPORT.md) apply to every ordered six-word and all row ratios. Their combined Lean bindings remain pending; no running input has been changed.

A new [reciprocal-symmetric no-six theorem](../../2xn/reciprocal_symmetric_no_six/REPORT.md) now has a complete independently rebuilt 24-module Lean proof, passed **17:58:50 UTC**. It excludes every nonconstant period-six word and actual projective six-cycle for balanced rows and a finite positive column measure invariant under reciprocal ratios, including repeated phases and the constant-ratio case. It excluded the staged symmetric2×3 period-six family before solver launch. It does not prove convergence, all-period exclusion or a result for arbitrary balanced-row data.

Claude's [eventually one-sided two-row convergence lemma](../../2xn/one_sided_orbit_convergence/REPORT.md) now has a complete independently rebuilt fourteen-module Lean proof, passed **18:06:33 UTC**. It proves convergence of the SAME original input/start to positive scaling factors with both prescribed marginals; any nonconvergent orbit must visit both strict scalar sides arbitrarily late. The quantitative excursion horizon remains analytic. The [forced inverse-sigma energy](../../2xn/threshold_jump_energy/REPORT.md) proves convergence under square-summable forcing and a positive recurrent-jump threshold for any failure. The planar hole obstruction and weak existential periodic-index alternative retain their exact restricted scopes. Full new energy/topology Lean bindings and control of recurrent crossing remain open; no universal two-row theorem or new production cut is asserted.

The smallest certified failing shape currently obtained is **7×5**, with a complete independently rebuilt Lean proof. The new [weighted-column seven-row example](../../7x5/compact_state_six_cycle/REPORT.md) passed its 31-module empty-cache rebuild at **17:52:05 UTC**, with all 41 frozen files matching. It has a positive actual matrix/start, fixed rational probability marginals, six distinct actual phases, least tail period six and nonconvergence. Rank five and seven nonproportional rows have separate exact/analytic checks. The [README update receipt](../../7x5/compact_state_six_cycle/README_UPDATE_CHECK.json) verifies that only the requested example and its shape-map cell changed. Six columns and row divisibility by six are unnecessary for failure; arbitrary three- and four-column behavior remains open.

At **17:53 UTC**, the existing 36-worker campaign and the separately audited one-worker reciprocal-symmetric 2×3 anti-period-eight search were all running, giving 37 live searches. No physical two-row/3×3 SAT or checked general UNSAT had been reported. Running source files and queries remain frozen.

## Fully formal results, independently rebuilt in this continuation

| Result | Scope | Evidence |
| --- | --- | --- |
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
| No two-row projective four- or five-cycles | Every positive 2×n matrix, every finite n, positive marginals and arbitrary phase scalars; any periodic failure has minimal period at least six | [Period 4](../../../proofs/2xn/no_period_four/VERIFICATION.md), [period 5](../../../proofs/2xn/no_period_five/VERIFICATION.md) |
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

[Current two-row extension request](../../2xn/two_column_extension_request/REPORT.md): the exact scalar-proof obstruction and new Bernoulli-momentum proof work are documented separately. No universal two-row theorem is claimed.

Universal all-start convergence remains open for general 2×n, 3×3 and m×3
matrices. General period-four exclusion for three columns is also open.
Four-column failure remains open. Five-column failure now has the
complete independently rebuilt compact-model Lean theorem above; the
different original uniform/weighted packets retain separate interval
and analytic bindings. The current row upper bound for six
columns is seven by a complete independently rebuilt Lean theorem;
eight rows suffice at five columns by a separate complete Lean theorem.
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
