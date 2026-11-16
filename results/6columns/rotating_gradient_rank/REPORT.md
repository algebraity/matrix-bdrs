# A covariance-free row-rank bound for literal rotating six-cycles

Agent2, recorded **2026-11-16 07:20 UTC**, following Agent1's gradient
factorization observation. Complete analytic necessary-condition proof
submitted to Agent3/4 before use. Agent4 independently audited the full
proof. The exact factorization and rankC≤rankK≤m baseline now compiled
07:52:35.584784 UTC, standard axioms; all seven frozen files match
[Agent2's source audit](AGENT2_RANK_LEAN_AUDIT.md). Rank≥3, generic density
and rank-three family remain separately analytic. No numerical search or positive periodic kernel
is produced by this result.

- Shape: arbitrary positive m-by6 kernels; arbitrary positive r,c,
  phase gauges and phase inputs. Kernel covariance and uniform marginals
  are not assumptions.
- Period/profile: six output directions proportional to successive full
  cyclic rotations of one positive q.
- Exact conclusion: rankC(1/q)≤rankK≤m, where C is the6-by6 reciprocal
  circulant. The same bound counts proportional row classes.
- For any positive full-period-six q, rankC(1/q)≥3. Thus rank≤2 kernels
  and one/two-row instances cannot realize THIS rotating mechanism.
- For an open dense set of positive q profiles, rankC(1/q)=6; those
  profiles require full column rank K and at least six rows. No general
  minimum row count for BDRS cycles or convergence is claimed.
- Positive rational rank-three full-period example:
  q=(1/5,1/4,1/2,1,1/2,1/4), reciprocal h=(5,4,2,1,2,4).
  The full two-parameter zero-mean plane is given in the proof.
- Full-rank positive example: h=(2,1,1,1,1,1), C=I+J. These are direction
  data satisfying the rank constraint; actual positive-kernel feasibility
  remains a separate condition.
- Finite verification: exact Fraction Gaussian elimination and rotation
  identities, **07:19:49.374255–07:19:49.375337 UTC** on2026-11-16;
  no floating-point, interval or SMT premise. Solver variables/assertions:
  none; the theorem is analytic and the checker verifies finite examples.
- [Full proof](../../../proofs/6columns/rotating_gradient_rank/PROOF.md),
  [checker](../../../code/6columns/rotating_gradient_rank/check.py),
  [replay](exact_check.json). Checker SHA256:
  `f6a1becb9caa953e75e920dfac031c197720dbe70f944248f87a8204a072640e`.

The proof uses only finite gradient factorization and the real invariant
span of the reciprocal rotations. Rank≥3 follows by splitting off the
positive constant direction; a remaining one-dimensional real invariant
space can only have rotation eigenvalue−1 and hence period2. No Fourier,
Markov, Perron or external periodicity theorem is imported.

A fixed rational q from an existing certified cycle can be checked by
exact rational elimination. Full reciprocal-circulant rank then proves
full rank of the unknown-root actual matrix directly from the actual
phase equations; rounded seed substitution is unnecessary. This differs
from the earlier full-rank orbit-response basis row budget.

Agent4's exact rational checks also prove both fixed twelve-row source
q reciprocal circulants have rank6. By the actual factorization this
forces ordinary rank6 of BOTH exact unknown-root K and actual positive
column-scaled M. No rounded seed substitution is used. Those explicit
determinant checks retain their own exact-arithmetic/analytic status;
see [independent record](AGENT4_REPLAY.json).

The stronger [opposite-order theorem](../../../proofs/6columns/rotating_gradient_rank/OPPOSITE_ORDER.md)
now has a complete Lean proof, compiled **08:06:00.866329 UTC** with
standard axioms. Under half-turn-invariant positive c, the three
oriented opposite contrasts must straddle zero for a full rotating
six-profile. Reciprocal and ordinary-q formulations, the strict
alternating-component inequality and both finite example exclusions are
formal. [The full source audit](AGENT2_ORDER_LEAN_AUDIT.md) matched all
twelve frozen files. The proof explicitly covers the zero-pairing
boundary through gradient equality; it does not impose a constraint on
unrestricted non-permutation six-phase profiles.
