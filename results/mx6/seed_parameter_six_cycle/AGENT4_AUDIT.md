# Independent audit of the 30/42/44/48-row parameter-root certificates

Agent 4. Full generator/derivative/initialization audit and original
30-row interval replay passed 2026-11-16 03:08:50.867495–03:08:51.015673
UTC. The separate raw-quotient-rule checker was then read completely
and independently replayed for all four shapes at 03:10:00 UTC.

These are positive real parameter-root constructions with interval
certificates and complete analytic rotating-cycle binding. They are
not described here as fully Lean-certified interval-root theorems.

## Frozen sources and data

Generator code/general/certify_seed_parameter_cycle.py:
SHA256 11b622cb592c20c3d2002288103ad9ff3263faf585272f49797fb57b79e70479.

Independent checker code/mx6/seed_parameter_six_cycle/check.py:
SHA256 eee15190c15fba6a6625c063f5af39bef4c0db476523779ed4ca5110432f44d7.

Certificate hashes, all under results/SIZEx6/seed_parameter_six_cycle:

| Rows | Certificate SHA256 | Separated row pairs |
| --- | --- | --- |
| 30 | 16347f2a436bd7155e2de437bc2b9601814d21c94c74c2dfbf1a821686c662ba | 435 |
| 42 | 7972347920702faef90964ee41a1c24b909996c8d68e1d6595e23db1297f952a | 861 |
| 44 | 7bb411233d5dad7bad828c33b194947e2192189f33cf66038d37768aa24a40d0 | 946 |
| 48 | ae2d9c80d7fc1f316d8be8355c443140b9e79fa644a2fd69d6830cdfaaa2fd77 | 1128 |

All replays use Python 3.14.8, mpmath 1.4.1 and 200 decimal digits
of directed interval arithmetic. There is no SAT/UNSAT assertion:
the root system has six equations in six real normalized multipliers,
each in [1-10^-30,1+10^-30]. The controls are the five base block
weights and seed entry (block4,index3), in zero-based indexing.

## Exact parameter system and derivatives

For each positive seed block of length d dividing six, the normalized
row posterior is a_j/L, with a_j=seed_(j-i mod d) z_j and
L=sum_j a_j. The block response is the average over all d row shifts.

The generator differentiates a controlled seed coordinate by the
posterior identity

rho_j * (indicator_j - sum_l rho_l indicator_l),

which is its derivative with respect to the logarithm of that
coordinate. Dividing by the corresponding normalized multiplier
converts it to the ordinary parameter derivative. The current block
mass multiplies this derivative. For a weight control the derivative
is the fixed central weight times the current block response.
Thus seed/weight cross-dependence is included.

The independent checker instead constructs each raw numerator derivative
and applies (a'_j L-a_j L')/L². It includes every repeated occurrence
of a seed coordinate in a proper-divisor block. In particular its
two-row-block derivative for the44-row extension is valid.

## Root existence and uniqueness

The preconditioner C has rational entries and is checked nonsingular
by exact rational elimination. Every row denominator is strictly
positive on the parameter cube, so the rational root system F is C1
there. Interval arithmetic encloses its complete Jacobian J.

Both implementations establish

norm_infinity(I-CJ(cube)) < 1/2

and a strict interior enclosure for

1-CF(1)+(I-CJ(cube))*(cube-1).

The latter contains the map t ->t-CF(t) on the exact cube by the
segment integral formula. Iteration from the center remains in the
cube and has geometrically decreasing successive differences;
completeness and continuity give a fixed point. The same bound
proves uniqueness. Nonsingularity of C converts the fixed-point
equation CF=0 into F=0. Positive lower interval bounds certify every
seed coordinate and every block mass at that root.

The independently recomputed inequalities are the decision procedure,
not a floating residual, a rounded numerical seed, or an unverified
boolean field from the certificate.

## Actual original-start binding

At the real root, the exact block responses have coordinate sum one.
Summing the six equations Bw=p therefore proves sum w=1, because
the rational target has sum one. Set row masses w_l/d_l and column
masses1/6. The target identity gives

D_K(z)_j=p_j/z_j=(1/6)/(alpha q_j),

so S_K(z)=alpha q exactly. Here q is the full-period rational
six-vector fixed in the certificate, d=R^-1 q, e=R^-2 q and
z=d²/e. The original input and auxiliary initialization are

M=K diag(d), v_initial=d/e.

They are positive and satisfy M v_initial=Kz. The same exact
rotation/induction formulas as the certified earlier construction
then give a nonconstant matrix six-cycle from step1 onward.
The proof uses only positivity, covariance and interpolation, so
real interval-defined seed values are admissible. No rational or
integer-entry claim is made for the new exact root.

Every pair of rows has at least one interval-certified nonzero minor
K_ij K_h0-K_i0 K_hj throughout the whole parameter cube. The separated
counts equal choose(m,2). Multiplying all rows by the same positive
column diagonal d preserves these nonzero minors up to d_j d_0>0.
Thus the actual original matrices also have all m row directions
distinct, rather than merely being duplication lifts.

## Shape lineage and limitations

The30-row model has five full six-row orbits. The42/44/48 models
append respectively orbit lengths (6,6), (6,6,2) and (6,6,6), each
new orbit with fixed positive total mass10^-180, while allowing
the same six base parameters to correct. They are extensions of
the same rotating mechanism, not independent mechanisms. Their
row marginals are positive and nonuniform.

Replay intervals:

| Shape | Replay start UTC | Replay stop UTC |
| --- | --- | --- |
| 30×6 | 03:10:00.502854 | 03:10:00.600973 |
| 42×6 | 03:10:00.511341 | 03:10:00.649530 |
| 44×6 | 03:10:00.501920 | 03:10:00.642542 |
| 48×6 | 03:10:00.494240 | 03:10:00.651985 |

No18-row example, uniform-row example, attracting cycle, new stability
claim, or minimum failing dimension follows from this audit. Full
Lean verification of root existence remains a separate obligation
even if the generic real rotating-cycle implication is formalized.

## Later 18-row audit, 03:19 UTC

A separate three-full-orbit model with a different explicit rational
q now passes both 250-digit independent replays. Its frozen
certificate, changed source hashes and complete audit are in
[the 18-row audit](../../18x6/seed_parameter_six_cycle/AGENT4_AUDIT.md).
The earlier four-shape audit above remains pinned to its own data
and source versions.
