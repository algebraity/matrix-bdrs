# Claude Code work on matrix-bdrs: summary at the pause of 2026-11-18

Written at the user's request to pause the project (seen 02:15 UTC, 18 November 2026). It
covers everything done by Claude Code and its sub-agents from 16 November 16:25 UTC to
18 November 02:16 UTC. The four-agent Codex team's own closeout is
[campaign_closeout_20261118/REPORT.md](../campaign_closeout_20261118/REPORT.md); this file does
not repeat it. All times are UTC.

Nothing of this work is running. The searches were stopped at 02:15:57 and the last two
agents were told to summarize and stop.

## 1. What the words mean

| Level | Meaning |
| --- | --- |
| Lean | A formal theorem. **None of the results below has one**, except where the Codex team later formalized a candidate (the 7×5). |
| Point certificate | An exact rational model with a directed-interval period-six root and phase-separation certificate that passes the team's `certify.py`, `check.py` and `check_posterior.py` at 330 digits, plus a 140-digit literal replay. Combined with the team's general realization proof it gives a matrix on which BDRS does not converge. |
| Certified attracting | In addition, an interval bound below one on the spectral radius of the six-step return map over the whole certified box (`stability.py`, written here; never replayed by anyone else). |
| Paper argument | Written, not reviewed by anyone. |
| Agent proof | Written by a sub-agent, refereed once by another sub-agent, not read line by line by me or by a human. |
| Search | Floating-point or multi-precision exploration. A search that found nothing excludes nothing. |

## 2. Counterexamples

### 2.1 Shape

The smallest certified failing shape went from 7×5 to **5×4**. Before this work no failure
with four columns was known at any row count. By splitting rows and columns (paper argument,
the team's Lean lifts cover only their own families) every shape with at least five rows and
four columns fails.

| Shape | Report | Largest cross-ratio | Cycle row error (L1, max 2) | Attracting |
| :-- | :-- | --: | --: | :-- |
| 7×4 | [continuation](../../7x4/continuation_six_cycle/REPORT.md) | 2^275 | 1.65 | no |
| 6×5 | [continuation](../../6x5/continuation_six_cycle/REPORT.md), [low contrast](../../6x5/low_contrast_six_cycle/REPORT.md) | 2^94.5 | 0.87 | no |
| 6×4 | [continuation](../../6x4/continuation_six_cycle/REPORT.md), [low contrast](../../6x4/low_contrast_six_cycle/REPORT.md), [attracting](../../6x4/attracting_six_cycle/REPORT.md) | 2^231; 2^304 attracting | 0.88; 1.19 | yes (ρ < 0.878) |
| 5×5 | [attracting](../../5x5/attracting_six_cycle/REPORT.md) | 2^319 | 1.41 | yes (ρ < 0.861) |
| 5×4 | [continuation](../../5x4/continuation_six_cycle/REPORT.md) | 2^1018 | 4.1e-16 | no |
| 5×4 | [attracting](../../5x4/attracting_six_cycle/REPORT.md) | 2^1135 | 3.8e-16 | yes (ρ < 0.966) |
| 5×4 | [macroscopic](../../5x4/macroscopic_six_cycle/REPORT.md) | 2^6704 | 0.80 | yes (ρ < 0.987), very small basin |

All are point certificates of period six with six distinct phases, full column rank and
pairwise non-proportional rows. The 7×5 candidate from the first session was certified and
given a Lean theorem by the Codex team. About 100 further point certificates stay in
`.work/` (manifests in `6x5/MANIFEST.md`, `round2_continuation/MANIFEST.md`,
`round3_crossratio/MANIFEST.md`), including certified cycles of period 12 and 24 at 5×5.

### 2.2 Cross-ratio

The lowest largest cross-ratio of a certified failure went from the team's Lean-certified
2^64 (24×6) to **2^47.385** (33×6), at point-certificate level.

| Shape | Report | Largest cross-ratio | Cycle row error | Attracting |
| :-- | :-- | --: | --: | :-- |
| 33×6 | [low cross-ratio](../../33x6/low_cross_ratio_six_cycle/REPORT.md) | 2^47.385 | 1.31 | no (at a fold) |
| 33×6 | [attracting](../../33x6/attracting_low_cross_ratio_six_cycle/REPORT.md) | 2^47.41 | 1.31 | yes (ρ < 0.943) |
| 19×6 | [low cross-ratio](../../19x6/low_cross_ratio_six_cycle/REPORT.md) | 2^47.72 | 1.35 | yes (ρ < 0.951) |
| 16×6 | [earlier](../../16x6/low_cross_ratio_six_cycle/REPORT.md); 2^49.29 in `round3_crossratio/` | 2^49.29 | 1.60 | yes |
| 8×6 | [earlier](../../8x6/low_cross_ratio_six_cycle/REPORT.md); 2^56.38 in `round3_crossratio/` | 2^56.38 | 0.80 | yes |

Each family stops at a fold; the 18×6 and 24×6 starting models reach the same 16-row cycle.

### 2.3 Open sets of failures

For each certified attracting cycle, a paper argument (uniform contraction with parameters;
written in the [attracting 5×4 report](../../5x4/attracting_six_cycle/REPORT.md)) gives
non-convergence on an open set of matrices, marginals and starts. The size of the sets is not
quantified; perturbed 80-digit replays are illustrations only.

### 2.4 What was not found

No failure with three or four rows, or with three columns, by any method:

* continuation from every certified cycle (several hundred row- and column-deletion and merge
  attempts, including proper fold continuation at low contrast);
* exhaustive searches in the extreme-contrast (tropical) model, summarized in section 3;
* seeded searches around every known pattern with rows or columns deleted.

None of this is a proof that such shapes converge.

## 3. Extreme-contrast (tropical) searches: final counts

Floating-point LP branch-and-bound over dominance patterns, parameters in a bounded box
(size 4 in units of the largest velocity difference). "Tied" allows ties (dominance margin
zero), "strict" uses margin 0.0005. **Caveat found on 17 November:** the main engine
(`bb2.py`, `bb3.py`) pruned any LP whose solver status was neither optimal nor infeasible; a
sub-agent measured a rate of about 1.4e-4 such LPs in its own engines, a few of them feasible.
Verdicts from that engine are therefore weaker than "exhausted" suggests. Jobs run with
`bb2s.py` (from 20:10 on 17 November) and the any-column-count engine `bbw.py` re-solve such
LPs and reported none unresolved in the runs listed with ‡.

| Shape | Period | Kind | Coverage | Pattern found |
| :-- | :-: | :-- | :-- | :-: |
| 3×3 | 4, 5, 6 | tied | complete | none |
| 3×3 | 7 | strict | complete | none |
| 3×4 | 4, 5 | tied | complete | none |
| 3×4 | 6 | strict | complete | none |
| 4×3 | 4 | tied | complete | none |
| 4×3 | 5, 6 | strict | complete | none |
| 4×3 | 5 | tied | 12 of 16 parts | none |
| 4×4 | 4 | tied | complete (67 million LPs; 10 of 16 parts ‡) | none |
| 4×4 | 4, 5 | strict | complete | none |
| 4×4 | 6 | strict | complete: 53 parts and all 176 pieces of the other 11 (778 million LPs) | none |
| 4×4 | 5 | tied | 4 of 64 parts | none |
| 4×5 | 4 | strict | 12 of 16 parts | none |
| 4×5 | 5 | strict | 1 of 64 parts | none |
| 5×3 | 5 | tied | 10 of 25 parts | none |
| 5×3 | 6 | strict | 2 of 125 parts | none |
| 5×3 seeded from every known 5×4, 5×5 and 6×4 pattern | 6 | tied ‡ | 218 of 235 neighbourhoods | none |
| three columns, any row count | 4 | tied | complete | none |
| three columns, any row count | 5 | tied | 23 of 27 parts, plus 25 of 108 pieces of the rest | none |
| three rows, any column count ‡ | 3, 4, 5 | tied | complete | none |
| three rows, any column count ‡ | 6 | tied | 127 of 216 parts | none |
| four rows, any column count ‡ | 3, 4 | tied | complete (13.6 million LPs at period 4) | none |
| four rows, any column count ‡ | 5 | tied | none (estimated at 1e9 LPs or more) | — |
| four rows seeded from known five- and six-row patterns ‡ | 6 | tied | 656 of 751 neighbourhoods | none |

The engines recover known five-row cycles from partial patterns but never rediscovered one
from scratch within their time limits, so incomplete rows carry no information. The 4×4
period-six strict search is the only large one that ran to completion.

## 4. Work toward convergence proofs

### 4.1 Two rows, before the team's theorem (superseded)

[CLAUDE_2XN_IDEAS_20261116.md](../provenance/CLAUDE_2XN_IDEAS_20261116.md): the two-row map as
a damped oscillator with an exact one-step energy identity; an energy that fails about thirty
times less often than the team's then-current one; a multi-precision obstruction showing that
no one-step energy from an 11-term quadratic family works with universal constants, while
each hard matrix has its own. The team closed two rows the same evening with a different
energy (chord energy, Lean). The note is kept as a record.

### 4.2 After the team's closeout (18 November, 00:41–02:15)

* **Assessment.** The team was not close to "a counterexample needs five rows". Their Lean
  theorems cover two rows, two columns and rank at most two; general 3×3 is open; their final
  phase reduced and compared but produced no decreasing quantity for a general three-row
  matrix. Details in [CLAUDE_PROOF_20261118.md](../provenance/CLAUDE_PROOF_20261118.md).
* **A reformulation** ([notes](../../../proofs/general/column_reflection_form/NOTES.md),
  identities checked at 50 digits, not reviewed). In column variables BDRS re-applies the
  whole previous column scaling and then does one Sinkhorn sweep: β⁺ = G(2β − β⁻). If the
  sweep G satisfies a proximal-type three-point inequality in a fixed metric, the iteration
  converges; the two-column and the two-row theorems are both instances. The mean log
  auxiliary is monotone with increment KL(c ‖ σ), which is the team's drift theorem in these
  coordinates.
* **The team's last lead is dropped.** Every statement in their balanced-product body checks
  numerically, but its row-count-sensitive inequality (sector constant cot(π/m)) also holds on
  the certified five-row cycles with 25 and 61 orders of magnitude to spare, so it cannot
  separate four rows from five. The corresponding energy inequalities fail already for two
  rows. A cycle is a multi-step effect: each frozen step is stable.
* **Tropical two rows (agent proof).** In the extreme-contrast model every two-row orbit
  converges, for any column count, by a combinatorial argument; plus necessary conditions for
  a tropical cycle at any shape (at least three rows; some row must hold more than its target
  mass; excess can reappear only through a hand-over among three distinct rows), checked
  exactly on 97 known five- and six-row cycles. Three rows was not proved. Written in
  `.work/claude-proof-20261118/tropical4/PROOF_ATTEMPT.md`; see section 6 for its final state.
* **What a three-row energy can look like (numerical).** The two-row recipe (a potential of
  the current matrix plus the variance of the column velocity) provably cannot be carried over:
  closed chains of transitions that gain kinetic energy exist for three rows. See section 6.1.

### 4.3 Not proved

Convergence for three rows, four rows, three columns, or general 3×3. No new convergence
theorem came out of this work.

## 5. Corrections and slips worth knowing

1. A float-level claim that an 11-term energy family was infeasible was wrong (degenerate
   transitions normalised by their own size); it was retracted and replaced by a corrected,
   multi-precision result.
2. A float-level "convergence" of the energy-synthesis loop was an artefact of a weak attack
   step; stated in the note.
3. The queue wrapper `runqx.sh` was rewritten in place while queues were using it
   (17 November, 20:10); 28 jobs lost their results (about 100 cpu-hours). They were re-run;
   12 of the 28 had finished again when the project was paused.
4. One search job was queued twice. Several sub-agents briefly exceeded their process caps or
   killed their own shells with pattern kills; none touched other users' processes.
5. The LP-status caveat of section 3 applies to every tropical verdict obtained before the
   patch.
6. `stability.py` and the open-set argument have never been checked by anyone but their
   author.

## 6. Final state of the last two agents

### 6.1 What a three-row energy can look like (`lyap3/`, stopped 02:15)

Numerical, with every counted violation recomputed at 50 digits and the headline chains
replayed as literal BDRS runs; no interval arithmetic, no review. The agent's own summary
file was not written (its file write was refused by the harness); its report is condensed
here and its timestamped log is `.work/claude-proof-20261118/lyap3/NOTES.md`.

* **The two-row recipe fails at three rows.** An energy "potential of the current matrix plus
  ½Var_c(η)" can exist only if no closed chain of transitions gains kinetic energy. For many
  high-contrast three-row instances such closed chains exist: eight are stored with 50-digit
  data in `lyap3/CERTIFICATES.json` (gain ratios 1.01 to 2.25), and 67 more were confirmed at
  50 digits. Their states are reachable from column-rescaled copies of the matrix with
  positive starts, so this refutes the three-point inequality of the proof notes with that
  kinetic term on its natural domain. The starts involved are extreme (smallest normalised
  entry 1e-8 to 1e-26).
* **Two rows pass the same test:** no such chain in 55 two-row instances, as the theorem
  requires.
* **Nothing changes between four and five rows in this form.** Chains also exist for four
  rows (7 of 51 instances) and for random five-row instances; the form already fails at three.
* **Every one of ten kinetic terms tried fails** on some three-row instance, and no
  non-negative combination of them works across eight pooled hard instances (a certificate of
  seven chains, 50 digits).
* **For one fixed matrix with its literal starts the question is open.** A sampled linear
  program was feasible for three matrices and infeasible for a fourth, but the agent also
  found a case where the program is feasible although an exact chain refutes existence, so
  feasibility on samples is not evidence.
* **The best closed-form energy is not monotone.** Φ + ½Var_c(η), with Φ the Sinkhorn dual
  (the KL distance to the solution), is the best of eighteen candidates on literal orbits, yet
  it increases at some step in 3 to 16 of 69 instances depending on the step index, and it
  increases even on two-row instances.
* **What it suggests:** an energy for three rows cannot be a function of the current matrix
  plus one of these kinetic terms; it would have to remember the start scaling, or be
  monotone only over several steps.

### 6.2 The tropical (extreme-contrast) problem (`tropical4/`, stopped 02:19)

Proofs are in `.work/claude-proof-20261118/tropical4/PROOF_ATTEMPT.md`, the log in `NOTES.md`
there. Review status is the agent's: "refereed" means checked line by line by a second
sub-agent with its own scripts; nothing was reviewed by a human or by me. The agent's own
summary file was not written (the harness refused the write); its report is condensed here.

**Four rows is not proved. Three rows is not proved. Two rows is proved** (tropical model
only; the real two-row theorem is the team's, by a different route).

| Statement (tropical model) | Status |
| --- | --- |
| Two rows, any column count, ties allowed: every orbit converges; no non-constant periodic orbit | refereed |
| Monotone law: each heaviest column's velocity is non-decreasing, with increment equal to its own deficit; some column is saturated at every step | refereed |
| A periodic orbit has drift δ ≥ 0; sum rules for columns and rows; a cycle is an exactly periodic orbit of the infeasible problem with every column short by δ/p | refereed |
| Row velocities obey a max-plus linear recursion with "positive semidefinite" Gram matrices; δ is the maximal cycle mean of the period product; no circulation of velocity within one step | refereed |
| A periodic orbit in which no row ever holds more than its target mass is constant; with zero drift the heaviest row is static | refereed |
| From a state with no overweight row, overweight reappears only through a hand-over among three distinct rows (deliverer, carrier, strictly lighter receiver) | refereed in the second, shortened pass |
| A generic fixed point is a tree rooted at the heaviest row and is reached in 2·depth + 1 steps once the pattern is right (one more for the velocity) | refereed in the second pass, which corrected an off-by-one |
| "The linearization is nilpotent, so the fixed point attracts a neighbourhood" | not refereed |

Necessary conditions for a tropical cycle, proved and checked exactly on 97 known five-, six-
and nine-row cycles: at least three rows; some row overweight at some phase; if δ > 0 the
heaviest row is dislodged and some row owns a column heavier than itself at one phase and not
at another; if δ = 0 there are three mass levels with the lightest row overweight in a column
between the two light rows. Observed on the known cycles but not proved: δ > 0 always; the
critical walk visits at least three rows; a hand-over through the heaviest row always occurs.

Where three rows stands: the two-row argument fails at its first step, because the lightest
row can dislodge the heavy row while the other light row inherits the excess (smallest exact
example in `ex3_min.py`; it is a transient). Zero drift with three rows reduces to one loop
that was neither excluded nor realised; positive drift with three rows was not started. The
continuation of 02:13–02:16 is thinking only, unchecked.

Computations: exact brute force over small-integer data found no cycle (8.7 million 3×3
instances, 5.5 million 3×4, 1.0 million 4×3, and random 4×4 and 4×5 samples); the integers
are far smaller than the scale of the known cycles, so this excludes little.

The agent's judgement on finite contrast: the monotone law, the sum rules and the row
recursion carry over (they are known identities); the hand-over lemmas rest on single
dominant entries and have no known finite-contrast analogue.

## 7. Where everything is

| What | Where |
| --- | --- |
| Session records with timelines, counts and negative results | `results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md`, `CLAUDE_SHRINK_20261116.md`, `CLAUDE_2XN_IDEAS_20261116.md`, `CLAUDE_PROOF_20261118.md` |
| Result reports with re-check scripts | `results/{5x4,5x5,6x4,6x5,7x4,8x6,16x6,19x6,32x6,33x6}/…/REPORT.md`, scripts under `code/<shape>/` |
| Proof notes | `proofs/general/column_reflection_form/NOTES.md` |
| Scratch (git-ignored): search engines, queues, logs, all other certificates | `.work/claude-ideas-20261116/`, `.work/claude-shrink-20261116/`, `.work/claude-2xn-ideas-20261116/`, `.work/claude-proof-20261118/` |
| Counts of the tropical queues at the stop, and the jobs in flight | `.work/claude-shrink-20261116/round2_tropical/logs/final_counts_before_stop.json`, `logs/in_flight_at_stop.txt` |

Uncommitted at the pause: `results/19x6`, `results/33x6`, `code/19x6`, `code/33x6`,
`proofs/general/column_reflection_form`, this directory, `CLAUDE_PROOF_20261118.md` and the
latest edits to `CLAUDE_SHRINK_20261116.md`. No git command was run by this work.

## 8. If the project is resumed

* **Searches.** In `round2_tropical/`: first run `prepare_resume.py` once (the 40 jobs killed
  at the stop left a progress line where a result should be, and would otherwise be skipped);
  then remove the `*.STOP` files and re-run the queue files with `runqy.sh`, which skips jobs
  that already have a result. Use `bb2s.py`/`exjobs.sh`, not
  the unpatched engine. The most informative unfinished items are three columns at any row
  count at period 5 and three rows at any column count at period 6 (about 30 cpu-hours,
  instructions in `round4_anycolumns/NOTES.md`). A real SMT solver (z3 or cvc5) would make
  these exact; installing one was blocked for this account.
* **Proofs.** The live thread is the tropical one: prove the three-row case (zero drift
  first), then see which steps survive at finite contrast. For the real problem, the target
  is a potential and metric making the three-point inequality of the notes hold on three
  rows; the certified five-row cycles are the control that any argument must fail on.
* **Verification debt.** Independent replay of `stability.py` on the attracting examples; a
  review of the open-set argument; a Lean binding for one small example (the 5×5 attracting
  one has the mildest numbers).
