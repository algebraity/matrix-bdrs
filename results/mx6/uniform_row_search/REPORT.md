# Uniform-row probes at the five requested shapes

As of **2026-11-16 05:19 UTC**, no uniform-row counterexample has been
certified at 18×6, 30×6, 42×6, 44×6 or 48×6. These are high-precision
guidance searches; failed corrections, stalls and stopped paths are
not UNSAT results. The separately
[fully formal nonuniform examples](../targeted_shape_search/REPORT.md)
already cover every requested shape.

All probes use a rotating six-phase profile, uniform column marginals
and positive seed entries. Uniform row probabilities 1/m correspond
to block masses d/m for each row-orbit length d. The three free q
coordinates are 0, 1 and 3; fixed coordinates 2, 4 and 5 keep the
profile genuinely period six. Normalization makes only five of the
six balance equations independent.

| Shape | Row-orbit lengths | Positive log variables | Independent equations |
| --- | --- | --- | --- |
| 18×6 | 6,6,6 | 18 | 5 |
| 30×6 | 6,6,6,6,6 | 28 | 5 |
| 42×6 | Seven length-six blocks | 38 | 5 |
| 44×6 | Seven length-six blocks and one length-two block | 39 | 5 |
| 48×6 | Eight length-six blocks | 43 | 5 |

The [search code](../../../code/general/six_column_uniform_row_search.py)
uses mpmath 1.4.1 at **120 decimal digits**, a damped underdetermined
Newton correction, positive exponential parameters and exact rational
initial data. It uses no SMT solver. Tolerances are 80 residual digits
by default and 50 in the earlier jitter campaigns. Numerical
corrections are never accepted as existence certificates.

Three complementary paths are recorded under ignored `.work/orbits`:

* Response homotopies begin with a known seed response and move its
  target toward the required six-cycle response, keeping uniform rows.
  Initial q exponent ranges 3, 6 and 15 and seed jitters were tried.
  The 18-row range-six path ended **05:08:00.664962 UTC**, after 203
  attempts, before reaching the endpoint. Several other paths were
  stopped to reallocate compute; none supplies an exclusion.
* Mass homotopies begin near a compact certified nonuniform root and
  move the positive normalized block masses toward d/m. Five runs
  started **05:00 UTC**. The 18-row path stopped
  **05:04:38.620381 UTC**, the 30-row path stopped
  **05:12:48.666982 UTC**, the 42-row path stopped
  **05:16:40.026912 UTC**, and the 44-row path stopped
  **05:16:55.029816 UTC**. The 48-row path was still in progress
  at this snapshot. No completed path reached uniform rows.
* Direct probes solve the uniform equations from independent starts.
  Five batches began **05:14 UTC**, with up to 200 sequential trials
  per shape, 120 digits, initial maximum q exponents 3/6/15/30,
  additional controlled-q jitters up to 12 exponents and seed jitters
  up to 16 exponents. Each trial attempts the actual endpoint once.
  The [batch launcher](../../../code/mx6/uniform_row_search/run_direct_batch.py)
  stops if an approximate endpoint appears, for independent interval
  and valid-original-start certification. No such endpoint is currently
  certified.

The analytic posterior-covariance q Jacobian replaces the earlier
centered-difference guidance. Agent 4 independently compared 1,140
Jacobian entries and 40 residual entries against exact rational raw
quotient derivatives at 160 digits; both response and mass paths
passed. The [audit](AGENT4_AUDIT.md) and
[replay metadata](AGENT4_JACOBIAN_REPLAY.json) pin that audited version.
The direct option uses the same equations at the endpoint and has
separate ongoing review. This validates search equations, not roots.
The [runtime provenance correction](RUNTIME_PROVENANCE.json) pins the
actual imported source for the five active batches: a later CLI fix
left their endpoint equations unchanged, while their old per-trial hash
field read the changing disk file. Both source versions were preserved
and independently matched to each first trace. Future batches capture
the hash once at import.

Update **2026-11-16 06:37:22 UTC**: both direct rounds have finished,
totaling **2,000 starts with no approximate endpoint**, 400 at each
requested shape. The first round controls three q coordinates.
The second labeled pass frees q coordinates 0/1/2/3 and
fixes only q4=1, q5>1. Its nonconstant contrast is preserved; full
period six must be checked at certification, or follows from an exact
covariant root together with the formal no-two/no-three-cycle results.
The four-control residual/Jacobian received a separate 160-digit raw
quotient audit before launch. Its last batch finished at
**05:59:53.170517 UTC**. The
[timestamped snapshot](DIRECT_SEARCH_SNAPSHOT.json) contains per-shape
start/stop times, finished trace hashes and counts. These finite
unsuccessful runs provide no uniform-row exclusion or convergence claim.

Example reproduction:

```sh
python code/mx6/uniform_row_search/run_direct_batch.py \
  --rows 18 --trials 200 --dps 120 --seed 4801
```

The [explicit uniform integer replication](../explicit_uniform_replication/REPORT.md)
already gives an exact six-cycle at a 251-digit row count congruent
to 3 modulo 6, with repeated directions. The
[eventual uniform-row theorem](../uniform_marginal_eventual_failure/REPORT.md)
also gives all-distinct failure at every sufficiently large row count,
without an effective threshold. Neither result settles these small
uniform-row targets. Chronology is in the
[universal ledger](../../general/provenance/RESEARCH_LOG.md).
