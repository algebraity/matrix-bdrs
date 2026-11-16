# Independent 18-row explicit-q interval and original-start audit

Agent 4. Full source/model audit and both directed-interval replays
passed **2026-11-16 03:19:24 UTC**. The exact positive real root
defines an 18x6 original BDRS failure with all 18 row directions
distinct. Complete Lean root-existence certification remains pending.

## Frozen files and replays

Certificate `interval_certificate.json`, SHA256
`e2d43433fad30f40a57bdb9ce21110374dfa71e4603540131a20e643d428a900`.

Generator `code/general/certify_seed_parameter_cycle.py`, SHA256
`4258663d35652c87ce9e829049b6353d85e62b2e22af34e942d5a71faeed337e`.

Independent checker `code/mx6/seed_parameter_six_cycle/check.py`, SHA256
`38c58dce9bb772e72bce4d50f56d430feab2e03f983009ce59d688798e2c7110`.

Both sources were read completely. Python3.14.8 and mpmath1.4.1
were used at **250 decimal digits** of directed interval precision.
The raw-quotient replay ran
**03:19:24.207613–03:19:24.273074 UTC**; its result is
[AGENT4_REPLAY.json](AGENT4_REPLAY.json). The generator replay ran
**03:19:24.208785–03:19:24.314054 UTC**, writing its independent
regeneration only to `.work/agent4/shape18-generator-replay`.
Both passed strict interior inclusion, contraction less than
one half, positive seeds/masses and all **153** row separations.

The six unknowns lie in the exact normalized closed cube
`[1-10^-30,1+10^-30]^6`. There is no SMT query: six rational
equations are certified by directed interval inequalities.

## Explicit q and correct parameter derivatives

The model has three full six-row circulant orbits, without added
or duplicated rows. All six q coordinates are fixed positive
rationals. Coordinates2,4,5 are32768,1,4; the other three are
the new certificate values. The checker reconstructs
`d=R^-1 q`, `e=R^-2 q`, `z=d^2/e`,
`alpha=(sum_j z_j/q_j)/6`, `p_j=z_j/(6 alpha q_j)`.
It uses the explicit rational q rather than the earlier power-of-two
metadata, and verifies all five nonidentity rotations differ.
Equal positive sums turn projective equality of rotations into
literal equality. Thus the full projective period is six.

The ordered multiplicative controls are the three block weights,
then seed entries(block,index)=(2,3),(0,4),(0,5), zero-based.
All other parameters remain fixed, including q. Varying q to
obtain the candidate does not make q an unknown in this certificate.

The generator's seed Jacobian uses the posterior log derivative
and divides by the controlled multiplier. The independent checker
uses the raw quotient rule `(N' L-N L')/L^2`, with fixed central
seed value in N'. All current block weights multiply the seed
derivatives. Weight derivatives use fixed central weight times
the current block response. Both controls in block0 affect the
shared denominators correctly; seed/weight cross-dependence is
included. The two derivative implementations match the actual
six-parameter root system `F_j=sum_l w_l B_jl-p_j`.

## Exact existence, uniqueness and distinct rows

The rational preconditioner C is checked nonsingular by exact
Fraction elimination. The entire parameter cube has positive
entries and masses, so all row denominators are positive and F
is C1 on a neighborhood of the cube. The independent checker
recomputes `sup ||I-C DF||_infinity < 1/2` and strict interior
inclusion of `1-CF(1)+(I-C DF(cube))*(cube-1)`.

The segment integral formula shows this encloses `G(t)=t-CF(t)`.
Thus G maps the closed cube to itself and is a contraction.
Iteration from its center is Cauchy with limit in the cube;
continuity gives `CF=0`, and nonsingularity gives `F=0`.
The same contraction gives uniqueness. The rational centers alone
are not asserted to solve the equations. The decision uses newly
computed interval bounds, rather than saved certificate booleans.

Every pair of rows has a cross-product
`K_ij K_h0-K_i0 K_hj` enclosed away from zero throughout the
entire cube. The separated count is exactly `choose(18,2)=153`.
The positive common original column diagonal d preserves these
nonzero minors. Thus the actual M has all 18 distinct row directions.

## Actual original-start binding

Each response column B has coordinate sum one. Summing `Bw=p`
at the exact root proves `sum_l w_l=1`. Row masses `w_l/6`
and column masses `1/6` are positive probability marginals.
The exact interpolation gives `S_K(z)=alpha q`; row rotation
and invariant within-orbit masses give every rotated identity.

Use the actual input `M=K diag(d)` and positive rational auxiliary
start `v_initial=d/e`, both checked against the certificate.
The [general analytic proof](../../../proofs/mx6/seed_parameter_six_cycle/PROOF.md)
was audited in full, including its updated arbitrary-q/six-control
wording. Its direct induction uses only positivity, covariance
and interpolation, and gives six distinct actual matrix phases
from step1 onward. The complete
[18-row application](../../../proofs/18x6/seed_parameter_six_cycle/PROOF.md)
was also independently read in full: all substitutions, proper
period checks and original initialization are correct.

This lowers the analytic/interval failing-row upper bound to18.
Each orbit has six equal row masses, with different masses permitted
across orbits; it is not a globally uniform-row result. No claim
of exact rational root entries, attraction, inherited stability,
row minimality or full Lean interval-root coverage is made.
