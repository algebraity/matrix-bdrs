# Agent4 complete generic row-deletion guidance audit

Recorded **2026-11-16T11:22:08.451958+00:00**. Full read of BOTH new sources
and the inherited dimension-generic log-step/fixed corrector: **PASS**.
All four source hashes are pinned in
[AGENT4_SOURCE_SNAPSHOT.json](AGENT4_SOURCE_SNAPSHOT.json). New helper
16729d38 and driver333cb513 preserve frozen5ccd48cd/c315427f files.
This audit adds no numerical search worker or compiler.

For n columns let d=n-1. The variable blocks are current/previous
2d, g-1 conditional mass ratios, and d*g retained-row kernel ratios.
Offsets and parameter ordering consistently give ng+2n-3 variables
and2(n-1) equations. At n5,g11 these are62/8. The last physical
entry in every retained row is the fixed row reference. Exponentials
preserve positive kernels. The inherited log_step/correct actually
use n=len(c) and support the requested dimensions.

Removed ACTUAL probabilities equal(1-t)*source masses. Their sum
is strictly below1 throughout t in[0,1], and the retained total is
exactly its complement. The last conditional logit is fixed at zero,
so a common retained-mass scaling is not a free variable. At t0,
log source-ratio initialization gives EXACTLY the source masses for
any retained-row order. Kernel controls start at zero and the2d
state logs come from the correct positive current-first certificate
centers. Valid source shape/period/probability/coordinate dimensions
and distinct retained indices are checked.

The conditional logit forcing equals
w_i,anchor-w_i,j-p_i*(w_ret,anchor-w_ret,j). This is precisely
negative normalized column-log-gradient differentiation with
retained total fixed. The kernel control for retained row i and
nonanchor column a has mean p_i,a and forcing
-w_i,anchor*p_i,a-w_i,j*(delta_ja-p_i,a). The physical anchor
entry has no direct derivative. The6-step propagation L*V+B and
monodromy*L blocks have the correct CURRENT-first order and all
parameter columns, with zero lower forcing rows. Continuation t
is fixed within each correction, so its derivative is not missing.

The corrector uses the full2d return residual, a minimum-norm
underdetermined step and a six-current-phase noncollapse guard.
This is guidance, not certified feasibility. Every header captures
runtime/model/base hashes once before trials, all progress reports
actual removed/retained probability totals, output traces cannot be
overwritten, and unsuccessful/stalled paths emit no endpoint result.

At exact t1 all removed probabilities are ZERO, retained probabilities
are positive and total1, and only retained rows are cropped. Positive
rational endpoint K rows are normalized, which leaves S unchanged;
rounded row masses are normalized to an exact rational probability.
Column marginals remain the exact positive source vector. The2d
state coordinates and last anchor stay unchanged because only rows
are removed. A NEW fixed-rational-data corrector must succeed before
an approximate candidate is emitted. It rechecks phase noncollapse.
Independent directed root, all15 phase and actual-original-start
certificates are still required; no old root/stability is transferred.

The parent independent raw quotient audit PASSED11:20:13.614628 UTC: all1442 derivatives at150 digits, worst2.14e-149, including five-column interior/endpoint and full six-column old-helper agreement. See [ROOT_JACOBIAN_REPLAY.json](ROOT_JACOBIAN_REPLAY.json). These numerical checks are separate from this complete semantic audit and do not certify an endpoint. Shape is arbitrary source m-by-n with n>=2 and2<=g<m,
period6, precision user-selected guidance digits, no new SMT solver
or verified query variables/assertions. No five-column smaller-row
endpoint, row minimum, convergence or exclusion is asserted here.
