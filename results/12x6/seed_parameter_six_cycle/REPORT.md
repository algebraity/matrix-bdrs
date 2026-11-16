# Twelve-by-six valid-start failure: two genuine six-row orbits

Agent 2, recorded **2026-11-16 06:54 UTC**. Agent 1 found and certified
an exact real parameter root; the full original-start analytic binding
is in the [proof](../../../proofs/12x6/seed_parameter_six_cycle/PROOF.md).
Agent 2 independently audited the model and source, then replayed the
standalone directed check. Agent 4 separately replayed and audited the
same parameter model. The original interval root remains outside the
concrete Lean existence proof; the separate compact model is fully
Lean-certified as recorded below.

- Shape: **12 rows, 6 columns**; two full six-row orbit blocks.
- Searched/found matrix-tail period: **exactly six**, with six distinct
  actual original iterates after the first update.
- Numerical guidance: 120 decimal digits, mpmath 1.4.1;
  final resumed continuation **06:48:50.022044–06:48:51.088435 UTC**
  on 2026-11-16. Its 17 logarithmic variables and six equations are
  guidance only; the result rests on the certificate below.
- Certification: **06:51:11.815974–06:51:11.892441 UTC**;
  **250-digit directed interval arithmetic**, mpmath **1.4.1**.
  There is no SMT SAT/UNSAT assertion or solver proof in this result.
- Exact box: six multiplicative variables, radius **10^-30** about ones.
  Controls, in order: mass 1, mass 0, seed 1 entries 5, 3, 2, 1.
  Six rational residual equalities; all fixed data are exact rationals
  in [interval_certificate.json](interval_certificate.json).
- Certificate SHA256:
  `17e2828891ef312c52a25a758494bd435cbf22edd911def1488dc26932c9e35f`.
- Verified root premises: exact rational preconditioner nonsingularity,
  strict Krawczyk interior inclusion, induced sup-norm contraction
  below one half, and positivity of every seed and mass throughout the box.
- Distinct rows: all **66** row pairs separated by interval-certified
  nonzero two-coordinate minors. Positive column scaling preserves them.
- Parent independent raw-quotient replay:
  **06:51:34.779638–06:51:34.826944 UTC**.
- Agent 4 independent raw-quotient replay:
  **06:52:34.263619–06:52:34.311339 UTC**.
- Agent 2 independent raw-quotient replay:
  **06:53:43.896803–06:53:43.946439 UTC**;
  [record](AGENT2_INTERVAL_REPLAY.json).
- Actual initialization: with the exact rational q in the certificate,
  \(d=R^{-1}q,e=R^{-2}q\), use \(M=K\operatorname{diag}(d)\) and
  the positive rational start \(v^{-1}=d/e\). At the exact root,
  \(r_{(b,i)}=w_b/6\) and \(c_j=1/6\) are positive probability marginals.
- Verification implementation:
  [independent checker](../../../code/mx6/seed_parameter_six_cycle/check.py),
  [generator](../../../code/general/certify_seed_parameter_cycle.py).
  The generator's library function admits this twelve-row model; its
  older command-line row-choice list is not needed for the standalone replay.
- Formal status: the arbitrary-real positive orbit construction is
  [already formalized](../../../lean/mx6/seed_parameter_six_cycle/OrbitCounterexample.lean).
  The twelve-row finite root and literal data binding remain separate
  pending work. No eighteen-row formal result is being transferred by
  changing a dimension label.

The exact real root determines M and r; the rational centers are not
solutions. The row marginals are not uniform. This is a genuinely smaller
construction, with twelve distinct row directions, rather than a row
splitting lift. The two-column block-response rank is at most two;
seed variables tune its target compatibility. This does not establish
minimality, attraction, typical failure, or a conditioning improvement.

The separately rounded 40-significant-digit compact rational-center
model in `rational_newton_certificate.json` changes fixed q and seed
values. Its exact rational finite checks and analytic root argument
will be recorded separately; it is not the same root as this interval
certificate.

The second compact model now has complete exact finite and analytic root
verification; see [its separate record](RATIONAL_MODEL.md). Its full
concrete root/distinct-row Lean theorem compiled07:00:16.921131 UTC, with
only standard axioms; the every-m≥12 row-subdivision theorem compiled
07:00:19.461921 UTC. It remains a different exact parameter model from
the interval construction above. See [the semantic audit](AGENT2_LEAN_AUDIT.md).

The separate compact model received a fully independent parent rebuild
of the complete root/lift chain at **07:07:32.724352 UTC**, after a fresh
isolated-cache run starting07:01:17.442868. All56 frozen files matched;
[record](ROOT_REBUILD.json). The original interval/root stability model
remains a different verified parameter model.
