# Convergence-proof effort after the team's closeout (Claude Code), from 2026-11-18

This file records the prompts and the work of the proof effort that follows the four-agent
team's [closeout](../campaign_closeout_20261118/REPORT.md). It sits beside the team's ledgers,
which are frozen and were not edited. Times are UTC from clock calls. The counterexample
searches continue unattended and are recorded in
[CLAUDE_SHRINK_20261116.md](CLAUDE_SHRINK_20261116.md).

**Status.** No new convergence theorem yet. Section 3 is an assessment; the mathematics so far
is in [proofs/general/column_reflection_form/NOTES.md](../../../proofs/general/column_reflection_form/NOTES.md)
(identities checked numerically, not reviewed).

## 1. Prompt

Seen at **00:41:26** on 18 November.

> Alright, here's the deal. The Codex team has been retired after 48 hours total and has made
> some substantial progress. I would like for you to see how close they were to a general proof
> that a counterexample requires 5 rows and see if you can finish it or at least build on it to
> prove convergence for more. We need to move all reasoning effort to proving convergence, since
> counterexamples are not being found and they likely do not exist, though seraches should
> continue because they might turn something up in the end.

## 2. Timeline

| UTC | Action |
| --- | --- |
| 00:41–00:47 approx. | Read the team's closeout report in full, the analytic closeout sections 4–8 (final states, open obligations, unadopted leads), and the two-row chord-energy proof. |
| 00:47–00:51 approx. | Derived the column form of the iteration, the three-point sufficient condition, and the identification of both completed theorems as instances of it; checked the identities at 50 digits (`.work/claude-proof-20261118/colform.py`). Wrote the notes file. |
| 00:52 | Launched three background agents, deadline 05:30: numerical discovery of what a three-row energy can look like (`lyap3/`, up to 8 processes); the tropical version of the at-most-four-rows conjecture (`tropical4/`, up to 4); a numerical test of the team's last unfinished inequality, with the certified five-row cycle as the control that must fail (`sector/`, up to 6). |

## 3. How close was the team?

Not close to the general statement, by their own account and by my reading.

* **What they proved** (with Lean): every positive matrix with two rows, two columns, or rank
  at most two converges; open neighbourhoods of the rank-two matrices; several structured
  rank-three families and local 3×3 regions. Unrestricted 3×3 was not proved.
* **What "at most four rows" needs:** rank three with three or four rows, and rank four with
  four rows. Their last eight hours produced nine reviewed analytic bodies that reduce,
  compare and repair, but none contains a decreasing quantity for a general three-row matrix.
  Their report says the cumulative signed-work estimate "is the central mathematical problem,
  not an administrative verification step" and that there is "no defensible percentage
  complete".
* **Their best lead:** an identity in which a product of two Markov operators, reversible with
  respect to the same row target, appears in the actual work term, together with a sector
  bound whose constant is cot(π/m): at most one for m ≤ 4 and larger than one from m = 5. It
  is the only place where the number of rows enters in the right way. Four further terms in
  the same identity were left unsigned.
* **Why the two-row proof does not extend directly:** it defines a potential by integrating a
  one-form along the image curve of one Sinkhorn sweep. With three rows the image is a surface
  and that one-form is not closed.

## 4. Plan

1. Decide numerically what a three-row energy can look like (does a potential exist, per
   instance, for the two-row kinetic term; for which kinetic terms; what changes between four
   and five rows). The certified five-row cycles are the control: any valid argument must fail
   there.
2. Attack the extreme-contrast version of the conjecture as a combinatorial statement, using
   the monotone heavy-column velocity.
3. Test the team's unfinished inequality before investing in it.
4. Write up whatever is proved under `proofs/`, with its evidence level.

## 5. Result 1: the team's sector lead does not separate four rows from five (01:52)

Agent `sector/` (00:52–01:52) reconstructed every object of the team's balanced-product body
(their "363") from literal BDRS data and tested it. Its log and scripts are in
`.work/claude-proof-20261118/sector/`.

* **Everything the team stated checks.** Representation formulas, stochasticity and
  reversibility of S and T, the work identity, the polarization and the cot(π/m) sector lemma
  hold to 1e-48 on 30 random instances (3×3 to 5×5) and to 1e-78 and 1e-136 on the certified
  5×5 and 5×4 cycles.
* **The sector inequality is true and vacuous.** It holds on both certified five-row cycles
  with 25 and 61 orders of magnitude to spare: the skew ("area") term it controls is 2e-24 of
  the dissipation on the 5×5 cycle. The actual sector ratio never approaches even cot(π/3):
  at most 0.18 on real orbits and 0.50 over arbitrary vectors, for every m from 3 to 6. An
  argument whose row-count input is "the sector constant is below one" would apply verbatim to
  the five-row cycles.
* **The cycles are carried by the symmetric terms** (kinetic plus moving-metric transport),
  which the sector bound does not touch.
* **The energy-descent versions fail already for two rows.** With the natural storage
  G_β = U(x) + β·[log E_c e^{η} − E_c η] the one-step ratio supply/dissipation reaches 84 (two
  rows), 119 (three), 38 (four) at β = 1, and still exceeds one over 24-step windows; all
  confirmed at 50 digits. Since two rows converge by a theorem, these inequalities are not
  what distinguishes four rows from five.
* **Useful by-products** (checked at 50 digits by the agent, not by me):
  * β = 1 is the only coefficient for which that storage is locally monotone, and then
    G_1(n−1) − G_1(n) = KL(c ‖ p_n) + KL(X^{n+1} ‖ X^n) − [J_{ρ_n}(1/u^n) − J_r(1/u^n)],
    with J_μ(y) = log E_μ y − E_μ log y. There is a single unsigned term, cubic near the
    fixed pair.
  * The exact one-step secant operators are stable when frozen, on the 5×5 cycle and on about
    170,000 random steps: the cycle is a time-varying effect across several steps, not a
    single-operator one.
  * On the 5×5 cycle the storage is charged in three nearly dissipation-free steps, in which a
    row of negligible target mass has a huge scaling ratio, and discharged in the next three.

**Decision.** The balanced-product/sector route is dropped.

## 6. Result 2: the extreme-contrast (tropical) problem (02:11)

Agent `tropical4/` (00:52–02:11). Its proofs are in
`.work/claude-proof-20261118/tropical4/PROOF_ATTEMPT.md`; one independent referee pass by a
second agent found no error in the statements marked proved, apart from one lemma and one
count written afterwards. No human has reviewed it.

* **Not proved:** the tropical conjecture for four rows, or for three.
* **Proved (agent's claim, refereed once):** for two rows, any column count, ties allowed,
  every orbit of the tropical map converges. The argument is combinatorial: call a row
  *overweight* when one of its entries exceeds its own target mass; a column owned by the
  heavy row cannot make the light row overweight, the light row loses every heavier column for
  good, and after that the motion is monotone.
* **Structure for all shapes:** the tropical form of the monotone law of section 2 of the
  notes (each heaviest column's velocity is non-decreasing, with increment equal to its own
  mass deficit in the reflected row-feasible matrix); a periodic orbit has drift δ ≥ 0 and is
  an exactly periodic orbit of the infeasible problem with every column short by δ/p; the row
  velocities obey a max-plus linear recursion with "positive semidefinite" Gram matrices;
  within one step a velocity cannot circulate among rows.
* **Necessary conditions for a cycle** (proved, and checked exactly on 97 known five- and
  six-row cycles): at least three rows; some row overweight at some phase; if δ > 0 the heavy
  row's attachment must change and some row must own a column heavier than itself at one phase
  and not at another; overweight can reappear from a state without it only through a
  hand-over deliverer → carrier → strictly lighter receiver involving three distinct rows.
* **Where it stops:** with three rows the lightest row can kick the heavy row while the other
  light row inherits the excess. The smallest exact example is a transient that dies two steps
  later, not a cycle. What is missing is control of a light row while it is overweight.
* **Computations (exact arithmetic):** no non-constant cycle in brute-force enumeration of
  small integer data (8.7 million 3×3 instances, 5.5 million 3×4, 1.0 million 4×3, and random
  4×4 and 4×5 samples); the grids are far smaller than the scale of the known five-row cycles,
  so this says little.

At 02:13 the same agent was asked to continue on the three-row tropical theorem (zero-drift
loop first, then positive drift), deadline 06:30.

## 7. Pause (02:15 UTC)

Prompt, seen 02:15: "I think we need to wrap this project up / pause it for now to make room
for a project that's going to be more impactful in the short term. I want everyone to write a
summary of the work and the results proved and then stop."

Both remaining agents were told at 02:15 to stop, write `SUMMARY.md` in their directories and
confirm that nothing of theirs is running. The overall summary is the
[closeout report](../claude_closeout_20261118/REPORT.md). Their final states are recorded in
section 8 below when they return.

## 8. Final states of the last two agents

**`lyap3/` (returned 02:19).** Stopped at 02:15, no process running. Findings, all numerical
with 50-digit confirmation of counted violations: the two-row energy recipe (potential of the
current matrix plus ½Var_c(η)) cannot work for three rows on the family state space, because
closed chains of transitions gaining kinetic energy exist (eight stored in
`lyap3/CERTIFICATES.json`, replayed as literal BDRS runs; 67 more confirmed); no such chain for
two rows; chains also for four rows, so this form shows nothing special between four and five
rows; all ten kinetic terms tried fail at three rows and so does every non-negative
combination on eight pooled instances; for a single fixed matrix with literal starts the
question is undecided; Φ + ½Var_c(η) is the best closed-form energy tried and is not monotone.
The agent could not write its own `SUMMARY.md` (its file write was refused by the harness); its
full report was returned to the coordinator and is condensed in section 6.1 of the
[closeout report](../claude_closeout_20261118/REPORT.md). Its log is `lyap3/NOTES.md`.
**`tropical4/` (returned 02:20).** Stopped at 02:19, no process running. Final state: tropical
two rows proved (refereed once by a second agent); structure theorems and necessary conditions
for a tropical cycle as in section 6, with the hand-over lemma and the landing count now
refereed in a second, shortened pass that corrected an off-by-one; three rows not proved (zero
drift reduced to one unresolved loop, positive drift not started); four rows not proved. Its
own `SUMMARY.md` was not written (file write refused by the harness); the report is condensed
in section 6.2 of the [closeout report](../claude_closeout_20261118/REPORT.md). Proofs:
`tropical4/PROOF_ATTEMPT.md`.

**02:21.** No process of this work is running. The project is paused.

