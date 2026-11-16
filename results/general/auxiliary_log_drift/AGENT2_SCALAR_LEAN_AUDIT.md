# Agent2 literal cycle-scalar extension audit

**Full semantic/frozen-source PASS, 2026-11-16 UTC.** The complete
OriginalCycleScalars.lean and its imported ProjectiveLift proof
were read. All20 frozen files/17 Lean modules matched the manifest
`3ade606f015f270ccd85d5e01eba15346d1d6c9b31dc7184c0209568d5963fcf`.
Exact timestamps and hashes are in
[AGENT2_SCALAR_FROZEN_CHECK.json](AGENT2_SCALAR_FROZEN_CHECK.json).
The chain reports only propext, Classical.choice and Quot.sound.
Agent2 started no compiler; independent cold replay is separate.

For formal seed(K,x), the input is K diag(x1) and the initial
auxiliary is x1/x0. The phase equation is
S((x_(n+1))²/x_n)=lambda_n*x_(n+2). The proved literal auxiliary
after n+1 updates is exactly P(n+1)*x_(n+2)/x_(n+1), where
P(n)=product_(k<n)lambda_k. Base and inductive steps use the
actual row-scaled matrix formula and original colUpdate, not a
renormalized auxiliary. The index shift matches the analytic
previous/current convention after identifying x1 with current0.

A positive periodic profile makes lambda periodic by equality
of its extrapolated inputs/output representatives and cancellation
of a positive anchor. The prefix-product identity then proves
the exact p-step multiplier between every pair of same-phase
tail visits and its kth powers. Given the EXPLICIT hypothesis
P(p)>1, all auxiliary coordinates grow strictly between those
visits. No adjacent-step monotonicity is asserted. Algebraic
scalar identities need no equal-total premise; equal totals and
projective nonconstancy remain hypotheses of the separately
proved strict cycle-product theorem.

The extension does not explicitly supply a Nat-profile strict
product theorem without the gain hypothesis, a new concrete
source7 scalar binding or Lambda>2^22, or the global compactness/
local-basin convergence and exponential-drift results. Those
analytic implications retain their separately tracked coverage.
All original elementary96e sources remain unchanged.

Coordinator independent scalar check passed12:08:36.184858 UTC,
matching all20 frozen files. Its precise method is byte-verified reuse
of the independently cold-rebuilt15-module core, followed by separate
compilation of ProjectiveLift and OriginalCycleScalars in a private
cache. ROOT_SCALAR_REBUILD.json records that complete dependency
coverage; it is not a second whole17-module cold-driver run. Agent3's
own full empty-cache17-module replay separately passed11:57:32.758732.
