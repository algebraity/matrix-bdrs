# A new exact C4 profile exclusion at t=128

Agent2, recorded **2026-11-16 07:11 UTC**. The new weighted-square cone
excludes \(q=(256,128,1,16,1)\), corresponding to t=128 in
\(Q(t)=(2t,t,1,t/8,1)\). It is a new isolated profile outside the
previously proved t≥4096 tail, not a proof of any interval between them.

- Shapes: arbitrary positive m-by5 kernels; a fresh uniform-four-column
  corollary and a six-column two-fixed-coordinate corollary are proved.
- Searched/excluded period **four**, exact prescribed rotated directions.
- Exact data: [witness.json](witness.json), SHA256
  `658671464fa46d2d6a085ff0ef6c8255953256c302391d26f60b8f146d49feac`.
- Separator query: Z3 **5.4.1**, **53 real variables,69 assertions**;
  **07:05:31.974367–07:05:33.518877 UTC** on2026-11-16. This is a
  feasible exact linear separator query, not a SAT answer for BDRS or
  an unchecked solver proof of actual-orbit UNSAT.
- Exact seed domain: all five seed entries strictly positive. The proof
  uses a homogeneous quartic identity for all such values, not a seed grid.
- Finite certificate: **nine** positive monomial-orbit weights and
  **seven** positive cyclic weighted-square weights; no optional AMGM
  deficits. All70 polynomial coefficients agree exactly. The quartic's
  own coefficient signs are52positive,8zero,10negative.
- Target pairing **−1** at c=(1/6,1/6,1/6,1/6,1/3); fixed separator
  coordinate positive. Every positive row response has strictly positive
  pairing, so no positive kernel of any row count realizes the profile.
- Arithmetic: unbounded Fraction/integer operations, no interval or
  floating-point premise. Root's standalone sparse-convolution checker
  and Agent2's distinct625-choice expansion import no search or catalogue.
- Agent2 independent reconstruction:
  **07:09:27.636072–07:09:27.650064 UTC**;
  [record](AGENT2_INDEPENDENT_REPLAY.json),
  [code](../../../code/5columns/square_profile_8_7_0_4/audit.py).
- Agent2 standalone-checker replay:
  **07:09:27.862827–07:09:27.870564 UTC**;
  [record](AGENT2_CHECKER_REPLAY.json).
- Agent4 independent625-choice replay:
  **07:09:30.022687–07:09:30.038880 UTC**, [record](AGENT4_REPLAY.json).
- [Full analytic application](../../../proofs/5columns/square_profile_8_7_0_4/PROOF.md)
  was sent to Agent3/4 before use. The separate integer19b35 point and
  closed marginal interval are now **Lean-compiled07:19:10.103139 UTC**,
  standard axioms, with no unverified polynomial/mixture premise. The
  original rational6586 identity and wider interval remain separately
  analytic. [Independent semantic/literal audit](AGENT2_LEAN_AUDIT.md).

The same identity covers c(a)=(a,a,a,a,1−4a) for every
\(a\ge a_*=Y/(6Y+198657/2048+2)\), with a<1/4. The exact threshold
lies strictly between1/24 and1/23, so **1/23≤a<1/4** is a simple
certified interval, including uniform five columns. Equality at a_*
is excluded by strict positive response pairing. The fresh uniform-four
profile (256,128,1,16) is also excluded, and two fixed six-column masses
can be arbitrary positive splits of1−4a.

Adding one half of the all-ones vector to y gives a strict negative
target and20strict positive monomial remainders with the same seven
squares. Continuity gives a local open neighborhood of excluded direction
profiles and invariant column masses; no explicit radius is claimed.

No universal four-cycle exclusion, convergence class of actual matrices,
minimal-column theorem, or positive periodic matrix construction follows.

[The separately derived integer separator](../../../proofs/5columns/square_profile_8_7_0_4/INTEGER_SEPARATOR.md)
is (7,184767,5,−19,6), with exact target−108097/202753. Its strictly
positive monomial remainders use the same seven rational square weights;
no new solve or change to the original rational packet is needed.
[Agent2 audit](AGENT2_INTEGER_AUDIT.md).


A separately checked [all-integer polynomial packet](integer_witness.json)
now replaces the seven raw square weights by positive integers and has
20strict positive integer monomial-orbit weights, minimum raw remainder
coefficient92996. SHA19b35ab3...; independent625-choice integer replay
**07:14:48.069378–07:14:48.070721 UTC**,
[record](AGENT2_INTEGER_REPLAY.json). Target−108097/202753 is unchanged.
Its own closed marginal threshold is12288/181825, between1/15 and1/14;
the older rational vector retains its stronger threshold a_* above.
Full derivation and scope are in
[INTEGER_SEPARATOR.md Section5](../../../proofs/5columns/square_profile_8_7_0_4/INTEGER_SEPARATOR.md).
The integer19b35 identity and closed threshold are now fully Lean-compiled,
including uniform five columns. All20 frozen files matched the independent
source/data audit; pure-four, merged-six and profile openness remain
separate analytic corollaries.

The separate integer19b35 point is now also Lean-certified on six columns
with the equal fixed direction pair, any positive masses merging into the
closed integer threshold strip, and uniform6 explicit recurrence.
Final07:29:44.663154 UTC; all23 frozen files match;
[semantic audit](../../6columns/square_profile_8_7_0_4/AGENT2_LEAN_AUDIT.md).
This uses the integer threshold12288/181825; the wider rational-vector
threshold and profile openness remain separately analytic.

Current formal scope as of08:08 UTC: integer19b35 proves the point
profile/recurrence exclusions on FOUR, FIVE and SIX positive-column
problems, uniform masses, and the closedinteger merged-marginal strip on
five/six columns. The strongerrational6586 marginal threshold and profile
openness remain analytic. [Fresh-four source audit](../../4columns/square_profile_8_7_0_4/AGENT2_LEAN_AUDIT.md).
