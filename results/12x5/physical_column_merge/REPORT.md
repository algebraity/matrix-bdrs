# Searching for a five-column six-cycle by merging physical columns

Root, **2026-11-16 08:40 UTC**. **Both flexible-kernel endpoint paths
produced certified12×5 failures**: a
[uniform-column model](../uniform_column_six_cycle/REPORT.md) and a
[weighted-column model](../weighted_column_six_cycle/REPORT.md).
Their independent root, phase and original-start audits are complete;
full concrete Lean bindings remain pending. These continuations let
the phase directions leave the permutation-generated profile.

The starting data are the positive rational centers of the
[original twelve-row interval certificate](../../12x6/seed_parameter_six_cycle/interval_certificate.json).
Each circulant seed row is normalized by its positive row sum, which
preserves its Sinkhorn map. Center block masses are normalized to
sum exactly one. These choices define a fixed positive rational kernel
and rational probability marginals. This numerical model is distinct
from the unknown exact source root and from the fully formal compact
model. The initial period-point correction supplies guidance for this
nearby model, without transferring an old root certificate.

For each h=0,1,2,3,4 the
[fixed-mass driver](../../../code/general/merge_six_columns.py)
geometrically interpolates column5 toward columnh. All other kernel
entries stay fixed. A free current/previous projective log state has
ten coordinates; the ten equations are `Phi^6(state)−state=0`.
The Jacobian is the chronological six-step monodromy minus identity.
Each step uses the actual positive Sinkhorn derivative and the
current-first block matrix `[[2J,−J],[I,0]]`. The corrector rejects
solutions whose six output directions have a pairwise log sup-norm
gap below10^-5. This numerical guard is not an interval period proof.

At exact column equality the two equal column masses force equal
projective coordinates on the merging pair. The physical five-column
kernel retains the other four columns and replaces the pair by
`2*K_h`; its merged marginal is1/3 and the other four are1/6.
The reduced eight-coordinate state is corrected again before a
candidate is emitted. Five fixed-mass paths use140 decimal digits,
mpmath1.4.1, up to400 adaptive parameter attempts, sixty damped
Newton steps per correction and90 residual digits.

The separate [free-mass driver](../../../code/general/merge_six_columns_free_weights.py)
also varies the two row-block probabilities through one logistic
parameter. Its ten equations have eleven unknowns. The extra
Jacobian column propagates the exact mass forcing through all six
steps; there is no fixed-mass assumption in that correction. Three
paths resume frozen snapshots of the first campaign. At an endpoint,
the probabilities are rounded to positive rationals, normalized
exactly, and a fixed-mass eight-state correction must succeed.

Three further paths start at parameter zero and also vary the column
masses. For the four columns outside the merge pair use
`a(t)=1/6+t/30`; for each member of the pair use
`b(t)=1/6−t/15`. All six masses stay positive and `4a+2b=1`.
At t=1 the merged FIVE-column marginal is exactly uniform1/5.
The phase/state and mass-derivative formulas are unchanged: t is fixed
within every Newton correction.

Root's independent raw-quotient/log differentiation checked364 entries
of the fixed-mass six-step Jacobian at150 digits, across six- and
five-column cases; maximum scaled discrepancy was below2e−149.
The free-mass version separately passed402 entries, including the
logistic derivative. Agent4 independently audited both complete
models, endpoint algebra, runtime generations and original realization.
The [fixed-model audit](AGENT4_SOURCE_AUDIT.md) and additional
agent-specific records retain their precise scopes. These validate
the search, not existence of an endpoint.

All eleven first-generation fixed/block-mass paths subsequently stopped
without an endpoint. The strongest block-mass path reached parameter
0.308574159; these finite stopping points do not exclude other paths.
The [individual-mass driver](../../../code/general/merge_six_columns_individual_weights.py)
now varies every row probability: eleven independent log ratios to a
fixed last raw weight, plus ten state coordinates. Fixing that reference
weight removes the common-scale gauge while covering the entire positive
twelve-row probability simplex. Six paths resume the completed h=4,2,3
traces, for both weighted and uniform five-column endpoints. They use
150 digits,100 residual digits, up to400 attempts and eighty damped
Newton iterations per correction. Root independently differentiated all
630 Jacobian entries across t=0,1/3,1; the largest absolute discrepancy
was below4.07e−149. The
[derivative record](ROOT_INDIVIDUAL_JACOBIAN_REPLAY.json) and Agent4's
complete source audit cover the resume mapping, full simplex, marginal
path and fixed-rational-mass endpoint correction. No endpoint follows
from these derivative or source checks.

Any endpoint still needs an independent rational directed-interval
root certificate, positive marginals and interval-separated phase
directions. The [general realization proof](../../../proofs/general/projective_cycle_realization/PROOF.md)
then constructs the actual input `M=K*diag(current)` and positive
original start `current/previous`. The printed K is a kernel, so this
column recentering is part of the final construction. The full
all-time induction allows arbitrary positive phase gauges and does
not assume a column permutation or kernel covariance.
The new [generic state interval tools](../../general/periodic_state_interval/REPORT.md)
have now certified both five-column endpoints with250 directed digits,
eight unknowns, relative radius10^−20 and all15 phase-pair separations.
Their earlier twelve-row validation remains a separate root.

The successful [flexible-kernel model](../../../code/general/periodic_kernel_controls.py)
adds four live log ratios in each row to the11 mass ratios and10 state
coordinates, giving69 variables and10 equations. The
[driver](../../../code/general/merge_six_columns_flexible_kernel.py)
forces column5=base5^(1−t)*live_h^t. It logs the actual column gap
separately. Root independently differentiated all1380 Jacobian entries
at150 digits; Agent4 independently audited the full model. Both h=4
paths started08:29:51 UTC and reached t=1, physical gap0, and a
fixed-rational eight-state correction at08:30:24 UTC. Their certificates
were generated08:32:26 UTC. This success uses changing kernel entries;
the earlier fixed-kernel stalled paths retain their finite scope.

Raw traces and frozen runtime sources remain in ignored `.work`.
The [snapshot](SEARCH_SNAPSHOT.json) records start/stop times,
parameters, source hashes and candidate counts. Stalls, phase-collapse
rejections and failed corrections give no universal convergence or
six-column necessity conclusion.
