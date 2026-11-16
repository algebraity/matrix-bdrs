# Searches outside the certified tail

Root, **2026-11-16 06:59 UTC**. These searches do not extend the
proved tail or establish convergence. The independently audited
quadratic certificate for all real t≥4096 remains in
[the main report](REPORT.md).

An exact linear template allowed four moving separator entries to
be arbitrary quadratics in `u=t−h`, with fixed fifth weight one.
It required nonnegative translated coefficients, positive constants
for all 69 noncentral seed monomials and the uniform numerator,
and a strictly negative target polynomial. The
[template search](../../../code/5columns/parametric_quartic_tail/search_polynomial_separator.py)
used Z3 exact linear real arithmetic: twelve unknown coefficients,
up to 829 assertions, and a ten-second timeout per query. Thirteen
thresholds from 4096 down to 1 were queried between
**06:41:52.449559 and 06:42:46.732133 UTC**. One SAT model at4096
passed the generated-row rational replay and gives no new parameter
range. Ten queries were reported UNSAT by the solver and two UNKNOWN.
Those UNSAT reports have no independently checked UNSAT proof; they
are not mathematical exclusion results. The
[snapshot](TEMPLATE_SEARCH_SNAPSHOT.json) pins each query.

A different [adaptive row search](../../../code/5columns/parametric_quartic_tail/search_row_seeds.py)
tested t=2048,512,128, each with moving column masses a=1/6 or1/5
and fixed mass1−4a. Thus one branch has uniform five-column
marginals. Every query interpolates a finite positive row-orbit
pool. If infeasible, its exact rational Farkas separator guides
120-digit minimization over positive seed entries. A rounded
positive rational seed is added only if it exactly violates the
current finite-pool separator. Numerical optimization cannot by
itself decide a query.

The six profile/marginal combinations each ran sixteen adaptive
queries. All **96** queries had exact finite-pool infeasibility
certificates, and none produced an interpolation candidate. The
initial pools had156 seeds; final queried pools had188–218.
There were **262** new positive seeds that exactly violated earlier
dual certificates. This illustrates why a finite separator does
not exclude all positive rows.

The first traces omitted the new rational seed lists. Their runtime
source was archived unchanged. A subsequent output-only source
change records initial seeds and every addition. Repeating the same
settings produced all the same96 query fingerprints, exact duals
and solver-basis metadata. The
[independent checker](../../../code/5columns/parametric_quartic_tail/check_row_seed_pools.py)
then reconstructed every physical row response without importing
the search or a solver. It verified all **17,672** finite dual row
inequalities, every negative added-row test and every target sign
using unbounded Fraction arithmetic. Replay times were
**06:55:00.664404–06:55:03.155488 UTC**;
[metadata](ADAPTIVE_POOLS_REPLAY.json) records both branches and hashes.

The reproducible searches use mpmath1.4.1 at120 digits, seed values
26111601/26111602, sixteen rounds, ten minimization starts and eighty
steps per minimizer. Exact finite primal/dual checks use the existing
high-precision simplex guide and independent rational reconstruction.
No on-disk SMT proof object was produced. Raw traces remain under
ignored `.work/orbits`. An unsuccessful finite pool, local minimizer
or polynomial template supplies no global four-/five-column theorem.
