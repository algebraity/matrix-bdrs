# User prompts and research directions

Recorded retrospectively at **2026-11-16T13:21:17.107322+00:00** from the human prompts visible in the current conversation and the saved active-goal objective. Original chat receipt timestamps are unavailable here; the timestamp above is the archive time, not an invented receipt time. The standing objective's source is the active-goal record. This archive is not claimed to contain unavailable earlier-session messages. Future visible human prompts will be appended with their observed/recorded UTC time.

The [main timed research ledger](RESEARCH_LOG.md) records actions, results and verification evidence. This companion retains the prompts themselves.

## Standing research objective (reproduced from the active goal)

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> The counterexample to the universal convergence of matrix BDRS with shape 36x6 has been independenly verified in the directory `/hdd/math/matrix-bdrs-verification`. Your goal is to study the convergence behavior of the BDRS algorithm further and derive stronger results and conditions for convergence. Start by reading PROBLEM.md to understand what is open, and then read the proof that convergence holds for all 2x2 matrices in the verification directory from the previous session. Then, before you start working, read PROCESS.md for the details of the 4-agent team, and start the other 3 agents as subagents. Your goal is to run this 4-agent team towards extending the known convergence results for matrix BDRS, e.g. by extending to mx2 matrices using an argument similar to that which holds for 2x2, examining 3x3 and mx3 matrices, etc., either finding a counterexample (SAT) or a proof of convergence for each. Keep working continuously and document your work, providing date and time stamps for each result as in the verification session before, keeping a universal record of work done and results achieved so that the narrative can be reconstructed later.

## Earlier status question

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> What are you currently working on?

## Requested dimension campaign

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> Here is the new search direction for you to move into: 24 and 36 both divide 6, and the other dimension is 6 in each of the known examples of non-convergence so far. I want the numerics to focus on looking for counterexamples at 18x6, 30x6, 42x6, 44x6, and 48x6 and then higher multiples of 6 in the first dimension if you can't find any for a few hours, and also have the team focus on trying to find a pattern behind both the first dimension here and also the fact that there are 6 columns and see if 6 columns is special somehow.

## Project status question

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> What is the current status of the project?

## Dedicated 3x3 SAT campaign and twenty additional processes

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> Have you done a lot of SAT work specifically focused on seeing if a counterexample exists for real 3x3 matrices? It might be fruitful to focus efforts on finding a 3x3 counterexample, since having difficulties proving it must converge much mean that it doesn't. You should enter the infinite family and derived criteria into the SAT solver and try to get SAT or UNSAT for a periodic counterexample to convergence for 3x3 matrices. You should start another 20 processes on the host now to start this search in parallel to existing numerics / SAT solver work, and I will check in later and update the goals depending on whether or not this works in a few hours.

## Prompt-log question

Archive time: 2026-11-16T13:21:17.107322+00:00. Original receipt time: unavailable.

> Where are you keeping the timed log of everything you do? Are you including my prompts in it?


## Requested extension to all two-row matrices

Observed and archived UTC: 2026-11-16T13:36:34.707189+00:00.

> Also, one more thing I forgot to mention: is there a clear reason why mx2 can't be extended to 2xn for all n? If you think it could work by a similar argument, try to extend it and thus prove convergence for all matrices with either rows or columns <= 2.

## Prompt observed 2026-11-16T16:22:37.999968+00:00

Verbatim human prompt; observation/archive time recorded during active work.

> What is the current status of the program?

## Prompt observed 2026-11-16T17:25:28.900285+00:00

Verbatim human prompt; observation/archive time recorded during active work.

> What has been accomplished in the last 1-2 hours?

## Prompt observed 2026-11-16T17:28:05.850234+00:00

Verbatim human prompt.

> Read Claude's new ideas at results/general/provenance/CLAUDE_NEW_IDEAS_20261116.md and start working on the new 7x5 counterexample candidate and implementing the ideas for proving convergence for all positive matrices of shape 2xn.

## Prompt observed 2026-11-16T17:37:31.801996+00:00

Verbatim human prompt.

> Once the 7x5 counterexample is certified, add it to the README in the same style and format as the previous counterexamples there and update the graphic. Once you finish the 2xn proof using the ideas Claude provided if they work out, update the README with that as well. Do not change the README otherwise but for these two things yet.

## Prompt observed 2026-11-16T18:18:45.476372+00:00

Verbatim human prompt.

> News: Claude has found down to 5x4 counterexamples. I want you to focus on proving 2xn and 3x3 or 3xn, mx3 from now on ot finding counterexamples there. Claude focuses on finding smaller counterexanples, your team focuses on proving convergence for small sizes.

## Prompt observed 2026-11-16T19:10:33.025710+00:00

Verbatim human prompt; observation/archive time recorded during active work.

> Why is it useful to show that certain periods are impossible? Do you have a maximimum possible period size? If not, is this useless, as you can just keep proving periods are impossible forever without proving that nothing converges?

## Prompt archived 2026-11-16T20:31:23.910758+00:00

Verbatim human prompt; first observed before the 20:28:28 UTC clock read. Exact delivery time unavailable.

> What is the purpose of what you're doing?

## Prompt observed 2026-11-17T02:36:29.054016+00:00

Verbatim human prompt; observation/archive time recorded during active work.

> What does it mean if this result passes?


## Prompt observed 2026-11-17T04:01:13.160102+00:00

Verbatim human prompt; observation/archive time recorded during active work. Exact delivery time unavailable.

> What is the current update?


## Prompt archived 2026-11-17T14:37:04.117812+00:00

Verbatim human prompt, observed during active work before the14:36:15UTC clock read. Exact delivery time unavailable.

> Are you converging to a general 3xn or mx3 proof yet?


## Prompt observed 2026-11-17T15:46:21.429963+00:00

Verbatim human prompt; exact delivery time unavailable.

> Okay, I think we should change our direction a bit. Do you think it is more feasible to prove that every counterexample requires at least 5 rows, 4 being light and 1 being heavy as in the previous examples?


## Prompt observed 2026-11-17T16:10:43.361204+00:00

Verbatim human instruction during active research; exact delivery time unavailable.

> I want the team to start working on developing a proof that five distinct row directions are necessary.


## Prompt observed 2026-11-17T18:48:41.397496+00:00

Verbatim human status question during active research; exact delivery time unavailable.

> How much progress have you made and how close are you?


## Prompt observed 2026-11-18T00:19:06+00:00

Verbatim human instruction; observation time from the next captured clock. Exact delivery time unavailable.

> What is the status and how close are you now?


## Prompt observed 2026-11-18T00:20:25+00:00

Verbatim human instruction; observation time from the next captured clock. Exact delivery time unavailable.

> I think you have come very close to closing the gap. Now I would like for you to write a detailed report and close things down in the next 30 minutes. Finish all current reasoning tasks and processes and write up a detailed final time-stamped report for this 48-ish-hour campaign.
