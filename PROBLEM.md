# The problem

## Research status update, 2026-11-16 UTC

The four-agent continuation is recorded in the
[universal research ledger](results/general/provenance/RESEARCH_LOG.md).
The original background below is retained; the current certified changes are:

Following the user's **2026-11-16 18:18 UTC** direction, this team
now prioritizes convergence or counterexamples within **2×n, 3×3,
3×n and m×3**. Claude handles further general-shape counterexample
reductions. The proposed 6×5 continuation was set aside before any
production run; the existing small-shape solver searches continue.

* **Every positive m×2 matrix converges**, with arbitrary positive
  equal-total marginals and positive initialization. The complete original
  BDRS theorem, including positive diagonal scaling factors and both limiting
  marginals, now has an independently rebuilt
  [Lean proof](lean/mx2/implicit_energy_extension/VERIFICATION.md).
* **Universal two-row convergence remains open.** The direct transpose of
  the two-column proof has a different scalar history dependence. The
  [requested-extension report](results/2xn/two_column_extension_request/REPORT.md)
  records the exact obstruction and current analytic progress. New
  [Hermite realization criteria](results/2xn/semidefinite_hermite_stieltjes_realization/REPORT.md)
  turn fixed-word feasibility into exact finite matrix positivity,
  including singular measures; their specialized Lean binding is pending.
  The separate [strict constructive criterion](results/2xn/strict_hermite_stieltjes_realization/REPORT.md)
  now has a complete independently rebuilt21-module Lean proof under explicit
  feasibility premises. No feasible word is known. Two audited
  [strict period-six witness queries](results/2xn/strict_hermite_periodic_search/REPORT.md)
  continue in the [corrected36-worker campaign](results/general/uninterrupted_smt_campaign/REPORT.md),
  begun16:32UTC after correcting the old timeout-resume interpretation.
  No witness or checked UNSAT is known. A fully reviewed analytic
  [state-amplitude gap](results/2xn/six_cycle_amplitude_gap/REPORT.md)
  forces max/min>5/3 in every nonconstant two-row six-cycle. A separate
  [2,000-case exact sweep](results/2xn/coefficient_cycle_exclusions/ADMISSIBLE_REPORT.md)
  excludes only its sampled six-words, not every period-six profile.
  A complete independently rebuilt [reciprocal-symmetric theorem](results/2xn/reciprocal_symmetric_no_six/REPORT.md)
  now excludes all nonconstant period-six scalar/projective cycles for
  balanced rows and finite positive reciprocal-invariant column data,
  including repeated phases. Its 24-module cold rebuild passed
  **17:58:50 UTC**. Other periods and universal two-row convergence
  remain open.

  Claude's [eventually one-sided convergence lemma](results/2xn/one_sided_orbit_convergence/REPORT.md)
  now has a complete independently rebuilt fourteen-module Lean proof,
  passed **18:06:33 UTC**. It applies to the same actual original
  matrix and start, yields positive scaling factors and both prescribed
  marginals, and proves that any nonconvergent orbit visits both strict
  sides of its scalar fixed point arbitrarily late. Persistent crossing
  orbits remain the unresolved case; this is not universal two-row
  convergence.

  A new [universal period-six exclusion](results/2xn/no_period_six/REPORT.md)
  now has a complete independently rebuilt **28-module Lean proof**.
  It covers every positive two-row finite-column model, arbitrary
  positive row ratio, repeated phases and original matrix tails
  beginning at any finite time, including zero. The independent
  root cold rebuild passed **18:56:23 UTC**; Agent3's separate cold
  rebuild passed **18:56:04 UTC**, with all 39 frozen files matching.
  The proof uses the actual different row-dual model and an explicit
  positive opposite-phase quartic. No auxiliary periodicity or
  reciprocal symmetry is assumed. Higher periods and aperiodic
  nonconvergence remain open; no solver UNSAT verdict is claimed.

  A separate complete, independently rebuilt [global contrast theorem](results/2xn/quadratic_crossratio_convergence/REPORT.md)
  proves convergence for every positive two-row matrix with largest
  cross-ratio **at most 676/25 = 27.04**, arbitrary positive equal-total
  marginals and every positive start. A fixed quadratic form contracts
  the actual log-history pair globally. Its complete 24-module Lean
  proof passed two independent empty-cache rebuilds at **19:07:52**
  and **19:07:57 UTC**, with all 31 frozen files matching. The theorem
  includes positive limit factors and both prescribed marginals.
  This is a sufficient contrast class, not unrestricted two-row convergence.

* **A positive 24×6 counterexample is certified**, reducing the known row
  upper bound from 36. Its exact rational SAT/Krawczyk check and independently
  rebuilt all-time original-algorithm Lean theorem are in
  [the result report](results/24x6/rotating_six_cycle/REPORT.md).
  A separate fully Lean-checked optimized witness has largest cross-ratio
  **2^64**, improving the earlier 2^68 upper bound by a factor of sixteen;
  see [the optimized result](results/24x6/reduced_crossratio_six_cycle/REPORT.md).
  A newer **18×6 counterexample now has a complete Lean proof**, including
  exact root existence, valid original initialization, six distinct matrix
  phases and 18 pairwise nonproportional input rows. Its frozen full source
  chain was independently rebuilt successfully; see
  [the 18-row result](results/18x6/seed_parameter_six_cycle/REPORT.md).
  The full theorem uses the compact rational-center model; the original
  250-digit interval model is separately identified in that report.
  The [requested 30/42/44/48 shapes](results/mx6/targeted_shape_search/REPORT.md)
  now all have complete compact-model Lean proofs, with every row
  direction distinct; **all five independent full rebuilds passed**.
  The earlier interval models remain
  separately identified.
  A newer **12×6 counterexample now has a complete, independently
  rebuilt Lean proof**, with two genuine six-row blocks, twelve
  distinct actual row directions, positive probability marginals,
  a valid rational auxiliary start and six distinct matrix phases. See
  [the twelve-row result](results/12x6/seed_parameter_six_cycle/REPORT.md).
  The fresh full root-and-lift rebuild passed at **07:07:32 UTC**,
  matching all 56 frozen files. Its separate original interval model
  retains three independent 250-digit checks and an analytic binding.
  Unrestricted row-deletion paths subsequently reached eleven, ten,
  nine, eight and now [**seven rows**](results/7x6/remove_row_6_from_compact_eight_six_cycle/REPORT.md).
  The seven-row point has complete independent interval/analytic checks,
  rank six, seven distinct row directions and a valid least-six tail.
  A separate [compact seven-row model](results/7x6/compact_state_six_cycle/REPORT.md)
  now has a complete unconditional Lean theorem and independent cold
  rebuild, passed **11:07:21 UTC**. Same-root rank-six/seven-distinct-row,
  every-m≥7 uniform-six-column row lifts and every-m≥7,n≥6 ambient
  copy extensions also passed independent checks by **11:08:58 UTC**. Separate compact
  [10×6](results/10x6/compact_state_six_cycle/REPORT.md),
  [9×6](results/9x6/compact_state_six_cycle/REPORT.md) and
  [8×6](results/8x6/compact_state_six_cycle/REPORT.md) models now each
  have complete unconditional Lean root/original-cycle theorems and
  independent empty-cache rebuilds. The eight-row rebuild passed
  **10:22:21 UTC**, matching all 38 frozen files. Its separate
  same-root structure theorem proves rank six and eight distinct actual
  row directions; the independent extension check passed **10:27:25 UTC**.
  These models have fixed rational probability row marginals, uniform
  six column masses and positive valid starts. The actual input/start
  depend on real roots. Original row-removal interval packets retain
  their separate physical data and analytic bindings.
  A new [explicit integer family](results/mx6/rational_two_moment_extensions/REPORT.md)
  covers every m≥24 with all rows distinct, rational marginals and start,
  and largest cross-ratio exactly 2^64. Concrete requested-shape inputs
  passed independent exact original-update checks. A separate ebar
  parameterization now has a complete all-m≥24 integer-family Lean
  theorem and independent full rebuild; the saved tbar JSON inputs
  retain their separate literal-binding status.
  New [exact row-splitting lifts](results/7x6/compact_state_six_cycle/ROOT_LIFTS_REBUILD.json)
  for every integer m≥7 have complete Lean proofs and independent
  extension checks, with uniform six column masses. Larger row copies
  may repeat directions. Row divisibility by six is therefore unnecessary.
  A separate [conic row extension](results/mxn/conic_distinct_row_extensions/REPORT.md)
  keeps **all row directions distinct for every m≥7**, with uniform
  six column masses. Its exact whole-cube existence proof and finite
  source checks have complete independent analytic reviews; the
  specialized family Lean proof remains pending. Thus the lack of a
  divisibility restriction does not depend on repeated rows.
  A new [column-orbit necessity proof](results/general/six_cycle_column_necessity/REPORT.md)
  shows that a nonconstant six-phase profile under P^6=identity needs
  a genuine six-point column orbit. Its complete Lean proof passed an
  independent rebuild and semantic audits. Its hypothesis concerns
  permutation-generated profiles; the new unrestricted five-column
  examples below use another mechanism.
  Further [rank constraints](results/6columns/rotating_gradient_rank/REPORT.md)
  show that an arbitrary kernel realizing this rotating profile needs
  at least `rank(circ(1/q))` rows. The exact factorization and rank
  inequality now have a complete independently rebuilt Lean proof,
  as does a necessary nonzero primitive sixth-harmonic component.
  The refinements that reciprocal rank is generically six and always
  at least three for full period six remain analytic. None requires
  row covariance or establishes a universal row minimum.
* **Five-column failure now has a complete independently rebuilt Lean proof
  at 7×5**. The new [seven-row theorem](results/7x5/compact_state_six_cycle/REPORT.md)
  proves a positive actual matrix and valid positive start at fixed rational
  positive probability marginals, with weighted column masses, six distinct
  actual phases, least tail period six and nonconvergence. Its independent
  complete 31-module empty-cache rebuild passed **17:52:05 UTC**, matching
  all 41 frozen files. Separate exact checks establish rank five and seven
  pairwise nonproportional actual rows; these structure claims are outside
  the base formal top. Claude's supplied tropical candidate led to this
  new compact rational model; older models retain their separate identities.
  The earlier uniform-column [eight-row theorem](results/8x5/compact_state_six_cycle/REPORT.md)
  passed its independent cold compilation **12:48:32 UTC** (report check
  finalized12:50:55), with same-root rank-five/eight-row distinctions and
  every-m≥8,n≥5 copy extensions passed by **12:52:47 UTC**.
  The separate [ten-row theorem](results/10x5/compact_state_six_cycle/REPORT.md)
  retains its independent root and extension checks.
  The [eleven-row model](results/11x5/compact_state_six_cycle/REPORT.md)
  has its own complete root/leaf checks. Each uses positive probability
  row marginals, uniform c=1/5, positive valid starts and least-six actual
  nonconvergence. The following earlier model retains its separate data:
  the [compact12×5 model](results/12x5/compact_state_six_cycle/REPORT.md)
  has a positive actual input/start, fixed positive rational probability
  row marginals, uniform c=1/5, six distinct actual matrix phases,
  least tail period6 and nonconvergence. Its exact24-variable root
  existence and physical binding have no interval/root premise left.
  The fresh31-module rebuild passed **09:18:43 UTC**, matching all38
  frozen files. Separate same-root rank-five/twelve-distinct-row and
  all-m≥12 uniform-five-column lift theorems also have complete Lean
  proofs and independent extension checks, passed **09:27:23** and
  **09:28:29 UTC**. Larger row lifts may repeat directions.
  The separate [original uniform-column](results/12x5/uniform_column_six_cycle/REPORT.md)
  and [weighted-column](results/12x5/weighted_column_six_cycle/REPORT.md)
  packets retain their independent250-digit interval and analytic
  bindings; they are not identified with the compact root.
  Six columns are therefore not necessary for failure.
  Exact positive row/column subdivisions now have complete independently
  checked [formal family theorems](results/mxn/positive_column_splitting/REPORT.md),
  giving failure for every m≥8,n≥5 and every m≥7,n≥6, with suitable
  positive probability marginals. Copies may repeat directions.
  Three- and four-column global behavior remains open.
  The [compact five-column openness proof](results/12x5/open_matrix_failure/REPORT.md)
  additionally gives an open set of actual inputs, with the same fixed
  rational r and uniform c, admitting positive bad starts. Its audited
  stable graph has six stable and two unstable directions; the local
  normalized bad-start family has dimension two. This nonlinear result
  is analytic and is not yet fully formalized in Lean. It extends to
  [every m≥12,n≥5](results/mxn/open_failure_from_twelve_by_five/REPORT.md)
  with suitable fixed positive probability marginals.
  A further [uniform-marginal five-column theorem](results/mx5/uniform_marginal_eventual_failure/REPORT.md)
  gives full actual-entry open failure for every sufficiently large N,
  with r=1/N and c=1/5, and at a particular explicit 52-digit row count
  congruent to two modulo five. The open sets contain existential
  positive integer inputs with all rows distinct and rank five; their
  bad trajectories have six distinct phase limits. Full independent
  analytic reviews pass, while nonlinear Lean and an effective threshold
  remain pending. No small uniform-row case is asserted.
* **A general auxiliary identity now has an independently rebuilt Lean proof**:
  [the exact KL/log gain and cycle-product core](results/general/auxiliary_log_drift/REPORT.md)
  covers every actual iteration with positive equal-total marginals and
  every finite actual phase cycle. The elementary15-module chain passed
  root's cold check **11:50:23 UTC**. Stronger analytic consequences
  characterize convergence by bounded literal auxiliary log mean and give
  exponential literal-auxiliary growth along every bad trajectory; their
  full nonlinear Lean proof remains pending. The Euler-eliminated product
  is automatic for nonconstant positive periodic directions, so no new
  profile exclusion or solver speedup is inferred.
* **The seven-row cycle's literal auxiliary growth is now fully formal**:
  [the same-root quantitative theorem](results/7x6/phase_advance_structure/AUXILIARY_GAIN.md)
  gives one multiplier Lambda>2^22 and v_after(n+6)=Lambda*v_after(n)
  for every original update count n≥0 and every coordinate. The SAME
  positive input/start has the proved least-six distinct nonconvergent
  matrix tail. All point/posterior/entropy/time-index premises are
  discharged, with independent root verification passed12:33:19 UTC.
  General growth of every bad trajectory retains its analytic status.
* **The new cycles do not use a fixed nonnegative linear phase advance**:
  [the exact seven-row mechanism certificate](results/7x6/phase_advance_structure/REPORT.md)
  and its five-column counterpart have complete independent analytic and
  finite-arithmetic reviews. Signed advances exist. Three tiny-target
  seven-row rows nevertheless take nearly a whole actual column at
  alternating phases; the certified row errors exceed1/7.
  The [current nine-by-five mechanism](results/9x5/phase_advance_structure/REPORT.md)
  now has complete independent analytic/arithmetic reviews as well:
  every row dominates some next column, and deleting any one row at a
  fixed kernel and same cycle input changes an output by Hilbert distance
  greater than log1023. Live-kernel continuation remains outside this
  sensitivity statement. Specialized mechanism Lean remains pending.
* **A new global convergence condition is Lean-certified**: if positive
  row-pair cross-ratio spread bounds B satisfy
  `sum_i r_i/(sum_l r_l B_li) > 2/3`, BDRS converges from every positive
  start. It covers
  [full-rank 3×3 matrices with unbounded cross-ratios](lean/3x3/dominant_row_family/VERIFICATION.md)
  for specified row marginals and arbitrary positive column marginals.
  A stronger [combined row/column overlap criterion](lean/general/column_overlap_convergence/VERIFICATION.md)
  is also fully checked; it includes an unbounded-cross-ratio full-rank
  [3×3 family for arbitrary positive row marginals](lean/3x3/column_dominant_family/VERIFICATION.md).
* **A stronger mixed convergence condition is fully Lean-certified**:
  [the hybrid criterion](results/general/hybrid_overlap_convergence/REPORT.md)
  uses min(1−Theta_c,chi)min(1−Theta_r,chi)<1/3, where
  chi=(sqrt(Gamma)−1)/(sqrt(Gamma)+1). The full general/all-original-start
  theorem and exact strict-improvement3×3 example passed an independent
  cold19-module rebuild **12:56:38 UTC**. A separate
  [real3×3 family](results/3x3/hybrid_column_dominant_family/REPORT.md)
  now formally covers every L≥4,T≥4L²(L−2)/(L+1), arbitrary positive
  probability row marginal and positive original start. Actual convergence,
  positive limiting factors and both marginals are formally proved;
  explicit geometric/uniqueness and the infinite older-test comparison
  retain their reviewed analytic scopes.
* **Open actual-matrix failure has a complete analytic proof with audited
  interval certificates**: keeping the witness marginals fixed, every
  actual matrix in some open neighborhood of the new 18×6 input admits a
  positive nonconverging initialization. The
  [robustness theorem](results/18x6/open_matrix_failure/REPORT.md)
  is not yet fully Lean-certified. It does not assert attracting failure.
  [Distinct-row extensions](results/mx6/distinct_row_extensions/REPORT.md)
  cover every m≥18 with a uniform cross-ratio bound below 2^69.
  Qualitatively, [uniform-row failure](results/mx6/uniform_marginal_eventual_failure/REPORT.md)
  occurs at every sufficiently large row count; no effective threshold
  or small requested-size uniform example is asserted.
  The newer [twelve-row openness result](results/12x6/open_matrix_failure/REPORT.md)
  uses the original twelve-row interval model's certified seven-stable,
  three-unstable splitting. Every nearby actual matrix admits a local
  two-parameter family of positive bad starts. Row subdivisions extend
  this analytic openness to every m≥12; its nonlinear Lean proof is
  pending separately from the complete compact twelve-row theorem.
* A new [four-column polynomial separator](proofs/4columns/positive_seed_separator/PROOF.md)
  excludes one rotating direction pattern for every positive circulant seed
  and any number of blocks. An explicit neighborhood is also excluded by
  [an exact analytic certificate](proofs/4columns/positive_seed_separator/ROBUST_BOX.md).
  These are period exclusions on specified direction parameters, not a
  universal convergence theorem for four columns.
  A new [unbounded four-cycle profile family](results/5columns/parametric_quartic_tail/REPORT.md)
  is excluded for every real `t≥4096`, with direction
  `(2t,t,1,t/8,1)` and a marginal strip containing uniform five columns;
  uniform four-column and fixed-pair six-column corollaries also hold.
  The five-column real-parameter theorem and entire stated marginal
  strip now have a complete independently rebuilt Lean proof. The
  fresh uniform four-column and fixed-pair six-column corollaries
  also passed full independent Lean rebuilds. Local profile-neighborhood
  conclusions retain their separate analytic status.
  A new [integer square certificate](proofs/5columns/square_profile_8_7_0_4/VERIFICATION.md)
  also formally excludes q=(256,128,1,16,1) for every positive row
  count and a closed marginal strip containing uniform five columns.
  Its full original-profile interface was independently rebuilt,
  including fresh uniform four-column and fixed-pair six-column
  corollaries. These exclude prescribed profiles; they do not prove
  universal convergence below six columns.
* Convergence for matrices with at most
  [two proportional column classes](lean/mxn/two_column_directions/VERIFICATION.md)
  now has a complete, independently rebuilt Lean proof, including actual
  initializations and both limiting marginals. This is a condition on
  proportional columns, rather than an ordinary rank bound.
* **Nonconstant periods four and five are impossible for every positive
  two-row matrix**, with arbitrary finite column count, positive marginals
  and projective phase scalars. Both the
  [period-four](proofs/2xn/no_period_four/VERIFICATION.md) and
  [period-five](proofs/2xn/no_period_five/VERIFICATION.md) original-matrix
  theorems have been independently rebuilt in Lean. Together with the
  universal period-two and period-three exclusions, any periodic
  two-row failure must have minimal period at least six.
  [Exact proportional-row grouping](proofs/mxn/row_direction_reduction/VERIFICATION.md)
  extends these exclusions to every positive matrix whose rows fall into
  at most two proportional groups; the original convergence and tail-period
  equivalences are also fully formal.
* Further analytic proofs establish
  [local attraction for every positive matrix](proofs/general/local_convergence/PROOF.md)
  and [an explicit local basin](proofs/general/explicit_local_basin/PROOF.md).
  Their full Lean certifications are pending.
  There are also [balanced full-rank 3×3 convergence regions](proofs/3x3/balanced_near_two_columns/PROOF.md)
  and [an explicit perturbation interval](proofs/3x3/explicit_balanced_perturbation/PROOF.md)
  with uniform row and column marginals and largest cross-ratio 25;
  these perturbation theorems remain analytically audited, pending full Lean.

Universal convergence for three columns, two rows with arbitrarily many
columns, and the smallest failing shape remain open. Direct period-four
SMT searches for 3×3 and 2×3 matrices timed out without a conclusion.
No finite unsuccessful search is treated as proof of convergence.
The [current result index](results/general/research_status/REPORT.md)
distinguishes complete formal results, analytic/interval results and open work.

## Original research background

The Bregman Douglas-Rachford splitting method (BDRS), used as a matrix scaling algorithm, is now
known to converge in some cases and to fail in others. Shiqian Ma proved convergence for every
positive matrix whose cross-ratios are all below 7+4√3 ≈ 13.93 (May 2026). He then constructed a
strictly positive 36×6 matrix on which BDRS cycles forever (September 2026). His own conclusion
is that the space between these two results is open, and that the minimal requirements for
convergence are an important question.

This project works in that gap. It asks where exactly BDRS can fail, measured in three ways:

* the shape of the matrix;
* the size of its cross-ratios;
* how robust a failure is to perturbations of the matrix and of the starting point.

Every search ends in one of two ways. Either it certifies convergence on a class of matrices that
was not covered before, or it certifies a non-convergent example that is smaller, better
conditioned, or more robust than the known one.

Literature status was checked in mid-November 2026. Re-check Optimization Online and arXiv before
any claim of novelty, since this area moves quickly.

## The algorithm

Given a positive m×n matrix M and positive marginals r ∈ ℝ^m, c ∈ ℝ^n with sum(r) = sum(c) = 1,
BDRS starts from X^0 = M and any positive vector v^{-1}, and iterates:

```text
u^k     = r / (X^k v^{k-1})
v^k     = c / ((X^k)^T u^k)
X^{k+1} = diag(u^k) X^k diag(v^k)
```

All divisions are componentwise, and superscripts count steps; they are not powers.

This is Sinkhorn's algorithm, except that the fixed matrix M is replaced by the current iterate
X^k. Every X^k is a rescaling of M. Convergence means that X^k tends to the unique rescaling of M
with row sums r and column sums c.

With a cost matrix C and penalty η, the same scheme (with X^k replaced by X^k ⊙ e^{-C/η})
solves unregularized optimal transport (OT). Matrix scaling is the case C = 0.

## What is known

### Published results

**Convergence under a cross-ratio bound.** Shiqian Ma, *Convergence of BDRS as a Matrix Scaling
Algorithm*, Optimization Online, May 2026. BDRS converges for every m×n matrix whose largest
cross-ratio

```text
max_{i,i',j,j'} (M_ij M_i'j') / (M_ij' M_i'j)
```

is below 7+4√3 ≈ 13.93, for all marginals and all starting vectors. Equivalently, the projective
diameter Δ(M) is below 4·artanh(1/√3) ≈ 2.6339. The proof was generated with ChatGPT 5.5 and
verified by the author.

**A counterexample.** Shiqian Ma, *BDRS Can Fail for Matrix Scaling and Optimal Transport*,
Optimization Online, September 2026. The construction works as follows:

* The matrix is built from blocks of circulant rows, so that rotating the columns permutes the
  rows. This makes the Sinkhorn map commute with column rotation.
* A starting vector q with distinct entries is chosen. Its successive rotations become the
  scaling directions of a cycle whose period equals the number of columns.
* The one remaining condition is a linear system Bw = p for the block row masses w, which must
  have a strictly positive solution.

The concrete example has 36 rows and 6 columns, integer entries that are powers of two, and a
six-cycle whose row error stays above 0.206 forever. A block lifting gives a 72×12 OT
counterexample with costs 2 and 3 that fails for every penalty η > 0, starting from an
infeasible point. The author states that the counterexamples were provided by ChatGPT-6.

**Convergence for OT from feasible starts.** Di Hou and Kim-Chuan Toh, *A Logarithmic-dual-update
Bregman ADMM for Optimal Transport*, arXiv:2610.08087, October 2026. Their method with stepsize
s = 1 is BDRS. They prove R-linear convergence for every OT cost under three conditions:

* the start is strictly positive and already satisfies both marginals;
* the initial multiplier is zero;
* the penalty is fixed and large enough.

This does not contradict Ma's OT counterexample, which starts from an infeasible point. It also
says nothing about matrix scaling: with zero cost, a start that already satisfies both marginals
is already the answer.

**Related reformulations.** Chin and Schiffer (arXiv:2609.33814) show that BDRS for OT equals
IPOT with a single inner Sinkhorn iteration. In dual form, it is annealed Sinkhorn with a momentum
term. The momentum view matches the second-order recurrence used below.

### Project results

| Claim | Scope | Status |
| ---------- | ---------- | ---------- |
| 36×6 counterexample (Ma) | One matrix, marginals and start | Independently re-derived and checked in exact rational arithmetic; Lean proof written and reported checked, full rebuild pending |
| Convergence for two columns | Every positive m×2 matrix, all marginals, all starts | Complete original-algorithm Lean theorem; independent full rebuild passed in this continuation |
| Convergence for at most two column directions | Arbitrary positive sizes, all marginals and starts; at most two proportional column groups | Complete original-algorithm Lean theorem independently rebuilt |
| Smaller six-column failure | One positive 24×6 matrix, probability marginals and positive start | Exact rational SAT/Krawczyk and complete original-algorithm Lean nonconvergence theorem independently rebuilt |
| Seven-row six-column failure | Compact positive 7×6 actual input/start, fixed rational probability row marginals, uniform columns, six distinct actual phases; same-root rank six and seven distinct rows | Complete unconditional Lean theorem and independent cold/leaf checks; formal copies cover every m≥7,n≥6 with suitable marginals |
| Eight-row six-column failure | Compact positive 8×6 actual input/start, fixed rational probability row marginals, uniform columns, six distinct matrix phases; same-root rank six and eight nonproportional rows | Complete unconditional Lean point theorem, independent cold rebuild and separate structural leaf; formal copies give every m≥8,n≥6 with suitable marginals |
| Five-column failure | Compact positive 12×5 actual input/start, fixed rational probability row marginals, uniform columns, least-six nonconvergent tail; rank five and twelve distinct rows | Complete unconditional Lean theorem and independent cold/leaf checks; formal copies give every m≥12,n≥5 |
| Eighteen-row six-column failure | Positive 18×6 real matrix, probability marginals and valid positive start; all rows nonproportional | Complete unconditional Lean existence/nonconvergence theorem and independent full rebuild; exact-six lifts for every m≥18 |
| No period-2 orbits | Every positive matrix, any shape | Full projective-gauge Lean theorem independently rebuilt |
| No period-3 orbits | Every positive matrix, any shape | Full projective-gauge Lean theorem independently rebuilt |
| No period-4 or period-5 two-row orbits | Every positive 2×n matrix, any finite column count | Full projective-gauge Lean theorems independently rebuilt; larger periods and global convergence remain open |
| Marginal-weighted overlap convergence | Every shape with overlap greater than 2/3 | Full original-algorithm Lean theorem independently rebuilt |
| Fixed point is locally stable | Every positive matrix | Complete independently audited analytic proof and explicit basin; full Lean pending |
| The 36×6 cycle repels | One matrix | Numerical observation (80-digit arithmetic); not proved |

A few literature searches found no prior version of the two-column result or of the period
exclusions. That is not a full priority search.

## Reduction to a recurrence

Write q^k for the cumulative column scaling, so that X^k = diag(p^k) M diag(q^k), and let S be
the Sinkhorn map:

```text
S(z) = c / (M^T (r / (M z)))
```

Setting q^0 = 1 and q^{-1} = 1/v^{-1}, BDRS is equivalent to

```text
q^{k+1} = S((q^k)² / q^{k-1}),    k ≥ 0.
```

S is homogeneous of degree one, so the recurrence acts on directions, and convergence is measured
in Hilbert's projective metric. Several facts tie the recurrence back to the algorithm, and the
period exclusions and the two-column result rely on them.

**R1.** If q^k converges in direction, X^k converges to the scaled matrix.

**R2.** A non-constant periodic sequence of directions gives matrices X^k that never converge.
Since M is positive, distinct directions of q always give distinct matrices.

**R3.** Every orbit of the recurrence is realized, from its second point onward, by BDRS on some
matrix M·diag(d) with the same marginals. In particular, every non-constant periodic orbit is a
genuine counterexample. Ma's construction uses exactly this: its matrix is K·diag(R^{-1}q).

**Scaling invariance.** Replacing v by γv, for any γ > 0, leaves the next matrix unchanged and
multiplies the next v by γ. So an exact return of X after p steps, with v returning up to a
scalar, proves that the cycle continues forever. A finite exact computation is therefore a
complete proof of non-convergence.

## The two-column case

Every positive 2×2 matrix is a rescaling of M = [[1, 1], [1, E]] with E = e^D. Write
r = (a, 1−a), c = (b, 1−b), and y_k = q^k_1 / q^k_2. The recurrence becomes a Möbius map:

```text
y_{k+1} = β (A x + E) / (x + B),    x = y_k² / y_{k-1},

A = a + E(1−a),    B = 1 − a + aE,    β = b / (1−b).
```

This gives the cubic relation (1 − b)·y_{k+1}·(y_k² + B·y_{k−1}) = b·(A·y_k² + E·y_{k−1}).
The map is strictly increasing whenever D ≠ 0, since AB − E = a(1−a)(E−1)².

**The energy argument.** Write t_k = log y_k and σ for the map in these coordinates. Since σ is
increasing with slope below 1, it can be inverted, and the recurrence becomes

```text
t_{k+1} − 2t_k + t_{k−1} = −h(t_{k+1}),    h = σ^{-1} − id.
```

Here h is increasing, so h = V' for a convex potential V. The energy

```text
H_k = ½(t_k − t_{k−1})² + V(t_k)
```

then drops by at least ½h(t_{k+1})² per step, which forces convergence.

**More rows.** With any number of rows and two columns, the state is still one-dimensional. The
Jacobian of the Sinkhorn map is similar to a positive semidefinite matrix, so σ stays increasing
with slope below 1, and the same argument applies.

**Why it stops at two columns.** For three or more columns, the analogous h would have to be the
gradient of a convex function. That requires a symmetric Jacobian, which the Sinkhorn map does not
have away from its fixed point.

## Open questions

These are the targets, roughly in order of interest.

### 1. The smallest shape that can fail

* Two columns never fail (now fully Lean-verified).
* Six columns can fail (Ma); the new independently rebuilt complete
  Lean counterexample needs only 12 rows.
* Ma's rotating construction produces cycles whose period equals the number of columns. Periods 2
  and 3 are excluded for every shape by independently rebuilt Lean proofs, so that construction needs at least
  four columns.

Three questions remain:

* Can any matrix with three columns fail? It would need a cycle of period four or more, or a
  failure that is not periodic.
* Do rotating counterexamples exist with four or five columns?
* For each number of columns, what is the smallest number of rows that permits a failure? For six
  columns, 12 rows is the current fully formal upper bound.

This produces a table like the exact-rank table: for each column count, a proved lower bound on
the rows needed and a certified example giving an upper bound.

### 2. How robust failure can be

The known cycle repels. In 80-digit arithmetic, perturbing the start or the matrix by one part in
a million sends BDRS back to convergence. Even unperturbed, rounding error breaks the cycle after
about 900 steps. Three questions follow:

* Does BDRS converge from almost every starting vector, for every positive matrix?
* Does it converge for almost every matrix, from every starting vector?
* Is there an attracting cycle, or any other attracting set of non-converging behavior?

An attracting cycle would be a much stronger counterexample than the known one. Nearby matrices
would also fail, and the failure would show up in ordinary floating-point runs.

### 3. The cross-ratio threshold

Let c*_n be the largest number such that every positive matrix with n columns and all
cross-ratios below c*_n converges, for all marginals and starts. Then:

* c*_2 is infinite (now Lean-verified);
* for six columns, 13.93 ≤ c*_6 ≤ 2^64 ≈ 1.84·10^19. The upper bound is now
  supplied by the separately Lean-certified optimized 24×6 witness; the
  original 36×6 witness and first 24×6 reduction have largest ratio 2^68.

Narrowing this bracket from both sides is a natural research program. From above, find
counterexamples with smaller cross-ratios. From below, prove convergence past Ma's bound, which
the triangle-inequality step in Ma's proof suggests is not sharp.

### 4. Optimal transport from feasible starts

Ma's OT counterexample starts from an infeasible point. Hou and Toh's convergence proof needs a
feasible start and a large penalty. The open question is whether BDRS for OT can fail from a
feasible start, such as the product of the two marginals, with a small penalty. This is
secondary to the matrix scaling questions, but closest to how BDRS is actually used.

## What the solver is asked

**Rotating-cycle queries (SAT means a counterexample).** Choose a number of columns n, block sizes
dividing n, integer exponent seeds for the circulant blocks, and a starting vector q with
distinct entries. The cycle exists exactly when Bw = p has a strictly positive solution w.

* For fixed seeds and q, this is a linear feasibility problem.
* The outer search over exponent tables is combinatorial, which suits CDCL(T) with linear real
  arithmetic, or enumeration combined with linear programming.
* Targets: four and five columns, and fewer rows or smaller exponents for six columns.
* A SAT result is certified by exact rational arithmetic plus the scaling-invariance argument.

**General orbit queries.** For cycles that do not come from rotations, the period-p orbit
equations are a polynomial system, as before. Periods 2 and 3 are already excluded, so the
search starts at period 4, beginning with three-column matrices.

**Stability queries.** For a certified cycle, the linearization over one full period decides
whether the cycle attracts or repels. Certifying with interval arithmetic that its spectral radius
lies below 1 would establish a robust counterexample. Certifying that it lies above 1 records
fragility.

**Contraction queries (UNSAT means convergence on a box).** As in the first version of this file:
show that some number of steps of the recurrence contracts in a fixed weighted norm, for all
parameters in a box. This is the route for extending convergence past Ma's bound, or into
three-column classes, region by region.

A Lean-verified result of any of these kinds counts toward the open questions above. Reproducing
a published result counts as certification, not as a discovery.

## Constraints to prove

**Already written, needing Lean:**

* R1, R2 and R3;
* the two-column convergence proof and its link to the actual algorithm;
* the period-2 and period-3 exclusions;
* Ma's May theorem, which is short.

**New targets:**

* Does the period exclusion extend to period 4? The period-2 proof uses monotonicity of the map
  z ↦ M^T(r/(Mz)). The period-3 proof uses concavity of Σ r_i log((Mz)_i) around the cycle plus a
  cubic sum-of-squares inequality. Finding exactly where these arguments break at period 4
  either rules out four-column rotating cycles or shows what a period-4 cycle needs.
* Are rotating cycles always repelling? A proof would show that Ma-type counterexamples are
  inherently fragile, and that robust failure needs a different mechanism.
* Local stability of the fixed point. A linearization at the fixed point gives eigenvalues λ with
  λ² − 2μλ + μ = 0 for each Sinkhorn Jacobian eigenvalue μ ∈ [0, 1), so |λ| = √μ < 1; this needs
  a proof.
* Whether Ma's convergence bound can be raised, for example by an argument that keeps the sign
  information his triangle-inequality step discards.

## Known observations

These are numerical observations, not results.

* Random positive matrices up to 4×4, with Δ(M) up to about 65, almost all converged.
* The 36×6 cycle holds for about 900 steps in 80-digit arithmetic, then breaks; rounding error
  grows by roughly 1.23× per step.
* Perturbations of 10^-6 to 0.3 in the start or the matrix all led to convergence within a few
  hundred steps.
* Floating-point runs on the witness should therefore converge, which explains why failure was
  never seen in practice.

## Current progress

| Columns | Convergence known | Failure known | Smallest failing size known | Status |
| ---------- | ---------- | ---------- | ---------- | ---------- |
| 2 | All positive matrices (complete Lean proof) | No | — | Certified convergence |
| 3 | Δ(M) < 2.6339 (Ma); new certified marginal-overlap classes, including full-rank 3×3 families with unbounded ratios | No | — | General case open |
| 4 | Δ(M) < 2.6339 (Ma); new certified marginal-overlap classes | No | — | General case open |
| 5 | Δ(M) < 2.6339 (Ma); new certified marginal-overlap classes | No | — | General case open |
| 6 | Δ(M) < 2.6339 (Ma); additional classes above | Yes | 12×6 (complete independently rebuilt Lean theorem, all rows distinct) | Row minimum open |

## Out of scope for now

* Nonnegative matrices with zero entries, where even Sinkhorn's algorithm needs support
  conditions.
* BDRS for general monotone inclusions.

## References

* Shiqian Ma. Convergence of BDRS as a Matrix Scaling Algorithm. Optimization Online, May 2026.
* Shiqian Ma. BDRS Can Fail for Matrix Scaling and Optimal Transport. Optimization Online, September 2026.
* Di Hou, Kim-Chuan Toh. A Logarithmic-dual-update Bregman ADMM for Optimal Transport. arXiv:2610.08087, 2026.
* Samuel J. K. Chin, Maximilian Schiffer. Annealed Sinkhorn with Momentum: Certified Unregularized Optimal Transport in Linear Memory. arXiv:2609.33814, 2026.
* Yifan Xu, Shiqian Ma. GPU-Accelerated Bregman Douglas–Rachford Splitting for Discrete Optimal Transport. arXiv:2610.04715, 2026.
* Shiqian Ma, Lin Xiao, Renbo Zhao. Bregman Douglas-Rachford splitting method. arXiv:2509.08739, 2025.
* W. P. Heath, J. Carrasco, M. de la Sen. Second-order counterexamples to the discrete-time Kalman conjecture. Automatica 60:140–144, 2015.
* R. Sinkhorn. Diagonal equivalence to matrices with prescribed row and column sums. American Mathematical Monthly 74(4):402–405, 1967.
* G. Birkhoff. Extensions of Jentzsch's theorem. Transactions of the American Mathematical Society 85:219–227, 1957.
