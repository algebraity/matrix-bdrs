# Shrinking the 7×5 candidate (Claude Code), 2026-11-16

This file records one human prompt and what was done in response. It sits beside the
[main research ledger](RESEARCH_LOG.md), the [prompt archive](USER_PROMPTS.md) and the earlier
[new-ideas session record](CLAUDE_NEW_IDEAS_20261116.md). None of the four-agent team's files
was edited. All times are UTC and come from clock calls unless marked "approx.".

**Status (19:50 UTC).** Round 1 (three agents, 17:42–19:43) is complete and summarized below.
Round 2 (two agents, launched 19:44, deadline 21:45) is running; section 8 is filled in when it
reports.

**What the words mean here.** "Point certificate": an exact rational model with a
directed-interval period-six root and phase-separation certificate that passes the team's
`certify.py`, `check.py` and `check_posterior.py` at 330 digits. That is the evidence level the
team's 7×5 example had before its Lean binding. "Certified attracting": in addition, an interval
bound below one on the spectral radius of the six-step return map over the whole certified box
(`stability.py`, written in this session, run once by its author). Nothing in this file has a
specialized Lean theorem or a review by Agents 2–4. Everything else is numerical exploration.

## 1. Prompts

Received at session start; first clock reading **17:40:16**. Later prompts are quoted in the
timeline at the time they were seen.

> Read this repository and understand the structure of the project and the team of agents
> working on it. I want you to try to take the recent 7x5 counterexample and squish it down to
> 6x5 or even 7x4 or 6x4 and then even smaller if you can. You can run one subagent for each of
> these for now, and summarize the results in the end in the way that the last Claude agent did.

## 2. Timeline

| UTC | Action |
| --- | --- |
| 17:40:16 | Session start. Read README, PROBLEM.md, PROCESS.md, the earlier session record, the tail of RESEARCH_LOG.md and USER_PROMPTS.md. |
| 17:40–17:41 | Read the team's 7×5 work: `proofs/7x5/claude_tropical_candidate/` (certification plan, lower-contrast model, compact model), `results/7x5/claude_tropical_candidate/AGENT3_AUDIT.md` (two exact rational 7×5 models with directed-interval root certificates replayed at 330 digits; specialised Lean binding pending), and the earlier scripts in `.work/claude-ideas-20261116/`. Host load: 37 team solver processes on 80 cores. |
| 17:41:38 | Created scratch directories `.work/claude-shrink-20261116/{6x5,7x4,6x4}/`. |
| 17:42 approx. | Launched three background search agents, one per target shape, each limited to 6 concurrent processes and about 75 minutes. |
| 18:13:11 | Human asked "Are there any results so far?". Read the agents' `NOTES.md` files and answered: interval point certificates reported at 6×5, 7×4, 6×4, 5×5 and 5×4 (agents' own notes, not yet checked by the coordinator). |
| 18:16:40 | Human: "Keep working to push the highest known counterexamples down in rows, cols, and diagonal." Extended all three agents to 19:50 with separate directions: rows (4×5, 4×4, 3×n), columns (m×3 at any m), diagonal (4×4, 4×3, 3×3). |
| 18:18:17–18:18:24 | Coordinator's own check of 13 certificates (`.work/claude-shrink-20261116/verify/`): the team's `check.py` at 330 digits re-run on each (13 of 13 exit 0, status PASS), and a separately written 140-digit script (`verify.py`: exact rank and row-proportionality with rationals, Newton residual, literal BDRS replay for four periods). Results in section 4. |
| 18:22:40 | Human: "New division of labor: you are exclusively responsible for the counterexample search and the Codex team works on proofs of convergence for small shapes." (The matching instruction to the team is in USER_PROMPTS.md at 18:18:45.) Searches continue unchanged. |
| 18:35 approx. | Human: "update the README awhile with the 5x4 counterexample and also update the graphic/chart to have more red x's where they need to be. Also expand the numbers instead of having 3-6 in one row." |
| 18:35 approx. | The Claude Code session restarted. The 7×4 and 6×4 agents were lost in process; their files and notes were intact. The 6×5 agent's jobs kept running. |
| 18:37 | Launched replacement agents for the column direction (m×3) and the diagonal (4×4 and below), continuing in the same directories and notes, deadline 19:50. |
| 18:37:36 | Coordinator check of three more 5×4 certificates (C_lc2 at 2^1018, ATT, ATT_lc): team `check.py` and `check_posterior.py` PASS at 330 digits, own 140-digit replay consistent. All microscopic. |
| 18:38:45 | Promoted the lowest-contrast 5×4 (C_lc2, sha256 66ab38d4…25b4) to [results/5x4/continuation_six_cycle](../../5x4/continuation_six_cycle/REPORT.md) with code in `code/5x4/continuation_six_cycle/`; `check.sh` re-run from the repository root: all PASS. |
| 18:39:37 | Human: "Is there an even better counterexample yet, e.g. 4x4?" Answer: no. Smallest certified shape is 5×4; every attempt at 4×4, m×3 and 4×5 so far has stalled (see the agents' notes). |
| 18:40:19 | README edited (three changes only): shape map rows 3–6 expanded and ❌† added for m ≥ 5, n ≥ 4 where no Lean proof exists; new section "Four columns, five rows"; one sentence on splitting lifts of the 5×4. The legend states that ❌† is interval-certified with Lean pending. |
| 18:57:02 | Human: "Did the open set of 5x4 counterexamples work out?" At that time the attraction was numerical only (agents' 80-digit perturbed replays). |
| 18:58:00–18:58:03 | Coordinator wrote and ran an interval stability test (`verify/stability.py`: enclosure of the six-step return-map derivative over the whole certified box with the team checker's own `system`, then interval squaring). 5×4 ATT and ATT_lc: ‖A⁸‖ ≤ 0.756, spectral radius < 0.966, PASS. 5×5 MATT (order-one oscillation, cross-ratio 2^319, found by the row agent at 18:50): ‖A⁴‖ ≤ 0.548, spectral radius < 0.861, PASS. Control on the saddle 5×4 C_lc2: not certified, as expected. |
| 18:58:32–18:58:35 | Numerical illustration: every entry of M and v perturbed by exp(ε·N(0,1)), ε = 1e-4 and 1e-2, literal BDRS at 80 digits for 250 periods; all four runs (5×4 and 5×5) settle on a six-cycle with the same phase separation. |
| 18:59:10–19:00:24 | Promoted both attracting examples to [results/5x4/attracting_six_cycle](../../5x4/attracting_six_cycle/REPORT.md) and [results/5x5/attracting_six_cycle](../../5x5/attracting_six_cycle/REPORT.md) with scripts in `code/5x4/attracting_six_cycle/`; `check.sh` re-run from the repository root, all PASS. The openness step is a paper argument in the 5×4 report. |
| 19:21:10 | Row agent finished (no leads left): 21 point certificates at 6×5, 5×5 and 5×4, including a 5×4 with order-one oscillation (M1_cs, 19:04); four rows not reached (20 pattern walks and 277,311 LPs at 4×5, 20 walks and 222,126 LPs at 4×4, about 65 row kills toward four rows, all without a result; none of this excludes four rows). |
| 19:22:00–19:22:44 | Coordinator check of five late certificates (team checkers PASS, own replay consistent) and stability test: 5×4 M1_cs attracting (‖A²⁵⁶‖ ≤ 0.030, ρ < 0.987), 5×4 M1_scaled attracting (ρ < 0.988), 5×5 M2 attracting (ρ < 0.351, cross-ratio 2^29649); 5×4 M1 and 5×5 M1_scaled are saddles (not certified attracting). Perturbed 80-digit replay of M1_cs: ε = 1e-4 returns to the cycle, ε = 1e-2 leaves the basin and converges. |
| 19:23:20 | Promoted M1_cs to [results/5x4/macroscopic_six_cycle](../../5x4/macroscopic_six_cycle/REPORT.md). Corrected the README sentence and three reports that said no order-one 5×4 was known. |
| 19:41:05 | Diagonal agent (replacement) finished: no 4×4, 4×3, 3×4 or 3×3 cycle. It identified the mechanism of the 5×4 cycle (one heavy row, one heavy column, three light columns passing a dip, a full reset each period) and ran exhaustive searches in that reduced tropical model: 3×3 periods 4 and 5, 4×3 period 4, and 4×4 period 6 with the 5×4 opening are infeasible there (floating-point MILP and LP-pruned search, tropical limit, this architecture only); 3×3 period 6, 3×4, 4×4 periods 4–8 undecided at the time limits. About 1.2 million float64 forward runs at 4×4 and 3×3 found no attracting cycle (not rigorous). |
| 19:42:57 | Human: "What is the current status?" Answered from the notes and the reports. |
| 19:43 | Column agent (replacement) finished: nothing at three columns. By-product: an 11×4 point certificate with cross-ratio 2^208 (row error 1.94), from the team's compact 11×5 model by column deletion. Its tropical MILP verdicts are in section 5. |
| 19:44 | Launched round 2: two agents (tropical decision; finite-contrast continuation), up to 8 processes each, deadline 21:45. |
| 19:45:22–19:46:07 | Coordinator checks of the 11×4, 6×5 B_scaled, 7×4 low-contrast, 6×4 A and B certificates (team checkers PASS; stability test: only 6×4 A is attracting). Promoted the 6×5, 7×4 and 6×4 examples to `results/<shape>/continuation_six_cycle/` with generated reports and `check.sh` scripts, all run from the repository root. |
| 19:47:09–19:47:20 | Coordinator re-ran the team's `check.py` at 330 digits on all 31 certificate files the agents produced: 31 of 31 PASS. |
| 19:47 | Round-1 summary written (sections 3–7). |
| 21:04 | Round-2 continuation agent finished: no shape below 5×4, but 34 further point certificates, including failures with largest cross-ratio below 2^64 (8×6, 16×6, 32×6). |
| 21:05:16–21:05:39 | Coordinator re-ran the team's `check.py` at 330 digits on all 34 round-2 certificates (34 of 34 PASS), and the 140-digit literal replay and the interval stability test on ten of them; results agree with the agent's manifest. |
| 21:06:25 | Promoted six of them to `results/` with generated reports and `check.sh` scripts (8×6, 16×6, 32×6 low cross-ratio; 6×4 attracting; 6×4 and 6×5 low contrast), all run from the repository root. |
| 21:33 | Round-2 tropical agent finished: no tropical cycle below 5×4, nothing new certified; 4×4 at period six undecided. Details in section 8.3. |
| 21:34:16 | Host check: the team's 37 solver processes are no longer running (load average 3). |
| 21:35 | Coordinator launched the agent's resumable 64-part exhaustive search for a strict tropical 4×4 period-six cycle (`round2_tropical/jobs_A_full.txt`, 20 processes, 20,000 s cap per part, output `logs/exA_full.jsonl`). No agent attached; the result is reported when it exits. |

## 3. Agents

Each agent worked only in its own scratch directory under `.work/claude-shrink-20261116/`, kept
a timestamped `NOTES.md` there, read but did not modify the team's code, and had to replay any
candidate at 100 digits and pass the team's interval certifier before calling it certified.

| Agent | Ran | Direction | Outcome |
| --- | --- | --- | --- |
| Row agent (`6x5/`) | 17:43–19:21 | Remove rows: 6×5, then fewest rows at five and four columns | 21 point certificates at 6×5, 5×5, 5×4; four rows not reached |
| Column agent (`7x4/`) | 17:42–18:35, replacement 18:37–19:43 | Remove columns: 7×4, then three columns at any row count | 4 point certificates at 7×4 and 11×4; three columns not reached |
| Diagonal agent (`6x4/`) | 17:42–18:35, replacement 18:37–19:41 | 6×4, then 4×4 and below | point certificates at 6×4 and 5×4; nothing at 4×4, 4×3, 3×4, 3×3 |

The first column and diagonal agents were lost when the Claude Code session restarted at about
18:35; replacements continued from their notes.

## 4. Results of round 1

### 4.1 The frontier

Smallest certified failing shape: **5×4**. Before this session the smallest were 7×5 (Lean),
7×6 (Lean) and 8×5 (Lean); no four-column failure was known at any row count.

| Shape | Report | Largest cross-ratio | Cycle row error (L1, max 2) | Attracting | sha256 (first 12) |
| :-- | :-- | --: | --: | :-- | :-- |
| 7×4 | [results/7x4/continuation_six_cycle](../../7x4/continuation_six_cycle/REPORT.md) | 2^275 | 1.65 | no (saddle) | 56270d017fb1 |
| 6×5 | [results/6x5/continuation_six_cycle](../../6x5/continuation_six_cycle/REPORT.md) | 2^414 | 1.29 | no (saddle) | 119399f9de20 |
| 6×4 | [results/6x4/continuation_six_cycle](../../6x4/continuation_six_cycle/REPORT.md) | 2^5659 | 2.0 | no (saddle) | 3aea0fb21e79 |
| 5×5 | [results/5x5/attracting_six_cycle](../../5x5/attracting_six_cycle/REPORT.md) | 2^319 | 1.41 | certified, ρ < 0.861 | e8d1a0b5c640 |
| 5×4 | [results/5x4/continuation_six_cycle](../../5x4/continuation_six_cycle/REPORT.md) | 2^1018 | 4.1e-16 | no (saddle) | 66ab38d4dcac |
| 5×4 | [results/5x4/attracting_six_cycle](../../5x4/attracting_six_cycle/REPORT.md) | 2^1135 | 3.8e-16 | certified, ρ < 0.966 | 30f283ab6bd4 |
| 5×4 | [results/5x4/macroscopic_six_cycle](../../5x4/macroscopic_six_cycle/REPORT.md) | 2^6704 | 0.80 | certified, ρ < 0.987 | f6cd26a33148 |

All are period six with six distinct phases, full column rank and pairwise non-proportional
rows (exact rational checks). Each report has a `check.sh` under `code/` that re-runs the two
team interval replays, the stability test and a 140-digit literal replay from the repository
root; all were run by the coordinator between 18:38 and 19:46 and pass.

Further point certificates that stay in `.work/` (all re-checked by the coordinator with the
team's `check.py` at 330 digits): 6×5 A, B, C; 7×4 kill3, kill4; 6×4 A (microscopic, certified
attracting, ρ < 0.596); 5×5 A, C, D, C_scaled, C_lc (microscopic), M1, M3 (saddles, row error
2.0), M2 (row error 2.0, certified attracting with ρ < 0.351, cross-ratio 2^29649), M1_scaled
(2^316, saddle); 5×4 A0, n22, A0s, C_scaled, ATT, margin_s4000, M1, M1_scaled; 11×4 (2^208, row
error 1.94, saddle), the lowest-contrast four-column cycle found. The row agent's
`6x5/MANIFEST.md` lists its 21 with hashes.

### 4.2 Open sets of failures

The 5×5 and two of the 5×4 examples have certified attracting cycles. The
[paper argument](../../5x4/attracting_six_cycle/REPORT.md#from-an-attracting-periodic-point-to-an-open-set-paper-argument)
(uniform contraction with parameters, persistence of distinct phases, projective reduction)
then gives nonconvergence on an open set of (M, v), and of (M, r, c, v). It is unreviewed. The
size of the sets is not quantified. Numerical illustration with every entry of M and v
perturbed by exp(ε·N(0,1)), 80-digit literal BDRS: the 5×5 and the low-contrast attracting 5×4
return to a six-cycle for ε = 1e-4 and 1e-2; the order-one 5×4 returns for ε = 1e-4 and
converges for ε = 1e-2. A float64 test by the column agent with 0.1-nat noise on K, log r and
log c lost the attracting 5×4 cycle in 2000 of 2000 draws.

Float64 observations by the row agent, not verified at higher precision: along the overall
scale, the attracting stretch of each family lies between a fold and a Neimark–Sacker point
(5×4) or a period doubling (5×5); beyond it the 5×5 family shows a period-12 attractor, then
period 24, then bounded aperiodic motion, then collapse to the fixed point.

### 4.3 How the reductions worked

1. **Row and column deletion by continuation.** On the family of real cycles with all of K, r,
   c free (float64 multiple shooting in log coordinates, least-norm Newton corrector), move
   until one row's share of every column sum, or one column's share of every row sum, is
   negligible at every phase; delete it; re-solve. This gave 7×5 → 6×5 → 5×5, 7×5 → 7×4 → 6×4 →
   5×4 and 11×5 → 11×4.
2. **Exact column merge.** In every 5×5 obtained by deletion, two columns kept a constant state
   ratio over the cycle (the same heavy row dominated both at every phase). Such columns merge
   exactly, the inverse of the column-splitting lift: 5×5 → 5×4.
3. **Pattern walk plus lift.** An LP-guided walk over tropical dominance patterns, seeded from
   a known cycle's pattern with a row or column removed and filtered by an LP condition for
   order-one oscillation, then a Newton lift at large scale. This gave the order-one 5×5 and
   5×4 examples.
4. **Contrast reduction.** Uniform shrink of the logarithmic data with least-norm correction,
   raising of kernel entries that are irrelevant at every phase, and descent on the
   double-centred kernel norm.
5. **Attracting twins.** Pseudo-arclength continuation in the overall scale around the fold
   next to each scaled cycle; the branch on the far side of the fold is attracting on a short
   stretch.

The tropical row and column **merge** LPs that produced the 7×5 from the 8×5 found nothing
this time; all progress came from the real-cycle methods above.

### 4.4 Mechanism (diagonal agent, tropical level)

The kill-derived 5×4 cycle is reproduced exactly by a reduced model: one heavy row equal to
the column masses, one heavy column untouched by the four light rows, and three light columns.
Each period contains a full reset (the heavy row dominates every column), after which the
momentum term re-injects the negated pre-reset state; a dip is then passed from column to
column over three steps. Inside that dominance pattern the oscillation amplitude is
exponentially small in the scale (row agent's LP), which is why those examples are
microscopic. The order-one examples use a different pattern in which a light row dominates
the heavy column at some phases.

## 5. Negative findings of round 1

None of these excludes a real cycle at the shape concerned.

* **Four rows.** About 65 row-deletion continuations toward four rows (from 5×5 A, C, D, M1–M3
  and six 5×4 cycles) stalled or were stationary; most apparent progress was uniform scale
  shrink into a fold. Row-merge homotopies: 0 of about 70 runs completed. Seeded pattern walks:
  4×5, 20 walks and 277,311 LPs; 4×4, 20 + 10 + further walks and over 300,000 LPs; no strict
  pattern.
* **Three columns.** Column-deletion continuations: 0 of 44 + 4 from 7×4 seeds, 0 of 20 from
  8×4–12×4 seeds. Merge steering: 0 of 25 runs. A survey of 13 certified four-column cycles
  found no near-constant column state ratio (smallest variation 40.7 nats) and no negligible
  column. Seeded walks at 5×3, 6×3: about 160,000 LPs, no strict pattern.
* **Tropical MILP and exhaustive LP-pruned search** (scipy HiGHS, floating point, no checked
  certificate; parameters in a bounded box). Reported infeasible: 3×3 at periods 4, 5 and (in
  the unrestricted model at margin 0.002) 6; 4×3 at period 4; three columns at **any** row
  count at period 4, with and without a strictness margin; 4×4 at period 6 when the first
  three phases are fixed to open like the 5×4 cycle. Undecided at the time limits: three
  columns at any row count at periods 5 and 6, 4×3 at periods 5 and 6, 3×4, 4×4 at periods 4
  to 8. The from-scratch 5×4 controls did **not** rediscover the known cycle within 800–1200 s,
  so the undecided runs carry no information.
* **From-scratch real searches** (multi-start free-parameter solvers, forward iteration of
  about 1.2 million random float64 instances at 4×4 and 3×3) found nothing, and their controls
  could not rediscover known cycles either.
* **Earlier tropical merge LPs** on the 7×5, 8×5 and 9×5 patterns (row merges, column merges,
  simultaneous merges; about 550,000 LPs in total): no strict pattern.
* An SMT search over patterns was not run: installing z3 for this user was denied by the
  permission system and not worked around.

## 6. Repository changes made in this session

* `README.md`: shape map rows 3–6 expanded; ❌† (interval-certified, Lean pending) for every
  shape with m ≥ 5 and n ≥ 4 that lacks a Lean proof; new section "Four columns, five rows";
  one sentence on splitting lifts of the 5×4 and one linking the order-one 5×4 and the
  attracting 5×5.
* New result reports and data: `results/5x4/{continuation,attracting,macroscopic}_six_cycle/`,
  `results/5x5/attracting_six_cycle/`, `results/{6x5,7x4,6x4}/continuation_six_cycle/`.
* New code: `code/5x4/continuation_six_cycle/` (`prepare_generic.py`, `literal_replay.py`,
  `check.sh`), `code/5x4/attracting_six_cycle/` (`stability.py`, `perturbed_replay.py`,
  `check.sh`), `code/5x4/macroscopic_six_cycle/check.sh`,
  `code/{6x5,7x4,6x4}/continuation_six_cycle/check.sh`.
* This record. No file of the four-agent team was modified, and no git operation was
  performed.

## 7. What should happen to these results

1. **Independent replay of `stability.py`** on the three attracting examples, and a review of
   the openness argument. Both are short.
2. **Lean binding** for one small example. The 5×5 attracting example has the mildest numbers
   (entries down to 1e-57, cross-ratio 2^319) and is the natural candidate for the existing
   compact-state pipeline; the 5×4 examples need posterior tables at far higher precision.
3. The README legend distinguishes ❌ (Lean) from ❌† (interval certificate); it should be
   revisited when a Lean binding exists.

## 8. Round 2

Launched 19:44, two agents with up to 8 processes each.

| Agent | Directory | Task | State |
| --- | --- | --- | --- |
| Finite-contrast continuation | `round2_continuation/` | Pseudo-arclength and fold continuation for row and column kills from the low-contrast cycles; kills on attracting cycles; the period-12 branch; a survey for exact row merges | finished 21:04 |
| Tropical decision | `round2_tropical/` | Make the from-scratch 5×4 control succeed, then decide tropical period-p cycles at 4×4, 4×5, 3×4, 4×3, three columns at any row count and 3×3; lift and certify anything feasible | finished 21:33 |

### 8.1 Continuation agent: the shape frontier did not move

No 4×n, no m×3, no 4×4. In the low-contrast regime every chain stops where round 1 stopped:
six rows at four columns for order-one cycles, five rows at five columns. About 60 further
row-kill runs (long kills up to 700 s, analytic-gradient kills on every row, basin hopping on
the cycle manifold, split-a-column-then-kill) gave no kill. Column kills from 11×4, 10×4, 9×4,
7×4 and the 5×5 all reach stationary points; every column has a role. A row survey found
near-mergeable row pairs only in the many-row four-column seeds, none in any 5×5, 5×4, 6×4,
6×5 or 7×4 cycle (smallest variation 9.1 nats). The agent's float64 reading of the 6×4 stall:
two heavy rows share the heavy column in fixed proportion at four phases, and at the one phase
where one leaves the other is the sole holder, so neither can be removed. None of this
excludes smaller shapes; the agent's conclusion is that a smaller shape needs a new core
pattern rather than more continuation.

### 8.2 Continuation agent: lower cross-ratios (new)

Contrast descent applied to the team's compact models as numerical starting points, with row
splitting to gain freedom, gave failures whose **largest cross-ratio is below the 2^64 of the
Lean-certified 24×6 example**. These are new rational models with point certificates, not the
team's Lean-certified matrices.

| Shape | Report | Largest cross-ratio | Cycle row error | Attracting | sha256 (first 12) |
| :-- | :-- | --: | --: | :-- | :-- |
| 32×6 | [results/32x6/low_cross_ratio_six_cycle](../../32x6/low_cross_ratio_six_cycle/REPORT.md) | 2^53.48 | 1.23 | no (near a fold) | 75f31f39 |
| 16×6 | [results/16x6/low_cross_ratio_six_cycle](../../16x6/low_cross_ratio_six_cycle/REPORT.md) | 2^53.88 | 1.25 | certified, ρ < 0.928 | ea76bf56 |
| 8×6 | [results/8x6/low_cross_ratio_six_cycle](../../8x6/low_cross_ratio_six_cycle/REPORT.md) | 2^58.00 | 0.87 | certified, ρ < 0.858 | c041702c |

All entries of these matrices lie within about 13 decimal orders (smallest marginals about
1e-10 for rows, 1e-4 for columns). Each family stops at a fold: 8×6 at 2^57.4, 16×6 and 32×6
near 2^53.5; more rows lowered the floor by a few powers of two. The 12×6, 18×6 and 24×6
models were not tried.

Lowest certified cross-ratio per shape after round 2 (period six unless stated; all in
`round2_continuation/MANIFEST.md`, starred ones promoted to `results/`):

| Shape | Largest cross-ratio | Cycle row error | Attracting |
| :-- | --: | --: | :-- |
| 5×5 | 2^219.9 | 0.86 | no |
| 5×5 (row error 1.9989) | 2^341.8 | 2.0 | certified, ρ < 0.995 |
| 5×5, period 12 | 2^328.3 | 1.57 | certified (agent's run), ρ ≤ 0.587 |
| 5×5, period 24 | 2^333.7 | 1.63 | certified (agent's run), ρ ≤ 0.801 |
| 6×4 * | 2^230.8 | 0.88 | no |
| 6×4 * | 2^304.1 | 1.19 | certified, ρ < 0.878 |
| 7×4 | 2^192.0 | 1.95 | no |
| 8×4 | 2^160.0 | 2.00 | no |
| 10×4 | 2^142.7 | 1.83 | certified (agent's run), ρ ≤ 0.9985 |
| 6×5 * | 2^94.5 | 0.87 | no |
| 7×5 | 2^85.0 | 1.99 | no |
| 8×5, 9×5 | 2^79.9, 2^79.1 | 1.91, 1.73 | no |
| 10×5, 12×5 | 2^73.7, 2^72.7 | 1.77, 1.94 | no |
| 10×6 | 2^77.9 | 1.86 | no |

The period-12 and period-24 cycles are the first certified cycles of period other than six in
this project (66 of 66 and 276 of 276 phase pairs separated).

### 8.3 Tropical decision agent

Without an SMT solver for this account, the agent wrote a disjunctive branch-and-bound on
scipy's HiGHS LP binding (`round2_tropical/bb2.py`) for the unrestricted m×n tropical map, with
parameters in the box |K|, |ρ|, |γ| ≤ 4 in units of the largest velocity difference.

**The from-scratch control failed.** Twelve from-scratch runs at 5×4, period six (240,000 to
860,000 LPs each) did not find the known cycle. Seeded and partially fixed versions did
(for example all 24 column owners free with the 30 row dominances fixed: found after 270,884
LPs). So only completed exhaustive runs carry information; time-limited runs carry none.

Exhausted with no cycle (floating-point LP verdicts, not proofs; "tied" means dominance margin
zero, that is, no non-constant tropical orbit of period dividing p in the box; "strict" means
margin 0.0005):

| Shape | Period | Kind | LPs |
| :-- | :-: | :-- | --: |
| 3×3 | 4, 5, 6 | tied | 20,897; 190,475; 1,567,844 |
| 3×3 | 7 | strict | 723,938 |
| 3×4 | 4 | tied | 581,565 |
| 3×4 | 5, 6 | strict | 1,081,045; 5,113,100 |
| 4×3 | 4 | tied | 429,667 |
| 4×3 | 5, 6 | strict | 898,330; 5,700,225 |
| 4×4 | 4 | strict | 4,747,361 |
| three columns, any row count | 4 | tied | 77,261 |
| 2×3 | 6, 8 | tied | 9,634; 138,870 |
| 2×4 | 6 | tied | 201,755 |

These concern the infinite-contrast limit inside a bounded box. They do not exclude real
cycles at finite contrast or with essential ties of the kind the 7×6 example has, and they are
not certificates.

Not decided: 4×4 at periods 5 to 8 (period six: 4 of 64 parts ran 14–20 minutes without
finishing; the coordinator's full run is in the timeline); 4×5 at period six; 3×4 and 4×3 at
period seven and above; three columns at any row count at periods five and six; 3×3 at period
eight.

Seeded searches at four rows, all without a cycle: 4×4 within two pattern changes of 35
5×4-minus-a-row seeds (175 jobs, 64 neighbourhoods exhausted); 4×5 within two changes of
5×5-minus-a-row seeds (44 of 75 jobs, 6 exhausted); others time-capped and uninformative.
Forward simulation of the tropical map does not find even the super-attracting 5×5 pattern
reliably (6% of starts at state noise 5e-4), and found nothing in 200,000 runs after deleting
a row or column.

A structural remark by the agent, unreviewed: with y = −b the tropical reduced map is
y_{k+1} = P(2y_k − y_{k−1}) − γ, where P is the ρ-weighted tropical projection onto the
max-plus cone spanned by the rows of K, a reflect–project–translate iteration.

## 9. State at 21:36 UTC and open leads

* Smallest certified failing shape: 5×4 (unchanged since 18:10). Lowest certified largest
  cross-ratio: 2^53.5 at 32×6, 2^53.9 attracting at 16×6.
* Running: the exhaustive tropical 4×4 period-six search (section 2, 21:35).
* Leads not yet taken: contrast descent with row splitting on the 12×6, 18×6 and 24×6 models
  (the continuation agent expects cross-ratios below 2^53); a real SMT solver for the pattern
  queries (needs z3 or cvc5 for this account); a reduced model for the order-one 6×4 design at
  4×4; exhaustive tropical runs at 4×4 periods 5, 7, 8 and three columns at any row count at
  periods 5 and 6.
